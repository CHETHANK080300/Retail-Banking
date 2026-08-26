// mock/business.ts

export const businessProfiles = [
  {
    businessId: "BUS100001",
    customerId: "CUST100006",

    businessName: "Samer Trading LLC",

    registrationNumber: "REG-2026-45821",

    businessType: "Trading & Distribution",

    ownerName: "Samer Nasser",

    relationshipRole: "Owner / Obligor",

    relationshipManager: {
      name: "Daniel Morgan",
      phone: "+962790001111",
      email: "daniel.morgan@example.com"
    },

    accounts: [
      {
        accountId: "BUSACC10001",
        accountName: "Business Current Account",
        accountNumber: "**** **** 8821",
        balance: 125750.35,
        currency: "JOD"
      }
    ],

    receivables: 38500,

    payables: 12750,

    pendingApprovals: 3
  }
];