class TestEmailsController < ApplicationController
  def index
    # Show information about available test emails
  end

  def send_sample
    TestMailer.sample_email(to: params[:to] || 'recipient@example.com').deliver_now
    redirect_to letter_opener_web_path, notice: 'Sample email sent!'
  end

  def send_attachment
    TestMailer.email_with_attachment(to: params[:to] || 'recipient@example.com').deliver_now
    redirect_to letter_opener_web_path, notice: 'Email with attachment sent!'
  end

  def send_rich
    TestMailer.rich_email(to: params[:to] || 'recipient@example.com').deliver_now
    redirect_to letter_opener_web_path, notice: 'Rich email sent!'
  end

  private

  def letter_opener_web_path
    '/letter_opener'
  end
end
