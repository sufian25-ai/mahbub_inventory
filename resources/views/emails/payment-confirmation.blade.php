```html
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Payment Confirmation</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
            line-height: 1.6;
        }
        h1, h2, h3 {
            margin: 5px 0;
        }
        .header, .footer {
            text-align: center;
            margin-bottom: 20px;
        }
        .customer-info {
            margin-bottom: 20px;
        }
        .customer-info p {
            margin: 2px 0;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }
        table, th, td {
            border: 1px solid #444;
        }
        th, td {
            padding: 8px 12px;
            text-align: left;
        }
        thead {
            background-color: #f4f4f4;
        }
        tfoot td {
            font-weight: bold;
            background-color: #fafafa;
        }
        .text-right {
            text-align: right;
        }
    </style>
</head>
<body>

    <!-- Header / Company Info -->
    <div class="header">
         <h1>Mahbub Store</h1>
            <h2>Invoice Details</h2>
             <div class="invoice-number">Invoice #123456</div>
        <p>Phone: +880 1234 567890 | Email: msufianbd92@gmail.com.com</p>
    </div>

    <!-- Customer Info -->
    <div class="customer-info">
        <h3>Payment Confirmation</h3>
        <p><strong>Customer Name:</strong> {{ $customer->name }}</p>
        <p><strong>Email:</strong> {{ $customer->email }}</p>
        <p><strong>Phone:</strong> {{ $customer->phone }}</p>
        <p><strong>Address:</strong> {{ $customer->address }}</p>
    </div>

    <!-- Order Info -->
    <h3>Order #{{ $order->id }}</h3>
    <p>Your payment has been successfully confirmed. Below are your order details:</p>

    <!-- Order Details Table -->
    <table>
        <thead>
            <tr>
                <th>Product</th>
                <th>Quantity</th>
                <th>Unit Cost</th>
                <th>Total</th>
            </tr>
        </thead>
        <tbody>
            @php $subtotal = 0; @endphp
            @foreach($order->details as $detail)
            @php $subtotal += $detail->total; @endphp
            <tr>
                <td>{{ $detail->product->name }}</td>
                <td>{{ $detail->quantity }}</td>
                <td>{{ number_format($detail->unitcost, 2) }}</td>
                <td>{{ number_format($detail->total, 2) }}</td>
            </tr>
            @endforeach
        </tbody>
        <tfoot>
            <tr>
                <td colspan="3" class="text-right">Subtotal</td>
                <td>{{ number_format($subtotal, 2) }}</td>
            </tr>
            <tr>
                <td colspan="3" class="text-right">Tax (10%)</td>
                <td>
                    @php $tax = $subtotal * 0.10; @endphp
                    {{ number_format($tax, 2) }}
                </td>
            </tr>
            <tr>
                <td colspan="3" class="text-right">Grand Total</td>
                <td>
                    {{ number_format($subtotal + $tax, 2) }}
                </td>
            </tr>
        </tfoot>
    </table>

    <!-- Footer -->
    <div class="footer">
        <p>Thank you for your Orders!</p>
        <p>Best regards, <br> <strong>{{ config('app.name') }}</strong></p>
    </div>

</body>
</html>

