require "digest"
module UsersHelper
  def gravatar_url_for(user, size: 128)
    email = user&.gravatar_email.to_s.strip.downcase
    return nil if email.blank?

    hash = Digest::SHA256.hexdigest(email)
    "https://gravatar.com/avatar/#{hash}?s=#{size.to_i}&d=404"
  end
end
