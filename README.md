# Gateway e descoberta de serviços Clin+

Requer Java 21. Execute, em terminais separados, nesta ordem:

Para subir tudo via Docker, execute `docker compose up --build -d` **na pasta
raiz do workspace**, conforme `README.md` e `compose.yaml` dessa pasta.

1. Nesta pasta: `.\gradlew.bat :eureka-server:bootRun` (Eureka: http://localhost:8761)
2. Em `TEDUND2ADSNOTT1GR4_USERService/api`: `.\mvnw.cmd spring-boot:run` (usuário: 8081)
3. Em `clinica-paciente-service/clinica-paciente-service`: `.\gradlew.bat bootRun` (paciente: 8082)
4. Em `clinica-atendimento-service/clinica-atendimento-service`: `.\gradlew.bat bootRun` (atendimento: 8083)
5. Nesta pasta: `.\gradlew.bat bootRun` (gateway: http://localhost:8080)

Use a URL do gateway para `/api/auth/**`, `/api/usuario/**`,
`/api/pacientes/**`, `/api/prontuarios/**`, `/api/agendamentos/**` e
`/api/atendimentos/**`. O gateway encaminha a requisição e seu cabeçalho
`Authorization: Bearer <token>` para o serviço registrado no Eureka.
Se o Eureka não estiver disponível, o gateway não consegue localizar os serviços.

Cada serviço usa seu próprio banco H2 persistente na pasta `data/` do respectivo
projeto. O serviço de usuário é a origem dos perfis: cadastre perfis e usuários
no banco dele; o nome do perfil (`ADMINISTRADOR`, `USUARIO` ou `COLABORADOR`)
é enviado no JWT no login. Depois de mudar o perfil, faça login novamente para
obter um token atualizado. Os serviços de paciente e atendimento não compartilham
as tabelas de usuário nem o banco de dados. Configure a mesma variável
`JWT_SECRET` (mínimo 32 bytes) em todos os serviços ao substituir a chave de
desenvolvimento. Não exponha a chave padrão em produção.
