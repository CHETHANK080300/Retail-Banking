// mock/rewards.ts

export const rewards = [
  {
    customerId: "CUST100001",
    points: 2450,
    tier: "Silver",
    nextTierPoints: 5000,

    rewards: [
      {
        id: "RWD001",
        title: "10% Dining Discount",
        pointsRequired: 500,
        category: "Dining"
      },
      {
        id: "RWD002",
        title: "Movie Voucher",
        pointsRequired: 750,
        category: "Entertainment"
      }
    ]
  },

  {
    customerId: "CUST100002",
    points: 850,
    tier: "Youth",

    rewards: [
      {
        id: "RWD003",
        title: "Coffee Voucher",
        pointsRequired: 250,
        category: "Food"
      },
      {
        id: "RWD004",
        title: "Movie Discount",
        pointsRequired: 400,
        category: "Entertainment"
      }
    ]
  },

  {
    customerId: "CUST100003",
    points: 7850,
    tier: "Plus",

    rewards: [
      {
        id: "RWD005",
        title: "Premium Dining Experience",
        pointsRequired: 2500,
        category: "Lifestyle"
      },
      {
        id: "RWD006",
        title: "Airport Lounge Access",
        pointsRequired: 5000,
        category: "Travel"
      }
    ]
  },

  {
    customerId: "CUST100004",
    points: 18500,
    tier: "Edge",

    rewards: [
      {
        id: "RWD007",
        title: "Premium Travel Experience",
        pointsRequired: 7500,
        category: "Travel"
      },
      {
        id: "RWD008",
        title: "Concierge Service",
        pointsRequired: 10000,
        category: "Lifestyle"
      }
    ]
  },

  {
    customerId: "CUST100005",
    points: 120,

    rewards: [
      {
        id: "RWD009",
        title: "Achievement Badge",
        pointsRequired: 100,
        category: "Achievement"
      }
    ]
  }
];