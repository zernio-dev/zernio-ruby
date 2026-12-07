require 'json'
require 'securerandom'
require 'uri'
require 'zernio-sdk/version'
require 'zernio_v2'
require 'zernio/v2/error'
require 'zernio/v2/operations'
require 'zernio/v2/request_client'
require 'zernio/v2/pagination'
require 'zernio/v2/client'

module Zernio
  V2 = ::ZernioV2 unless const_defined?(:V2, false)
end
