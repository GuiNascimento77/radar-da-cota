# Atualização automática e recuperação

O GitHub Actions roda às segundas (cron às 06h em Brasília). Para atualizar manualmente, use **Actions → Atualizar o radar → Run workflow** na branch `main`. Se `gerar` falhar, `publicar` é pulado; a última publicação não é substituída.

Em [7 de dezembro de 2026](https://github.com/GuiNascimento77/radar-da-cota/actions/runs/47934009498), o Maven Central devolveu HTTP 429 ao resolver `maven-resources-plugin:3.4.0`, antes dos testes. O aviso sobre o runtime Node 20 das actions era separado do 429. Se o limite persistir, aguarde antes de rodar novamente. Para outros erros, confira o primeiro passo que falhou no job.

Em um ambiente com JDK 21 e Maven, rode `mvn -B -ntp verify`. Para verificar a saída sem consultar a Câmara, rode `java -jar target/radar-da-cota.jar --demo --saida site`. A demo gera `index.html`, `dados.json` e `alertas.json`.
