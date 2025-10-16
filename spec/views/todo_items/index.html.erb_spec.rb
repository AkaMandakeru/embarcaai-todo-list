require 'rails_helper'

RSpec.describe "todo_items/index", type: :view do
  before(:each) do
    assign(:todo_items, [
      TodoItem.create!(
        title: "Title",
        description: "MyText",
        status: 2
      ),
      TodoItem.create!(
        title: "Title",
        description: "MyText",
        status: 2
      )
    ])
  end

  it "renders a list of todo_items" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Title".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(2.to_s), count: 2
  end
end
