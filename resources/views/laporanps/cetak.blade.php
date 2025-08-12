<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta content='width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no' name='viewport'>
    <meta http-equiv="X-AU-Compatible" content="ie=edge">
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
        }
        .header {
            text-align: center;
            margin-bottom: 30px;
        }
        .header h2 {
            margin: 0;
            text-decoration: underline;
        }
        .info {
            margin-bottom: 20px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }
        table, th, td {
            border: 1px solid #000;
        }
        th, td {
            padding: 8px;
            text-align: left;
        }
        th {
            background-color: #f2f2f2;
            font-weight: bold;
        }
        .text-right {
            text-align: right;
        }
        .text-center {
            text-align: center;
        }
        .summary {
            margin-top: 20px;
            border: 1px solid #000;
            padding: 10px;
        }
        .summary h4 {
            margin: 0 0 10px 0;
        }
        @media print {
            body { margin: 0; }
            .no-print { display: none; }
        }
    </style>
    <title>{{ $title }}</title>
</head>
<body>
    <div class="header">
        <h2>LAPORAN PEMBELIAN ASET</h2>
        <p>{{ $title }}</p>
        <p>Tanggal Cetak: {{ $tanggal_cetak }}</p>
    </div>

    <div class="info">
        <p><strong>Periode:</strong> {{ date('d F Y', strtotime($dari)) }} - {{ date('d F Y', strtotime($sampai)) }}</p>
        <p><strong>Total Transaksi:</strong> {{ $jumlah_transaksi }} transaksi</p>
    </div>

    <?php $tottotal = 0; ?>
    @if(isset($data) && count($data) > 0)
    <table>
        <thead>
            <tr>
                <th>No</th>
                <th>Tanggal</th>
                <th>Jumlah Aset</th>
                <th>Nama Aset</th>
                <th>Total</th>
            </tr>
        </thead>
        <tbody>
            @foreach($data as $e=>$dt)
            <?php $tottotal += $dt->total; ?>
            <tr>
                <td>{{ $e + 1 }}</td>
                @foreach ($dt->detailpembelians as $ds)
                <td>{{ date('d F Y', strtotime($dt->tanggal)) }}</td>
                <td class="text-center">{{ $ds->qty }}</td>
                <td>{{ $ds->barangs($ds->barangs_id)->nama }}</td>
                <td class="text-right">Rp. {{ number_format($dt->total, 0, ',', '.') }}</td>
                @endforeach
            </tr>
            @endforeach
            <tr style="background-color: #f2f2f2; font-weight: bold;">
                <td colspan="4" class="text-center"><strong>TOTAL PEMBELIAN</strong></td>
                <td class="text-right"><strong>Rp. {{ number_format($tottotal, 0, ',', '.') }}</strong></td>
            </tr>
        </tbody>
    </table>
    @else
    <div class="text-center">
        <p>Tidak ada data pembelian untuk periode yang dipilih.</p>
    </div>
    @endif

    <div class="summary">
        <h4>RINGKASAN</h4>
        <table style="border: none;">
            <tr style="border: none;">
                <td style="border: none; width: 200px;"><strong>Total Transaksi:</strong></td>
                <td style="border: none;">{{ $jumlah_transaksi }} transaksi</td>
            </tr>
            <tr style="border: none;">
                <td style="border: none;"><strong>Total Nilai Pembelian:</strong></td>
                <td style="border: none;">Rp. {{ number_format($tottotal, 0, ',', '.') }}</td>
            </tr>
            <tr style="border: none;">
                <td style="border: none;"><strong>Periode Laporan:</strong></td>
                <td style="border: none;">{{ date('d F Y', strtotime($dari)) }} - {{ date('d F Y', strtotime($sampai)) }}</td>
            </tr>
        </table>
    </div>

    <script type="text/javascript">
        window.onload = function() {
            window.print();
        }
    </script>
</body>
</html>
