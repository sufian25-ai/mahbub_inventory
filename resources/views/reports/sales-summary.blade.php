@extends('layouts.tabler')

@section('content')
<div class="container-xl">
    <div class="row row-cards">
        <div class="col-12">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">Sales Summary Report</h3>
                    <div class="card-actions">
                        <form method="GET" class="d-flex">
                            <input type="date" name="from" value="{{ $from }}" class="form-control me-2" style="width: auto;">
                            <input type="date" name="to" value="{{ $to }}" class="form-control me-2" style="width: auto;">
                            <button type="submit" class="btn btn-primary btn-sm">Filter</button>
                        </form>
                    </div>
                </div>
                <div class="card-body">
                    <div class="row">
                        <div class="col-lg-8">
                            <canvas id="salesChart" height="300"></canvas>
                        </div>
                        <div class="col-lg-4">
                            <div class="row g-2">
                                <div class="col-6">
                                    <div class="card bg-orange-lt text-center">
                                        <div class="card-body">
                                            <div class="h3 text-orange">{{ number_format($summary->sum('pending_revenue'), 2) }}</div>
                                            <div class="text-muted">Pending Revenue</div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-6">
                                    <div class="card bg-green-lt text-center">
                                        <div class="card-body">
                                            <div class="h3 text-green">{{ number_format($summary->sum('complete_revenue'), 2) }}</div>
                                            <div class="text-muted">Complete Revenue</div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-6">
                                    <div class="card bg-purple-lt text-center">
                                        <div class="card-body">
                                            <div class="h3 text-purple">{{ $summary->sum('pending_orders') }}</div>
                                            <div class="text-muted">Pending Orders</div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-6">
                                    <div class="card bg-blue-lt text-center">
                                        <div class="card-body">
                                            <div class="h3 text-blue">{{ $summary->sum('complete_orders') }}</div>
                                            <div class="text-muted">Complete Orders</div>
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
                                        <th>Date</th>
                                        <th>Pending Revenue</th>
                                        <th>Complete Revenue</th>
                                        <th>Total Revenue</th>
                                        <th>Pending Orders</th>
                                        <th>Complete Orders</th>
                                        <th>Total Orders</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    @foreach($summary as $day)
                                    <tr>
                                        <td>{{ \Carbon\Carbon::parse($day['date'])->format('M d, Y') }}</td>
                                        <td>${{ number_format($day['pending_revenue'], 2) }}</td>
                                        <td>${{ number_format($day['complete_revenue'], 2) }}</td>
                                        <td>${{ number_format($day['total_revenue'], 2) }}</td>
                                        <td>{{ $day['pending_orders'] }}</td>
                                        <td>{{ $day['complete_orders'] }}</td>
                                        <td>{{ $day['total_orders'] }}</td>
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
        const ctx = document.getElementById('salesChart').getContext('2d');
        const dates = @json($summary->pluck('date')->map(fn($d) => \Carbon\Carbon::parse($d)->format('M d'))->toArray());
        const pendingRevenues = @json($summary->pluck('pending_revenue')->toArray());
        const completeRevenues = @json($summary->pluck('complete_revenue')->toArray());

        new Chart(ctx, {
            type: 'line',
            data: {
                labels: dates,
                datasets: [{
                    label: 'Pending Revenue ($)',
                    data: pendingRevenues,
                    backgroundColor: 'rgba(255, 159, 64, 0.2)',
                    borderColor: 'rgba(255, 159, 64, 1)',
                    borderWidth: 2,
                    fill: true
                }, {
                    label: 'Complete Revenue ($)',
                    data: completeRevenues,
                    backgroundColor: 'rgba(75, 192, 192, 0.2)',
                    borderColor: 'rgba(75, 192, 192, 1)',
                    borderWidth: 2,
                    fill: true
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
</script>
@endsection
