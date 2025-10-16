require 'rails_helper'

RSpec.describe TodoItemsController, type: :controller do
  # This should return the minimal set of attributes required to create a valid
  # TodoItem. As you add validations to TodoItem, be sure to
  # adjust the attributes here as well.
  let(:valid_attributes) {
    {
      title: "Test title",
      description: "Test description",
      status: "pending"
    }
  }

  let(:invalid_attributes) {
    {
      title: "",
      description: "Test description",
      status: "pending"
    }
  }

  let(:user) { User.create(email: "email@gmail.com", password: "qweqwe123") }

  before do
    sign_in :user, user
    todo = TodoItem.new valid_attributes
    todo.user = user
    todo.save!
  end

  describe "GET /index" do
    it "renders a successful response" do
      get :index
      expect(response).to be_successful
    end
  end

  describe "GET /show" do
    it "renders a successful response" do
      get :show, todo_item
      expect(response).to be_successful
    end
  end

  describe "GET /new" do
    it "renders a successful response" do
      get :new
      expect(response).to be_successful
    end
  end

  describe "GET /edit" do
    it "renders a successful response" do
      get :edit, TodoItem.first
      expect(response).to be_successful
    end
  end

  describe "POST /create" do
    context "with valid parameters" do
      it "creates a new TodoItem" do
        expect {
          post todo_items_path, params: { todo_item: valid_attributes }
        }.to change(TodoItem, :count).by(1)
      end

      it "redirects to the created todo_item" do
        post todo_items_path, params: { todo_item: valid_attributes }
        expect(response).to redirect_to(todo_item_path(TodoItem.last))
      end
    end

    context "with invalid parameters" do
      it "does not create a new TodoItem" do
        expect {
          post todo_items_path, params: { todo_item: invalid_attributes }
        }.to change(TodoItem, :count).by(0)
      end

      it "renders a response with 422 status (i.e. to display the 'new' template)" do
        post todo_items_path, params: { todo_item: invalid_attributes }
        expect(response).to have_http_status(:unprocessable_content)
      end
    end
  end

  describe "PATCH /update" do
    context "with valid parameters" do
      let(:new_attributes) {
        {
          title: "new title"
        }
      }

      before do
        @todo_item = TodoItem.new valid_attributes
        @todo_item.user = user
        @todo_item.save!
      end

      it "updates the requested todo_item" do
        patch todo_item_path(@todo_item), params: { todo_item: new_attributes }
        @todo_item.reload
        skip("Add assertions for updated state")
      end

      it "redirects to the todo_item" do
        patch todo_item_path(@todo_item), params: { todo_item: new_attributes }
        @todo_item.reload
        expect(response).to redirect_to(todo_item_path(@todo_item))
      end
    end

    context "with invalid parameters" do
      it "renders a response with 422 status (i.e. to display the 'edit' template)" do
        patch todo_item_path(@todo_item), params: { todo_item: invalid_attributes }
        expect(response).to have_http_status(:unprocessable_content)
      end
    end
  end

  describe "DELETE /destroy" do
    it "destroys the requested todo_item" do
      expect {
        delete todo_item_path(@todo_item)
      }.to change(TodoItem, :count).by(-1)
    end

    it "redirects to the todo_items list" do
      delete todo_item_path(@todo_item)
      expect(response).to redirect_to(todo_items_path)
    end
  end
end
