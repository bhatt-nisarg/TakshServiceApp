# Backend Changes Required for 30-Minute Delivery Feature

## Overview
This document outlines all backend changes needed to implement the 30-minute delivery feature flow as specified in the requirements.

---

## 1. **30-Minute Delivery Address Management**

### 1.1 Address Selection Endpoint Enhancement
**Current:** Address selection works for regular delivery
**Required Changes:**
- Add a flag `delivery_type` or `is_30_minute_delivery` (boolean) to address selection endpoints
- Endpoint: `POST /api/v1/customer/address/add`
- Endpoint: `GET /api/v1/customer/address/list`
- **New Field in Request/Response:**
  ```json
  {
    "is_30_minute_delivery": true/false,
    "delivery_type": "30_minute" | "standard"
  }
  ```

### 1.2 Address Validation for 30-Minute Delivery
- **New Endpoint:** `POST /api/v1/customer/address/validate-30-minute`
- **Purpose:** Validate if the selected address is within 30-minute delivery coverage
- **Request:**
  ```json
  {
    "latitude": "string",
    "longitude": "string",
    "address": "string"
  }
  ```
- **Response:**
  ```json
  {
    "is_available": true/false,
    "estimated_delivery_time": 30,
    "message": "string",
    "zone_id": "integer"
  }
  ```

---

## 2. **Store and Item Filtering by Address (Local Products)**

### 2.1 Store List Endpoint Enhancement
**Current Endpoint:** `GET /api/v1/stores/list`
**Required Changes:**
- Add query parameter `delivery_type` with values: `"30_minute"` | `"standard"`
- Add query parameter `latitude` and `longitude` for location-based filtering
- Filter stores based on:
  - Distance from user address (within 30-minute delivery radius)
  - Store's 30-minute delivery availability status
  - Store's active status and operating hours

**New Query Parameters:**
```
?delivery_type=30_minute&latitude=XX.XXXX&longitude=YY.YYYY&offset=0&limit=10
```

**Response Enhancement:**
```json
{
  "stores": [...],
  "total_size": 10,
  "delivery_type": "30_minute",
  "filtered_by_location": true
}
```

### 2.2 Item List Endpoint Enhancement
**Current Endpoint:** `GET /api/v1/items/list`
**Required Changes:**
- Add query parameter `delivery_type=30_minute`
- Filter items from stores that support 30-minute delivery
- Add `latitude` and `longitude` parameters to filter by location

**New Query Parameters:**
```
?delivery_type=30_minute&latitude=XX.XXXX&longitude=YY.YYYY&module_id=X
```

### 2.3 Store Details Endpoint Enhancement
**Current Endpoint:** `GET /api/v1/stores/details/{store_id}`
**Required Changes:**
- Add field `supports_30_minute_delivery` (boolean) in response
- Add field `max_30_minute_delivery_distance` (float) in response
- Add field `estimated_delivery_time_30_minute` (integer) in response

**Response Enhancement:**
```json
{
  "id": 1,
  "name": "Store Name",
  "supports_30_minute_delivery": true,
  "max_30_minute_delivery_distance": 5.0,
  "estimated_delivery_time_30_minute": 30,
  ...
}
```

### 2.4 Search Endpoint Enhancement
**Current Endpoint:** `GET /api/v1/search`
**Required Changes:**
- Add `delivery_type=30_minute` query parameter
- Add `latitude` and `longitude` for location-based search
- Filter search results (both stores and items) based on 30-minute delivery availability

**New Query Parameters:**
```
?q=search_term&type=item&delivery_type=30_minute&latitude=XX.XXXX&longitude=YY.YYYY
```

---

## 3. **Order Placement Enhancements**

### 3.1 Place Order Endpoint Enhancement
**Current Endpoint:** `POST /api/v1/customer/order/place`
**Required Changes:**
- Add field `delivery_type` in request body with values: `"30_minute"` | `"standard"`
- Add field `is_30_minute_delivery` (boolean) in request body
- Validate that the selected store supports 30-minute delivery for the given address
- Calculate delivery charge based on 30-minute delivery pricing (if different)

