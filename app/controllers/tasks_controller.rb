class TasksController < ApplicationController
  include CsvExportable

  before_action :set_task, only: %i[show edit update destroy]

  def index
    @tasks = Task.all

    respond_to do |format|
      format.html
      format.csv do
        send_data generate_csv(
          ["ID", "Título", "Descrição", "Concluído", "Criado em"],
          @tasks.map do |task|
            [
              task.id,
              task.title,
              task.description,
              task.completed,
              task.created_at&.strftime('%Y-%m-%d %H:%M:%S')
            ]
          end
        ),
        filename: "tasks-#{Time.zone.now.strftime('%Y%m%d%H%M%S')}.csv",
        type: 'text/csv; charset=utf-8; header=present'
      end
    end
  end

  def show; end

  def new
    @task = Task.new
  end

  def create
    @task = Task.new(task_params)

    if @task.save
      redirect_to @task, notice: 'Task criada com sucesso.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @task.update(task_params)
      redirect_to @task, notice: 'Task atualizada com sucesso.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @task.destroy
    redirect_to tasks_url, notice: 'Task removida.'
  end

  private

  def set_task
    @task = Task.find(params[:id])
  end

  def task_params
    params.require(:task).permit(:title, :description, :completed)
  end
end
