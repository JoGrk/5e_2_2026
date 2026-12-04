const quantityAllE = document.querySelectorAll('.quantity')
const updateAllE = document.querySelectorAll('.update')
const orderAllE = document.querySelectorAll('.order')

let orderID = 0

function shortage(){
    quantityAllE.forEach(quantityE => {
        let quantity = quantityE.textContent
        if(quantity == 0){
            quantityE.style.backgroundColor = 'red'
        }
        else if(quantity <= 5){
            quantityE.style.backgroundColor = 'yellow'
        }
        else{
            quantityE.style.backgroundColor = 'green'
        }
    });
}
shortage()

updateAllE.forEach((updateE, index) =>{
    updateE.addEventListener('click', e=>{
        quantityAllE[index].textContent = prompt('Podaj ilość')
        shortage()
    })
})

  