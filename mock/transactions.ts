// mock/transactions.ts

export const transactions = [
  {
    transactionId: "TXN10001",
    customerId: "CUST100001",
    accountId: "ACC10001",
    date: "2026-08-25",
    merchant: "Salary Credit",
    description: "Monthly Salary",
    category: "INCOME",
    amount: 4250,
    type: "CREDIT",
    status: "COMPLETED"
  },

  {
    transactionId: "TXN10002",
    customerId: "CUST100001",
    accountId: "ACC10001",
    date: "2026-08-24",
    merchant: "Carrefour",
    description: "Grocery Shopping",
    category: "SHOPPING",
    amount: 82.5,
    type: "DEBIT",
    status: "COMPLETED"
  },

  {
    transactionId: "TXN10003",
    customerId: "CUST100001",
    accountId: "ACC10001",
    date: "2026-08-23",
    merchant: "Orange",
    description: "Mobile Bill",
    category: "BILLS",
    amount: 28,
    type: "DEBIT",
    status: "COMPLETED"
  },

  {
    transactionId: "TXN10004",
    customerId: "CUST100001",
    accountId: "ACC10001",
    date: "2026-08-22",
    merchant: "Transfer",
    description: "Transfer to Ahmad",
    category: "TRANSFER",
    amount: 150,
    type: "DEBIT",
    status: "COMPLETED"
  },

  // Youth
  {
    transactionId: "TXN20001",
    customerId: "CUST100002",
    accountId: "ACC10003",
    date: "2026-08-25",
    merchant: "Parent Transfer",
    description: "Monthly Allowance",
    category: "ALLOWANCE",
    amount: 250,
    type: "CREDIT",
    status: "COMPLETED"
  },

  {
    transactionId: "TXN20002",
    customerId: "CUST100002",
    accountId: "ACC10003",
    date: "2026-08-24",
    merchant: "Coffee Shop",
    description: "Coffee",
    category: "FOOD",
    amount: 4.5,
    type: "DEBIT",
    status: "COMPLETED"
  },

  // Plus
  {
    transactionId: "TXN30001",
    customerId: "CUST100003",
    accountId: "ACC10004",
    date: "2026-08-25",
    merchant: "Salary Credit",
    description: "Monthly Salary",
    category: "INCOME",
    amount: 2800,
    type: "CREDIT",
    status: "COMPLETED"
  },

  {
    transactionId: "TXN30002",
    customerId: "CUST100003",
    accountId: "ACC10004",
    date: "2026-08-24",
    merchant: "Luxury Dining",
    description: "Restaurant",
    category: "DINING",
    amount: 120,
    type: "DEBIT",
    status: "COMPLETED"
  },

  // HNI
  {
    transactionId: "TXN40001",
    customerId: "CUST100004",
    accountId: "ACC10006",
    date: "2026-08-25",
    merchant: "Salary Credit",
    description: "Monthly Salary",
    category: "INCOME",
    amount: 8500,
    type: "CREDIT",
    status: "COMPLETED"
  },

  {
    transactionId: "TXN40002",
    customerId: "CUST100004",
    accountId: "ACC10006",
    date: "2026-08-24",
    merchant: "Premium Travel",
    description: "Travel Booking",
    category: "TRAVEL",
    amount: 850,
    type: "DEBIT",
    status: "COMPLETED"
  },

  // Young
  {
    transactionId: "TXN50001",
    customerId: "CUST100005",
    accountId: "ACC10008",
    date: "2026-08-24",
    merchant: "Parent",
    description: "Allowance",
    category: "ALLOWANCE",
    amount: 50,
    type: "CREDIT",
    status: "COMPLETED"
  },

  {
    transactionId: "TXN50002",
    customerId: "CUST100005",
    accountId: "ACC10008",
    date: "2026-08-23",
    merchant: "Book Store",
    description: "School Book",
    category: "EDUCATION",
    amount: 15,
    type: "DEBIT",
    status: "COMPLETED"
  },

  // SME Business
  {
    transactionId: "TXN60001",
    customerId: "CUST100006",
    accountId: "BUSACC10001",
    date: "2026-08-25",
    merchant: "Customer Payment",
    description: "Invoice Payment",
    category: "RECEIVABLE",
    amount: 8500,
    type: "CREDIT",
    status: "COMPLETED"
  },

  {
    transactionId: "TXN60002",
    customerId: "CUST100006",
    accountId: "BUSACC10001",
    date: "2026-08-24",
    merchant: "Supplier Payment",
    description: "Supplier Invoice",
    category: "PAYABLE",
    amount: 3250,
    type: "DEBIT",
    status: "COMPLETED"
  }
];