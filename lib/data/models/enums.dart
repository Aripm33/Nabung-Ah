/// Nilai enum disimpan ke SQLite memakai `.name` dan dibaca lagi dengan
/// `Enum.values.byName(...)`. Nama-nama ini mengikuti PRD bagian 8,
/// jadi jangan diganti tanpa migrasi database.

/// Jenis target: Nabung Biasa atau Nabung Berkala. Terkunci setelah dibuat.
enum GoalType { ordinary, recurring }

/// Berjalan, Selesai, atau Arsip.
enum GoalStatus { active, completed, archived }

/// Jadwal Nabung Berkala. Satuan estimasi mengikuti jadwal (hari, minggu, bulan).
enum Frequency { daily, weekly, monthly }

/// Setoran atau penarikan.
enum TransactionType { deposit, withdrawal }
