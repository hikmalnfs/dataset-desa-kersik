<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Detail_pembelian;
use App\Models\Pembelian;
use App\Models\Barang;
use Carbon\Carbon;

class Laporan_PenyusutanController extends Controller
{
    public function index(Request $request)
    {
        $barangs = Barang::all();

        // Filter berdasarkan parameter request
        $query = Detail_pembelian::query();

        // Filter berdasarkan nama barang
        if ($request->filled('nama_barang')) {
            $query->whereHas('barangss', function($q) use ($request) {
                $q->where('nama', 'like', '%' . $request->nama_barang . '%');
            });
        }

        // Filter berdasarkan tanggal pembelian
        if ($request->filled('dari_tanggal')) {
            $query->whereDate('tanggal_beli', '>=', $request->dari_tanggal);
        }

        if ($request->filled('sampai_tanggal')) {
            $query->whereDate('tanggal_beli', '<=', $request->sampai_tanggal);
        }

        // Filter berdasarkan range nilai barang
        if ($request->filled('nilai_min')) {
            $query->where('harga_beli', '>=', $request->nilai_min);
        }

        if ($request->filled('nilai_max')) {
            $query->where('harga_beli', '<=', $request->nilai_max);
        }

        // Filter berdasarkan umur penyusutan
        if ($request->filled('umur_susut')) {
            $query->whereHas('barangss', function($q) use ($request) {
                $q->where('umur_penyusutan', $request->umur_susut);
            });
        }

        // Filter berdasarkan status penyusutan
        if ($request->filled('status_susut')) {
            // Akan difilter setelah perhitungan
        }

        $detail_pembelian = $query->get();

        $lama_pemakaian = [];
        $tahunan = [];
        $penyusutan = [];
        $akhir = [];
        $filtered_details = [];
        $i = 0;

        foreach ($detail_pembelian as $detail) {
            if ($detail->barangss) {
                $pemakaian = Carbon::parse($detail->tanggal_beli)->startOfDay();
                $sekarang = Carbon::now()->startOfDay();

                $lama_pakai = $pemakaian->diffInYears($sekarang);
                $susut_tahunan = ($detail->harga_beli - $detail->barangss->harga) / $detail->barangss->umur_penyusutan;
                $total_susut = $susut_tahunan * $lama_pakai;
                $nilai_sisa = $detail->harga_beli - $total_susut;

                // Filter berdasarkan status penyusutan
                $include = true;
                if ($request->filled('status_susut')) {
                    switch ($request->status_susut) {
                        case 'habis':
                            $include = $nilai_sisa <= 0;
                            break;
                        case 'hampir_habis':
                            $include = $nilai_sisa > 0 && $nilai_sisa <= ($detail->harga_beli * 0.2);
                            break;
                        case 'normal':
                            $include = $nilai_sisa > ($detail->harga_beli * 0.2);
                            break;
                    }
                }

                if ($include) {
                    $lama_pemakaian[] = $lama_pakai;
                    $tahunan[] = $susut_tahunan;
                    $penyusutan[] = $total_susut;
                    $akhir[] = $nilai_sisa;
                    $filtered_details[] = $detail;
                }
            }
        }

        // Sorting
        if ($request->filled('sort_by')) {
            $sortData = collect();
            foreach ($filtered_details as $index => $detail) {
                $sortData->push([
                    'detail' => $detail,
                    'lama_pemakaian' => $lama_pemakaian[$index],
                    'tahunan' => $tahunan[$index],
                    'penyusutan' => $penyusutan[$index],
                    'akhir' => $akhir[$index],
                    'index' => $index
                ]);
            }

            $sortDirection = $request->sort_direction ?? 'asc';

            switch ($request->sort_by) {
                case 'nama':
                    $sortData = $sortData->sortBy(function($item) {
                        return $item['detail']->barangss->nama;
                    }, SORT_REGULAR, $sortDirection === 'desc');
                    break;
                case 'nilai_barang':
                    $sortData = $sortData->sortBy(function($item) {
                        return $item['detail']->harga_beli;
                    }, SORT_REGULAR, $sortDirection === 'desc');
                    break;
                case 'lama_pemakaian':
                    $sortData = $sortData->sortBy('lama_pemakaian', SORT_REGULAR, $sortDirection === 'desc');
                    break;
                case 'nilai_sisa':
                    $sortData = $sortData->sortBy('akhir', SORT_REGULAR, $sortDirection === 'desc');
                    break;
            }

            // Rebuild arrays after sorting
            $filtered_details = [];
            $lama_pemakaian = [];
            $tahunan = [];
            $penyusutan = [];
            $akhir = [];

            foreach ($sortData as $item) {
                $filtered_details[] = $item['detail'];
                $lama_pemakaian[] = $item['lama_pemakaian'];
                $tahunan[] = $item['tahunan'];
                $penyusutan[] = $item['penyusutan'];
                $akhir[] = $item['akhir'];
            }
        }

        $tanggal = Carbon::now()->format('Y-m-d');

        // Statistik
        $total_nilai_barang = collect($filtered_details)->sum('harga_beli');
        $total_penyusutan = array_sum($penyusutan);
        $total_nilai_sisa = array_sum($akhir);
        $jumlah_barang = count($filtered_details);

        return view('laporan_penyusutan.index', compact(
            'barangs',
            'detail_pembelian',
            'lama_pemakaian',
            'tahunan',
            'penyusutan',
            'akhir',
            'filtered_details',
            'total_nilai_barang',
            'total_penyusutan',
            'total_nilai_sisa',
            'jumlah_barang'
        ));
    }

