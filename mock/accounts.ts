// mock/accounts.ts

export interface Account {
  accountId: string;
  customerId: string;
  accountType:
    | "SAVINGS"
    | "CURRENT"
    | "SALARY"
    | "BUSINESS_CURRENT";
  accountName: string;
  accountNumber: string;
  currency: string;
  balance: number;
  availableBalance: number;
  status: "ACTIVE" | "BLOCKED" | "DORMANT";
}

export const accounts: Account[] = [
  // Ahmad - Retail Mass
  {
    accountId: "ACC10001",
    customerId: "CUST100001",
    accountType: "SAVINGS",
    accountName: "Primary Savings",
    accountNumber: "**** **** 1025",
    currency: "JOD",
    balance: 12450.75,
    availableBalance: 12180.75,
    status: "ACTIVE"
  },
  {
    accountId: "ACC10002",
    customerId: "CUST100001",
    accountType: "SALARY",
    accountName: "Salary Account",
    accountNumber: "**** **** 5842",
    currency: "JOD",
    balance: 4250.0,
    availableBalance: 4250.0,
    status: "ACTIVE"
  },

  // Omar - Youth
  {
    accountId: "ACC10003",
    customerId: "CUST100002",
    accountType: "SAVINGS",
    accountName: "Youth Savings",
    accountNumber: "**** **** 3214",
    currency: "JOD",
    balance: 1850.25,
    availableBalance: 1800.25,
    status: "ACTIVE"
  },

  // Lina - Plus
  {
    accountId: "ACC10004",
    customerId: "CUST100003",
    accountType: "SAVINGS",
    accountName: "Premium Savings",
    accountNumber: "**** **** 7641",
    currency: "JOD",
    balance: 28500.5,
    availableBalance: 28200.5,
    status: "ACTIVE"
  },
  {
    accountId: "ACC10005",
    customerId: "CUST100003",
    accountType: "CURRENT",
    accountName: "Current Account",
    accountNumber: "**** **** 8321",
    currency: "JOD",
    balance: 7400.0,
    availableBalance: 7200.0,
    status: "ACTIVE"
  },

  // Khalid - HNI
  {
    accountId: "ACC10006",
    customerId: "CUST100004",
    accountType: "SAVINGS",
    accountName: "Premium Savings",
    accountNumber: "**** **** 9145",
    currency: "JOD",
    balance: 84500.0,
    availableBalance: 84000.0,
    status: "ACTIVE"
  },
  {
    accountId: "ACC10007",
    customerId: "CUST100004",
    accountType: "CURRENT",
    accountName: "Private Current Account",
    accountNumber: "**** **** 6677",
    currency: "JOD",
    balance: 32500.0,
    availableBalance: 32000.0,
    status: "ACTIVE"
  },

  // Yara - Young
  {
    accountId: "ACC10008",
    customerId: "CUST100005",
    accountType: "SAVINGS",
    accountName: "My Savings",
    accountNumber: "**** **** 7788",
    currency: "JOD",
    balance: 320.75,
    availableBalance: 300.75,
    status: "ACTIVE"
  },

  // Samer - Personal
  {
    accountId: "ACC10009",
    customerId: "CUST100006",
    accountType: "SAVINGS",
    accountName: "Personal Savings",
    accountNumber: "**** **** 4432",
    currency: "JOD",
    balance: 18500.0,
    availableBalance: 18250.0,
    status: "ACTIVE"
  },

  // Samer - Business
  {
    accountId: "BUSACC10001",
    customerId: "CUST100006",
    accountType: "BUSINESS_CURRENT",
    accountName: "Samer Trading Business Account",
    accountNumber: "**** **** 8821",
    currency: "JOD",
    balance: 125750.35,
    availableBalance: 123750.35,
    status: "ACTIVE"
  }
];