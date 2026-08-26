// mock/notifications.ts

export const notifications = [
  {
    id: "NOTIF001",
    customerId: "CUST100001",
    type: "TRANSACTION",
    title: "Transfer Successful",
    message: "Your transfer of JOD 150 was completed successfully.",
    date: "2026-08-25",
    read: false
  },

  {
    id: "NOTIF002",
    customerId: "CUST100001",
    type: "BILL",
    title: "Bill Due Soon",
    message: "Your electricity bill of JOD 85.50 is due soon.",
    date: "2026-08-25",
    read: false
  },

  {
    id: "NOTIF003",
    customerId: "CUST100003",
    type: "PROMOTION",
    title: "Exclusive Offer",
    message: "You have a new premium dining offer.",
    date: "2026-08-24",
    read: true
  },

  {
    id: "NOTIF004",
    customerId: "CUST100005",
    type: "REWARD",
    title: "You Earned a Reward!",
    message: "You earned 20 points for completing a chore.",
    date: "2026-08-24",
    read: false
  },

  {
    id: "NOTIF005",
    customerId: "CUST100006",
    type: "SME",
    title: "Business Payment Received",
    message: "JOD 8,500 has been credited to your business account.",
    date: "2026-08-25",
    read: false
  }
];