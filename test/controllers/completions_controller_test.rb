require "test_helper"

class CompletionsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @quest = Quest.create!(title: "Write a test", description: "Any test",
                           category: "testing", difficulty: "easy", duration_minutes: 15)
  end

  test "create with a valid rating saves a completion" do
    assert_difference("Completion.count", 1) do
      post quest_completions_path(@quest), params: { completion: { rating: 4, note: "Fun" } }
    end

    assert_redirected_to quest_path(@quest)
    assert_equal "Quest completed!", flash[:notice]
  end

  test "create with an invalid rating saves nothing and shows an alert" do
    assert_no_difference("Completion.count") do
      post quest_completions_path(@quest), params: { completion: { rating: 9 } }
    end

    assert_redirected_to quest_path(@quest)
    assert_equal "Could not save completion.", flash[:alert]
  end
end
