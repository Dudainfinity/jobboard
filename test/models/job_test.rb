require "test_helper"

class JobTest < ActiveSupport::TestCase
  setup do
    @rails = Job.create!(title: "Dev Rails", company: "Acme", location: "São Paulo", category: "Engenharia", employment_type: "CLT", remote: false)
    @go = Job.create!(title: "Dev Go", company: "CloudCo", location: "Remoto", category: "Engenharia", employment_type: "PJ", remote: true)
    @design = Job.create!(title: "Designer", company: "Pixel", location: "Rio", category: "Design", employment_type: "CLT", remote: false)
  end

  test "exige título e empresa" do
    assert_not Job.new(title: "", company: "").valid?
  end

  test "busca por termo no título, empresa ou descrição" do
    assert_includes Job.search("Rails"), @rails
    assert_not_includes Job.search("Rails"), @go
    assert_includes Job.search("CloudCo"), @go
  end

  test "busca em branco retorna todas" do
    assert_equal Job.count, Job.search("").count
  end

  test "filtra por categoria" do
    assert_equal [ @design ], Job.in_category("Design").to_a
  end

  test "filtra por localização" do
    assert_includes Job.in_location("Remoto"), @go
    assert_not_includes Job.in_location("Remoto"), @rails
  end

  test "filtra apenas remotas" do
    assert_equal [ @go ], Job.remote_only("true").to_a
    assert_equal Job.count, Job.remote_only(nil).count
  end

  test "scopes combinam (busca + filtro)" do
    result = Job.search("Dev").in_category("Engenharia").remote_only("true")
    assert_equal [ @go ], result.to_a
  end

  test "faixa salarial formatada" do
    job = Job.new(salary_min: 9000, salary_max: 14000)
    assert_equal "R$ 9.000 – R$ 14.000", job.salary_range
    assert_equal "A combinar", Job.new.salary_range
  end
end
