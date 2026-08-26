// mock/creditCards.ts

export const creditCards = [
  {
    cardId: "CC10001",
    customerId: "CUST100001",
    cardName: "Appzillon Bank Platinum",
    maskedNumber: "**** **** **** 5532",
    expiry: "11/29",
    status: "ACTIVE",

    creditLimit: 10000,
    availableCredit: 7450,
    outstanding: 2550,

    minimumPayment: 255,
    dueDate: "2026-09-15"
  },

  {
    cardId: "CC10002",
    customerId: "CUST100003",
    cardName: "Appzillon Bank Elite Card",
    maskedNumber: "**** **** **** 8821",
    expiry: "08/30",
    status: "ACTIVE",

    creditLimit: 25000,
    availableCredit: 21450,
    outstanding: 3550,

    minimumPayment: 355,
    dueDate: "2026-09-18"
  },

  {
    cardId: "CC10003",
    customerId: "CUST100004",
    cardName: "Appzillon Bank Infinite",
    maskedNumber: "**** **** **** 9921",
    expiry: "05/31",
    status: "ACTIVE",

    creditLimit: 75000,
    availableCredit: 68500,
    outstanding: 6500,

    minimumPayment: 650,
    dueDate: "2026-09-20"
  }
];