class CreateAttendances < ActiveRecord::Migration[7.1]
  def change
    create_table :attendances do |t|
      t.string :name
      t.string :email
      t.string :tel
      t.boolean :attendant

      t.timestamps
    end
  end
end
