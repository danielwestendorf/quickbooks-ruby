module Quickbooks
  module Service
    class RecurringTransaction < BaseService

      private

      def model
        Quickbooks::Model::RecurringTransaction
      end
    end
  end
end
