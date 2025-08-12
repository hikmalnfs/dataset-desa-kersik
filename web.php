// Tambahkan route untuk pembatalan lelang
Route::post('lelangs/{id}/cancel', [LelangController::class, 'cancel'])->name('lelangs.cancel');
