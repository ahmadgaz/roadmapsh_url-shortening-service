class Link < ApplicationRecord
  validates :short_code,
    presence: true,
    length: { maximum: 10 },
    format: { with: /\A[a-zA-Z0-9]+\z/ },
    uniqueness: true
  validate :url_http_https
  has_one :link_metric, dependent: :destroy
  after_create :create_default_metric

  private
  def create_default_metric
    create_link_metric!
  end
  def url_http_https
    uri = URI.parse url
    ok = uri.is_a?(URI::HTTP) && uri.host.present?
    errors.add :url, "must be a valid http/https URL" unless ok
  rescue URI::InvalidURIError
    errors.add :url, "must be a valid http/https URL"
  end
end
