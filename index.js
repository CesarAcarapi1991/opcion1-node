const express = require('express');
const app = express();

// Puerto configurable desde variable de entorno o por defecto 3000
const PORT = process.env.PORT || 3000;

// Datos simulados
const usuarios = [
  { id: 1, nombre: 'Cesar Alejandro', rol: 'Analista Programador' },
  { id: 2, nombre: 'María Fernanda', rol: 'Diseñadora UX' },
  { id: 3, nombre: 'Luis Alberto', rol: 'DevOps' }
];

// Endpoint Bienvenida
app.get('/', (req, res) => {
  res.send('¡Bienvenido a Node.js y Express, saludos Cesar!');
});

// Endpoint listado de usuarios
app.get('/api/listado_usuarios', (req, res) => {
  res.json(usuarios);
});

// Endpoint para obtener usuario por ID
app.get('/api/usuario/:id', (req, res) => {
  const id = parseInt(req.params.id);
  const usuario = usuarios.find(u => u.id === id);

  if (usuario) {
    res.json(usuario);
  } else {
    res.status(404).json({ mensaje: 'Usuario no encontrado' });
  }
});

app.listen(PORT, () => {
  console.log(`Servidor escuchando en el puerto ${PORT}`);
});