**Request Body Enhancement:**
```json
{
  "cart": [...],
  "delivery_type": "30_minute",
  "is_30_minute_delivery": true,
  "address": "...",
  "latitude": "...",
  "longitude": "...",
  ...
}
```

**Response Enhancement:**
```json
{
  "order_id": 123,
  "message": "Order placed successfully",
  "delivery_type": "30_minute",
  "estimated_delivery_time": 30,
  ...
}
```

### 3.2 Order Model Enhancement
**Database Changes Required:**
- Add column `delivery_type` (enum: '30_minute', 'standard') to `orders` table
- Add column `is_30_minute_delivery` (boolean) to `orders` table
- Add column `estimated_delivery_time` (integer) to `orders` table

---

## 4. **Order Status Management**

### 4.1 Order Status Endpoints
**Current Endpoint:** `GET /api/v1/customer/order/details?order_id={id}`
**Required Changes:**
- Ensure order statuses are properly tracked:
  - `pending` → Order Placed
  - `accepted` → Order Accepted (triggered when seller accepts)
  - `confirmed` → Order Confirmed
  - `processing` → Processing
  - `handover` → Handed Over
  - `picked_up` → Picked Up
  - `delivered` → Delivered

**Response Enhancement:**
```json
{
  "id": 123,
  "order_status": "accepted",
  "order_status_timeline": {
    "pending": "2024-01-01 10:00:00",
    "accepted": "2024-01-01 10:05:00",
    ...
  },
  "delivery_type": "30_minute",
  ...
}
```

### 4.2 Order Acceptance Logic
- When seller accepts order, automatically update status to `accepted`
- Trigger delivery person assignment (if applicable)
- Start real-time location tracking for delivery person

---

## 5. **Real-Time Delivery Tracking**

### 5.1 Delivery Person Location Tracking
**Current Endpoint:** `GET /api/v1/delivery-man/last-location?order_id={id}`
**Required Changes:**
- Ensure this endpoint returns real-time location updates
- Add field `tracking_enabled` (boolean) in response
- Add field `last_updated` (timestamp) in response
- Add field `estimated_time_to_delivery` (integer) in response

**Response Enhancement:**
```json
{
  "order_id": 123,
  "delivery_man": {
    "id": 1,
    "lat": "XX.XXXX",
    "lng": "YY.YYYY",
    "location": "Current Address",
    "last_updated": "2024-01-01 10:30:00"
  },
  "tracking_enabled": true,
  "estimated_time_to_delivery": 15,
  "delivery_address": {
    "latitude": "XX.XXXX",
    "longitude": "YY.YYYY",
    "address": "..."
  }
}
```

### 5.2 Delivery Person Location Update Endpoint
**Current Endpoint:** `POST /api/v1/delivery-man/update-location` (for delivery app)
**Required Changes:**
- Ensure delivery person location is updated frequently (every 5-10 seconds)
- Store location history for tracking visualization
- Calculate ETA based on current location and destination

### 5.3 Order Tracking Endpoint Enhancement
**Current Endpoint:** `GET /api/v1/customer/order/track?order_id={id}`
**Required Changes:**
- Return order status timeline
- Return delivery person location (if assigned)
- Return store location
- Return delivery address location
- Return route information (if available)

**Response Structure:**
```json
{
  "order": {
    "id": 123,
    "order_status": "accepted",
    "order_status_timeline": {...}
  },
  "store": {
    "latitude": "XX.XXXX",
    "longitude": "YY.YYYY",
    "address": "..."
  },
  "delivery_address": {
    "latitude": "XX.XXXX",
    "longitude": "YY.YYYY",
    "address": "..."
  },
  "delivery_man": {
    "id": 1,
    "lat": "XX.XXXX",
    "lng": "YY.YYYY",
    "location": "...",
    "last_updated": "..."
  },
  "route": {
    "polyline": "...",
    "distance": 2.5,
    "duration": 15
  }
}
```

---

## 6. **Store Configuration for 30-Minute Delivery**

### 6.1 Store Model Enhancement
**Database Changes:**
- Add column `supports_30_minute_delivery` (boolean) to `stores` table
- Add column `max_30_minute_delivery_distance` (float, in km) to `stores` table
- Add column `30_minute_delivery_charge` (float, optional) to `stores` table
- Add column `30_minute_delivery_radius` (float, in km) to `stores` table

