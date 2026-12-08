defmodule GitlabApi.Types.ISODateOrDateTime do
  @behaviour Construct.Type

  alias GitlabApi.Types.ISODate
  alias GitlabApi.Types.ISODateTime

  @impl true
  def cast(value) do
    case ISODateTime.cast(value) do
      {:ok, datetime} -> {:ok, datetime}
      :error -> ISODate.cast(value)
    end
  end
end
