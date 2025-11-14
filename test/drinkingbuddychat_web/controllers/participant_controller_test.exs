defmodule DrinkingbuddychatWeb.ParticipantControllerTest do
  use DrinkingbuddychatWeb.ConnCase

  import Drinkingbuddychat.ParticipantsFixtures
  alias Drinkingbuddychat.Participants.Participant

  @create_attrs %{
    user_id: "some user_id"
  }
  @update_attrs %{
    user_id: "some updated user_id"
  }
  @invalid_attrs %{user_id: nil}

  setup %{conn: conn} do
    {:ok, conn: put_req_header(conn, "accept", "application/json")}
  end

  describe "index" do
    test "lists all participants", %{conn: conn} do
      conn = get(conn, ~p"/api/participants")
      assert json_response(conn, 200)["data"] == []
    end
  end

  describe "create participant" do
    test "renders participant when data is valid", %{conn: conn} do
      conn = post(conn, ~p"/api/participants", participant: @create_attrs)
      assert %{"id" => id} = json_response(conn, 201)["data"]

      conn = get(conn, ~p"/api/participants/#{id}")

      assert %{
               "id" => ^id,
               "user_id" => "some user_id"
             } = json_response(conn, 200)["data"]
    end

    test "renders errors when data is invalid", %{conn: conn} do
      conn = post(conn, ~p"/api/participants", participant: @invalid_attrs)
      assert json_response(conn, 422)["errors"] != %{}
    end
  end

  describe "update participant" do
    setup [:create_participant]

    test "renders participant when data is valid", %{conn: conn, participant: %Participant{id: id} = participant} do
      conn = put(conn, ~p"/api/participants/#{participant}", participant: @update_attrs)
      assert %{"id" => ^id} = json_response(conn, 200)["data"]

      conn = get(conn, ~p"/api/participants/#{id}")

      assert %{
               "id" => ^id,
               "user_id" => "some updated user_id"
             } = json_response(conn, 200)["data"]
    end

    test "renders errors when data is invalid", %{conn: conn, participant: participant} do
      conn = put(conn, ~p"/api/participants/#{participant}", participant: @invalid_attrs)
      assert json_response(conn, 422)["errors"] != %{}
    end
  end

  describe "delete participant" do
    setup [:create_participant]

    test "deletes chosen participant", %{conn: conn, participant: participant} do
      conn = delete(conn, ~p"/api/participants/#{participant}")
      assert response(conn, 204)

      assert_error_sent 404, fn ->
        get(conn, ~p"/api/participants/#{participant}")
      end
    end
  end

  defp create_participant(_) do
    participant = participant_fixture()

    %{participant: participant}
  end
end
