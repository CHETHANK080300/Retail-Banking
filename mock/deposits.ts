// mock/deposits.ts

export const deposits = [
  {
    depositId: "DEP10001",
    customerId: "CUST100001",
    accountId: "ACC10001",
    type: "FIXED_DEPOSIT",
    amount: 10000,
    interestRate: 4.25,
    maturityDate: "2027-02-15",
    maturityAmount: 10425,
    status: "ACTIVE"
  },
  {
    depositId: "DEP10002",
    customerId: "CUST100003",
    accountId: "ACC10004",
    type: "TERM_DEPOSIT",
    amount: 25000,
    interestRate: 5.1,
    maturityDate: "2027-06-20",
    maturityAmount: 26275,
    status: "ACTIVE"
  },
  {
    depositId: "DEP10003",
    customerId: "CUST100004",
    accountId: "ACC10006",
    type: "FIXED_DEPOSIT",
    amount: 50000,
    interestRate: 5.5,
    maturityDate: "2027-12-10",
    maturityAmount: 52750,
    status: "ACTIVE"
  }
];