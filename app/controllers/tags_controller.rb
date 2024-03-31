
class TagsController < ApplicationController
  before_action :require_signin
  before_action :require_admin, only: %i[new create edit update destroy]

  def index
    @tags = Tag.all
  end
end
