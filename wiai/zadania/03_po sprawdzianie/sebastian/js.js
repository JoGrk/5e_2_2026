const taskLiAll = document.querySelectorAll('li')
const btnAdd = document.querySelector('#add')
const taskE = document.querySelector('#task')
const ulE = document.querySelector('ul')


btnAdd.addEventListener('click',e=>{
    let task = taskE.value
    const btn = document.createElement('button')
    btn.textContent='Wykonaj'
    btn.classList.add('list')
    const liE = document.createElement('li')
    liE.textContent=task
    liE.appendChild(btn)
   ulE.appendChild(liE)

    btn.addEventListener('click',e=>{
        liE.style.textDecoration='line-through'
    })

  
   }
)

taskLiAll.forEach(liE=>{
    liE.addEventListener('click',e=>{
        liE.style.textDecoration='line-through'
        
    })
})

