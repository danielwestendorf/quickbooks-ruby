module Quickbooks
  module Model
    class RecurringTransaction < BaseModel
      XML_COLLECTION_NODE = "RecurringTransaction"
      XML_NODE = "RecurringTransaction"
      REST_RESOURCE = 'recurringtransaction'

      TRANSACTION_ATTRIBUTES = [
        :bill,
        :purchase,
        :credit_memo,
        :deposit,
        :estimate,
        :invoice,
        :journal_entry,
        :refund_receipt,
        :sales_receipt,
        :transfer,
        :vendor_credit,
        :purchase_order
      ]

      xml_accessor :id, :from => 'Id'
      xml_accessor :sync_token, :from => 'SyncToken', :as => Integer
      xml_accessor :meta_data, :from => 'MetaData', :as => MetaData

      xml_accessor :bill, :from => 'Bill', :as => Bill
      xml_accessor :purchase, :from => 'Purchase', :as => Purchase
      xml_accessor :credit_memo, :from => 'CreditMemo', :as => CreditMemo
      xml_accessor :deposit, :from => 'Deposit', :as => Deposit
      xml_accessor :estimate, :from => 'Estimate', :as => Estimate
      xml_accessor :invoice, :from => 'Invoice', :as => Invoice
      xml_accessor :journal_entry, :from => 'JournalEntry', :as => JournalEntry
      xml_accessor :refund_receipt, :from => 'RefundReceipt', :as => RefundReceipt
      xml_accessor :sales_receipt, :from => 'SalesReceipt', :as => SalesReceipt
      xml_accessor :transfer, :from => 'Transfer', :as => Transfer
      xml_accessor :vendor_credit, :from => 'VendorCredit', :as => VendorCredit
      xml_accessor :purchase_order, :from => 'PurchaseOrder', :as => PurchaseOrder

      def transaction
        TRANSACTION_ATTRIBUTES.map { |attribute| public_send(attribute) }.compact.first
      end

      def transaction_type
        transaction.class.name.demodulize if transaction
      end
    end
  end
end
