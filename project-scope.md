# Personal Grocery Shopper Platform — Project Scope

## Core Concept

A platform that connects:

- **Customers** (mostly mothers/families) who need someone to buy their groceries
- **Personal Shoppers** (trusted individuals) who shop using their own float/budget

**How money works:**
Customers prepay into their app wallet. The platform holds the payment securely and only releases to the shopper after order completion. Shoppers use their own money to buy first, then get reimbursed.

This model avoids:

- Customer ghosting / unpaid orders
- Platform cashflow burden
- Shopper financial risk (groceries already covered by locked customer payment)

**Positioning — Market as:**
- Personal Grocery Shopper
- Grocery Assistant Service
- Trusted Personal Shopper for Families

**NOT** a delivery app. The value is **human assistance, trust, and personalized shopping.**

---

# User Roles

## 👩 Customer

Customers are everyday people (primarily mothers/families) who want groceries bought and delivered without leaving home.

### What Customers Can Do

- Create a grocery request with item list and optional photos
- Set delivery address
- Top up app wallet via payment gateway (DuitNow QR, FPX, ToyyibPay, Billplz, SenangPay)
- Communicate with assigned shopper via internal chat
- Track order status and receive notifications
- Confirm order received upon delivery
- View order history and receipts
- Request cancellation (subject to penalty rules)

### Customer Rules

- Must prepay into app wallet before order goes live — **no COD**
- Wallet must hold enough to cover estimated grocery total + shopper fee + delivery fee
- **Cannot cancel after shopper has accepted and purchased items.** If forced cancellation, customer pays a small compensation fee to the shopper (amount TBC)
- No IC / identity verification required — wallet-based trust is sufficient

### Customer Wallet & Payment Logic

- Wallet is topped up using supported payment gateways
- On order creation, estimated total is deducted from wallet and held by platform
- If actual total < estimate → difference returned as wallet credit
- If actual total > estimate → customer is notified and must top up before order completes
- Platform should consider enforcing a minimum wallet credit reserve (optional, TBC)

### Customer MVP Features

- Create grocery request (item list + photos)
- Wallet top-up and balance view
- Prepayment deduction on order creation
- Order status tracking (with push notifications for updates)
- Internal chat with shopper
- Order history and receipt view
- Confirm delivery received

---

## 🛒 Shopper

Shoppers are trusted individuals who earn flexible income by fulfilling grocery orders using their own daily float/budget.

### What Shoppers Can Do

- View available orders (filtered by their float capacity and preferred radius)
- Accept orders within their set daily float
- Communicate with customer via internal chat if items are unavailable or need substitution
- Purchase groceries using own money
- Upload receipt (photo + auto-extracted item list, editable)
- Upload item photos (optional, builds trust)
- Mark delivery as complete
- Track earnings and float usage
- Withdraw earnings to registered bank account

### Shopper Rules

- Must complete identity verification before going live:
  - IC (MyKad) verification
  - Selfie verification
  - Bank account verification (for withdrawals)
- Sets a personal daily float limit (e.g., RM200) — system only shows orders within this limit
- Sets preferred service radius (km)
- After accepting an order, has a **3-minute grace window** to cancel freely — after that, order is locked in
- Must upload receipt after purchase — this is mandatory, not optional
- Cannot accept orders that exceed remaining daily float

### Shopper Float & Earnings Logic

- Float is a self-declared daily budget shoppers are willing to spend upfront
- System filters available orders by shopper's remaining float capacity
- After delivery and customer confirmation, platform releases:
  - Full grocery reimbursement (based on actual receipt total)
  - Shopper service fee/earnings
- Platform retains service commission

### Shopper MVP Features

- Registration + verification (IC, selfie, bank)
- Float setting and radius setting
- Browse and accept available orders
- 3-minute free cancellation window after accepting
- Internal chat with customer
- Receipt upload (photo + auto-extracted items, editable)
- Item photos upload (optional)
- Delivery confirmation
- Earnings dashboard and withdrawal

---

## 🔧 Admin

Admins manage platform operations, ensure trust and safety, handle disputes, and oversee financial flows.

### What Admins Can Do

