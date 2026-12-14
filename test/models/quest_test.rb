require "test_helper"

class QuestTest < ActiveSupport::TestCase
  def valid_quest(**overrides)
    Quest.new({ title: "Refactor a method", description: "Pick one long method",
                category: "refactoring", difficulty: "medium", duration_minutes: 20 }.merge(overrides))
  end

  test "is valid with all attributes" do
    assert valid_quest.valid?
  end

  test "is invalid without a title" do
    quest = valid_quest(title: "")
    assert_not quest.valid?
    assert_includes quest.errors[:title], "can't be blank"
  end

  test "duration must be a positive whole number" do
    assert_not valid_quest(duration_minutes: 0).valid?
    assert_not valid_quest(duration_minutes: 2.5).valid?
    assert_not valid_quest(duration_minutes: nil).valid?
  end

  test "difficulty must be easy, medium or hard" do
    assert_not valid_quest(difficulty: "banana").valid?
    assert valid_quest(difficulty: "hard").valid?
  end
end
