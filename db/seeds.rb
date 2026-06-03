# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

hotel = Hotel.find_or_create_by!(nome: "Hotel Central") do |h|
  h.endereco = "Rua das Palmeiras, 123"
  h.cidade = "Lisboa"
  h.telefone = "+351 21 000 0000"
end

hospede = Hospede.find_or_create_by!(email: "ana.silva@example.com") do |p|
  p.nome = "Ana Silva"
  p.telefone = "+351 91 234 5678"
  p.pais = "Portugal"
  p.cidade = "Porto"
end

Reserva.find_or_create_by!(hotel: hotel, hospede: hospede, quarto_num: 101, checkin: Date.today + 7, checkout: Date.today + 10) do |r|
  r.regime = "PA"
  r.numeropessoas = 2
  r.status = "confirmada"
end