### 6.2 Store Management Endpoints
**New Endpoint:** `PUT /api/v1/store/update-30-minute-settings`
- Allow store owners to configure 30-minute delivery settings
- Set delivery radius
- Set delivery charges (if different from standard)

---

## 7. **Address and Phone Edit on Checkout**

### 7.1 Update Order Address Endpoint
**New Endpoint:** `PUT /api/v1/customer/order/{order_id}/update-address`
**Purpose:** Allow editing address and phone before order placement (or for pending orders)

**Request:**
```json
{
  "address": "Updated Address",
  "latitude": "XX.XXXX",
  "longitude": "YY.YYYY",
  "contact_person_number": "+1234567890",
  "contact_person_name": "Name"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Address updated successfully",
  "order": {...}
}
```

**Note:** This should only work for orders in `pending` status (before seller accepts).

---

## 8. **Product Search and Browsing**

### 8.1 Module-Based Product Filtering
**Current Endpoint:** `GET /api/v1/items/list`
**Required Changes:**
- Ensure module filtering works with 30-minute delivery
- Filter by module (Food, Groceries, Clothing, etc.) AND delivery type
- Support browsing by Items and by Stores

**Query Parameters:**
```
?module_id=1&delivery_type=30_minute&type=item&latitude=XX.XXXX&longitude=YY.YYYY
?module_id=1&delivery_type=30_minute&type=store&latitude=XX.XXXX&longitude=YY.YYYY
```

### 8.2 Home Screen Data Endpoint
**Current Endpoint:** `GET /api/v1/home` (or similar)
**Required Changes:**
- Add `delivery_type=30_minute` query parameter
- Filter featured stores, popular stores, latest stores based on 30-minute delivery availability
- Filter items based on 30-minute delivery availability

---

## 9. **Cart and Buy Now Functionality**

### 9.1 Cart Endpoint Enhancement
**Current Endpoint:** `GET /api/v1/customer/cart/list`
**Required Changes:**
- Add `delivery_type` field to cart items
- Validate cart items are available for 30-minute delivery when `delivery_type=30_minute`

### 9.2 Buy Now Endpoint
**Current:** Buy Now might use same place order endpoint
**Required Changes:**
- Ensure `is_buy_now` flag is properly handled
- Add `delivery_type` to buy now requests
- Validate product availability for 30-minute delivery

---

## 10. **Google Maps Integration**

### 10.1 Route Calculation
**New Endpoint:** `POST /api/v1/orders/{order_id}/calculate-route`
**Purpose:** Calculate route from store to delivery address using Google Maps API

**Request:**
```json
{
  "store_latitude": "XX.XXXX",
  "store_longitude": "YY.YYYY",
  "delivery_latitude": "XX.XXXX",
  "delivery_longitude": "YY.YYYY"
}
```

**Response:**
```json
{
  "route": {
    "polyline": "...",
    "distance": 2.5,
    "duration": 15,
    "steps": [...]
  }
}
```

### 10.2 Distance Calculation
- Use Google Maps Distance Matrix API to calculate:
  - Distance from store to delivery address
  - Estimated delivery time
  - Route optimization

---

## 11. **Notification System**

### 11.1 Order Status Notifications
**Required Changes:**
- Send push notification when order status changes to `accepted`
- Send notification when delivery person is assigned
- Send notification when delivery person location updates significantly
- Send notification when order is out for delivery

### 11.2 Notification Endpoints
**Current Endpoint:** `GET /api/v1/customer/notifications`
**Required Changes:**
- Include order status change notifications
- Include delivery tracking notifications

---

## 12. **Database Schema Changes Summary**

### 12.1 Orders Table
```sql
ALTER TABLE orders ADD COLUMN delivery_type ENUM('30_minute', 'standard') DEFAULT 'standard';
ALTER TABLE orders ADD COLUMN is_30_minute_delivery BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN estimated_delivery_time INTEGER;
```

