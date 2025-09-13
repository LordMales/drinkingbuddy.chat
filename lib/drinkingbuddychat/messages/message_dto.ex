defmodule Drinkingbuddychat.Messages.MessageDto do
  defstruct [:id, :chat_id, :chat_participant_id, :content, :created_at, :is_sender, :sender_name]
end
