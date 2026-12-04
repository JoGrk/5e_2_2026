const imgAllE=document.querySelectorAll('header img')
const imgMainE=document.querySelector('main img')
const beforE=document.getElementById('befor')
const nextE=document.getElementById('next')

let index=0
const lastIndex=imgAllE.length-1
imgAllE.forEach((imgE,i)=>{

    imgE.addEventListener('click',e=>{
        imgMainE.src=imgE.src
        index=i
    })  
})

beforE.addEventListener('click',e=>{
    if(index==0){
        index=lastIndex
    }
    else{
        index=index-1
    }
    imgMainE.src=imgAllE[index].src
})

nextE.addEventListener('click',e=>{
    if(index==lastIndex){
        index=0
    }
    else{
        index=index+1
    }
    imgMainE.src=imgAllE[index].src
})