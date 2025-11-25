## 30-Minute Delivery Backend Summary

### Address Flow
- Add `delivery_type` / `is_30_minute_delivery` flags to address add/list APIs.
- New endpoint to validate whether a lat/lng pair is serviceable within 30 minutes; return zone, ETA and availability message.
- When user saves an address for 30-minute flow, store the flag and zone data for later filtering.

### Store & Item Discovery
- Existing store/item/search/home endpoints must accept `delivery_type=30_minute` plus `latitude` & `longitude`.
- Filter results to stores/items whose `supports_30_minute_delivery` is true and within their configured radius.
- Store detail responses should expose `supports_30_minute_delivery`, max radius, and the SLA minutes so the app can show eligibility badges.

### Cart, Buy Now & Order Placement
- Cart items and buy-now requests must carry the chosen `delivery_type`.
- `/order/place` must accept and persist `delivery_type`, validate store/address eligibility, and compute any special 30-minute delivery fees.
- DB: add `delivery_type`, `is_30_minute_delivery`, `estimated_delivery_time` to `orders`; add capability flags and radius/charge columns to `stores`.

### Checkout Editing
- Provide an API to edit the pending order’s address/phone before it is accepted (or block edits after acceptance).

### Status & Tracking
- Ensure status timeline covers: pending → accepted → processing → picked_up → delivered, surfaced via order details.
- Enhance tracking endpoint to include store/delivery/address coordinates, delivery-man last location, ETA and map polyline.
- Delivery-man location update endpoint must publish frequent lat/lng updates (5‑10s) that the tracking screen polls/streams.

### Store Admin / Config
- Backend panel APIs should let merchants toggle 30-minute delivery, set radius, surcharge, and SLA minutes.

### Notifications
- Trigger push events when: seller accepts 30-minute order, rider assigned, rider near destination, order delivered.

### Supporting Services
- Integrate Google Distance Matrix/Maps for validating distances, computing ETAs, and generating polylines.
- Cache eligibility results and add DB indexes on `stores.supports_30_minute_delivery` and `orders.delivery_type` for performance.

Refer to `BACKEND_CHANGES_REQUIRED.md` for detailed payloads, schemas, and endpoint specs.

