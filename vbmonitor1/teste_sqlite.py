import sqlite3

# caminho do banco (arquivo .db)
# aqui você pode conectar o banco para fazer um teste
conn = sqlite3.connect("vbmonitor.db")

cursor = conn.cursor()

print("Conectado com sucesso!")

conn.close()
