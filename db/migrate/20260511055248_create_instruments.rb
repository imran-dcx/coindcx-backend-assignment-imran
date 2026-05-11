class CreateInstruments < ActiveRecord::Migration[8.1]
  def change
    create_table :instruments do |t|
      t.string :name

      t.timestamps
    end
    add_index :instruments, :name, unique: true
  end
end