    public function penyusutan_cari(Request $request)
    {
        // Redirect to index with filter parameters
        return redirect()->route('laporan_penyusutan.index', $request->all());
    }

    public function cetak(Request $request)
    {
        $barangs = Barang::all();

        // Filter berdasarkan parameter request (sama seperti di method index)
        $query = Detail_pembelian::query();

        // Filter berdasarkan nama barang
        if ($request->filled('nama_barang')) {
            $query->whereHas('barangss', function($q) use ($request) {
                $q->where('nama', 'like', '%' . $request->nama_barang . '%');
            });
        }

        // Filter berdasarkan tanggal pembelian
        if ($request->filled('dari_tanggal')) {
            $query->whereDate('tanggal_beli', '>=', $request->dari_tanggal);
        }

        if ($request->filled('sampai_tanggal')) {
            $query->whereDate('tanggal_beli', '<=', $request->sampai_tanggal);
        }

        // Filter berdasarkan range nilai barang
        if ($request->filled('nilai_min')) {
            $query->where('harga_beli', '>=', $request->nilai_min);
        }

        if ($request->filled('nilai_max')) {
            $query->where('harga_beli', '<=', $request->nilai_max);
        }

        // Filter berdasarkan umur penyusutan
        if ($request->filled('umur_susut')) {
            $query->whereHas('barangss', function($q) use ($request) {
                $q->where('umur_penyusutan', $request->umur_susut);
            });
        }

        $detail_pembelian = $query->get();

        $lama_pemakaian = [];
        $tahunan = [];
        $penyusutan = [];
        $akhir = [];
        $filtered_details = [];

        foreach ($detail_pembelian as $detail) {
            if ($detail->barangss) {
                $pemakaian = Carbon::parse($detail->tanggal_beli)->startOfDay();
                $sekarang = Carbon::now()->startOfDay();

                $lama_pakai = $pemakaian->diffInYears($sekarang);
                $susut_tahunan = ($detail->harga_beli - $detail->barangss->harga) / $detail->barangss->umur_penyusutan;
                $total_susut = $susut_tahunan * $lama_pakai;
                $nilai_sisa = $detail->harga_beli - $total_susut;

                // Filter berdasarkan status penyusutan
                $include = true;
                if ($request->filled('status_susut')) {
                    switch ($request->status_susut) {
                        case 'habis':
                            $include = $nilai_sisa <= 0;
                            break;
                        case 'hampir_habis':
                            $include = $nilai_sisa > 0 && $nilai_sisa <= ($detail->harga_beli * 0.2);
                            break;
                        case 'normal':
                            $include = $nilai_sisa > ($detail->harga_beli * 0.2);
                            break;
                    }
                }

                if ($include) {
                    $lama_pemakaian[] = $lama_pakai;
                    $tahunan[] = $susut_tahunan;
                    $penyusutan[] = $total_susut;
                    $akhir[] = $nilai_sisa;
                    $filtered_details[] = $detail;
                }
            }
        }

        // Sorting (sama seperti di method index)
        if ($request->filled('sort_by')) {
            $sortData = collect();
            foreach ($filtered_details as $index => $detail) {
                $sortData->push([
                    'detail' => $detail,
                    'lama_pemakaian' => $lama_pemakaian[$index],
                    'tahunan' => $tahunan[$index],
                    'penyusutan' => $penyusutan[$index],
                    'akhir' => $akhir[$index],
                    'index' => $index
                ]);
            }

            $sortDirection = $request->sort_direction ?? 'asc';

            switch ($request->sort_by) {
                case 'nama':
                    $sortData = $sortData->sortBy(function($item) {
                        return $item['detail']->barangss->nama;
                    }, SORT_REGULAR, $sortDirection === 'desc');
                    break;
                case 'nilai_barang':
                    $sortData = $sortData->sortBy(function($item) {
                        return $item['detail']->harga_beli;
                    }, SORT_REGULAR, $sortDirection === 'desc');
                    break;
                case 'lama_pemakaian':
                    $sortData = $sortData->sortBy('lama_pemakaian', SORT_REGULAR, $sortDirection === 'desc');
                    break;
                case 'nilai_sisa':
                    $sortData = $sortData->sortBy('akhir', SORT_REGULAR, $sortDirection === 'desc');
                    break;
            }

            // Rebuild arrays after sorting
            $filtered_details = [];
            $lama_pemakaian = [];
            $tahunan = [];
            $penyusutan = [];
            $akhir = [];

            foreach ($sortData as $item) {
                $filtered_details[] = $item['detail'];
                $lama_pemakaian[] = $item['lama_pemakaian'];
                $tahunan[] = $item['tahunan'];
                $penyusutan[] = $item['penyusutan'];
                $akhir[] = $item['akhir'];
            }
        }

        $tanggal = Carbon::now()->format('d-m-Y');

        // Statistik
        $total_nilai_barang = collect($filtered_details)->sum('harga_beli');
        $total_penyusutan = array_sum($penyusutan);
        $total_nilai_sisa = array_sum($akhir);
        $jumlah_barang = count($filtered_details);

        return view('laporan_penyusutan.cetak', compact(
            'barangs',
            'filtered_details',
            'lama_pemakaian',
            'tahunan',
            'penyusutan',
            'akhir',
            'tanggal',
            'total_nilai_barang',
            'total_penyusutan',
            'total_nilai_sisa',
            'jumlah_barang'
        ));
    }
}
