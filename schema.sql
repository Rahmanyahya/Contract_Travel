-- Schema Database untuk Web Travel Berbasis Odoo
-- Dibuat untuk mendukung fitur pemesanan, manajemen jadwal, armada, driver, dan pembayaran
-- Database: PostgreSQL (default Odoo)

-- Tabel untuk menyimpan data pengguna (Customer, Admin, Driver)
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) UNIQUE,
    password_hash VARCHAR(255) NOT NULL, -- Enkripsi kata sandi menggunakan bcrypt
    role VARCHAR(20) NOT NULL CHECK (role IN ('customer', 'admin', 'driver')), -- Peran pengguna
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabel untuk menyimpan data armada
CREATE TABLE fleets (
    id SERIAL PRIMARY KEY,
    fleet_name VARCHAR(100) NOT NULL,
    license_plate VARCHAR(20) UNIQUE NOT NULL,
    vehicle_type VARCHAR(50) NOT NULL, -- Contoh: Bus, Van, Minibus
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabel untuk menyimpan data driver
CREATE TABLE drivers (
    id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(id) ON DELETE CASCADE, -- Relasi ke tabel users
    license_number VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabel untuk menyimpan kota (asal dan tujuan)
CREATE TABLE cities (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabel untuk menyimpan jadwal travel
CREATE TABLE schedules (
    id SERIAL PRIMARY KEY,
    origin_city_id INTEGER REFERENCES cities(id) ON DELETE RESTRICT,
    destination_city_id INTEGER REFERENCES cities(id) ON DELETE RESTRICT,
    departure_time TIMESTAMP NOT NULL,
    fleet_id INTEGER REFERENCES fleets(id) ON DELETE RESTRICT,
    driver_id INTEGER REFERENCES drivers(id) ON DELETE RESTRICT,
    price DECIMAL(10, 2) NOT NULL,
    discount DECIMAL(10, 2) DEFAULT 0.00, -- Diskon (opsional)
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabel untuk menyimpan pemesanan
CREATE TABLE bookings (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE, -- Pelanggan yang memesan
    schedule_id INTEGER REFERENCES schedules(id) ON DELETE RESTRICT,
    pickup_location TEXT NOT NULL, -- Alamat penjemputan
    passenger_count INTEGER NOT NULL CHECK (passenger_count > 0),
    total_price DECIMAL(10, 2) NOT NULL, -- Harga setelah diskon
    status VARCHAR(20) NOT NULL CHECK (status IN ('pending', 'confirmed', 'completed', 'cancelled')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabel untuk menyimpan data pembayaran
CREATE TABLE payments (
    id SERIAL PRIMARY KEY,
    booking_id INTEGER UNIQUE REFERENCES bookings(id) ON DELETE CASCADE,
    amount DECIMAL(10, 2) NOT NULL,
    proof_image_url VARCHAR(255), -- URL bukti pembayaran
    status VARCHAR(20) NOT NULL CHECK (status IN ('pending', 'confirmed', 'rejected')),
    rejection_reason TEXT, -- Alasan penolakan (opsional)
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabel untuk menyimpan konfirmasi penjemputan oleh driver
CREATE TABLE pickup_confirmations (
    id SERIAL PRIMARY KEY,
    booking_id INTEGER REFERENCES bookings(id) ON DELETE CASCADE,
    driver_id INTEGER REFERENCES drivers(id) ON DELETE RESTRICT,
    status VARCHAR(20) NOT NULL CHECK (status IN ('picked_up', 'not_picked_up')),
    reason TEXT, -- Alasan jika tidak dijemput
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabel untuk menyimpan notifikasi (untuk driver)
CREATE TABLE notifications (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE, -- Penerima notifikasi (driver)
    type VARCHAR(50) NOT NULL, -- Contoh: new_schedule, pickup_confirmation
    message TEXT NOT NULL,
    is_read BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Indeks untuk meningkatkan performa pencarian
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_role ON users(role);
CREATE INDEX idx_schedules_origin_destination ON schedules(origin_city_id, destination_city_id);
CREATE INDEX idx_schedules_departure_time ON schedules(departure_time);
CREATE INDEX idx_bookings_user_id ON bookings(user_id);
CREATE INDEX idx_bookings_schedule_id ON bookings(schedule_id);
CREATE INDEX idx_payments_booking_id ON payments(booking_id);
CREATE INDEX idx_pickup_confirmations_booking_id ON pickup_confirmations(booking_id);

-- Komentar untuk dokumentasi
COMMENT ON TABLE users IS 'Menyimpan data pengguna (Customer, Admin, Driver)';
COMMENT ON TABLE fleets IS 'Menyimpan data armada (kendaraan)';
COMMENT ON TABLE drivers IS 'Menyimpan data driver, terkait dengan tabel users';
COMMENT ON TABLE cities IS 'Menyimpan daftar kota untuk asal dan tujuan';
COMMENT ON TABLE schedules IS 'Menyimpan jadwal travel';
COMMENT ON TABLE bookings IS 'Menyimpan data pemesanan oleh pelanggan';
COMMENT ON TABLE payments IS 'Menyimpan data pembayaran untuk pemesanan';
COMMENT ON TABLE pickup_confirmations IS 'Menyimpan konfirmasi penjemputan oleh driver';
COMMENT ON TABLE notifications IS 'Menyimpan notifikasi untuk driver';