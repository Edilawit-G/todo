class Todo < ApplicationRecord
  belongs_to :user, optional: true
  
  validates :title, presence: true
  
  # Define status values
  def self.statuses
    { pending: 0, in_progress: 1, completed: 2 }
  end
  
  # Define status getter methods
  def pending?
    status == 0
  end
  
  def in_progress?
    status == 1
  end
  
  def completed?
    status == 2
  end
  
  # Status setter methods
  def mark_as_pending
    update(status: 0)
  end
  
  def mark_as_in_progress
    update(status: 1)
  end
  
  def mark_as_completed
    update(status: 2)
  end
  
  # Human-readable status
  def status_text
    case status
    when 0 then "Pending"
    when 1 then "In Progress"
    when 2 then "Completed"
    else "Unknown"
    end
  end
  
  # Set default status to pending
  before_create :ensure_default_status
  
  private
  
  def ensure_default_status
    self.status = 0 if status.nil? # Always set to pending (0) if not specified
  end
end
