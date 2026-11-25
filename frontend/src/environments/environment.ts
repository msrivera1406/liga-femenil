export const environment = {
  production: false,
  apiUrl: 'http://localhost/liga-femenil/backend/api',
  backendUrl: 'http://localhost/liga-femenil/backend',
  aiApiUrl: 'http://localhost:5001/api', // 5000 lo ocupa otro proyecto (Docker)
  // Instagram usa sus publicaciones de muestra (true) mientras no haya token de Meta
  mocks: {
    instagram: true
  }
};
