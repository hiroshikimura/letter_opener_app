class TestMailer < ApplicationMailer
  default from: 'noreply@letteropener.test'

  def sample_email(to: 'recipient@example.com')
    @greeting = "Hello!"
    @message = "This is a sample email sent through Letter Opener."

    mail(to: to, subject: 'Sample Email from Letter Opener App')
  end

  def email_with_attachment(to: 'recipient@example.com')
    @greeting = "Hello!"
    @message = "This email includes an attachment."

    attachments['sample.txt'] = 'This is a sample attachment file content.'

    mail(to: to, subject: 'Email with Attachment')
  end

  def rich_email(to: 'recipient@example.com')
    @greeting = "Hello!"
    @items = ['Item 1', 'Item 2', 'Item 3']

    mail(to: to, subject: 'Rich HTML Email')
  end
end
