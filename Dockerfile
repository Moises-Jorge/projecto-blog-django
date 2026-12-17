FROM python:3.11.3-alpine3.18
LABEL mantainer="moisesjorge30@gmail.com"

# Essa variavel de ambiente eh usada para controlar se o python deve gravar arquivos de bytecode (.pyc) no disco. 1 = Nao, 0 = Sim
ENV PYTHONDONTWRITEBYTECODE=1
# Define que a saida do Python sera exibida imediatamente no console
# outros dispositivos de saida, sem ser armazenada em buffer. Em resumo, voce vera os outputs do python em tempo real
ENV PYTHONUNBUFFERED=1

# Copia a pasta "django_app" e "scripts" para dentro do container
COPY django_app django_app
COPY scripts scripts

# Entra na pasta da aplicacao (django_app) no container
WORKDIR /django_app

# A porta 8000 estara disponivel/exposta para conexoes externas ao container. Eh a porta que vamos usar o Django
EXPOSE 8000

# RUN executa comandos em shell dentro do container para construir a imagem. O resultado da execucao do comando eh armazenado no sistema de arquivos da imagem como uma nova camada.
# Agrupar os comandos em um unico RUN pode reduzir a quantidade de camadas da imagem e torna-la mais eficiente.
RUN python -m venv /.venv && \
	/.venv/bin/pip install --upgrade pip && \
	/.venv/bin/pip install --no-cache-dir -r /django_app/requirements.txt && \
	adduser --disabled-password --no-create-home duser && \
	mkdir -p /data/web/static && \
	mkdir -p /data/web/media && \
	chown -R duser:duser /.venv && \
	chown -R duser:duser /data/web/static && \
	chown -R duser:duser /data/web/media && \
	chmod -R 755 /data/web/static && \
	chmod -R 755 /data/web/media && \
	chmod -R +x /scripts

# Adiciona a pasta scripts e .venv/bin no $PATH (caminho onde se encontram os executaveis de cada comando) do container. Dessa forma nao vai ser necessario ativar o ambiente virtual do python para executar os comandos python.
ENV PATH="/scripts:/.venv/bin:$PATH"

# Muda o usuario para "duser"
USER duser

# Executa o arquivo scripts/commands.sh
CMD [ "commands.sh" ]
