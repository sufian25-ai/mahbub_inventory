<?php

namespace App\Http\Controllers;

use App\Models\OrderDetails;
use Illuminate\Http\Request;

class ReportController extends Controller
{
    public function productRevenue()
    {
        $revenues = OrderDetails::selectRaw('product_id, SUM(total) as total_revenue, SUM(quantity) as total_quantity')
            ->groupBy('product_id')
            ->with('product')
            ->get()
            ->map(function ($item) {
                return [
                    'product' => $item->product->name,
                    'revenue' => $item->total_revenue / 100,
                    'quantity' => $item->total_quantity,
                ];
            })
            ->sortByDesc('revenue');

        return view('reports.product-revenue', compact('revenues'));
    }

    public function customerRevenue()
    {
        $revenues = OrderDetails::selectRaw('customers.name as customer_name, products.name as product_name, orders.order_status, SUM(order_details.total) as total_revenue')
            ->join('orders', 'order_details.order_id', '=', 'orders.id')
            ->join('customers', 'orders.customer_id', '=', 'customers.id')
            ->join('products', 'order_details.product_id', '=', 'products.id')
            ->groupBy('customers.id', 'customers.name', 'products.id', 'products.name', 'orders.order_status')
            ->get()
            ->map(function ($item) {
                return [
                    'customer' => $item->customer_name,
                    'product' => $item->product_name,
                    'status' => $item->order_status,
                    'revenue' => $item->total_revenue / 100,
                ];
            })
            ->sortByDesc('revenue');

        return view('reports.customer-revenue', compact('revenues'));
    }

    public function salesSummary(Request $request)
    {
        $from = $request->get('from', now()->startOfMonth()->format('Y-m-d'));
        $to = $request->get('to', now()->endOfMonth()->format('Y-m-d'));

        $summary = OrderDetails::selectRaw("
            DATE(orders.order_date) as date,
            SUM(CASE WHEN orders.order_status = 'PENDING' THEN order_details.total ELSE 0 END) as pending_revenue,
            SUM(CASE WHEN orders.order_status = 'COMPLETE' THEN order_details.total ELSE 0 END) as complete_revenue,
            COUNT(DISTINCT CASE WHEN orders.order_status = 'PENDING' THEN orders.id END) as pending_orders,
            COUNT(DISTINCT CASE WHEN orders.order_status = 'COMPLETE' THEN orders.id END) as complete_orders
        ")
            ->join('orders', 'order_details.order_id', '=', 'orders.id')
            ->whereBetween('orders.order_date', [$from, $to])
            ->groupBy('date')
            ->orderBy('date')
            ->get()
            ->map(function ($item) {
                return [
                    'date' => $item->date,
                    'pending_revenue' => $item->pending_revenue / 100,
                    'complete_revenue' => $item->complete_revenue / 100,
                    'pending_orders' => $item->pending_orders,
                    'complete_orders' => $item->complete_orders,
                    'total_revenue' => ($item->pending_revenue + $item->complete_revenue) / 100,
                    'total_orders' => $item->pending_orders + $item->complete_orders,
                ];
            });

        return view('reports.sales-summary', compact('summary', 'from', 'to'));
    }
}
