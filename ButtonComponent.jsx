import React from 'react';

const ButtonComponent = ({ onClick, children, disabled = false }) => {
  return (
    <button onClick={onClick} disabled={disabled} data-testid="button-component">
      {children}
    </button>
  );
};

export default ButtonComponent;