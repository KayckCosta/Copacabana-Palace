class CreateReservas < ActiveRecord::Migration[8.1]
  def change
    create_table :reservas do |t|
      t.references :hotel, null: false, foreign_key: true
      t.references :hospede, null: false, foreign_key: true
      t.date :checkin
      t.date :checkout

      t.timestamps
    end
  end
end
