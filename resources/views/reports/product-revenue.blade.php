@extends('layouts.tabler')

@section('content')
<div class="container-xl">
    <div class="row row-cards">
        <div class="col-12">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">Product Revenue Report</h3>
                    <div class="card-actions">
                        <button class="btn btn-primary btn-sm" onclick="exportToCSV()">Export CSV</button>
                    </div>
                </div>
                <div class="card-body">
                    <div class="row">
                        <div class="col-lg-8">
                            <canvas id="revenueChart" height="300"></canvas>
                        </div>
                        <div class="col-lg-4">
                            <div class="row g-2">
                                <div class="col-12">
                                    <div class="card bg-blue-lt text-center">
                                        <div class="card-body">
                                            <div class="h1 text-blue">{{ number_format($revenues->sum('revenue'), 2) }}</div>
                                            <div class="text-muted">$Total Revenue</div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row mt-4">
                        <div class="col-12">
                            <table class="table table-striped table-hover">
                                <thead>
                                    <tr>
                                        <th>Product</th>
                                        <th>Quantity Sold</th>
                                        <th>Revenue</th>
                                        <th>Percentage</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    @php $totalRevenue = $revenues->sum('revenue'); @endphp
                                    @foreach($revenues as $revenue)
                                    <tr>
                                        <td>{{ $revenue['product'] }}</td>
                                        <td>{{ $revenue['quantity'] }}</td>
                                        <td>${{ number_format($revenue['revenue'], 2) }}</td>
                                        <td>{{ number_format(($revenue['revenue'] / $totalRevenue) * 100, 2) }}%</td>
                                    </tr>
                                    @endforeach
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
    document.addEventListener('DOMContentLoaded', function() {
        const ctx = document.getElementById('revenueChart').getContext('2d');
        const products = @json($revenues->pluck('product')->toArray());
        const revenues = @json($revenues->pluck('revenue')->toArray());

        new Chart(ctx, {
            type: 'bar',
            data: {
                labels: products,
                datasets: [{
                    label: 'Revenue ($)',
                    data: revenues,
                    backgroundColor: 'rgba(54, 162, 235, 0.2)',
                    borderColor: 'rgba(54, 162, 235, 1)',
                    borderWidth: 1
                }]
            },
            options: {
                scales: {
                    y: {
                        beginAtZero: true
                    }
                }
            }
        });
    });

    function exportToCSV() {
        let csv = 'Product,Quantity,Revenue\n';
        @foreach($revenues as $revenue)
        csv += '{{ $revenue["product"] }},"{{ $revenue["quantity"] }}","${{ number_format($revenue["revenue"], 2) }}"\n';
        @endforeach
        const blob = new Blob([csv], { type: 'text/csv' });
        const url = window.URL.createObjectURL(blob);
        const a = document.createElement('a');
        a.href = url;
        a.download = 'product-revenue.csv';
        a.click();
    }
</script>
@endsection
