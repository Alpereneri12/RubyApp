# ==================================================
# TDD (Test-Driven Development) Öğretici Örnek
# ==================================================
# Bu dosya, TDD metodolojisinin "Red-Green" (Kırmızı-Yeşil) 
# akışını öğretmek için oluşturulmuştur.
#
# Senaryo: Greeter sınıfı ve greet metodunu oluşturmak
# ==================================================

# --- KÜTÜPHANELER ---
# Ruby'nin dahili test kütüphanesi olan Minitest'i dahil et
require 'minitest/autorun'

# ==================================================
# --- AŞAMA 1: TEST (KIRMIZI) ---
# ==================================================
# TDD'nin ilk adımı: Önce testi yaz
#
# Bu aşamada, henüz var olmayan bir sınıf ve metot için test yazıyoruz.
# Testi çalıştırdığımızda BAŞARISIZ (KIRMIZI) olacak.
# Bu tam olarak istediğimiz şeydir, çünkü amacımız "red" (kırmızı) aşamasını
# görmektir.
#
# NOT: Şu anda Greeter sınıfı henüz tanımlı değil. Bu yüzden testi çalıştırırsak
# "uninitialized constant Greeter (NameError)" hatası alacağız.
# Bu, TDD'deki "KIRMIZI" aşamadır.
# ==================================================

# TestGreeter adında bir test sınıfı oluştur
# Bu sınıf, Minitest::Test'ten miras alır
class TestGreeter < Minitest::Test

  # test_greeter_can_greet adında bir test metodu tanımla
  # NOT: Test metodlarının 'test_' ile başlaması gerekir
  def test_greeter_can_greet
    # Greeter sınıfının bir örneğini oluştur
    greeter = Greeter.new
    
    # greet metodunu çağır ve sonucu sakla
    result = greeter.greet
    
    # Sonucun "Hello, Student!" olup olmadığını kontrol et
    # assert_equal, iki değerin eşit olup olmadığını test eder
    assert_equal "Hello, Student!", result
  end

end

# ==================================================
# --- AŞAMA 2: KOD (YEŞİL) ---
# ==================================================
# TDD'nin ikinci adımı: Testi geçecek minimum kodu yaz
#
# Bu aşamada, yukarıdaki testi "başarılı" (YEŞİL) hale getirecek
# minimum kodu yazıyoruz.
#
# NOT: Bu kodu eklediğimizde, test artık başarılı olacak ve 
# TDD döngüsünü (Kırmızı -> Yeşil) tamamlamış olacağız.
# ==================================================

# Greeter adında bir sınıf tanımla
class Greeter

  # greet adında bir metot tanımla
  def greet
     "Hello, Student!" #metnini döndür
    return "Hello, Student!"
  end

end

# ==================================================
# --- NASIL ÇALIŞTIRILIR? ---
# ==================================================
# Bu dosyayı terminalden çalıştırmak için:
#
#   ruby main.rb
#
# Çıktıda şu şekilde bir sonuç görmelisiniz:
#   
#   Run options: --seed 12345
#
#   # Running:
#
#   .
#
#   Finished in 0.000234s, 4273.5043 runs/s, 4273.5043 assertions/s.
#   1 runs, 1 assertions, 0 failures, 0 errors, 0 skips
#
# Bu, testin BAŞARILI (YEŞİL) olduğunu gösterir.
#
# NOT: Eğer "0 failures, 0 errors" görüyorsanız, TDD döngüsünü
# başarıyla tamamladınız demektir!
# ==================================================

