import { Response } from 'express';
import { PrismaClient } from '@prisma/client';
import { AuthRequest } from '../middleware/authMiddleware';

const prisma = new PrismaClient();

export const getTasks = async (req: AuthRequest, res: Response) => {
    try {
        const userId = req.user?.userId;
        if (!userId) return res.sendStatus(401);

        const { page = 1, limit = 10, status, search } = req.query;
        const skip = (Number(page) - 1) * Number(limit);

        const where: any = { userId };
        if (status) where.status = String(status);
        if (search) where.title = { contains: String(search) }; // SQLite case-sensitive by default usually, but depends on collation

        const tasks = await prisma.task.findMany({
            where,
            skip,
            take: Number(limit),
            orderBy: { createdAt: 'desc' },
        });

        const total = await prisma.task.count({ where });

        res.json({ tasks, total, page: Number(page), totalPages: Math.ceil(total / Number(limit)) });
    } catch (error) {
        res.status(500).json({ error: 'Failed to fetch tasks' });
    }
};

export const createTask = async (req: AuthRequest, res: Response) => {
    try {
        const userId = req.user?.userId;
        if (!userId) return res.sendStatus(401);

        const { title, description } = req.body;
        if (!title) return res.status(400).json({ error: 'Title is required' });

        const task = await prisma.task.create({
            data: {
                title,
                description,
                userId,
            },
        });
        res.status(201).json(task);
    } catch (error) {
        res.status(500).json({ error: 'Failed to create task' });
    }
};

export const updateTask = async (req: AuthRequest, res: Response) => {
    try {
        const userId = req.user?.userId;
        const taskId = Number(req.params.id);
        const { title, description, status } = req.body;

        const task = await prisma.task.findFirst({ where: { id: taskId, userId } });
        if (!task) return res.status(404).json({ error: 'Task not found' });

        const updatedTask = await prisma.task.update({
            where: { id: taskId },
            data: { title, description, status },
        });

        res.json(updatedTask);
    } catch (error) {
        res.status(500).json({ error: 'Failed to update task' });
    }
};

export const toggleTask = async (req: AuthRequest, res: Response) => {
    // Shortcut to just toggle status
    try {
        const userId = req.user?.userId;
        const taskId = Number(req.params.id);

        const task = await prisma.task.findFirst({ where: { id: taskId, userId } });
        if (!task) return res.status(404).json({ error: 'Task not found' });

        const newStatus = task.status === 'DONE' ? 'OPEN' : 'DONE';
        const updatedTask = await prisma.task.update({
            where: { id: taskId },
            data: { status: newStatus },
        });

        res.json(updatedTask);
    } catch (error) {
        res.status(500).json({ error: 'Failed to toggle task' });
    }
};

export const deleteTask = async (req: AuthRequest, res: Response) => {
    try {
        const userId = req.user?.userId;
        const taskId = Number(req.params.id);

        const task = await prisma.task.findFirst({ where: { id: taskId, userId } });
        if (!task) return res.status(404).json({ error: 'Task not found' });

        await prisma.task.delete({ where: { id: taskId } });
        res.json({ message: 'Task deleted successfully' });
    } catch (error) {
        res.status(500).json({ error: 'Failed to delete task' });
    }
};
