#!/usr/bin/env bash
set -euo pipefail

spec="${1:?usage: scripts/generate-v2.sh <openapi-v2.sdk.json> <openapi-generator-cli-7.23.0.jar>}"
jar="${2:?usage: scripts/generate-v2.sh <openapi-v2.sdk.json> <openapi-generator-cli-7.23.0.jar>}"
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
max_gem_file_name_bytes=100

out="$(mktemp -d)"
trap 'rm -rf "$out"' EXIT

digit_property_name_mappings="$(jq -r '[.. | objects | .properties? | objects | keys[] | select(test("^[0-9]"))] | unique | map("\(.)=value_\(.)") | join(",")' "$spec")"

# OpenAPI Generator's Ruby codegen turns standalone string enums whose values
# contain non-ASCII characters or lack ASCII letters (e.g. localized
# GoogleStructuredSnippetHeader values) into invalid Ruby constant names
# (` = "???".freeze`, `27 = ...`). Strip `.enum` from those component schemas
# so they generate as plain String and preserve UTF-8 values verbatim.
jq '
  if (.components.schemas | type) == "object" then
    .components.schemas |= with_entries(
      if (.value | type) == "object"
         and .value.type == "string"
         and (.value.enum | type) == "array"
         and any(.value.enum[]; (type == "string") and (test("[^\\u0000-\\u007f]") or (test("[A-Za-z]") | not)))
      then
        .value |= del(.enum)
      else
        .
      end
    )
  else
    .
  end
' "$spec" > "$out/spec.json"

java -Dfile.encoding=UTF-8 ${JAVA_OPTS:-} -jar "$jar" generate \
  -i "$out/spec.json" \
  -g ruby \
  -o "$out" \
  --skip-validate-spec \
  --global-property apiTests=false,modelTests=false,apiDocs=false,modelDocs=false \
  --additional-properties=gemName=zernio_v2,moduleName=ZernioV2,gemVersion=0.1.0 \
  ${digit_property_name_mappings:+--name-mappings "$digit_property_name_mappings"} \
  > "$out/generator.log"

shorten_model_file_names() {
  local models="$out/lib/zernio_v2/models" entry="$out/lib/zernio_v2.rb" file stem short
  for file in "$models"/*.rb; do
    stem="$(basename "$file" .rb)"
    [ "${#stem}" -le $((max_gem_file_name_bytes - 3)) ] && continue
    short="${stem:0:80}_$(printf '%s' "$stem" | sha1sum | cut -c1-12)"
    mv "$file" "$models/$short.rb"
    sed -i "s#^require 'zernio_v2/models/$stem'\$#require 'zernio_v2/models/$short'#" "$entry"
  done
}

write_operation_table() {
  jq '[.paths | to_entries[] | .key as $path | .value | to_entries[]
      | select(.key | test("^(get|post|put|patch|delete)$"))
      | {
          method: (.key | ascii_upcase),
          path: $path,
          idempotencyRequired: (.value["x-idempotency"] == "required"),
          cursor: (if .value["x-pagination"] == "cursor"
                   then (if any(.value.parameters[]?; .in == "query" and .name == "cursor") then "query" else "body" end)
                   else null end)
        }]' "$spec" > "$out/lib/zernio_v2/operations.json"
}

shorten_model_file_names
write_operation_table

rm -rf "$root/lib/zernio_v2" "$root/lib/zernio_v2.rb"
cp -R "$out/lib/zernio_v2" "$out/lib/zernio_v2.rb" "$root/lib/"
echo "Generated ZernioV2 into lib/zernio_v2 ($(jq length "$root/lib/zernio_v2/operations.json") operations)"
