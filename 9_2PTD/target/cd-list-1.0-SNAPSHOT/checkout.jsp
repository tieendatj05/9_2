<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<title>Checkout</title>
<style>
  body{background:#ffe6f2;font-family:system-ui,Segoe UI,Roboto,Arial,sans-serif;color:#111}
  .wrap{max-width:860px;margin:80px auto;padding:0 16px;text-align:center}
  h1{font-size:40px;margin:0 0 10px;font-weight:800}
  p{font-size:18px}
  a{color:#0077cc;text-decoration:none;font-weight:bold;cursor:pointer}
</style>
<script>
  function goBack(){
    window.history.back();   // quay lại trang trước
  }
</script>
</head>
<body>
  <div class="wrap">
    <h1>Checkout isn't finished yet</h1>
    <p>Click on the browser's <a onclick="goBack()">Back</a> button to continue.</p>
  </div>
</body>
</html>
