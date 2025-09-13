defmodule Drinkingbuddychat.ChatParticipants do
  @moduledoc """
  The ChatParticipants context.
  """

  import Ecto.Query, warn: false
  alias Drinkingbuddychat.Users.User
  alias Drinkingbuddychat.ChatParticipants.ChatParticipant
  alias Drinkingbuddychat.Repo


  def by_kinde_subject_and_chat_id(kinde_subject, chat_id) when is_binary(kinde_subject) and is_binary(kinde_subject) do
    result =
      from(
        cp in ChatParticipant,
        where: cp.chat_id == ^chat_id,
        join: u in User, on: cp.user_id == u.id,
          where: u.kinde_subject == ^kinde_subject,
        select: { cp.id, u.display_name },
        limit: 1
      )
      |> Repo.one()

    result
  end

  def get_receiver(chat_id, sender_id) when is_binary(chat_id) and is_binary(sender_id) do
    subjects = from(
      cp in ChatParticipant,
      where: cp.chat_id == ^chat_id and cp.id != ^sender_id,
      left_join:
        u in User,
        on: cp.user_id == u.id,
      select: u.kinde_subject
    )
    |> Repo.all()

    subjects
  end

  @doc """
  Gets a single user.

  Raises `Ecto.NoResultsError` if the User does not exist.

  ## Examples

      iex> get_user!(123)
      %User{}

      iex> get_user!(456)
      ** (Ecto.NoResultsError)

  """
  def get_user!(id), do: Repo.get!(User, id)
end
