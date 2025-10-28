import React from 'react';

const MyComponent = ({ title = 'Default Title', description = 'Default Description' }) => {
  return (
    <div>
      <h1>Hello World</h1>
      <h2>{title}</h2>
      <p>{description}</p>
    </div>
  );
};

export default MyComponent;