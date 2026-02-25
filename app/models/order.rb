class Order < ApplicationRecord
  has_many :order_items, dependent: :destroy

  STATUSES = %w[pending paid shipped delivered cancelled].freeze

  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :status, presence: true, inclusion: { in: STATUSES }
  validates :address_line1, :city, :state, :zip, :country, presence: true

  before_validation :set_default_status, on: :create

  scope :by_status, ->(status) { where(status: status) }
  scope :recent, -> { order(created_at: :desc) }

  def calculate_total!
    update!(total: order_items.sum { |item| item.quantity * item.unit_price })
  end

  private

  def set_default_status
    self.status ||= "pending"
  end
end
