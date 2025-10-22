import React from 'react';

const MyComponent = ({ title, description }) => {
  return (
    <div className="my-component" data-testid="my-component-container">
      <h1>{title}</h1>
      <p>{description}</p>
    </div>
  );
};

export default MyComponent;