<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%
    // --- Catalog (code -> [desc, price]) ---
    class ItemData {
        String desc; double price;
        ItemData(String d, double p){desc=d; price=p;}
    }
    Map<String, ItemData> catalog = new LinkedHashMap<>();
    catalog.put("cd86",    new ItemData("86 (the band) - True Life Songs and Pictures", 14.95));
    catalog.put("cdfirst", new ItemData("Paddlefoot - The First CD", 12.95));
    catalog.put("cdsecond",new ItemData("Paddlefoot - The Second CD", 14.95));
    catalog.put("cdrut",   new ItemData("Joe Rut - Genuine Wood Grained Finish", 14.95));

    // --- Cart in session: code -> quantity ---
    Map<String, Integer> cart = (Map<String, Integer>) session.getAttribute("cart");
    if (cart == null) { cart = new LinkedHashMap<>(); session.setAttribute("cart", cart); }

    // --- Handle actions ---
    String action = request.getParameter("action");
    String code   = request.getParameter("code");
    if ("add".equals(action) && code != null) {
        int q = cart.getOrDefault(code, 0);
        cart.put(code, q + 1);
    } else if ("update".equals(action) && code != null) {
        try {
            int q = Integer.parseInt(request.getParameter("quantity"));
            if (q <= 0) cart.remove(code); else cart.put(code, q);
        } catch (Exception ignored) {}
    } else if ("remove".equals(action) && code != null) {
        cart.remove(code);
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8" />
<title>Your cart</title>
<style>
  body{background:#ffe6f2;
       font-family:system-ui,Segoe UI,Roboto,Arial,sans-serif;color:#173f3a;}
  .wrap{max-width:900px;margin:40px auto;padding:0 16px;text-align:center}
  h1{font-size:46px;margin:0 0 24px;color:#0077cc;font-weight:800}
  table{width:720px;margin:0 auto 24px;border-collapse:collapse;background:#fff}
  th,td{border:2px solid #333;padding:10px 12px;text-align:center}
  td:nth-child(2){text-align:left}
  th{background:#eee;color:#000}
  .btn{background:#e74c3c;color:#fff;border:none;border-radius:6px;padding:10px 18px;font-weight:700;cursor:pointer}
  .btn.secondary{background:#c0392b}
  .btn.small{background:#eee;color:#000;border:1px solid #999;padding:6px 10px;border-radius:4px}
  .qty{width:56px;padding:6px}
  .note{max-width:720px;margin:0 auto 20px;text-align:left}
</style>
</head>
<body>
<div class="wrap">
  <h1>Your cart</h1>

  <%
    if (cart.isEmpty()) {
  %>
      <p>Cart is empty.</p>
      <p><a href="index.jsp" class="btn small">Continue Shopping</a></p>
  <%
    } else {
        double grand = 0.0;
  %>
      <table>
        <thead>
        <tr>
          <th style="width:110px">Quantity</th>
          <th style="width:360px">Description</th>
          <th style="width:100px">Price</th>
          <th style="width:120px">Amount</th>
          <th style="width:120px"></th>
        </tr>
        </thead>
        <tbody>
        <%
          for (Map.Entry<String,Integer> e : cart.entrySet()){
              String c = e.getKey();
              int q = e.getValue();
              ItemData it = catalog.get(c);
              if (it == null) continue;
              double amount = q * it.price;
              grand += amount;
        %>
          <tr>
            <td>
              <form method="post" action="cart.jsp" style="margin:0;display:flex;gap:6px;justify-content:center">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="code" value="<%= c %>">
                <input class="qty" type="number" min="0" name="quantity" value="<%= q %>">
                <button class="btn small" type="submit">Update</button>
              </form>
            </td>
            <td><%= it.desc %></td>
            <td>$<%= String.format(java.util.Locale.US,"%.2f", it.price) %></td>
            <td>$<%= String.format(java.util.Locale.US,"%.2f", amount) %></td>
            <td>
              <form method="post" action="cart.jsp" style="margin:0">
                <input type="hidden" name="action" value="remove">
                <input type="hidden" name="code" value="<%= c %>">
                <button class="btn small" type="submit">Remove Item</button>
              </form>
            </td>
          </tr>
        <%
          } // end for
        %>
        </tbody>
      </table>

      <p style="font-size:20px"><b>Total:</b>
        $<%= String.format(java.util.Locale.US,"%.2f", grand) %></p>

      <div style="display:flex;gap:18px;justify-content:center;margin-top:24px">
        <a class="btn" href="index.jsp">Continue Shopping</a>
        <a class="btn secondary" href="checkout.jsp">Checkout</a>
      </div>
  <%
    } // end else
  %>

</div>
</body>
</html>
