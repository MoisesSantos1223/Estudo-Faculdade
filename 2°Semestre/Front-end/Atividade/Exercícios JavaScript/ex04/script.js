
function imc() {
    let altura = parseFloat(document.getElementById("altura").value)
    let peso = parseFloat(document.getElementById("peso").value)
    let sexo = document.getElementById("sexo").value

    let IMC = peso / (altura * altura)
    let classificacao = ""

    if (altura <= 0 || peso <= 0 || isNaN(altura) || isNaN(peso)) {
        document.getElementById("resultado").textContent = "Peso ou altura inválidos"
        document.getElementById("valorIMC").textContent = ""
        return
    }

    // Estou usando o if para o masculino e else if para o feminino

    if (sexo == "m") {

        if (IMC < 20.7) {
            classificacao = "Abaixo do peso"
        } else if (IMC <= 26.4) {
            classificacao = "No peso normal"
        } else if (IMC <= 27.8) {
            classificacao = "Marginalmente acima do peso"
        } else if (IMC <= 31.1) {
            classificacao = "Acima do peso ideal"
        } else {
            classificacao = "Obeso"
        }

    } else if (sexo == "f") {

        if (IMC < 19.1) {
            classificacao = "Abaixo do peso"
        } else if (IMC <= 25.8) {
            classificacao = "No peso normal"
        } else if (IMC <= 27.3) {
            classificacao = "Marginalmente acima do peso"
        } else if (IMC <= 32.3) {
            classificacao = "Acima do peso ideal"
        } else {
            classificacao = "Obeso"
        }

    } else {
        classificacao = "Digite m ou f"
    }

    document.getElementById("valorIMC").textContent = IMC.toFixed(2)
    document.getElementById("resultado").textContent = classificacao
}
