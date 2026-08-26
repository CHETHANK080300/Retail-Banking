// mock/loans.ts

export const loans = [
  {
    loanId: "LOAN10001",
    customerId: "CUST100001",
    loanType: "PERSONAL_LOAN",
    originalAmount: 20000,
    outstandingAmount: 12850,
    monthlyEMI: 650,
    interestRate: 7.5,
    nextPaymentDate: "2026-09-05",
    status: "ACTIVE"
  },
  {
    loanId: "LOAN10002",
    customerId: "CUST100003",
    loanType: "AUTO_LOAN",
    originalAmount: 35000,
    outstandingAmount: 21400,
    monthlyEMI: 850,
    interestRate: 6.75,
    nextPaymentDate: "2026-09-08",
    status: "ACTIVE"
  },
  {
    loanId: "LOAN10003",
    customerId: "CUST100004",
    loanType: "HOME_LOAN",
    originalAmount: 250000,
    outstandingAmount: 185000,
    monthlyEMI: 1750,
    interestRate: 5.9,
    nextPaymentDate: "2026-09-10",
    status: "ACTIVE"
  },
  {
    loanId: "LOAN10004",
    customerId: "CUST100006",
    loanType: "BUSINESS_LOAN",
    originalAmount: 150000,
    outstandingAmount: 96500,
    monthlyEMI: 3250,
    interestRate: 7.25,
    nextPaymentDate: "2026-09-03",
    status: "ACTIVE"
  }
];