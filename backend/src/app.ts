import express from 'express';
import cors from 'cors';
import authRoutes from './routes/authRoutes';

import taskRoutes from './routes/taskRoutes';

const app = express();

app.use(cors());
app.use(express.json());

app.use('/auth', authRoutes);
app.use('/tasks', taskRoutes);

app.get('/', (req, res) => {
    res.send('Task Management API is running');
});

export default app;
