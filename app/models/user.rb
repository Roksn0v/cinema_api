class User < ApplicationRecord
  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
  validates :password, presence: true

 def self.ransackable_attributes(auth_object = nil)
    [ "created_at", "email", "id", "id_value", "name", "password", "updated_at" ]
  end
end
