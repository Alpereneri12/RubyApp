# Bu, 'ana_sayfa.feature' dosyasındaki Türkçe adımları
# Ruby koduna çeviren dosyadır.

# "Diyelim ki bir ziyaretçi ana sayfayı ziyaret ettiğinde"
Diyelimki('bir ziyaretçi ana sayfayı ziyaret ettiğinde') do
  # Bu kod, Capybara (Cucumber'ın kullandığı test aracı)
  # kullanarak ana sayfayı ('/') ziyaret eder.
  visit '/'
end

# "O zaman ekranda "..." yazısını görmelidir"
Ozaman('ekranda {string} yazısını görmelidir') do |beklenen_metin|
  # Bu kod, o anki sayfada
  # (string olarak gelen) 'beklenen_metin'in olup olmadığını kontrol eder.
  expect(page).to have_content(beklenen_metin)
end