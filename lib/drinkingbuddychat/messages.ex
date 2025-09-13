defmodule Drinkingbuddychat.Messages do
  @moduledoc """
  The Messages context.
  """

  import Ecto.Query, warn: false
  require Logger
  alias Drinkingbuddychat.Messages.MessageDto
  alias Drinkingbuddychat.Users.User
  alias Drinkingbuddychat.ChatParticipants.ChatParticipant
  alias Drinkingbuddychat.Repo

  alias Drinkingbuddychat.Messages.Message

  @doc """
  Returns the list of messages.

  ## Examples

      iex> list_messages()
      [%Message{}, ...]

  """
  def list_messages do
    Repo.all(Message)
  end

  @spec messages_by_chat(binary(), binary()) ::
          {:error, any()} | {:ok, %{messages: [%MessageDto{}]}}
  def messages_by_chat(chat_id, user_subject)
      when is_binary(chat_id) and is_binary(user_subject) do
    query =
      from(
        cp in ChatParticipant,
        where: cp.chat_id == ^chat_id,
        left_join: u in User,
        on: u.id == cp.user_id,
        where: u.kinde_subject == ^user_subject,
        select: {cp.id, u.display_name}
      )

    with {participant_id, display_name} when is_binary(participant_id) <- Repo.one(query) do
      messages =
        Message
        |> where([m], m.chat_id == ^chat_id)
        |> order_by([m], m.created_at)
        |> select([m], %MessageDto{
          id: m.id,
          chat_id: ^chat_id,
          content: m.content,
          created_at: m.created_at,
          is_sender: m.chat_participant_id == ^participant_id,
          chat_participant_id: m.chat_participant_id,
          sender_name: ^display_name
        })
        |> Repo.all()

      {:ok, %{messages: messages}}
    else
      nil -> {:error, :not_found}
    end
  end

  @doc """
  Gets a single message.

  Raises `Ecto.NoResultsError` if the Message does not exist.

  ## Examples

      iex> get_message!(123)
      %Message{}

      iex> get_message!(456)
      ** (Ecto.NoResultsError)

  """
  def get_message!(id), do: Repo.get!(Message, id)

  @doc """
  Creates a message.

  ## Examples

      iex> create_message(%{field: value})
      {:ok, %Message{}}

      iex> create_message(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_message(attrs) do
    %Message{}
    |> Message.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a message.

  ## Examples

      iex> update_message(message, %{field: new_value})
      {:ok, %Message{}}

      iex> update_message(message, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_message(%Message{} = message, attrs) do
    message
    |> Message.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a message.

  ## Examples

      iex> delete_message(message)
      {:ok, %Message{}}

      iex> delete_message(message)
      {:error, %Ecto.Changeset{}}

  """
  def delete_message(%Message{} = message) do
    Repo.delete(message)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking message changes.

  ## Examples

      iex> change_message(message)
      %Ecto.Changeset{data: %Message{}}

  """
  def change_message(%Message{} = message, attrs \\ %{}) do
    Message.changeset(message, attrs)
  end
end
