class CreateHospedes < ActiveRecord::Migration[8.1]
  def change
    create_table :hospedes do |t|
      t.string :nome
      t.string :telefone
      t.string :email

      t.timestamps
    end
  end
end
