"use client"

import { useState } from "react"
import { ExpensesDashboard } from "@/components/expenses-dashboard"
import { CategoriesPanel } from "@/components/categories-panel"

export function ClientPage() {
  const [refreshTrigger, setRefreshTrigger] = useState(0)

  const handleRefresh = () => {
    setRefreshTrigger((prev) => prev + 1)
  }

  return (
    <main className="min-h-screen bg-background">
      <div className="max-w-7xl mx-auto">
        <div className="grid grid-cols-1 lg:grid-cols-4 gap-6 p-6">
          {/* Categories Panel */}
          <div className="lg:col-span-1">
            <CategoriesPanel onRefresh={handleRefresh} />
          </div>

          {/* Expenses Dashboard */}
          <div className="lg:col-span-3">
            <ExpensesDashboard refreshTrigger={refreshTrigger} onExpenseAdded={handleRefresh} />
          </div>
        </div>
      </div>
    </main>
  )
}
