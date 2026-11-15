
function calcularIR() {
    let salario = parseFloat(document.getElementById("salario").value)
    let aliquota = 0

    if (isNaN(salario) || salario < 0) {
        document.getElementById("resultado").value = "Salário inválido"
        return
    }

    if (salario <= 2112) {
        aliquota = 0
    } else if (salario <= 2826) {
        aliquota = 7.5
    } else if (salario <= 3751) {
        aliquota = 15
    } else if (salario <= 4664) {
        aliquota = 22.5
    } else {
        aliquota = 27.5
    }

    let imposto = salario * aliquota / 100

    document.getElementById("resultado").value = imposto.toFixed(2)
}
