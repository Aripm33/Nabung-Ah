// 09 Tambah Tabungan (dialog). Pemilik: Anggota 2, dikerjakan Rabu.
//
// Isi: saklar Setor/Tarik (bawaan Setor), nominal, nominal cepat
// (hanya target berkala: 1x dan 2x nominal setoran berkala), tanggal
// (showDatePicker locale id, rentang tanggal mulai s.d. hari ini),
// catatan opsional, Batal dan Simpan.
//
// - Setor dinonaktifkan pada target Selesai.
// - Penarikan > saldo ditolak dengan pesan l10n.insufficientBalance.
// - Validasi dan penyimpanan lewat TransactionRepository, bukan di widget.
