# frozen_string_literal: true

module Widar
  # A group of operations, client.systems.
  class Resource
    def initialize(client)
      @client = client
    end

    private

    def call(operation, path, params, options)
      @client.request(operation, path, params, **options)
    end
  end
end
