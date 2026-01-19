class Inbound < ApplicationRecord
  has_many :inbound_line_items, dependent: :destroy

  enum :status, { pending: 0, completed: 1 }

  accepts_nested_attributes_for :inbound_line_items, allow_destroy: true

  after_commit :log_completion, on: :update

  private

  def log_completion
    return unless saved_change_to_status? && completed?

    Rails.logger.info "Inbound #{id} (#{reference_number}) was completed"
  
  end

end
