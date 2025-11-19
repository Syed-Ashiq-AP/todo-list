import api from '@/lib/axios';
import { Task, TasksResponse, TaskResponse } from '@/types';

interface TaskFilters {
  status?: string;
  priority?: string;
  search?: string;
  sort?: string;
}

export const taskService = {
  async getTasks(filters?: TaskFilters): Promise<TasksResponse> {
    const response = await api.get<TasksResponse>('/tasks', { params: filters });
    return response.data;
  },

  async getTask(id: string): Promise<TaskResponse> {
    const response = await api.get<TaskResponse>(`/tasks/${id}`);
    return response.data;
  },

  async createTask(task: Partial<Task>): Promise<TaskResponse> {
    const response = await api.post<TaskResponse>('/tasks', task);
    return response.data;
  },

  async updateTask(id: string, task: Partial<Task>): Promise<TaskResponse> {
    const response = await api.put<TaskResponse>(`/tasks/${id}`, task);
    return response.data;
  },

  async deleteTask(id: string): Promise<{ success: boolean; data: {} }> {
    const response = await api.delete(`/tasks/${id}`);
    return response.data;
  },
};