- Review and approve/reject shopper registrations (IC, selfie, bank)
- Manage ongoing orders and step in for disputes
- View all transaction history and audit trails
- Manage platform commission rates
- Verify payment integrity
- Process or approve withdrawal requests
- Suspend or ban users (shoppers or customers) if needed
- Monitor platform health (active orders, float usage, etc.)

### Admin MVP Features

- Shopper approval dashboard (review IC, selfie, bank docs)
- Order management and dispute resolution panel
- Commission configuration
- Payment verification and reconciliation
- Shopper/customer withdrawal management
- User management (suspend, ban, reset)
- Basic platform analytics (orders, revenue, active shoppers)

---

# Happy Flow (Everything Goes Right)

This is the ideal end-to-end journey when all parties act correctly.

```
Customer                      Platform                      Shopper
   |                              |                              |
   |-- Create grocery request --> |                              |
   |   (item list, photos,        |                              |
   |    delivery address)         |                              |
   |                              |                              |
   |<-- Estimated total shown --- |                              |
   |    (groceries + fee +        |                              |
   |     delivery fee)            |                              |
   |                              |                              |
   |-- Confirm & Prepay --------> |                              |
   |   (wallet deducted,          |                              |
   |    amount held by platform)  |                              |
   |                              |                              |
   |<-- Order status: "Waiting    |                              |
   |    for Shopper" ------------ |                              |
   |                              |                              |
   |                              |-- Order listed to Shoppers ->|
   |                              |   (within float range)       |
   |                              |                              |
   |                              |<-- Shopper accepts order --- |
   |                              |                              |
   |<-- Notification: Shopper     |                              |
   |    assigned --------------- |                              |
   |                              |                              |
   |<===== Internal Chat ========================>|             |
   |   (if needed — item subs,                   |             |
   |    clarifications)                           |             |
   |                                              |             |
   |                              |               |-- Shops,   |
   |                              |               |   buys     |
   |                              |               |   groceries|
   |                              |               |            |
   |                              |<-- Uploads receipt + photos |
   |                              |    (actual total confirmed) |
   |                              |                             |
   |<-- Notification: Shopper     |                             |
   |    on the way ------------> |                             |
   |                              |                             |
   |                              |               |-- Delivers |
   |                              |               |   to       |
   |                              |               |   customer |
   |                              |                             |
   |-- Confirms order received -> |                             |
   |                              |                             |
   |                              |-- Releases payment -------> |
   |                              |   (reimbursement +          |
   |                              |    shopper earnings)        |
   |                              |                             |
   |<-- Wallet credit (if         |                             |
   |    actual < estimate) ------ |                             |
   |                              |                             |
   |                              |-- Platform keeps commission |
```

### Happy Flow Summary (Step by Step)

| Step | Actor | Action | Outcome |
|------|-------|--------|---------|
| 1 | Customer | Creates grocery request with item list, photos, address | Request submitted |
| 2 | Platform | Calculates estimated total (groceries + shopper fee + delivery) | Estimate shown to customer |
| 3 | Customer | Reviews estimate and confirms payment from wallet | Wallet deducted, funds held by platform. Status: *Waiting for Shopper* |
| 4 | Shopper | Sees order within float limit, accepts it | Order locked to shopper. Customer notified |
| 5 | Shopper | Buys all items using own money | Items purchased |
| 6 | Shopper | Uploads receipt photo (system auto-extracts items + total, shopper edits if needed) | Actual total recorded |
| 7 | Shopper | Delivers groceries to customer's address | Delivery completed |
| 8 | Customer | Confirms receipt of order | Order marked complete |
| 9 | Platform | Releases grocery reimbursement + shopper fee to shopper | Shopper paid |
| 10 | Platform | Refunds difference (if actual < estimate) to customer wallet | Customer credited |
| 11 | Platform | Retains service commission | Revenue recorded |

---

# Possible Issues & Edge Cases

## 💰 Payment & Wallet Issues

| Issue | Who's Affected | Handling |
|-------|----------------|----------|
| Customer wallet has insufficient funds | Customer | Block order creation; prompt top-up |
| Actual grocery total exceeds estimate | Customer, Shopper | Platform notifies customer to top up before releasing payment; shopper cannot withdraw until resolved |
| Actual total is lower than estimate | Customer | Difference automatically credited back to customer wallet |
| Payment gateway failure during top-up | Customer | Show error, allow retry; no deduction if gateway fails |
| Customer disputes the actual total on receipt | Customer, Shopper, Admin | Admin reviews receipt photo and order history; may adjust or refund |

