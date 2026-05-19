const contador = document.getElementById('contador');

let numero = 0;

const intervalo = setInterval(() => {

    numero += 25;

    contador.innerHTML = numero;

    if(numero >= 5000){
        clearInterval(intervalo);
    }

}, 30);


const botaoTopo = document.getElementById('topo');

window.addEventListener('scroll', () => {

    if(window.scrollY > 300){
        botaoTopo.style.display = 'block';
    } else {
        botaoTopo.style.display = 'none';
    }

});

botaoTopo.addEventListener('click', () => {
    window.scrollTo({
        top: 0,
        behavior: 'smooth'
    });
});