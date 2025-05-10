require "application_system_test_case"

class GamesTest < ApplicationSystemTestCase
  setup do
    @game = games(:one)
  end

  test "visiting the index" do
    visit games_url
    assert_selector "h1", text: "Games"
  end

  test "should create game" do
    visit games_url
    click_on "New game"

    fill_in "Attempts", with: @game.attempts
    fill_in "Guess 1", with: @game.guess_1
    fill_in "Guess 2", with: @game.guess_2
    fill_in "Guess 3", with: @game.guess_3
    fill_in "Guess 4", with: @game.guess_4
    fill_in "Guess 5", with: @game.guess_5
    fill_in "Guess 6", with: @game.guess_6
    fill_in "Status", with: @game.status
    fill_in "Word id", with: @game.word_id_id
    click_on "Create Game"

    assert_text "Game was successfully created"
    click_on "Back"
  end

  test "should update Game" do
    visit game_url(@game)
    click_on "Edit this game", match: :first

    fill_in "Attempts", with: @game.attempts
    fill_in "Guess 1", with: @game.guess_1
    fill_in "Guess 2", with: @game.guess_2
    fill_in "Guess 3", with: @game.guess_3
    fill_in "Guess 4", with: @game.guess_4
    fill_in "Guess 5", with: @game.guess_5
    fill_in "Guess 6", with: @game.guess_6
    fill_in "Status", with: @game.status
    fill_in "Word id", with: @game.word_id_id
    click_on "Update Game"

    assert_text "Game was successfully updated"
    click_on "Back"
  end

  test "should destroy Game" do
    visit game_url(@game)
    accept_confirm { click_on "Destroy this game", match: :first }

    assert_text "Game was successfully destroyed"
  end
end
