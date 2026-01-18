<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Order Confirmation</title>
  <!-- Google Material Icons -->
  <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet" />
  <style>
    body {
      margin: 0;
      font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI',
        Roboto, Oxygen, Ubuntu, Cantarell, 'Open Sans', 'Helvetica Neue', sans-serif;
      background-color: #f9fafb;
      color: #374151;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      min-height: 100vh;
      padding: 24px;
      text-align: center;
      user-select: none;
    }

    .icon-circle {
      margin-bottom: 32px;
      width: 140px;
      height: 140px;
      background-color: #22c55e; /* bright green */
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      box-shadow: 0 8px 24px rgba(34, 197, 94, 0.5);
      animation: popIn 0.6s ease forwards;
    }

    .icon-circle .material-icons {
      font-size: 96px;
      color: white;
    }

    h1 {
      font-size: 3.5rem;
      font-weight: 900;
      margin: 0 0 12px 0;
      color: #15803d; /* darker green */
      user-select: text;
    }

    h2 {
      font-size: 1.75rem;
      font-weight: 600;
      margin: 0 0 20px 0;
      color: #4b5563;
      user-select: text;
    }

    p {
      font-size: 0.9rem;
      color: #6b7280; /* grayish */
      margin: 0 0 36px 0;
      user-select: text;
    }

    .button-group {
      display: flex;
      gap: 24px;
      justify-content: center;
      flex-wrap: wrap;
    }

    .btn {
      min-width: 130px;
      padding: 14px 24px;
      border-radius: 12px;
      font-weight: 700;
      font-size: 1.1rem;
      cursor: pointer;
      border: none;
      transition: background-color 0.3s ease;
      user-select: none;
      box-shadow: 0 6px 16px rgba(0,0,0,0.12);
    }

    .btn-home {
      background-color: #e5e7eb; /* light gray */
      color: #374151;
    }

    .btn-home:hover,
    .btn-home:focus {
      background-color: #d1d5db;
      outline: none;
    }

    .btn-view-order {
      background-color: #22c55e;
      color: white;
      box-shadow: 0 8px 24px rgba(34, 197, 94, 0.5);
    }

    .btn-view-order:hover,
    .btn-view-order:focus {
      background-color: #16a34a;
      outline: none;
      box-shadow: 0 10px 30px rgba(22, 163, 74, 0.7);
    }

    @keyframes popIn {
      0% {
        opacity: 0;
        transform: scale(0.5);
      }
      100% {
        opacity: 1;
        transform: scale(1);
      }
    }

    @media (max-width: 400px){
      h1 {
        font-size: 2.8rem;
      }
      h2 {
        font-size: 1.3rem;
      }
      .btn {
        min-width: 100px;
        font-size: 1rem;
        padding: 12px 18px;
      }
    }
  </style>
</head>
<body>
  <div class="icon-circle" aria-hidden="true">
    <span class="material-icons">done</span>
  </div>

  <h1>Thank you</h1>
  <h2>Your order Successfully</h2>
  <p>Within 7 Days Your Product will be Delivered at your Address</p>

  <div class="button-group">
    <button class="btn btn-home" type="button" onclick="location.href='index.jsp'">Home</button>
    <button class="btn btn-view-order" type="button" onclick="location.href='order-details.jsp'">View Order</button>
  </div>
</body>
</html>
