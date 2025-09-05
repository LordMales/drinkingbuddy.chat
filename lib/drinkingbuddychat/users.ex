defmodule Drinkingbuddychat.Users do
  @moduledoc """
  The Users context.
  """

  import Ecto.Query, warn: false
  alias Drinkingbuddychat.Repo

  alias Drinkingbuddychat.Users.User

  @spec user_by_subject(binary()) :: %User{} | nil
  def user_by_subject(kinde_subject) when is_binary(kinde_subject) do
    user =
      User
      |> where([u], u.kinde_subject == ^kinde_subject)
      |> Repo.one()

    user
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
