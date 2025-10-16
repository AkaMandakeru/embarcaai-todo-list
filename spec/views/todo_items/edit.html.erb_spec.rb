require 'rails_helper'

RSpec.describe "todo_items/edit", type: :view do
  let(:todo_item) {
    TodoItem.create!(
      title: "MyString",
      description: "MyText",
      status: 1
    )
  }

  before(:each) do
    assign(:todo_item, todo_item)
  end

  it "renders the edit todo_item form" do
    render

    assert_select "form[action=?][method=?]", todo_item_path(todo_item), "post" do

      assert_select "input[name=?]", "todo_item[title]"

      assert_select "textarea[name=?]", "todo_item[description]"

      assert_select "input[name=?]", "todo_item[status]"
    end
  end
end
