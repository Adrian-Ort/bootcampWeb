class Rectangulo {
    constructor(ancho, alto) {
      this.ancho = ancho;
      this.alto = alto;
    }

    calcularArea() {
      return this.ancho * this.alto;
    }

    calcularPerimetro() {
      return 2 * (this.ancho + this.alto);
    }
  }

  function calcular() {
    const ancho = parseFloat(document.getElementById('ancho').value);
    const alto = parseFloat(document.getElementById('alto').value);

    if (isNaN(ancho) || isNaN(alto) || ancho <= 0 || alto <= 0) {
      document.getElementById('resultado').innerText = "Por favor ingresa valores válidos.";
      return;
    }

    const rect = new Rectangulo(ancho, alto);
    const area = rect.calcularArea();
    const perimetro = rect.calcularPerimetro();

    document.getElementById('resultado').innerHTML = `
      Área: <strong>${area} cm²</strong><br>
      Perímetro: <strong>${perimetro} cm</strong>
    `;
  }