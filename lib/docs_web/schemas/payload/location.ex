defmodule DocsWeb.Schemas.Payload.Location do
  alias DocsWeb.Schemas.Fields

  alias OpenApiSpex.Schema

  def call() do
    %Schema{
      type: :object,
      properties: Map.put(Fields.location_fields(), :location_type, Fields.location_type())
    }
  end
end
