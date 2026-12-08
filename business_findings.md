# Assignments 14 and 15: Business Opportunities and Recommendations

**Business questions**
- Based on the previous analysis, what opportunities can the retailer identify to improve its operations?
- What recommendations can be made to the business based on the findings?

**Data note:** Product findings come from `order_products_train` only. Customer ordering findings come from the full `orders` table.

---

## 1. Protect availability of high-demand produce

**Opportunity**
- Produce has the highest total purchases (409,087) and the highest purchases per product (266.9), without having the widest product range.
- Banana leads in total purchases (18,726) and total reorders (16,557). It accounts for 4.6% of all produce purchases.

**Recommendation:** Protect produce availability, starting with products like Banana.

**Caveat:** The dataset has no stock data, so it cannot show whether stockouts actually happen.

## 2. Test niche promotion for high-reorder products

**Opportunity**
- Organic low fat milk has the highest reorder rate (91.3%) but only 368 total purchases, far below the other products in the reorder-rate top 10.
- This suggests a small, loyal customer base. The data cannot explain why its volume is low.
- Six of the top 10 products by reorder rate are labeled "Organic".

**Recommendation:** Test an "Organic" section to promote these products.

**Caveat:** A high reorder rate on a small number of purchases is a weaker signal than a high rate on a large volume.

## 3. Review the snacks assortment

**Opportunity**
- Snacks has the most products sold (5,020) but only 23.7 purchases per product.
- Beverages has fewer products (3,526) and 32.3 purchases per product.

**Recommendation:** Review the snacks assortment, and run it as a test that compares sales before and after narrowing it.

**Caveat:** Removing products may also remove their sales, so a higher purchases-per-product rate is not guaranteed.

## 4. Supporting context: customer ordering pattern

- The most common average gap between orders is 14 days (10,172 customers, averaging 13.9 orders).
- Average total orders fall as the gap grows, from about 59 orders at a 3-day gap to about 7.6 at a 22-day gap.
- Customers who shop more often place the most orders.

---

## Limitations

- Product findings (purchases, reorders, department and aisle totals) come from the training data only, so they may not represent the full purchasing history.
- `days_since_prior_order` is capped at 30, so the 30-day group means "30 days or more".