class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :email, null: false, index: { unique: true }
      t.string :gravatar_email
      t.string :encrypted_password, null: false, default: ""
      t.string :username, null: false, index: { unique: true }
      t.string :note, default: ""
      # Rememberable
      t.datetime :remember_created_at
      t.datetime :last_seen

      t.timestamps
    end
  end
end
