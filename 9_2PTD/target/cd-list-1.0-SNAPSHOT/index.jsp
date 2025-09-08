<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8" />
<title>CD list</title>
<style>
  body{background:#ffe6f2;
       font-family:system-ui,
           Segoe UI,Roboto,Arial,
           sans-serif;color:#173f3a;}
  .wrap{max-width:900px;margin:40px auto;padding:0 16px;}
  h1{font-size:46px;
     text-align:center;
     margin:0 0 24px;
     color:#0077cc;font-weight:800;letter-spacing:.5px;}
  table{width:520px;margin:0 auto;border-collapse:collapse;background:#fff;}
  th,td{border:2px solid #333;padding:12px 16px;text-align:center}
  th{text-align:center;background:#eee;color:#000}
  td:first-child{text-align:left}
  .btn{border:1px solid #999;background:#eee;padding:6px 10px;border-radius:4px;cursor:pointer}
  .btn:hover{filter:brightness(.95)}
</style>
</head>
<body>
<div class="wrap">
  <h1>CD list</h1>

  <table>
    <thead>
      <tr>
        <th style="width:360px">Description</th>
        <th style="width:90px">Price</th>
        <th style="width:70px"></th>
      </tr>
    </thead>
    <tbody>
      <!-- Row 1 -->
      <tr>
        <td>86 (the band) - True Life Songs and Pictures</td>
        <td>$14.95</td>
        <td>
          <form method="post" action="cart.jsp" style="margin:0">
            <input type="hidden" name="action" value="add">
            <input type="hidden" name="code" value="cd86">
            <button class="btn" type="submit">Add To Cart</button>
          </form>
        </td>
      </tr>

      <!-- Row 2 -->
      <tr>
        <td>Paddlefoot - The First CD</td>
        <td>$12.95</td>
        <td>
          <form method="post" action="cart.jsp" style="margin:0">
            <input type="hidden" name="action" value="add">
            <input type="hidden" name="code" value="cdfirst">
            <button class="btn" type="submit">Add To Cart</button>
          </form>
        </td>
      </tr>

      <!-- Row 3 -->
      <tr>
        <td>Paddlefoot - The Second CD</td>
        <td>$14.95</td>
        <td>
          <form method="post" action="cart.jsp" style="margin:0">
            <input type="hidden" name="action" value="add">
            <input type="hidden" name="code" value="cdsecond">
            <button class="btn" type="submit">Add To Cart</button>
          </form>
        </td>
      </tr>

      <!-- Row 4 -->
      <tr>
        <td>Joe Rut - Genuine Wood Grained Finish</td>
        <td>$14.95</td>
        <td>
          <form method="post" action="cart.jsp" style="margin:0">
            <input type="hidden" name="action" value="add">
            <input type="hidden" name="code" value="cdrut">
            <button class="btn" type="submit">Add To Cart</button>
          </form>
        </td>
      </tr>
    </tbody>
  </table>
</div>
</body>
</html>
