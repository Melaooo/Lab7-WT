class Pet < ApplicationRecord
    belongs_to :owner
    has_many :appointments
    has_one_attached :photo

    validates :name, presence: true
    validates :species, presence: true, inclusion: { in: %w[dog cat rabbit bird reptile other] }
    validates :date_of_birth, presence: true
    validate :date_of_birth_cannot_be_in_future
    validates :weight, numericality: { greater_than: 0 }, presence: true
    validates :owner_id, presence: true
    validate :acceptable_photo

    private

    def date_of_birth_cannot_be_in_future
        return if date_of_birth.blank?

        if date_of_birth > Date.today
            errors.add(:date_of_birth, "Cannot be in the future")
        end
    end
    
    before_save :capitalize_name
    def capitalize_name
        self.name = name.capitalize
    end
    
    scope :by_species, ->(species) {
        where(species: species)
    }

    def acceptable_photo
        return unless photo.attached?

        unless photo.content_type.in?(%w[image/jpeg image/png image/webp])
            errors.add(:photo, "must be a JPEG, PNG, or WebP")
        end

        if photo.byte_size > 5.megabytes
            errors.add(:photo, "must be smaller than 5 MB")
        end
    end

end