---

## 🚫 Cancellation Issues

| Issue | Who's Affected | Handling |
|-------|----------------|----------|
| Shopper cancels within 3-minute grace window | Customer | Order goes back to available pool; customer notified |
| Shopper cancels after grace window (before purchase) | Customer, Admin | Admin reviews; customer's hold remains; order re-listed or refunded |
| Shopper cancels after purchasing groceries | Customer, Shopper, Admin | Compensation logic kicks in; admin mediates; customer may receive partial refund |
| Customer wants to cancel after shopper accepted | Customer | Not allowed freely; cancellation penalty applies (amount TBC); Admin can override in genuine cases |
| Customer wants to cancel before shopper accepts | Customer | Allowed freely; full wallet credit restored |

---

## 🛍️ Shopping Issues

| Issue | Who's Affected | Handling |
|-------|----------------|----------|
| Item is out of stock / unavailable | Customer, Shopper | Shopper notifies customer via internal chat; customer approves substitute or removal |
| Item price is significantly higher than estimated | Customer, Shopper | Shopper alerts customer; customer decides to proceed or remove item |
| Shopper buys wrong item | Customer, Shopper | Customer raises dispute on delivery; admin reviews photo evidence |
| Shopper's float is used up mid-shop | Shopper | System should warn shopper before accepting; if mid-shop, shopper must communicate with admin |
| Shopper accepts order then float is insufficient (race condition) | Shopper | System re-checks float on acceptance; reject if float no longer sufficient |

---

## 📦 Delivery Issues

| Issue | Who's Affected | Handling |
|-------|----------------|----------|
| Shopper doesn't deliver (goes silent) | Customer, Admin | Customer reports; admin contacts shopper; escalation: hold payment, possible ban |
| Customer not home on delivery | Customer, Shopper | Shopper contacts customer via chat; if unresolved, raise to admin |
| Customer refuses to confirm receipt without reason | Customer, Shopper | Auto-confirm after X hours (e.g., 24h) if no dispute raised (TBC) |
| Items damaged during delivery | Customer, Shopper | Customer raises dispute; photo evidence required |
| Wrong delivery address | Customer | Customer is responsible for correct address input; can chat shopper to correct before delivery starts |

---

## 🔐 Verification & Trust Issues

| Issue | Who's Affected | Handling |
|-------|----------------|----------|
| Shopper submits fake or invalid IC/selfie | Shopper, Admin | Admin rejects application; shopper must resubmit |
| Shopper's bank account verification fails | Shopper | Cannot withdraw until verified; admin can manually review |
| Shopper account compromised or misused | Admin, Customers | Admin can suspend account immediately; ongoing orders paused |
| Customer creates fraudulent dispute | Customer, Shopper | Admin reviews photo/chat evidence; penalties for fraudulent claims (TBC) |

---

## ⚙️ System/Platform Issues

| Issue | Who's Affected | Handling |
|-------|----------------|----------|
| Receipt OCR fails to extract items correctly | Shopper | Shopper manually edits extracted data before submission |
| Notification not delivered (push/SMS) | Customer, Shopper | In-app notification fallback; user can check status manually |
| Platform downtime during active order | All | Orders remain in last known state; resume on restore; no auto-cancellation |
| Commission configuration error | Admin | Admin corrects and reprocesses affected transactions manually |

---

# Tech Stack (Reference)

| Layer | Technology |
|-------|-----------|
| Backend | Laravel API (security-hardened) |
| Frontend | Flutter (Android-first; iOS and web later) |
| Payments | DuitNow QR, FPX, ToyyibPay, Billplz, SenangPay |
| Chat | Internal messaging (replacing WhatsApp) |
| Storage | Receipt photos, item photos, shopper verification docs, order history |
| OCR | Auto-extract items + total from receipt photos (editable by shopper) |

---

# Key Advantages by Role

| Role | Advantages |
|------|-----------|
| **Customer** | Convenient, trusted shopper, no need to leave home, personalized grocery help |
| **Shopper** | Flexible side income, choose own jobs, control own float/spending limit |
| **Platform/Admin** | Low cashflow risk, commission-based revenue, scalable, safer operations |
