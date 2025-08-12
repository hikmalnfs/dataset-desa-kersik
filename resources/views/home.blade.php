@extends('layouts.app')

@section('content')

<style>
    .dashboard-card {
        display: flex;
        align-items: center;
        padding: 1rem;
        border-radius: 8px;
        color: white;
        margin-bottom: 20px;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
    }

    .dashboard-icon {
        font-size: 2rem;
        margin-right: 1rem;
    }

    .dashboard-title {
        font-size: 1rem;
        margin: 0;
    }

    .dashboard-count {
        font-size: 1.5rem;
        font-weight: bold;
        margin: 0;
    }

    .bg-primary { background-color: #0d6efd; }
    .bg-success { background-color: #198754; }
    .bg-info    { background-color: #0dcaf0; }
    .bg-warning { background-color: #ffc107; color: black; }
    .bg-danger  { background-color: #dc3545; }
    .bg-secondary { background-color: #6c757d; }
    .bg-dark { background-color: #212529; }

    .icon {
        width: 30px;
        height: 30px;
        margin-right: 10px;
        fill: currentColor;
    }

    .text-center {
        text-align: center;
    }
</style>

<div class="container py-4">

    {{-- Welcome Section --}}
    <div class="row text-center mb-5">
        <h3>SELAMAT DATANG</h3>
        <h2>DI SISTEM MANAJEMEN ASET <br>KANTOR DESA KERSIK</h2>
        <img src="{{ asset('k.png') }}" class="rounded mx-auto d-block mt-3" alt="Logo Desa" style="width:80px">
    </div>

    {{-- Dashboard --}}
    <div class="row">
        {{-- Card Component Inline --}}
        @php
            $items = [
                ['title' => 'Barang', 'count' => $barang, 'color' => 'primary', 'icon' => 'box'],
                ['title' => 'Pembelian', 'count' => $pembelian, 'color' => 'success', 'icon' => 'cart'],
                ['title' => 'Penawaran', 'count' => $penawaran, 'color' => 'info', 'icon' => 'handshake'],
                ['title' => 'Lelang', 'count' => $lelang, 'color' => 'warning', 'icon' => 'gavel'],
                ['title' => 'Penghapusan', 'count' => $penghapusan, 'color' => 'danger', 'icon' => 'trash'],
                ['title' => 'Suplier', 'count' => $suplier, 'color' => 'secondary', 'icon' => 'truck'],
                ['title' => 'Barang Lelang', 'count' => $baranglelang, 'color' => 'dark', 'icon' => 'tag'],
                ['title' => 'User', 'count' => $user, 'color' => 'info', 'icon' => 'users'],
            ];

            function getIcon($type) {
                switch ($type) {
                    case 'box':
                        return '<svg class="icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path d="M21 16V8a2 2 0 0 0-1-1.73L13 2.27a2 2 0 0 0-2 0L4 6.27A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4a2 2 0 0 0 1-1.73z"/></svg>';
                    case 'cart':
                        return '<svg class="icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path d="M7 18c-1.1 0-1.99.9-1.99 2S5.9 22 7 22s2-.9 2-2-.9-2-2-2zm10 0c-1.1 0-1.99.9-1.99 2S15.9 22 17 22s2-.9 2-2-.9-2-2-2zM7.2 14h9.58c.89 0 1.67-.59 1.91-1.44l1.7-6.18A.995.995 0 0 0 20.5 5H5.21l-.94-2H1v2h2l3.6 7.59-1.35 2.44C4.52 16.37 5.48 18 7 18h12v-2H7.42c-.14 0-.25-.11-.25-.25l.03-.12.9-1.63z"/></svg>';
                    case 'handshake':
                        return '<svg class="icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 512"><path d="M434.7 192H512c17.7 0 32 14.3 32 32V448c0 17.7-14.3 32-32 32H128c-17.7 0-32-14.3-32-32V224c0-17.7 14.3-32 32-32h77.3l50.7 50.7c12.5 12.5 32.8 12.5 45.3 0L434.7 192z"/></svg>';
                    case 'gavel':
                        return '<svg class="icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path d="M1 21h16v2H1v-2zm20.707-6.707l-1.414-1.414-4.95 4.95-1.415-1.414 4.95-4.95-1.414-1.414-4.95 4.95-1.415-1.414 4.95-4.95-1.414-1.414-4.95 4.95-1.415-1.414 4.95-4.95-1.414-1.414-6.364 6.364 8.486 8.485 6.364-6.364z"/></svg>';
                    case 'trash':
                        return '<svg class="icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path d="M3 6l3 18h12l3-18H3zm18-4H3v2h18V2z"/></svg>';
                    case 'truck':
                        return '<svg class="icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 512"><path d="M624 352h-16V275.9c0-16.9-6.7-33.1-18.7-45.1l-83.2-83.2c-12-12-28.2-18.7-45.1-18.7H416V64c0-35.3-28.7-64-64-64H64C28.7 0 0 28.7 0 64v320c0 35.3 28.7 64 64 64h16c0 35.3 28.7 64 64 64s64-28.7 64-64h128c0 35.3 28.7 64 64 64s64-28.7 64-64h16c35.3 0 64-28.7 64-64v-16h16c8.8 0 16-7.2 16-16v-32c0-8.8-7.2-16-16-16z"/></svg>';
                    case 'tag':
                        return '<svg class="icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path d="M20.59 13.41l-8.17-8.17C11.79 4.52 11.4 4.34 11 4.34s-.79.18-1.42.9L3.41 11.5a2 2 0 0 0 0 2.83l6.17 6.17a2 2 0 0 0 2.83 0l7.17-7.17a2 2 0 0 0 0-2.83z"/></svg>';
                    case 'users':
                        return '<svg class="icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path d="M16 11c1.66 0 3-1.34 3-3S17.66 5 16 5s-3 1.34-3 3 1.34 3 3 3zM8 11c1.66 0 3-1.34 3-3S9.66 5 8 5 5 6.34 5 8s1.34 3 3 3zm0 2c-2.33 0-7 1.17-7 3.5V19h14v-2.5c0-2.33-4.67-3.5-7-3.5zm8 0c-.29 0-.62.02-.97.05 1.16.84 1.97 2.07 1.97 3.45V19h6v-2.5c0-2.33-4.67-3.5-7-3.5z"/></svg>';
                }
            }
        @endphp

        @foreach ($items as $item)
            <div class="col-md-3 col-sm-6">
                <div class="dashboard-card bg-{{ $item['color'] }}">
                    {!! getIcon($item['icon']) !!}
                    <div>
                        <p class="dashboard-title">{{ $item['title'] }}</p>
                        <p class="dashboard-count">{{ $item['count'] }}</p>
                    </div>
                </div>
            </div>
        @endforeach
    </div>
</div>

@endsection
