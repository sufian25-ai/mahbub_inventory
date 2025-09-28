```html
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Payment Confirmation</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            line-height: 1.6;
            margin: 20px;
        }
        h1 {
            color: #333;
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
        tfoot {
            background-color: #fafafa;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <h1>Payment Confirmation from {{ config('app.name') }}</h1>
    <p>Dear <strong>{{ $customer->name }}</strong>,</p>
    <p>Your payment for <strong>Order #{{ $order->id }}</strong> has been confirmed. Here are the details:</p>

    <table>
        <thead>
            <tr>
                <th>Product</th>
                <th>Quantity</th>
                <th>Unit Price</th>
                <th>Total</th>
            </tr>
        </thead>
        <tbody>
            @foreach($order->details as $detail)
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
                <td colspan="3">Grand Total</td>
                <td>{{ number_format($total, 2) }}</td>
            </tr>
        </tfoot>
    </table>

    <p>Thank you for your business!</p>
    <p>Best regards,<br><strong>{{ config('app.name') }}</strong></p>
</body>
</html>
```
