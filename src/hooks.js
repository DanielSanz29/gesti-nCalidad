import { useState } from 'react'
export function useStoredState(key, initialValue) {
 const [value,setValue]=useState(()=>{const saved=localStorage.getItem(key); return saved?JSON.parse(saved):initialValue})
 function update(next){const result=typeof next==='function'?next(value):next; setValue(result); localStorage.setItem(key,JSON.stringify(result))}
 return [value,update]
}
export function downloadFile(filename, content, type='application/json'){const blob=new Blob([content],{type}); const url=URL.createObjectURL(blob); const a=document.createElement('a'); a.href=url;a.download=filename;a.click();URL.revokeObjectURL(url)}
