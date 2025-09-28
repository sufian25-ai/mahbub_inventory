@extends('layouts.tabler')

@section('content')
<div class="container-xl">
    <div class="row row-cards">
        <div class="col-12">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">Customer Revenue Report</h3>
                    <div class="card-actions">
                        <button class="btn btn-primary btn-sm" onclick="exportToCSV()">Export CSV</button>
                    </div>
                </div>
                <div class="card-body">
                    <div class="row">
                        <div class="col-12">
                            <div class="row g-2">
                                <div class="col-12">
                                    <div class="card bg-green-lt text-center">
                                        <div class="card-body">
                                            <div class="h1 text-green">{{ number_format($revenues->sum('revenue'), 2) }}</div>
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
                                        <th>Customer</th>
                                        <th>Product</th>
                                        <th>Status</th>
                                        <th>Revenue</th>
                                        <th>Percentage</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    @php $totalRevenue = $revenues->sum('revenue'); @endphp
                                    @foreach($revenues as $revenue)
                                    <tr>
                                        <td>{{ $revenue['customer'] }}</td>
                                        <td>{{ $revenue['product'] }}</td>
                                        <td>
                                            @if($revenue['status'] == 'COMPLETE' || $revenue['status'] == 1)
                                                <span class="badge bg-success">Complete</span>
                                            @else
                                                <span class="badge bg-warning">Pending</span>
                                            @endif
                                        </td>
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

<script>
    function exportToCSV() {
        let csv = 'Customer,Product,Status,Revenue\n';
        @foreach($revenues as $revenue)
        csv += '{{ $revenue["customer"] }},"{{ $revenue["product"] }}","{{ $revenue["status"] == "COMPLETE" || $revenue["status"] == 1 ? "Complete" : "Pending" }}","${{ number_format($revenue["revenue"], 2) }}"\n';
        @endforeach
        const blob = new Blob([csv], { type: 'text/csv' });
        const url = window.URL.createObjectURL(blob);
        const a = document.createElement('a');
        a.href = url;
        a.download = 'customer-revenue.csv';
        a.click();
    }
</script>
@endsection
