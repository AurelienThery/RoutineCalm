class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Relations avec les autres modèles
  has_many :emotion_entries, dependent: :destroy
  has_many :routines, dependent: :destroy
end
