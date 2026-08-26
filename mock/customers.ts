// mock/customers.ts

export type Persona =
  | "RETAIL_MASS"
  | "YOUTH_18_24"
  | "PLUS_ELITE"
  | "EDGE_HNI"
  | "ISKAN_YOUNG"
  | "SME_SINGLE_OWNERSHIP";

export interface Customer {
  customerId: string;
  username: string;
  password: string;
  mpin: string;

  name: string;
  firstName: string;
  lastName: string;
  age: number;

  persona: Persona;
  segment: string;

  email: string;
  mobile: string;

  profileImage?: string;

  personalBanking: boolean;
  businessBanking: boolean;

  businessProfile?: {
    businessId: string;
    businessName: string;
    registrationNumber: string;
    businessType: string;
    relationshipRole: string;
  };

  entitlements: string[];
}

export const customers: Customer[] = [
  {
    customerId: "CUST100001",
    username: "ahmad.k",
    password: "Demo@123",
    mpin: "1234",

    name: "Ahmad Khalil",
    firstName: "Ahmad",
    lastName: "Khalil",
    age: 35,

    persona: "RETAIL_MASS",
    segment: "Retail Mass",

    email: "ahmad.khalil@example.com",
    mobile: "+962790000001",

    personalBanking: true,
    businessBanking: false,

    entitlements: [
      "ACCOUNTS",
      "SAVINGS",
      "DEPOSITS",
      "LOANS",
      "TRANSFERS",
      "BILL_PAYMENTS",
      "DEBIT_CARDS",
      "CREDIT_CARDS",
      "FAMILY_BANKING",
      "REWARDS",
      "PFM",
      "MARKETPLACE",
      "SERVICE_REQUESTS"
    ]
  },

  {
    customerId: "CUST100002",
    username: "omar.h",
    password: "Demo@123",
    mpin: "2345",

    name: "Omar Haddad",
    firstName: "Omar",
    lastName: "Haddad",
    age: 21,

    persona: "YOUTH_18_24",
    segment: "Youth",

    email: "omar.haddad@example.com",
    mobile: "+962790000002",

    personalBanking: true,
    businessBanking: false,

    entitlements: [
      "ACCOUNTS",
      "SAVINGS",
      "TRANSFERS",
      "BILL_PAYMENTS",
      "DEBIT_CARDS",
      "REWARDS",
      "PFM",
      "MARKETPLACE",
      "SERVICE_REQUESTS"
    ]
  },

  {
    customerId: "CUST100003",
    username: "lina.s",
    password: "Demo@123",
    mpin: "3456",

    name: "Lina Saleh",
    firstName: "Lina",
    lastName: "Saleh",
    age: 39,

    persona: "PLUS_ELITE",
    segment: "Plus Elite",

    email: "lina.saleh@example.com",
    mobile: "+962790000003",

    personalBanking: true,
    businessBanking: false,

    entitlements: [
      "ACCOUNTS",
      "SAVINGS",
      "DEPOSITS",
      "LOANS",
      "TRANSFERS",
      "BILL_PAYMENTS",
      "DEBIT_CARDS",
      "CREDIT_CARDS",
      "FAMILY_BANKING",
      "REWARDS",
      "PFM",
      "MARKETPLACE",
      "SERVICE_REQUESTS",
      "PRIORITY_SERVICE",
      "RM_CONTACT"
    ]
  },

  {
    customerId: "CUST100004",
    username: "khalid.m",
    password: "Demo@123",
    mpin: "4567",

    name: "Khalid Mansour",
    firstName: "Khalid",
    lastName: "Mansour",
    age: 48,

    persona: "EDGE_HNI",
    segment: "Affluent / HNI",

    email: "khalid.mansour@example.com",
    mobile: "+962790000004",

    personalBanking: true,
    businessBanking: false,

    entitlements: [
      "ACCOUNTS",
      "SAVINGS",
      "DEPOSITS",
      "LOANS",
      "TRANSFERS",
      "BILL_PAYMENTS",
      "DEBIT_CARDS",
      "CREDIT_CARDS",
      "FAMILY_BANKING",
      "REWARDS",
      "PFM",
      "MARKETPLACE",
      "SERVICE_REQUESTS",
      "PRIORITY_SERVICE",
      "RM_CONTACT",
      "PREMIUM_OFFERS"
    ]
  },

  {
    customerId: "CUST100005",
    username: "yara.a",
    password: "Demo@123",
    mpin: "5678",

    name: "Yara Ahmad",
    firstName: "Yara",
    lastName: "Ahmad",
    age: 13,

    persona: "ISKAN_YOUNG",
    segment: "Young",

    email: "yara.parent@example.com",
    mobile: "+962790000005",

    personalBanking: true,
    businessBanking: false,

    entitlements: [
      "SAVINGS",
      "FAMILY_BANKING",
      "REWARDS",
      "PFM",
      "MONEY_REQUEST",
      "SAVINGS_GOALS",
      "CHORES",
      "FINANCIAL_LEARNING"
    ]
  },

  {
    customerId: "CUST100006",
    username: "samer.n",
    password: "Demo@123",
    mpin: "6789",

    name: "Samer Nasser",
    firstName: "Samer",
    lastName: "Nasser",
    age: 42,

    persona: "SME_SINGLE_OWNERSHIP",
    segment: "SME Single Ownership",

    email: "samer.nasser@example.com",
    mobile: "+962790000006",

    personalBanking: true,
    businessBanking: true,

    businessProfile: {
      businessId: "BUS100001",
      businessName: "Samer Trading LLC",
      registrationNumber: "REG-2026-45821",
      businessType: "Trading & Distribution",
      relationshipRole: "Owner / Obligor"
    },

    entitlements: [
      "ACCOUNTS",
      "SAVINGS",
      "DEPOSITS",
      "LOANS",
      "TRANSFERS",
      "BILL_PAYMENTS",
      "DEBIT_CARDS",
      "CREDIT_CARDS",
      "FAMILY_BANKING",
      "REWARDS",
      "PFM",
      "MARKETPLACE",
      "SERVICE_REQUESTS",

      "BUSINESS_ACCOUNTS",
      "BUSINESS_TRANSFERS",
      "BULK_PAYMENTS",
      "BUSINESS_CARDS",
      "CHEQUE_SERVICES",
      "BUSINESS_SERVICE_REQUESTS",
      "BUSINESS_RM"
    ]
  }
];