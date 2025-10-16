require 'rails_helper'

RSpec.describe "todo_items/show", type: :view do
  before(:each) do
    assign(:todo_item, TodoItem.create!(
      title: "Title",
      description: "MyText",
      status: 2
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Title/)
    expect(rendered).to match(/MyText/)
    expect(rendered).to match(/2/)
  end
end
