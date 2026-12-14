require "test_helper"

class QuestsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @quest = Quest.create!(title: "Read a gem's source", description: "Pick one gem",
                           category: "learning", difficulty: "easy", duration_minutes: 30)
  end

  test "update with valid params redirects with a notice" do
    patch quest_path(@quest), params: { quest: { title: "New title" } }

    assert_redirected_to quest_path(@quest)
    assert_equal "Quest was successfully updated.", flash[:notice]
    assert_equal "New title", @quest.reload.title
  end

  test "update with invalid params re-renders edit with 422" do
    patch quest_path(@quest), params: { quest: { title: "" } }

    assert_response :unprocessable_entity
    assert_nil flash[:notice]
  end

  test "generate with no matching quest redirects with an alert" do
    post generate_quests_path, params: { max_time: 1 }

    assert_redirected_to quests_path
    assert_equal "No quests fit that time. Try a longer time.", flash[:alert]
  end

  test "generate redirects to a quest that fits the time" do
    long_quest = Quest.create!(title: "Build an API", description: "Big one",
                              category: "backend", difficulty: "hard", duration_minutes: 120)

    post generate_quests_path, params: { max_time: 30 }

    assert_redirected_to quest_path(@quest)
    assert_not_equal quest_path(long_quest), response.location
  end
end
