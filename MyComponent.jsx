import React from 'react';

const MyComponent = ({ title, children }) => {
  return (
    <div className="my-component" data-testid="my-component">
      <h1 data-testid="my-component-title">{title}</h1>
      <div data-testid="my-component-children">{children}</div>
    </div>
  );
};

export default MyComponent;