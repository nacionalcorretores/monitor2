# Usar imagem leve do Python
FROM python:3.11-slim

# Definir diretório de trabalho
WORKDIR /app

# Copiar dependências primeiro (melhora cache)
COPY requirements.txt .

# Instalar dependências
RUN pip install --no-cache-dir -r requirements.txt

# Copiar o restante da aplicação
COPY . .

# Rodar o worker
CMD ["python", "monitor.py"]
