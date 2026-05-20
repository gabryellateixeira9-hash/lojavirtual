function mostrarMensagem(){
  alert("A sustentabilidade ajuda o planeta!");
}

let contador = 0;

function aumentarContador(){

  contador++;

  document.getElementById("numero").innerText = contador;

}

const temaBtn = document.getElementById("temaBtn");

temaBtn.addEventListener("click", function(){

  document.body.classList.toggle("dark-theme");
});