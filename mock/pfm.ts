// mock/pfm.ts

export const pfmData = {
  CUST100001: {
    monthlyIncome: 4250,
    monthlyExpenses: 2870,

    categories: [
      { name: "Food", amount: 520 },
      { name: "Transport", amount: 320 },
      { name: "Bills", amount: 450 },
      { name: "Shopping", amount: 680 },
      { name: "Entertainment", amount: 280 },
      { name: "Travel", amount: 320 },
      { name: "Other", amount: 300 }
    ]
  },

  CUST100002: {
    monthlyIncome: 250,
    monthlyExpenses: 135,

    categories: [
      { name: "Food", amount: 45 },
      { name: "Transport", amount: 25 },
      { name: "Entertainment", amount: 40 },
      { name: "Shopping", amount: 25 }
    ]
  },

  CUST100003: {
    monthlyIncome: 2800,
    monthlyExpenses: 1750,

    categories: [
      { name: "Food", amount: 300 },
      { name: "Travel", amount: 450 },
      { name: "Shopping", amount: 350 },
      { name: "Bills", amount: 300 },
      { name: "Entertainment", amount: 150 },
      { name: "Other", amount: 200 }
    ]
  },

  CUST100004: {
    monthlyIncome: 8500,
    monthlyExpenses: 4300,

    categories: [
      { name: "Travel", amount: 1200 },
      { name: "Dining", amount: 650 },
      { name: "Shopping", amount: 800 },
      { name: "Bills", amount: 550 },
      { name: "Lifestyle", amount: 700 },
      { name: "Other", amount: 400 }
    ]
  }
};