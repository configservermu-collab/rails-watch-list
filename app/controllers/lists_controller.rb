class ListsController < ApplicationController
  def index
    @lists = List.with_attached_cover.includes(bookmarks: :movie).order(:name)
    @fallback_list_cover = @lists.find { |list| list.cover.attached? }&.cover
  end

  def show
    @list = List.with_attached_cover.find(params[:id])
  end

  def new
    @list = List.new
  end

  def create
    @list = List.new(list_params)

    if @list.save
      redirect_to @list, notice: "Watch list created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def list_params
    params.require(:list).permit(:name, :cover)
  end
end
