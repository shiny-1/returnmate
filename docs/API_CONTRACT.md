# Backend API contract

Base path: /api/v1. All endpoints except authentication require Authorization: Bearer <token>.

| Method | Path | Response |
|---|---|---|
| POST | /auth/register | {"accessToken":"JWT"} |
| POST | /auth/login | {"accessToken":"JWT"} |
| GET | /orders | Array of orders |
| POST | /orders | Created order, 201 |
| PUT | /orders/{id} | Updated order, 200 |
| DELETE | /orders/{id} | 204 |
| GET | /notifications | Array of {"message":"Reminder"} |

Register accepts name, email, password. Login accepts email and password.

Order example:
```json
{"id":1,"productName":"Shoes","orderNumber":"A123","amount":1499.00,"platform":"Myntra","status":"DELIVERED","orderDate":"2026-12-10","returnDeadline":"2026-12-17"}
```
Omit id on writes. Dates are ISO local dates. Statuses: ORDERED, DELIVERED, RETURN_REQUESTED, RETURNED, REFUNDED, KEPT. Platforms: Amazon, Myntra, Flipkart, Meesho, Other.

Backend must enforce ownership, validate dates and amounts, hash passwords, validate status transitions, and prevent duplicate scheduled reminders. Use BigDecimal for amounts. Dashboard and filters are client-side in this MVP. Notifications are in-app only.
