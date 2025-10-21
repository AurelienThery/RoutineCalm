class NotificationsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_notification, only: [:show, :update]

  def index
    @unread_notifications = current_user.notifications.unread.recent
    @read_notifications = current_user.notifications.read.recent.limit(15)
  end

  def show
    @notification.mark_as_read!

    # Redirection vers l'objet associé à la notification, si applicable
    if @notification.notifiable.present?
      case @notification.notifiable_type
      when "Routine"
        redirect_to routine_path(@notification.notifiable)
      when "EmotionEntry"
        redirect_to emotion_entries_path
      else
        redirect_to notifications_path
      end
    else
      redirect_to notifications_path
    end
  end

  def update
    if params[:mark_as_read].present? && params[:mark_as_read] == "true"
      @notification.mark_as_read!
    elsif params[:mark_as_read].present? && params[:mark_as_read] == "false"
      @notification.mark_as_unread!
    end

    redirect_to notifications_path
  end

  private

  def set_notification
    @notification = current_user.notifications.find(params[:id])
  end
end
