<?php

namespace App\Http\Controllers;

use App\Http\Requests\CreateBarangRequest;
use App\Http\Requests\UpdateBarangRequest;
use App\Repositories\BarangRepository;
use App\Http\Controllers\AppBaseController;
use Illuminate\Http\Request;
use App\Models\Detail_pembelian;
use App\Models\Barang;
use Illuminate\Support\Str;
use Flash;
use Response;
use Carbon;

class BarangController extends AppBaseController
{
    /** @var  BarangRepository */
    private $barangRepository;

    public function __construct(BarangRepository $barangRepo)
    {
        $this->barangRepository = $barangRepo;
    }

    /**
     * Display a listing of the Barang.
     *
     * @param Request $request
     *
     * @return Response
     */
    public function index(Request $request)
    {
        $barangs = $this->barangRepository->all();
        // dd($barangs[0]);
        
        return view('barangs.index')
            ->with('barangs', $barangs);
    }

    /**
     * Show the form for creating a new Barang.
     *
     * @return Response
     */
    public function create()
    {
        return view('barangs.create');
    }

    /**
     * Store a newly created Barang in storage.
     *
     * @param CreateBarangRequest $request
     *
     * @return Response
     */
    public function store(Request $request)
    {
        $barangs = new Barang();
        // dd($request);

        $file = $request->file('file');
                $extension = $file->getClientOriginalExtension();

                $nmfile = Str::uuid().".".$extension;
                $path = $request->file('file')->storeAs(
                    'barang',$nmfile, 'data'
                );
                $barangs->gambar = $nmfile;
                $barangs->nama = $request->nama;
                $barangs->stok = $request->stok;
                $barangs->umur_penyusutan = $request->umur_penyusutan;
                $barangs->harga = $request->harga;
                $barangs->save();

        Flash::success('Barang saved successfully.');

        return redirect(route('barangs.index'));
    }

    /**
     * Display the specified Barang.
     *
     * @param int $id
     *
     * @return Response
     */
    public function show($id)
    {
        $mytime = Carbon\Carbon::now();
        $barang = $this->barangRepository->find($id);
        $det = \App\Models\Detail_pembelian::where('barangs_id',$id)->get();

        if (empty($barang)) {
            Flash::error('Barang not found');

            return redirect(route('barangs.index'));
        }

        return view('barangs.show',compact('barang','det','mytime'));
    }

    /**
     * Show the form for editing the specified Barang.
     *
     * @param int $id
     *
     * @return Response
     */
    public function edit($id)
    {
        $barang = $this->barangRepository->find($id);

        if (empty($barang)) {
            Flash::error('Barang not found');

            return redirect(route('barangs.index'));
        }

        return view('barangs.edit')->with('barang', $barang);
    }

    /**
     * Update the specified Barang in storage.
     *
     * @param int $id
     * @param UpdateBarangRequest $request
     *
     * @return Response
     */
    public function update($id, UpdateBarangRequest $request)
    {
        $barang = $this->barangRepository->find($id);
        // dd($request);

        if (empty($barang)) {
            Flash::error('Barang not found');

            return redirect(route('barangs.index'));
        }

        // dd($request);
        // $barang = $this->barangRepository->update($request->all(), $id);
        $file = $request->file('file');
        $extension = $file->getClientOriginalExtension();

        $nmfile = Str::uuid().".".$extension;
        $path = $request->file('file')->storeAs(
            'barang',$nmfile, 'data'
        );
        $barang = Barang::find($id);
        $barang->nama = $request->nama;
        $barang->umur_penyusutan = $request->umur_penyusutan;
        $barang->gambar = $nmfile;
        $barang->save();

        Flash::success('Barang updated successfully.');

        return redirect(route('barangs.index'));
    }

    /**
     * Remove the specified Barang from storage.
     *
     * @param int $id
     *
     * @throws \Exception
     *
     * @return Response
     */
    public function destroy($id)
    {
        $barang = $this->barangRepository->find($id);

        if (empty($barang)) {
            Flash::error('Barang not found');

            return redirect(route('barangs.index'));
        }

        $this->barangRepository->delete($id);

        Flash::success('Barang deleted successfully.');

        return redirect(route('barangs.index'));
    }
}
