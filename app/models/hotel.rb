class Hotel < ApplicationRecord
  has_many :reservas, dependent: :destroy

  validates :nome, :endereco, :cidade, :telefone, presence: true
end
