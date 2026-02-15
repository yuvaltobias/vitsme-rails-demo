class Person < ApplicationRecord
  validates :solid, presence: true, uniqueness: true

  def self.find_or_create_from_omniauth(auth)
    solid = auth.extra&.raw_info&.[]("solid") || auth.uid

    find_or_create_by(solid: solid) do |person|
      person.name = auth.info.name
    end
  end
end
