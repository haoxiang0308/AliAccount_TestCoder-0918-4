import React from 'react';

const GreetingComponent = ({ name = 'Usuario', greeting = 'Hola' }) => {
  return (
    <div>
      <h1>{greeting}, {name}!</h1>
      <p>¡Bienvenido a nuestra aplicación!</p>
    </div>
  );
};

export default GreetingComponent;