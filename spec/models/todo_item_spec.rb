require 'rails_helper'

RSpec.describe TodoItem, type: :model do
  describe "validations" do
    it { should validate_presence_of(:title) }
    # it { should validate_inclusion_of(:status).in_array(["pending", "finished"]) }
  end

  describe "associations" do
    it { should belong_to(:user) }
  end
end
