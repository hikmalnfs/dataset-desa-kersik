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
    <title>Laporan Penyusutan</title>
</head>
<body>
    <div class="header">
        <h2>LAPORAN PENYUSUTAN ASET</h2>
        <p>Tanggal Cetak: {{ $tanggal }}</p>
    </div>

    <div class="info">
        <p><strong>Total Barang:</strong> {{ $jumlah_barang }} item</p>
    </div>

    <table>
        <thead>
            <tr>
                <th>No</th>
                <th>Nama Barang</th>
                <th>Nilai Barang</th>
                <th>Lama Pemakaian</th>
                <th>Umur Susut</th>
                <th>Nilai Susut Tahunan</th>
                <th>Total Nilai Susut</th>
                <th>Nilai Sisa</th>
            </tr>
        </thead>
        <tbody>
            @forelse($filtered_details as $index => $detail)
                <tr>
                    <td>{{ $index + 1 }}</td>
                    <td>{{ $detail->barangss->nama }}</td>
                    <td class="text-right">Rp. {{ number_format($detail->harga_beli, 0, ',', '.') }}</td>
                    <td class="text-right">{{ $lama_pemakaian[$index] }} tahun</td>
                    <td class="text-right">{{ $detail->barangss->umur_penyusutan }} tahun</td>
                    <td class="text-right">Rp. {{ number_format($tahunan[$index], 0, ',', '.') }}</td>
                    <td class="text-right">Rp. {{ number_format($penyusutan[$index], 0, ',', '.') }}</td>
                    <td class="text-right">Rp. {{ number_format($akhir[$index], 0, ',', '.') }}</td>
                </tr>
            @empty
                <tr>
                    <td colspan="8" class="text-center">Tidak ada data</td>
                </tr>
            @endforelse
        </tbody>
    </table>

    <div class="summary">
        <h4>RINGKASAN</h4>
        <table style="border: none;">
            <tr style="border: none;">
                <td style="border: none; width: 200px;"><strong>Total Nilai Barang:</strong></td>
                <td style="border: none;">Rp. {{ number_format($total_nilai_barang, 0, ',', '.') }}</td>
            </tr>
            <tr style="border: none;">
                <td style="border: none;"><strong>Total Penyusutan:</strong></td>
                <td style="border: none;">Rp. {{ number_format($total_penyusutan, 0, ',', '.') }}</td>
            </tr>
            <tr style="border: none;">
                <td style="border: none;"><strong>Total Nilai Sisa:</strong></td>
                <td style="border: none;">Rp. {{ number_format($total_nilai_sisa, 0, ',', '.') }}</td>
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
