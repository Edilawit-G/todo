class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  
  before_action :track_visit
  before_action :authenticate_user
  
  helper_method :time_ago_in_words, :time_based_greeting, :page_visits, :current_user, :logged_in?
  
  private
  
  def track_visit
    # Initialize visit tracking in session if not present
    session[:last_visited] ||= Time.current
    session[:visit_count] ||= 0
    session[:page_visits] ||= {}
    
    # Track current page visit
    current_page = "#{controller_name}##{action_name}"
    session[:page_visits][current_page] ||= 0
    session[:page_visits][current_page] += 1
    
    # Update total visit count
    session[:visit_count] += 1
    @visit_count = session[:visit_count]
    
    # Update last visited time
    @last_visited = session[:last_visited]
    session[:last_visited] = Time.current
  end
  
  def time_ago_in_words(time)
    return "just now" if time.nil?
    
    # Convert to Time object if it's a string
    time = time.is_a?(String) ? Time.parse(time) : time
    
    seconds = (Time.current - time).to_i
    
    case seconds
    when 0..59
      "just now"
    when 60..3599
      minutes = seconds / 60
      "#{minutes} #{minutes == 1 ? 'minute' : 'minutes'} ago"
    when 3600..86399
      hours = seconds / 3600
      "#{hours} #{hours == 1 ? 'hour' : 'hours'} ago"
    else
      days = seconds / 86400
      "#{days} #{days == 1 ? 'day' : 'days'} ago"
    end
  end
  
  def time_based_greeting
    current_hour = Time.current.hour
    
    case current_hour
    when 5..11
      "Good morning!"
    when 12..16
      "Good afternoon!"
    when 17..20
      "Good evening!"
    else
      "Good night!"
    end
  end
  
  def page_visits
    session[:page_visits] || {}
  end
  
  # Authentication methods
  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end
  
  def logged_in?
    !!current_user
  end
  
  def authenticate_user
    unless logged_in?
      flash[:alert] = "You must be logged in to access this page"
      redirect_to login_path
    end
  end
end
