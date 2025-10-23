import React from 'react';

const SampleComponent = ({ title, children }) => {
  return (
    <div className="sample-component" data-testid="sample-component">
      <h1>{title}</h1>
      <div className="content">{children}</div>
    </div>
  );
};

export default SampleComponent;