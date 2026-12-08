const imgLeftAllE=document.querySelectorAll('.left img')
const pRightAll = document.querySelectorAll('.dish')

imgLeftAllE.forEach((img,idx) => {
    img.addEventListener('click',e=>{
        if(img.classList.contains('border')){
            img.classList.remove('border')
            pRightAll[idx].style.display='none'
        }
        else{
            img.classList.add('border')
            pRightAll[idx].style.display='block'
        }
    })    
});



