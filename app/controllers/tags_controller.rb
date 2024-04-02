# frozen_string_literal: true

class TagsController < ApplicationController
  before_action :require_signin
  before_action :require_admin, only: %i[new create edit update destroy]

  def index
    @tags = Tag.all
  end

  def show
    @tag = Tag.find(params[:id])
    @styles = @tag.styles
  end
end
