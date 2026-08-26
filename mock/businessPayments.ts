// mock/businessPayments.ts

export const businessPayments = [
  {
    paymentId: "BP10001",
    customerId: "CUST100006",
    businessId: "BUS100001",
    beneficiary: "ABC Suppliers",
    amount: 3250,
    paymentType: "SUPPLIER_PAYMENT",
    status: "COMPLETED",
    date: "2026-08-24"
  },

  {
    paymentId: "BP10002",
    customerId: "CUST100006",
    businessId: "BUS100001",
    beneficiary: "XYZ Logistics",
    amount: 1850,
    paymentType: "SUPPLIER_PAYMENT",
    status: "PENDING_APPROVAL",
    date: "2026-08-25"
  }
];