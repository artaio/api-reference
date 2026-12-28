defmodule DocsWeb.Schemas.Response.SelfShipCollection do
  alias OpenApiSpex.Schema

  require OpenApiSpex

  OpenApiSpex.schema(%{
    title: "SelfShipCollection",
    type: :object,
    properties: %{
      id: %Schema{
        type: :string,
        format: :uuid,
        description: "The ID of the self-ship collection in UUID format"
      },
      status: %Schema{
        type: :string,
        description: "The current status of the collection",
        example: "scheduled",
        enum: ["scheduled", "closed", "cancelled", "incomplete"]
      },
      shortcode: %Schema{
        type: :string,
        description:
          "A human-readable identifier for the collection, formatted as the organization's shortcode followed by a hyphen and six alphanumeric characters",
        example: "ACME-S3GP24",
        pattern: "^[A-Z]+-[A-Z0-9]{6}$"
      },
      created_at: %Schema{
        type: :string,
        description:
          "A NaiveDatetime-formatted timestamp describing when the resource was created with microsecond precision",
        example: "2026-03-01T12:00:00.000000"
      },
      updated_at: %Schema{
        type: :string,
        description:
          "A NaiveDatetime-formatted timestamp describing when the resource was last updated with microsecond precision",
        example: "2026-03-01T12:00:00.000000"
      },
      closed_at: %Schema{
        type: :string,
        description: "A NaiveDatetime-formatted timestamp describing when the collection was closed",
        nullable: true,
        example: nil
      },
      collection_date: %Schema{
        type: :string,
        format: :date,
        description: "The pickup date in ISO 8601 format (`YYYY-MM-DD`).",
        example: "2026-03-06"
      },
      collection_time: %Schema{
        type: :string,
        description: "The pickup time in ISO 8601 format (`HH:MM:SS`).",
        example: "10:00:00"
      },
      location: %Schema{
        type: :object,
        description: "The pickup location details",
        properties: %{
          address_line_1: %Schema{
            type: :string,
            description: "Street address"
          },
          address_line_2: %Schema{
            type: :string,
            description: "Additional address info",
            nullable: true
          },
          city: %Schema{
            type: :string,
            description: "City"
          },
          country: %Schema{
            type: :string,
            description: "Two-letter country code",
            example: "US"
          },
          region: %Schema{
            type: :string,
            description: "State or province code",
            example: "NY"
          },
          postal_code: %Schema{
            type: :string,
            description: "Postal code"
          },
          close_time: %Schema{
            type: :string,
            description: "Location closing time in ISO 8601 format (`HH:MM:SS`)",
            example: "17:00:00"
          },
          package_location: %Schema{
            type: :string,
            description:
              "Where packages are located at the pickup location: the `front`, `rear`, or `side` of the building, or `none` when not specified. Always `none` for DHL collections.",
            enum: ["front", "none", "rear", "side"]
          },
          contact: %Schema{
            type: :object,
            description: "Contact at the pickup location",
            properties: %{
              email_address: %Schema{
                type: :string,
                description: "Contact email address"
              },
              name: %Schema{
                type: :string,
                description: "Contact name"
              },
              phone_number: %Schema{
                type: :string,
                description: "Contact phone number"
              }
            }
          }
        }
      },
      service: %Schema{
        type: :object,
        description: "Carrier service details",
        properties: %{
          carrier: %Schema{
            type: :string,
            description: "Carrier identifier",
            enum: ["fedex", "dhl"]
          },
          carrier_reference: %Schema{
            type: :string,
            description:
              "The reference that the carrier issued for the collection. Use it when you contact the carrier about the collection. This field is response-only. You cannot set it when you create a collection.",
            example: "PRG250101"
          },
          code: %Schema{
            type: :string,
            description: "Service level code",
            enum: ["express", "ground"]
          },
          route: %Schema{
            type: :string,
            description: "Route type",
            enum: ["domestic", "international"]
          },
          declared_value: %Schema{
            type: :string,
            description:
              "Declared value of the collected packages, as a decimal string. `null` when no declared value was provided.",
            nullable: true,
            example: "500.00"
          },
          declared_value_currency: %Schema{
            type: :string,
            description:
              "ISO 4217 three-letter code for `declared_value`. An empty string when no declared value was provided.",
            example: "USD"
          },
          package_details: %Schema{
            type: :object,
            description:
              "The packages the collection was booked with, echoed back in the shape they were submitted. `null` for FedEx collections.",
            nullable: true,
            properties: %{
              packages: %Schema{
                type: :array,
                description:
                  "The packages included in the collection, one entry per package. Dimensions and weight are decimal strings, and every package shares the same `unit_of_measurement` and `weight_unit`.",
                items: %Schema{
                  type: :object,
                  properties: %{
                    depth: %Schema{type: :string, description: "Package depth", example: "12"},
                    height: %Schema{type: :string, description: "Package height", example: "8"},
                    width: %Schema{type: :string, description: "Package width", example: "10"},
                    unit_of_measurement: %Schema{
                      type: :string,
                      description: "Unit for `depth`, `height`, and `width`",
                      enum: ["in", "cm"],
                      example: "in"
                    },
                    weight: %Schema{type: :string, description: "Package weight", example: "5.5"},
                    weight_unit: %Schema{
                      type: :string,
                      description: "Unit for `weight`",
                      enum: ["lb", "kg"],
                      example: "lb"
                    }
                  }
                }
              }
            }
          }
        }
      }
    },
    example: %{
      "id" => "550e8400-e29b-41d4-a716-446655440000",
      "status" => "scheduled",
      "shortcode" => "ACME-S3GP24",
      "created_at" => "2026-03-01T12:00:00.000000",
      "updated_at" => "2026-03-01T12:00:00.000000",
      "closed_at" => nil,
      "collection_date" => "2026-03-06",
      "collection_time" => "10:00:00",
      "location" => %{
        "address_line_1" => "123 Main St",
        "address_line_2" => nil,
        "city" => "New York",
        "country" => "US",
        "region" => "NY",
        "postal_code" => "10001",
        "close_time" => "17:00:00",
        "package_location" => "none",
        "contact" => %{
          "email_address" => "john@example.com",
          "name" => "John Doe",
          "phone_number" => "+1-555-123-4567"
        }
      },
      "service" => %{
        "carrier" => "dhl",
        "carrier_reference" => "PRG250101",
        "code" => "express",
        "route" => "international",
        "declared_value" => "500.00",
        "declared_value_currency" => "USD",
        "package_details" => %{
          "packages" => [
            %{
              "depth" => "12",
              "height" => "8",
              "width" => "10",
              "unit_of_measurement" => "in",
              "weight" => "5.5",
              "weight_unit" => "lb"
            }
          ]
        }
      }
    }
  })
end
