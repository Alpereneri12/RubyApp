class PagesController < ApplicationController

  # GET / (Ana sayfa)
  def home
    render plain: "Merhaba, Rails!"
  end

  # YENİ EKLENECEK METOT:
  # POST /greet
  def greet
    # Postman'den gönderilen JSON verisini oku
    # (Örn: { "name": "Alperen" })
    name = params[:name]

    # Cevap olarak yeni bir JSON döndür
    render json: { message: "Merhaba, #{name}! POST isteğin başarıyla alındı." }
  end

end