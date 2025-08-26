// Clase principal que maneja las operaciones con APIs
class ApiHandler {
  constructor() {
    this.apiUrl = 'https://jsonplaceholder.typicode.com/posts/1'; // API pública de ejemplo
  }

  // Método para llamar a la API REST
  async fetchApiData() {
    try {
      const response = await fetch(this.apiUrl);
      if (!response.ok) {
        throw new Error(`HTTP error! status: ${response.status}`);
      }
      const data = await response.json();
      console.log('Datos de la API REST:', data);
      return data;
    } catch (error) {
      console.error('Error al obtener datos de la API:', error);
    }
  }

  // Método que usa WebAPI (setTimeout)
  delayedMessage(message, delay) {
    setTimeout(() => {
      console.log(message);
    }, delay);
  }
}

// Uso de la clase
const apiHandler = new ApiHandler();

// Llamada a la API REST
apiHandler.fetchApiData();

// Mensaje retardado usando WebAPI
apiHandler.delayedMessage('Este mensaje aparece después de 3 segundos', 3000);