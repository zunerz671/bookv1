class LessonsController < ApplicationController
  def index
    lessons = Lesson.all

    render json: lessons
  end

  def show
    lesson = Lesson.find(params[:id])

    render json: lesson
  end

  def create
    lesson = Lesson.create(
      grade: params[:grade],
      operation: params[:operation],
      description: params[:description]
    )

    render json: lesson
  end

  def update
    lesson = Lesson.find(params[:id])

    lesson.update(
      grade: params[:grade] || lesson.grade,
      operation: params[:operation] || lesson.operation,
      description: params[:description] || lesson.description
    )

    render json: lesson
  end

  def destroy
    lesson = Lesson.find(params[:id])

    lesson.destroy

    render json: { message: "Lesson deleted..." }
  end
end
