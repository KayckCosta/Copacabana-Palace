class Hospede < ApplicationRecord
  paginates_per 2
  max_pages 30

  has_many :reservas, dependent: :destroy

  validates :nome, :email, presence: true
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }
end
