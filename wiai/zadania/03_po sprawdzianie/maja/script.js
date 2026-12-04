const ulE = document.querySelector('ul')

function deleteList(){
    const liList = document.querySelectorAll('li')
    // mamy złapane wszystkie li, obsłużyć kliknięcie na przycisku, aby przekreślić tekst 
    liList.forEach(liE => {
     liE.firstElementChild.addEventListener('click',e=>{
        liE.style.textDecoration='line-through'
     })
    });
}

deleteList()


const taskE = document.getElementById('task')
const submitBtn = document.querySelector('nav button')

submitBtn.addEventListener('click', e=>{
    let li = document.createElement('li')
    li.innerHTML=`${taskE.value} <button>Wykonane</button>`
    ulE.appendChild(li)
    deleteList()
})

