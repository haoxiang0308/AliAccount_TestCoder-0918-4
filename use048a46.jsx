import { useState } from 'react';

/**
 * 自定义 Hook: useCounter
 * 用于管理计数器的状态，提供递增、递减和重置功能
 */
export function useCounter(initialValue = 0) {
  const [count, setCount] = useState(initialValue);

  const increment = () => setCount(prev => prev + 1);
  const decrement = () => setCount(prev => prev - 1);
  const reset = () => setCount(initialValue);

  return { count, increment, decrement, reset };
}

/**
 * 自定义 Hook: useInput
 * 用于管理表单输入的状态，提供绑定值和重置功能
 */
export function useInput(initialValue = '') {
  const [value, setValue] = useState(initialValue);

  const onChange = (e) => setValue(e.target.value);
  const reset = () => setValue(initialValue);

  return { value, onChange, reset };
}

/**
 * 自定义 Hook: useToggle
 * 用于管理布尔值的切换状态
 */
export function useToggle(initialValue = false) {
  const [isOn, setIsOn] = useState(initialValue);

  const toggle = () => setIsOn(prev => !prev);
  const turnOn = () => setIsOn(true);
  const turnOff = () => setIsOn(false);

  return { isOn, toggle, turnOn, turnOff };
}
