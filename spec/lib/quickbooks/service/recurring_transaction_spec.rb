require 'spec_helper'

module Quickbooks
  module Service
    describe RecurringTransaction do
      before do
        subject.company_id = "9991111222"
        subject.access_token = construct_oauth
      end

      it "queries for recurring transactions" do
        xml = fixture("recurring_transactions.xml")
        stub_http_request(:get, subject.url_for_query, ["200", "OK"], xml)

        transactions = subject.query
        expect(transactions.entries.count).to eq 2

        invoice_transaction = transactions.entries.first
        expect(invoice_transaction.id).to eq "9001"
        expect(invoice_transaction.transaction_type).to eq "Invoice"
        expect(invoice_transaction.transaction).to be_a Model::Invoice
        expect(invoice_transaction.invoice.doc_number).to eq "REC-INV-1"
        expect(invoice_transaction.invoice.customer_ref.value).to eq "2"
        expect(invoice_transaction.invoice.line_items.first.description).to eq "Monthly Support"

        bill_transaction = transactions.entries.last
        expect(bill_transaction.id).to eq "9002"
        expect(bill_transaction.transaction_type).to eq "Bill"
        expect(bill_transaction.transaction).to be_a Model::Bill
        expect(bill_transaction.bill.vendor_ref.value).to eq "4"
      end

      it "lists all recurring transactions" do
        xml = fixture("recurring_transactions.xml")
        stub_http_request(:get, subject.url_for_query(nil, 1, 1000), ["200", "OK"], xml)

        transactions = subject.all
        expect(transactions.map(&:transaction_type)).to eq ["Invoice", "Bill"]
      end

      it "passes through caller supplied query scopes" do
        xml = fixture("recurring_transactions.xml")
        query = "SELECT * FROM RecurringTransaction WHERE CustomerRef = '2'"
        stub_http_request(:get, subject.url_for_query(query), ["200", "OK"], xml)

        transactions = subject.query(query)
        expect(transactions.entries.first.invoice.customer_ref.value).to eq "2"
      end
    end
  end
end
