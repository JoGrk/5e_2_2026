const btnE = document.querySelector('button')
const numImgE = document.getElementById('num-img')
const papierBlE = document.getElementById('papier-bl')
const papierMatE = document.getElementById('papier-mat')
const divE = document.querySelector('section div')
const fileE = document.getElementById('file-img')


btnE.addEventListener('click',e=>{
    let numCopy = numImgE.value
    let cost

    if (papierBlE.checked) {
        cost = numCopy*papierBlE.value
    
    } 
    else (papierMatE.checked) {
        cost = numCopy*papierMatE.value 
    }


    let pCC = document.createElement('p')

    pCC.textContent=`Cena ${cost}`

    let pC = document.createElement('p')

    pC.textContent=`Liczba kopi ${numImgE.value}`

    let divC = document.createElement('div')
    
    divE.appendChild('divC')
    divC.appendChild('pC')
    divC.appendChild('pCC')

    let imgE = document.createElement('img')
    imgE.src=fileE.value
    divC.appendChild('imgE')




    }


    

    
})