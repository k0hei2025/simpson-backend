module V1
  class HelloController < BaseController
    def index
      render json: { message: "Hello from Simpsons API V1!" }
    end
  end
end
