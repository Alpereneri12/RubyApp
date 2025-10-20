# Kullanıcı oluşturma
user1 = User.create!(name: "Ahmet Yilmaz", email: "ahmet@example.com")
user2 = User.create!(name: "Ayse Demir", email: "ayse@example.com")

# Ürün oluşturma
product1 = Product.create!(name: "Akilli Saat", price: 499.99, description: "Yeni nesil akilli saat")
product2 = Product.create!(name: "Kablosuz Kulaklik", price: 199.50, description: "Yüksek ses kalitesi")

# Sipariş oluşturma (user:references kullanimi)
order1 = Order.create!(user: user1, order_date: Time.now, status: 0) 
order2 = Order.create!(user: user2, order_date: 1.day.ago, status: 1) 

# Sipariş Kalemi (OrderItem) oluşturma (order ve product:references kullanimi)
OrderItem.create!(order: order1, product: product1, quantity: 1)
OrderItem.create!(order: order1, product: product2, quantity: 2)

# İnceleme (Review) oluşturma (user ve product:references kullanimi)
Review.create!(user: user1, product: product2, rating: 5, comment: "Kulakliklar harika!")
Review.create!(user: user2, product: product1, rating: 3, comment: "Saat bekledigim gibi degildi.")

puts "Veritabanına örnek veriler eklendi (5 modelin hepsi kullanıldı)."