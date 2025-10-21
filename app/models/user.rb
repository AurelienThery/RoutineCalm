class User < ApplicationRecord
  # Devise modules
  devise :database_authenticatable, :registerable, :recoverable, :rememberable, :validatable

  has_many :emotion_entries, dependent: :destroy
  has_many :routines, dependent: :destroy
end
