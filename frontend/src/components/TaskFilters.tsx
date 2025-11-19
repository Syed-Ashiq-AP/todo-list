"use client";

import { useState } from "react";
import { Search, Filter } from "lucide-react";

interface TaskFiltersProps {
  onFilterChange: (filters: {
    status?: string;
    priority?: string;
    search?: string;
    sort?: string;
  }) => void;
}

export default function TaskFilters({ onFilterChange }: TaskFiltersProps) {
  const [search, setSearch] = useState("");
  const [status, setStatus] = useState("");
  const [priority, setPriority] = useState("");
  const [sort, setSort] = useState("");

  const handleFilterChange = () => {
    onFilterChange({
      search: search || undefined,
      status: status || undefined,
      priority: priority || undefined,
      sort: sort || undefined,
    });
  };

  const handleSearchChange = (value: string) => {
    setSearch(value);
    onFilterChange({
      search: value || undefined,
      status: status || undefined,
      priority: priority || undefined,
      sort: sort || undefined,
    });
  };

  return (
    <div className="card mb-6">
      <div className="flex items-center mb-4">
        <Filter className="w-5 h-5 text-gray-600 mr-2" />
        <h3 className="text-lg font-semibold text-gray-900">Filters</h3>
      </div>

      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
        <div className="relative">
          <Search className="absolute left-3 top-1/2 transform -translate-y-1/2 w-5 h-5 text-gray-400" />
          <input
            type="text"
            placeholder="Search tasks..."
            value={search}
            onChange={(e) => handleSearchChange(e.target.value)}
            className="input pl-10"
          />
        </div>

        <select
          value={status}
          onChange={(e) => {
            setStatus(e.target.value);
            handleFilterChange();
          }}
          className="input"
        >
          <option value="">All Statuses</option>
          <option value="pending">Pending</option>
          <option value="in-progress">In Progress</option>
          <option value="completed">Completed</option>
        </select>

        <select
          value={priority}
          onChange={(e) => {
            setPriority(e.target.value);
            handleFilterChange();
          }}
          className="input"
        >
          <option value="">All Priorities</option>
          <option value="low">Low</option>
          <option value="medium">Medium</option>
          <option value="high">High</option>
        </select>

        <select
          value={sort}
          onChange={(e) => {
            setSort(e.target.value);
            handleFilterChange();
          }}
          className="input"
        >
          <option value="">Sort by Newest</option>
          <option value="oldest">Sort by Oldest</option>
          <option value="title">Sort by Title</option>
          <option value="dueDate">Sort by Due Date</option>
        </select>
      </div>
    </div>
  );
}
