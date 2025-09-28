<?php

namespace App\Http\Controllers;

use App\Mail\InvoiceMail;
use App\Models\Customer;
use Gloudemans\Shoppingcart\Facades\Cart;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Mail;

class InvoiceController extends Controller
{
    public function create(Request $request)
    {
        $customer = Customer::query()
            ->where('id', $request->get('customer_id'))
            ->first();

        $carts = Cart::instance('order')->content();

        $total = $carts->sum(function ($cart) {
            return $cart->price * $cart->qty;
        });

        // Send invoice email
        Mail::to($customer->email)->send(new InvoiceMail($customer, $carts, $total));

        return view('invoices.index', [
            'customer' => $customer,
            'carts' => $carts,
            'total' => $total,
        ]);
    }
}
