class Hospede < ApplicationRecord
  has_many :reservas, dependent: :destroy

  validates :nome, :email, presence: true
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }
end
