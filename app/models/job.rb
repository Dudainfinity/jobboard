class Job < ApplicationRecord
  CATEGORIES = ["Engenharia", "Design", "Produto", "Dados", "DevOps", "Marketing"].freeze
  EMPLOYMENT_TYPES = ["CLT", "PJ", "Estágio", "Freelance"].freeze

  validates :title, :company, presence: true
  validates :category, inclusion: { in: CATEGORIES }, allow_blank: true

  # Busca textual simples (título, empresa e descrição). Em PostgreSQL daria
  # para usar full-text search; em SQLite, LIKE case-insensitive cobre bem.
  scope :search, ->(term) {
    next all if term.blank?
    q = "%#{sanitize_sql_like(term.to_s.strip)}%"
    where("title LIKE :q OR company LIKE :q OR description LIKE :q", q: q)
  }

  scope :in_category, ->(c) { c.present? ? where(category: c) : all }
  scope :in_location, ->(l) { l.present? ? where("location LIKE ?", "%#{sanitize_sql_like(l)}%") : all }
  scope :remote_only, ->(flag) { ActiveModel::Type::Boolean.new.cast(flag) ? where(remote: true) : all }
  scope :recent, -> { order(created_at: :desc) }

  def salary_range
    return "A combinar" if salary_min.blank? && salary_max.blank?
    fmt = ->(v) { "R$ #{ActiveSupport::NumberHelper.number_to_delimited(v, delimiter: '.')}" }
    [ salary_min, salary_max ].compact.map(&fmt).join(" – ")
  end

  def remote?
    remote
  end
end
