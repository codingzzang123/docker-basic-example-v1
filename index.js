const express = require('express');
const app = express();

// Simple api server
app.get('/', (req, res) => {
    res.send('❤️ Docker example coding! ❤️')
});

// 8443 port
app.listen(8443, () => console.log('Server is running..🏃‍➡️'))