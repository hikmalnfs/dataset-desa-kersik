@extends('layouts.app')
@section('content')
<div class="row">
    <div class="col">
        <div class="card">
            <div class="card-header">
                <h4>Laporan Penyusutan</h4>
            </div>
            <div class="card-body">
                <!-- Filter Form -->
                <div class="card mb-4">
                    <div class="card-header">
                        <h6 class="mb-0">Filter Laporan</h6>
                    </div>
                    <div class="card-body">
                        <form method="GET" action="{{ route('laporan_penyusutan.index') }}">
                            <div class="row">
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <label>Nama Barang</label>
                                        <input type="text" name="nama_barang" class="form-control"
                                               value="{{ request('nama_barang') }}"
                                               placeholder="Cari nama barang...">
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <label>Dari Tanggal</label>
                                        <input type="date" name="dari_tanggal" class="form-control"
                                               value="{{ request('dari_tanggal') }}">
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <label>Sampai Tanggal</label>
                                        <input type="date" name="sampai_tanggal" class="form-control"
                                               value="{{ request('sampai_tanggal') }}">
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <label>Status Penyusutan</label>
                                        <select name="status_susut" class="form-control">
                                            <option value="">Semua Status</option>
                                            <option value="normal" {{ request('status_susut') == 'normal' ? 'selected' : '' }}>Normal (>20%)</option>
                                            <option value="hampir_habis" {{ request('status_susut') == 'hampir_habis' ? 'selected' : '' }}>Hampir Habis (≤20%)</option>
                                            <option value="habis" {{ request('status_susut') == 'habis' ? 'selected' : '' }}>Habis Susut (≤0%)</option>
                                        </select>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <label>Nilai Minimum</label>
                                        <input type="number" name="nilai_min" class="form-control"
                                               value="{{ request('nilai_min') }}"
                                               placeholder="Nilai minimum...">
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <label>Nilai Maksimum</label>
                                        <input type="number" name="nilai_max" class="form-control"
                                               value="{{ request('nilai_max') }}"
                                               placeholder="Nilai maksimum...">
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <label>Umur Penyusutan</label>
                                        <select name="umur_susut" class="form-control">
                                            <option value="">Semua Umur</option>
                                            @for($i = 1; $i <= 10; $i++)
                                                <option value="{{ $i }}" {{ request('umur_susut') == $i ? 'selected' : '' }}>{{ $i }} Tahun</option>
                                            @endfor
                                        </select>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="form-group">
                                        <label>Urutkan Berdasarkan</label>
                                        <div class="input-group">
                                            <select name="sort_by" class="form-control">
                                                <option value="">Default</option>
                                                <option value="nama" {{ request('sort_by') == 'nama' ? 'selected' : '' }}>Nama Barang</option>
                                                <option value="nilai_barang" {{ request('sort_by') == 'nilai_barang' ? 'selected' : '' }}>Nilai Barang</option>
                                                <option value="lama_pemakaian" {{ request('sort_by') == 'lama_pemakaian' ? 'selected' : '' }}>Lama Pemakaian</option>
                                                <option value="nilai_sisa" {{ request('sort_by') == 'nilai_sisa' ? 'selected' : '' }}>Nilai Sisa</option>
                                            </select>
                                            <select name="sort_direction" class="form-control">
                                                <option value="asc" {{ request('sort_direction') == 'asc' ? 'selected' : '' }}>A-Z / Kecil-Besar</option>
                                                <option value="desc" {{ request('sort_direction') == 'desc' ? 'selected' : '' }}>Z-A / Besar-Kecil</option>
                                            </select>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-12">
                                    <button type="submit" class="btn btn-success">Filter</button>
                                    <a href="{{ route('laporan_penyusutan.index') }}" class="btn btn-secondary">Reset</a>
                                    <a href="{{ route('laporan_penyusutan.cetak', request()->all()) }}" target="_blank" class="btn btn-warning">Cetak <i class="fa fa-print"></i></a>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>

                <!-- Statistik -->
                @if(isset($total_nilai_barang))
                <div class="row mb-4">
                    <div class="col-md-3">
                        <div class="card bg-success text-white">
                            <div class="card-body">
                                <h6>Total Barang</h6>
                                <h4>{{ $jumlah_barang }}</h4>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card bg-success text-white">
                            <div class="card-body">
                                <h6>Total Nilai Barang</h6>
                                <h4>Rp. {{ number_format($total_nilai_barang) }}</h4>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card bg-success text-white">
                            <div class="card-body">
                                <h6>Total Penyusutan</h6>
                                <h4>Rp. {{ number_format($total_penyusutan) }}</h4>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card bg-success text-white">
                            <div class="card-body">
                                <h6>Total Nilai Sisa</h6>
                                <h4>Rp. {{ number_format($total_nilai_sisa) }}</h4>
                            </div>
                        </div>
                    </div>
                </div>
                @endif

                <!-- Tabel Data -->
                <div class="table-responsive">
                    <table class="table table-sm table-borderless table-striped">
                        <thead class="table-dark">
                            <tr>
                                <th>No</th>
                                <th>Nama Barang</th>
                                <th>Nilai Barang</th>
                                <th>Lama Pemakaian</th>
                                <th>Umur Susut</th>
                                <th>Nilai Susut Tahunan</th>
                                <th>Total Nilai Susut</th>
                                <th>Nilai Sisa</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            @php
                            $i = 0;
                            @endphp
                            @forelse(isset($filtered_details) ? $filtered_details : $detail_pembelian as $barang)
                            @if($barang->barangss)
                            <tr>
                                <td>{{ $loop->iteration }}</td>
                                <td>{{ $barang->barangss->nama }}</td>
                                <td>Rp. {{ number_format($barang->harga_beli) }}</td>
                                <td>{{ $lama_pemakaian[$i] }} tahun</td>
                                <td>{{ $barang->barangss->umur_penyusutan }} tahun</td>
                                <td>Rp. {{ number_format(intval($tahunan[$i])) }}</td>
                                <td>Rp. {{ number_format($penyusutan[$i]) }}</td>
                                <td>Rp. {{ number_format($akhir[$i]) }}</td>
                                <td>
                                    @if($akhir[$i] <= 0)
                                        <span class="badge bg-danger">Habis Susut</span>
                                    @elseif($akhir[$i] <= ($barang->harga_beli * 0.2))
                                        <span class="badge bg-warning">Hampir Habis</span>
                                    @else
                                        <span class="badge bg-success">Normal</span>
                                    @endif
                                </td>
                            </tr>
                            @php
                            $i++;
                            @endphp
                            @endif
                            @empty
                            <tr>
                                <td colspan="9" class="text-center">Tidak ada data yang sesuai dengan filter</td>
                            </tr>
                            @endforelse
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>
@endsection
