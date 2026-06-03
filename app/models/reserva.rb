class Reserva < ApplicationRecord
  belongs_to :hotel
  belongs_to :hospede

  validates :quarto_num, :checkin, :checkout, :numeropessoas, presence: true
  validates :numeropessoas, numericality: { only_integer: true, greater_than: 0 }
  validates :checkout, comparison: { greater_than: :checkin }, if: -> { checkin.present? && checkout.present? }
end
