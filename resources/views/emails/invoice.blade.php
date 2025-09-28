```html
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Invoice - Mahbub Store</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta charset="UTF-8">

    <!-- External CSS libraries -->
    <link type="text/css" rel="stylesheet" href="{{ asset('assets/invoice/css/bootstrap.min.css') }}">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

    <!-- Custom Stylesheet -->
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            color: #333;
            margin: 0;
            padding: 0;
            background-color: #f4f4f9;
        }
        .container {
            max-width: 800px;
            margin: 0 auto;
            padding: 30px;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        }
        .invoice-header {
            text-align: center;
            margin-bottom: 30px;
        }
        .invoice-header h1 {
            color: #2d3e50;
            font-size: 32px;
            font-weight: 700;
        }
        .invoice-header h2 {
            font-size: 24px;
            color: #6c757d;
        }
        .invoice-header .invoice-number {
            font-size: 18px;
            color: #007bff;
            font-weight: 600;
        }
        .invoice-info {
            margin-bottom: 30px;
            font-size: 16px;
        }
        .invoice-info .row {
            margin-bottom: 20px;
        }
        .invoice-info .col-sm-6 {
            padding: 10px;
        }
        .invoice-info h4 {
            font-size: 18px;
            font-weight: 600;
            color: #007bff;
            margin-bottom: 10px;
        }
        .invoice-info p {
            margin: 5px 0;
            color: #555;
        }
        .order-summary {
            margin-top: 30px;
            margin-bottom: 30px;
        }
        .order-summary table {
            width: 100%;
            border-collapse: collapse;
        }
        .order-summary th, .order-summary td {
            padding: 12px;
            text-align: center;
            border: 1px solid #ddd;
        }
        .order-summary th {
            background-color: #f8f9fa;
            color: #333;
        }
        .order-summary td {
            background-color: #f9f9f9;
            color: #666;
        }
        .order-summary .text-end {
            text-align: right;
        }
        .payment-info {
            margin-top: 40px;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 6px;
            border: 1px solid #ddd;
        }
        .payment-info h4 {
            font-size: 18px;
            font-weight: 600;
            color: #2d3e50;
            margin-bottom: 15px;
        }
        .payment-info p {
            margin: 5px 0;
            font-size: 16px;
            color: #444;
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Invoice Header -->
        <div class="invoice-header">
            <h1>Mahbub Store</h1>
            <h2>Invoice Details</h2>
            <div class="invoice-number">Invoice #123456</div>
        </div>

        <!-- Invoice Information -->
        <div class="invoice-info">
            <div class="row">
                <div class="col-sm-6">
                    <h4>Customer Information</h4>
                    <p>{{ $customer->name }}</p>
                    <p>{{ $customer->phone }}</p>
                    <p>{{ $customer->email }}</p>
                    <p>{{ $customer->address }}</p>
                </div>
                <div class="col-sm-6 text-end">
                    <h4>Store Information</h4>
                    <p>Mahbub Store</p>
                    <p>01752548992</p>
                    <p>msufianbd92@gmail.com</p>
                    <p>Jatrabari, Dhaka</p>
                </div>
            </div>
        </div>

        <!-- Order Summary -->
        <div class="order-summary">
            <table>
                <thead>
                    <tr>
                        <th>Item</th>
                        <th>Price</th>
                        <th>Quantity</th>
                        <th>Subtotal</th>
                    </tr>
                </thead>
                <tbody>
                    @foreach ($carts as $item)
                    <tr>
                        <td>{{ $item->name }}</td>
                        <td>{{ $item->price }}</td>
                        <td>{{ $item->qty }}</td>
                        <td>{{ $item->subtotal }}</td>
                    </tr>
                    @endforeach
                    <tr>
                        <td colspan="3" class="text-end"><strong>Subtotal</strong></td>
                        <td>{{ Cart::subtotal() }}</td>
                    </tr>
                    <tr>
                        <td colspan="3" class="text-end"><strong>Tax</strong></td>
                        <td>{{ Cart::tax() }}</td>
                    </tr>
                    <tr>
                        <td colspan="3" class="text-end"><strong>Total</strong></td>
                        <td>{{ Cart::total() }}</td>
                    </tr>
                </tbody>
            </table>
        </div>

        <!-- Payment Information -->
        <div class="payment-info">
            <h4>Send Your Payment To:</h4>
            <p><strong>Bkash:</strong> 01752548992</p>
            <p><strong>Nagad:</strong> 01889387519</p>
            <p><strong>Rocket:</strong> 01959453365</p>
            <p style="margin-top:10px; color:#007bff;">
                Please confirm your payment via email at <strong>{{ $customer->email }}</strong>
            </p>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="{{ asset('assets/invoice/js/bootstrap.bundle.min.js') }}"></script>
</body>
</html>

