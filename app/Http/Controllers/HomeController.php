<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\pembelian;
use App\Models\Barang;
use App\Models\Suplier;
use App\Models\BarangLelang;
use App\Models\Lelang;
use App\Models\Penawaran;
use App\Models\User;
use App\Models\Penghapusan;

class HomeController extends Controller
{
    /**
     * Create a new controller instance.
     *
     * @return void
     */
    public function __construct()
    {
        $this->middleware('auth');
    }

    /**
     * Show the application dashboard.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        $barang = Barang::all()->count();
        $pembelian = Pembelian::all()->count();
        $penawaran = Penawaran::all()->count();
        $lelang = Lelang::all()->count();
        $penghapusan = Penghapusan::all()->count();
        $suplier = Suplier::all()->count();
        $baranglelang = BarangLelang::all()->count();
        $user = User::all()->count();
        // dd($baranglelang);
        return view('home', compact('barang', 'pembelian', 'penawaran', 'lelang', 'penghapusan', 'suplier', 'baranglelang', 'user'));
    }

    public function barangs()
    {
        // $barangs = Barang::all();

        return view('barangs.index');
    }

    public function pembelians()
    {
        return view('pembelians.index');
    }
}