### 12.2 Stores Table
```sql
ALTER TABLE stores ADD COLUMN supports_30_minute_delivery BOOLEAN DEFAULT FALSE;
ALTER TABLE stores ADD COLUMN max_30_minute_delivery_distance FLOAT DEFAULT 0;
ALTER TABLE stores ADD COLUMN thirty_minute_delivery_charge FLOAT;
ALTER TABLE stores ADD COLUMN thirty_minute_delivery_radius FLOAT DEFAULT 5.0;
```

### 12.3 Addresses Table (if separate)
```sql
ALTER TABLE addresses ADD COLUMN is_30_minute_delivery BOOLEAN DEFAULT FALSE;
ALTER TABLE addresses ADD COLUMN delivery_type VARCHAR(20) DEFAULT 'standard';
```

### 12.4 Order Status Timeline Table (if tracking is needed)
```sql
CREATE TABLE order_status_timeline (
  id INT PRIMARY KEY AUTO_INCREMENT,
  order_id INT,
  status VARCHAR(50),
  timestamp DATETIME,
  FOREIGN KEY (order_id) REFERENCES orders(id)
);
```

---

## 13. **API Endpoints Summary**

### New Endpoints Required:
1. `POST /api/v1/customer/address/validate-30-minute` - Validate 30-minute delivery availability
2. `PUT /api/v1/customer/order/{order_id}/update-address` - Update order address/phone
3. `POST /api/v1/orders/{order_id}/calculate-route` - Calculate delivery route
4. `PUT /api/v1/store/update-30-minute-settings` - Update store 30-minute settings

### Enhanced Endpoints:
1. `GET /api/v1/stores/list` - Add delivery_type, latitude, longitude filters
2. `GET /api/v1/items/list` - Add delivery_type, location filters
3. `GET /api/v1/stores/details/{id}` - Add 30-minute delivery fields
4. `GET /api/v1/search` - Add delivery_type, location filters
5. `POST /api/v1/customer/order/place` - Add delivery_type field
6. `GET /api/v1/customer/order/details` - Add status timeline, delivery_type
7. `GET /api/v1/customer/order/track` - Enhanced tracking response
8. `GET /api/v1/delivery-man/last-location` - Enhanced location tracking
9. `GET /api/v1/home` - Add delivery_type filter

---

## 14. **Business Logic Requirements**

### 14.1 30-Minute Delivery Validation
- Check if store supports 30-minute delivery
- Check if address is within store's 30-minute delivery radius
- Calculate distance using Google Maps API
- Validate store operating hours for immediate delivery

### 14.2 Delivery Charge Calculation
- If `delivery_type=30_minute`, use 30-minute delivery charge (if different)
- Otherwise, use standard delivery charge calculation
- Consider distance, store settings, zone settings

### 14.3 Order Acceptance Flow
- When order is placed with `delivery_type=30_minute`:
  - Immediately notify store
  - Store can accept/reject based on availability
  - If accepted, assign delivery person (if needed)
  - Start location tracking

### 14.4 Real-Time Tracking
- Update delivery person location every 5-10 seconds
- Calculate ETA based on current location
- Show route on map (using Google Maps)
- Update order status based on location proximity

---

## 15. **Testing Requirements**

### 15.1 Test Cases Needed:
1. Address validation for 30-minute delivery
2. Store filtering by 30-minute delivery availability
3. Item filtering by 30-minute delivery
4. Order placement with 30-minute delivery
5. Order status updates
6. Real-time location tracking
7. Address/phone edit on checkout
8. Route calculation
9. Delivery charge calculation for 30-minute orders

---

## 16. **Performance Considerations**

1. **Caching:** Cache store 30-minute delivery availability
2. **Indexing:** Add database indexes on:
   - `stores.supports_30_minute_delivery`
   - `orders.delivery_type`
   - `orders.order_status`
3. **Location Queries:** Optimize location-based queries using spatial indexes
4. **Real-Time Updates:** Use WebSockets or Server-Sent Events for location updates

---

## 17. **Security Considerations**

1. Validate that users can only edit their own orders
2. Validate address belongs to user's zone
3. Rate limiting on location update endpoints
4. Validate delivery person can only update location for assigned orders

---

## Notes:
- All timestamps should be in UTC
- All coordinates should use standard latitude/longitude format
- Distance should be in kilometers
- Time should be in minutes
- Ensure backward compatibility with existing standard delivery flow

