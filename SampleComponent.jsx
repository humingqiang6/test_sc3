import React from 'react';

const SampleComponent = ({ title, children }) => {
  return (
    <div className="sample-component">
      <h1>{title}</h1>
      <p>{children}</p>
    </div>
  );
};

export default SampleComponent;