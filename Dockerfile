# 1. FROM: Define a imagem base. É a primeira camada.
FROM python:3.9-slim

# 2. ENV: Define variáveis de ambiente que estarão disponíveis no container.
ENV APP_ENV=Producao \
    APP_PORT=5000

# 3. WORKDIR: Cria e define o diretório de trabalho padrão dentro do container.
WORKDIR /app

# 4. COPY: Copia arquivos do seu computador (host) para o container.
# Copiamos apenas os requisitos primeiro para aproveitar o "cache" do Docker.
COPY requirements.txt .

# 5. RUN: Executa comandos durante a CONSTRUÇÃO da imagem.
RUN pip install --no-cache-dir -r requirements.txt

# 6. ADD: Similar ao COPY, mas tem "superpoderes" (pode baixar de URLs ou extrair arquivos .tar).
# Aqui, estamos baixando um arquivo de licença de exemplo direto da internet para dentro do container.
ADD https://raw.githubusercontent.com/moby/moby/master/LICENSE /app/LICENSE.txt

# 7. COPY: Agora copiamos o código-fonte da aplicação.
COPY src/ /app/src/

# 8. EXPOSE: Sinaliza qual porta o container vai escutar. É uma documentação, não publica a porta automaticamente.
EXPOSE 5000

# 9. ENTRYPOINT: Define o executável principal do container. O container foi feito para rodar o Python.
ENTRYPOINT ["python"]

# 10. CMD: Fornece os argumentos padrão para o ENTRYPOINT. 
# Se o usuário não passar nada ao rodar o container, ele executará "python src/app.py".
CMD ["src/app.py"]