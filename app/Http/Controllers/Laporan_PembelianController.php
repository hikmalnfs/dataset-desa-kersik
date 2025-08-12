<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Pembelian;
use Carbon\Carbon;

class Laporan_PembelianController extends Controller
{
    public function index(){
        $title = 'Laporan Pembelian (Default Hari ini)';
        $data = Pembelian::whereDay('created_at',date('d'))->orderBy('created_at')->get();

        $tanggal = array();
        $nilai = array();
        foreach ($data as $dt) {
            array_push($tanggal, date('Y-m-d',strtotime($dt->created_at)));
            $hitung = Pembelian::where('tanggal',$dt->created_at)->count();
            array_push($nilai, $hitung);
        }
        $tanggal = json_encode($tanggal);
        $nilai = json_encode($nilai);

        $dari = date('Y-m-d');
        $sampai = date('Y-m-d');

        return view('laporanps.index',compact('title','data','tanggal','nilai','dari','sampai'));
    }

    public function tanggal(Request $request){
        $tanggal1 = date('Y-m-d',strtotime($request->tanggal1));
        $tanggal2 = date('Y-m-d',strtotime($request->tanggal2));

        $title = "Laporan Pembelian dari Tanggal ".date('d-M-Y',strtotime($tanggal1))." sampai Tanggal ".date('d-M-Y',strtotime($tanggal2));
        $data = Pembelian::whereBetween('tanggal',[$tanggal1,$tanggal2])->orderBy('created_at')->get();

        $tanggal = array();
        foreach ($data as $dt) {
            array_push($tanggal, $dt->created_at);
        }
        $tanggal = json_encode($tanggal);

        $dari = $tanggal1;
        $sampai = $tanggal2;

        return view('laporanps.index',compact('title','data','tanggal','dari','sampai'));
    }

    // Method baru untuk cetak
    public function cetak(Request $request){
        $tanggal_cetak = Carbon::now()->format('d-m-Y');

        // Jika ada filter tanggal dari request
        if ($request->filled('tanggal1') && $request->filled('tanggal2')) {
            $tanggal1 = date('Y-m-d',strtotime($request->tanggal1));
            $tanggal2 = date('Y-m-d',strtotime($request->tanggal2));

            $title = "Laporan Pembelian dari Tanggal ".date('d-M-Y',strtotime($tanggal1))." sampai Tanggal ".date('d-M-Y',strtotime($tanggal2));
            $data = Pembelian::whereBetween('tanggal',[$tanggal1,$tanggal2])->orderBy('created_at')->get();

            $dari = $tanggal1;
            $sampai = $tanggal2;
        } else {
            // Default hari ini
            $title = 'Laporan Pembelian (Default Hari ini)';
            $data = Pembelian::whereDay('created_at',date('d'))->orderBy('created_at')->get();

            $dari = date('Y-m-d');
            $sampai = date('Y-m-d');
        }

        // Hitung total pembelian
        $total_pembelian = $data->sum('total');
        $jumlah_transaksi = $data->count();

        return view('laporanps.cetak', compact(
            'title',
            'data',
            'dari',
            'sampai',
            'tanggal_cetak',
            'total_pembelian',
            'jumlah_transaksi'
        ));
    }
}
