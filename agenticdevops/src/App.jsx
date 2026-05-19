import React, { useState } from 'react';

export default function App() {
  const [count, setCount] = useState(0);

  // BUG #1: Missing return statement - will cause lint error
  function handleClick() {
    setCount(count + 1)
  }
  //esta es una linea sin ninguna funcion
  return (
    <div style={{ padding: '20px' }}>
      <h1>Agentic DevOps Challenge</h1>
      <p>Count: {count}</p>
      <button onClick={handleClick}>Increment</button>
    </div>
  );
}
