class List < ApplicationRecord
	# A list owns its bookmarks, but movies can be shared with other lists.
	has_many :bookmarks, dependent: :destroy
	has_many :movies, through: :bookmarks

	# Each watch list has one optional image uploaded through Active Storage.
	has_one_attached :cover

	validates :name, presence: true, uniqueness: true
end
