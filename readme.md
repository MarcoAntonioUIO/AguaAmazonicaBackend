Iniciar PostgreSQL
Primero vamos a levantar el servicio. Ejecuta:

sudo systemctl status postgresql

Si está detenido, ejecuta:

sudo systemctl start postgresql

curl -i http://localhost:3000/api/v1/health

inicio de sesion 

POST /api/v1/auth/login

credenciales administrador 

correo 
carlos.mendoza@aguapuradelvalle.com
contraseña 
Password123!

peticion para solicitar token :

curl -s -X POST http://localhost:3000/api/v1/auth/login   -H "Content-Type: application/json"   -d '{"email":"carlos.mendoza@aguapuradelvalle.com","password":"Password123!"}' | jq


