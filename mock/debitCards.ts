// mock/debitCards.ts

export const debitCards = [
  {
    cardId: "DC10001",
    customerId: "CUST100001",
    cardType: "DEBIT",
    cardName: "Visa Debit Card",
    maskedNumber: "**** **** **** 4582",
    expiry: "09/29",
    status: "ACTIVE",
    dailyLimit: 1500,
    onlineTransactions: true,
    internationalTransactions: false
  },
  {
    cardId: "DC10002",
    customerId: "CUST100002",
    cardType: "DEBIT",
    cardName: "Youth Debit Card",
    maskedNumber: "**** **** **** 7412",
    expiry: "03/30",
    status: "ACTIVE",
    dailyLimit: 300,
    onlineTransactions: true,
    internationalTransactions: false
  },
  {
    cardId: "DC10003",
    customerId: "CUST100003",
    cardType: "DEBIT",
    cardName: "Premium Debit Card",
    maskedNumber: "**** **** **** 6315",
    expiry: "12/30",
    status: "ACTIVE",
    dailyLimit: 5000,
    onlineTransactions: true,
    internationalTransactions: true
  },
  {
    cardId: "DC10004",
    customerId: "CUST100004",
    cardType: "DEBIT",
    cardName: "Private Banking Debit Card",
    maskedNumber: "**** **** **** 9123",
    expiry: "07/31",
    status: "ACTIVE",
    dailyLimit: 10000,
    onlineTransactions: true,
    internationalTransactions: true
  },
  {
    cardId: "DC10005",
    customerId: "CUST100006",
    cardType: "DEBIT",
    cardName: "Business Debit Card",
    maskedNumber: "**** **** **** 8124",
    expiry: "05/30",
    status: "ACTIVE",
    dailyLimit: 10000,
    onlineTransactions: true,
    internationalTransactions: true
  }
];