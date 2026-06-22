Job.delete_all

jobs = [
  ["Engenheiro(a) de Software Backend", "TechNova", "São Paulo, SP", "Engenharia", "CLT", false, 9000, 14000,
   "Desenvolvimento de APIs em Ruby on Rails, modelagem de dados e testes automatizados. Experiência com PostgreSQL e Sidekiq."],
  ["Desenvolvedor(a) Go Pleno", "CloudForge", "Remoto", "Engenharia", "PJ", true, 12000, 18000,
   "Construção de serviços de alta concorrência em Go. Microsserviços, gRPC e Kubernetes. Foco em performance."],
  ["Pessoa Engenheira DevOps", "InfraCloud", "Remoto", "DevOps", "CLT", true, 11000, 16000,
   "Automação de pipelines CI/CD, infraestrutura como código com Terraform e observabilidade com Prometheus/Grafana."],
  ["Designer de Produto (UX/UI)", "Pixelaria", "Rio de Janeiro, RJ", "Design", "CLT", false, 7000, 11000,
   "Pesquisa com usuários, wireframes, protótipos no Figma e handoff para o time de engenharia."],
  ["Cientista de Dados", "DataPeak", "Belo Horizonte, MG", "Dados", "CLT", false, 10000, 15000,
   "Modelos preditivos, análise exploratória e pipelines de dados. Python, Pandas e SQL avançado."],
  ["Product Manager", "LaunchLab", "Remoto", "Produto", "CLT", true, 13000, 20000,
   "Definição de roadmap, priorização e descoberta de produto junto a engenharia e design."],
  ["Engenheiro(a) Frontend React", "Webly", "Curitiba, PR", "Engenharia", "PJ", false, 8000, 13000,
   "Interfaces ricas com React, acessibilidade e performance. Integração com APIs REST e GraphQL."],
  ["Analista de Dados Júnior", "MetricaBI", "Remoto", "Dados", "Estágio", true, 2500, 3500,
   "Construção de dashboards, limpeza de dados e relatórios. Ótima oportunidade para começar na área."],
  ["SRE Sênior", "UptimeOne", "São Paulo, SP", "DevOps", "CLT", false, 16000, 24000,
   "Confiabilidade de sistemas em escala, SLOs, resposta a incidentes e automação."],
  ["Growth Marketing", "ScaleUp", "Remoto", "Marketing", "PJ", true, 6000, 10000,
   "Aquisição de usuários, experimentos de growth e análise de funil de conversão."],
  ["Engenheiro(a) de Plataforma", "CoreSystems", "Remoto", "Engenharia", "CLT", true, 14000, 21000,
   "Ferramentas internas, developer experience e padronização de serviços."],
  ["Designer Gráfico", "Studio Criativo", "Florianópolis, SC", "Design", "Freelance", false, 4000, 7000,
   "Criação de identidade visual, peças para redes sociais e materiais de marca."]
]

jobs.each do |t, c, loc, cat, type, remote, smin, smax, desc|
  Job.create!(title: t, company: c, location: loc, category: cat,
              employment_type: type, remote: remote, salary_min: smin, salary_max: smax,
              description: desc)
end

puts "Vagas: #{Job.count}"
