class Hotel < ApplicationRecord
  paginates_per 2
  max_pages 30
  
  has_many :reservas, dependent: :destroy

  validates :nome, :endereco, :cidade, :telefone, presence: true
end
