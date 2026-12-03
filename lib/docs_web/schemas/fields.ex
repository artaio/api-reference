defmodule DocsWeb.Schemas.Fields do
  alias OpenApiSpex.Schema

  alias DocsWeb.Schemas.{Currency, MonetaryAmount, Payload, Response}

  def object_fields() do
    %{
      components: %Schema{
        type: "array",
        description:
          "A list of components in the object. Should be used only with a `prepacked_box` object subtype.\n\nWhen components are present, the object value must equal the sum of component values.",
        items: %Schema{
          type: :object,
          properties: object_component_fields(),
          required: ["type", "value"]
        }
      },
      current_packing: %Schema{
        type: "array",
        description: "A list of packing subtype IDs describing how the item is currently packed",
        items: %Schema{
          type: "string",
          example: "no_packing"
        }
      },
      customs: customs(),
      depth: %Schema{
        description: "The depth of the object",
        type: "string",
        example: "3"
      },
      details: %Schema{
        type: "object",
        properties: %{
          creation_date: %Schema{
            description: "Details about the timing in which an object was created",
            type: "string",
            example: "1980"
          },
          creator: %Schema{
            description: "The creator of the object",
            type: "string",
            example: "Bob Smithson"
          },
          is_fragile: %Schema{
            type: "boolean",
            description: "Set this flag to true is the item is fragile. This may effect packing and handling costs",
            default: false
          },
          is_cites: %Schema{
            type: "boolean",
            description:
              "Set to true if the object is governed by the Convention on International Trade in Endangered Species of Wild Fauna and Flora",
            default: false
          },
          materials: %Schema{
            type: "array",
            deprecated: true,
            description: "A list of IDs describing the types of materials used",
            items: %Schema{
              type: "string",
              example: "canvas"
            }
          },
          notes: %Schema{
            type: "string",
            description: "Any notes about the item",
            example: "Artist signature in the lower left corner"
          },
          title: %Schema{
            type: "string",
            description: "The object title",
            example: "Black Rectangle"
          }
        }
      },
      height: %Schema{
        description: "The height of the object",
        type: "string",
        example: "32"
      },
      images: %Schema{
        type: "array",
        description: "A list image urls of the object",
        items: %Schema{
          type: "string",
          format: "uri",
          example: "http://example.com/image.jpg"
        }
      },
      internal_reference: %Schema{
        description:
          "This field can be used to pass through any data that you may want returned unaltered for your own later usage",
        maxLength: 255,
        type: "string",
        example: "Accession ID: 823"
      },
      public_reference: %Schema{
        description:
          "A client defined name for the object. The value provided for public_reference may be presented in notification emails and on shipment detail pages",
        type: "string",
        maxLength: 255,
        example: "Round Smithson work"
      },
      subtype: %Schema{
        description: "The object subtype ID. Options are defined in the Object types metadata endpoint",
        type: "string",
        pattern: "^[0-9a-z_]{1,56}$",
        example: "painting_unframed"
      },
      unit_of_measurement: %Schema{
        type: "string",
        enum: [
          "in",
          "cm"
        ],
        example: "in"
      },
      value: MonetaryAmount,
      value_currency: Currency,
      weight: %Schema{
        description: "The weight of the object",
        type: "string",
        example: "3.0"
      },
      weight_unit: %Schema{
        description: "The unit of the object",
        type: "string",
        enum: [
          "lb",
          "kg"
        ],
        example: "lb"
      },
      width: %Schema{
        description: "The width of the object",
        type: "string",
        example: "15"
      }
    }
  end

  def object_fields_with_response_fields() do
    object_fields()
    |> Map.put(:id, %Schema{
      type: :integer,
      format: :int64
    })
    |> Map.put(:type, %Schema{
      type: "string",
      description: "The object type id",
      pattern: "^[0-9a-z_]{1,56}$"
    })
    |> Map.update!(:components, fn component_schema ->
      %{
        component_schema
        | items: %Schema{
            type: :object,
            properties: object_component_fields_with_id()
          }
      }
    end)
  end

  def object_component_fields() do
    %{
      customs: customs(),
      details: %Schema{
        type: "object",
        properties: %{
          creation_date: %Schema{
            description: "Details about the timing in which an object was created",
            type: "string",
            example: "1980"
          },
          creator: %Schema{
            description: "The creator of the object",
            type: "string",
            example: "Bob Smithson"
          },
          notes: %Schema{
            type: "string",
            description: "Any notes about the item",
            example: "Artist signature in the lower left corner"
          },
          title: %Schema{
            type: "string",
            description: "The object title",
            example: "Black Rectangle"
          }
        }
      },
      internal_reference: %Schema{
        description:
          "This field can be used to pass through any data that you may want returned unaltered for your own later usage",
        maxLength: 255,
        type: "string",
        example: "Accession ID: 823"
      },
      public_reference: %Schema{
        description:
          "A client defined name for the object. The value provided for public_reference may be presented in notification emails and on shipment detail pages",
        type: "string",
        maxLength: 255,
        example: "Round Smithson work"
      },
      type: %Schema{
        description:
          "The object component type ID. Options are defined in the Object Component types metadata endpoint",
        type: "string",
        pattern: "^[0-9a-z_]{1,56}$",
        example: "painting_framed"
      },
      value: MonetaryAmount,
      value_currency: Currency
    }
  end

  def object_component_fields_with_id() do
    object_component_fields()
    |> Map.put(:id, %Schema{
      type: :string,
      description: "The id of the component in UUID format",
      format: :uuid
    })
  end

  defp customs() do
    %Schema{
      type: "object",
      properties: %{
        country_of_origin: %Schema{
          description: "The ISO 3166-1 alpha-2 country code where the object was made or manufactured",
          type: "string",
          maxLength: 2,
          minLength: 2,
          example: "US"
        },
        eu_exempt_category: %Schema{
          description:
            "Set to `true` when the item is classified under HS 9701 to 9706 (original artwork, antiques, and collectors' pieces such as stamps and coins), which EU customs exempts from the manufacturer identifier requirement.\n\nWhen `null`, Arta derives the value from the item's HS code on the EEI form. An explicit `false` is kept.",
          type: "boolean",
          nullable: true,
          example: true
        },
        hs_code: %Schema{
          description:
            "The Harmonized System code for the object. This is a 6-10 digit code used to classify traded products",
          type: "string",
          example: "123456"
        },
        manufacturer_product_id: %Schema{
          description:
            "The identifier assigned by the maker or supplier, such as a model or reference number, an ISBN, or the set and card number of a trading card.\n\nNeeded alongside `merchant_product_id` for items shipped into the EU from outside the EU, unless `eu_exempt_category` is `true`.",
          type: "string",
          maxLength: 100,
          nullable: true,
          example: "REF-2041-B"
        },
        manufacturer_product_id_standardized: %Schema{
          description: "Set to `true` when `manufacturer_product_id` is a GTIN, EAN, UPC or ISBN",
          type: "boolean",
          default: false,
          example: false
        },
        medium: %Schema{
          description:
            "The medium of the object. This is a description of the material or materials used to create the object",
          type: "string",
          example: "oil on canvas"
        },
        merchant_product_id: %Schema{
          description:
            "Your own identifier for the item, such as a SKU, lot number or listing ID.\n\nFrom November 1, 2026, EU customs requires a merchant and a manufacturer product identifier for each item shipped to a consumer in the EU from outside the EU. Arta collects both on the EEI form of every shipment into the EU from outside the EU, prefilled from these fields. When this field is blank, the `internal_reference` is used instead.",
          type: "string",
          maxLength: 100,
          nullable: true,
          example: "SKU-48213"
        },
        temporary_admission: %Schema{
          description: "Select true if the goods are currently in the country under a temporary admission declaration",
          type: "boolean",
          example: true
        }
      }
    }
  end

  def package_fields() do
    %{
      depth: %Schema{
        description: "The depth of the object",
        type: "string",
        example: "3"
      },
      height: %Schema{
        description: "The height of the object",
        type: "string",
        example: "32"
      },
      objects: %Schema{
        type: "array",
        description: "A list of objects in the package",
        items: Payload.Object.call(:track)
      },
      packing_materials: %Schema{
        type: "array",
        description: "The id of a material.",
        items: %Schema{
          type: "string",
          example: "cardboard"
        }
      },
      unit_of_measurement: %Schema{
        type: "string",
        enum: [
          "in",
          "cm"
        ],
        example: "in"
      },
      weight: %Schema{
        description: "The weight of the object",
        type: "string",
        example: "3.0"
      },
      weight_unit: %Schema{
        description: "The unit of the object",
        type: "string",
        enum: [
          "lb",
          "kg"
        ],
        example: "lb"
      },
      width: %Schema{
        description: "The width of the object",
        type: "string",
        example: "15"
      }
    }
  end

  def package_fields_for_track_shipments() do
    package_fields()
    |> Map.merge(%{
      objects: %Schema{
        type: "array",
        description: "A list of objects in the package",
        items: Payload.Object.call(:track)
      }
    })
  end

  def package_fields_for_response() do
    package_fields()
    |> Map.merge(%{
      id: %Schema{
        type: :integer,
        format: :int64,
        description: "The id of the package"
      },
      eta: %Schema{
        type: "string",
        description: "The expected delivery date for this package in the `MM/DD/YYYY` format",
        example: "01/01/2021",
        nullable: true
      },
      handle_with_care: %Schema{
        type: "boolean",
        description: "Set this flag to true if the package should be handled with care"
      },
      is_sufficiently_packed: %Schema{
        type: "boolean",
        description: "Set this flag to true if the package is sufficiently packed"
      },
      objects: %Schema{
        type: "array",
        description: "A list of objects in the package",
        items: Response.Object
      },
      status: %Schema{
        type: "string",
        description: "The status of the package",
        example: "pending",
        nullable: true
      }
    })
  end

  @doc """
  The customer-provided type of a location. Accepted on request and hosted session create, and returned on
  locations, where it is null when the customer did not give one.
  """
  def location_type() do
    %Schema{
      type: :string,
      enum: ["commercial", "residential", nil],
      nullable: true,
      description:
        "The type of location: `residential` for a home or `commercial` for a business. Arta uses it to price residential collection and delivery charges and to tell parcel carriers how to treat the address. Omit it, or send null, when the type is not known",
      example: "residential"
    }
  end

  def location_fields() do
    %{
      access_restrictions: %Schema{
        type: :array,
        deprecated: true,
        items: %Schema{
          type: :string,
          description: "Id of location restriction type"
        }
      },
      address_line_1: %Schema{
        type: :string,
        description: "First line of address",
        example: "87 Richardson St"
      },
      address_line_2: %Schema{
        type: :string,
        description: "Second line of address",
        nullable: true
      },
      address_line_3: %Schema{
        type: :string,
        description: "Third line of address",
        nullable: true
      },
      city: %Schema{
        type: :string,
        description: "City",
        example: "Brooklyn"
      },
      country: %Schema{
        type: :string,
        maxLength: 2,
        minLength: 2,
        description: "The ISO 3166-1 alpha-2 country code of the current or last known location if available",
        required: true,
        example: "US"
      },
      postal_code: %Schema{
        type: :string,
        description: "The postal code",
        example: "11211"
      },
      region: %Schema{
        type: :string,
        description: "Political region name, for US states and Canada provinces, use 2 letter abbreviations",
        example: "NY"
      },
      title: %Schema{
        type: :string,
        description: "The title or name of the location",
        example: "Gallery"
      },
      contacts: %Schema{
        type: :array,
        description: "A list of contacts at the location",
        items: %Schema{
          type: :object,
          properties: %{
            name: %Schema{
              type: :string,
              example: "Contact Name"
            },
            email_address: %Schema{
              type: :string,
              example: "docs@arta.io"
            },
            phone_number: %Schema{
              type: :string,
              example: "646 828 7333"
            }
          },
          required: ["name"]
        }
      }
    }
  end

  def shipment_exception_base_fields do
    %{
      created_at: %Schema{
        type: :string,
        format: "date-time",
        example: "2024-08-13T22:44:39.593704",
        description:
          "A NaiveDatetime-formatted timestamp describing when the exception was created with microsecond precision"
      },
      exception_type_label: %Schema{
        type: :string,
        description: "An additional label providing context about the exception type (optional)",
        nullable: true
      },
      hold_until: %Schema{
        type: :string,
        description: "The date the shipment will be held until",
        nullable: true
      },
      id: %Schema{
        type: :string,
        description: "The id of the exception in UUID format",
        format: :uuid
      },
      package_id: %Schema{
        type: :integer,
        format: :int64,
        description: "The package associated with this exception (optional)",
        example: "12345",
        nullable: true
      },
      resolution: %Schema{
        type: :string,
        description: "A brief description of the method by which this exception was resolved",
        example: "Balance Cleared",
        nullable: true
      },
      source: %Schema{
        type: :string,
        description: "The source of the exception",
        example: "arta_team"
      },
      status: %Schema{
        type: :string,
        description: "The current status for this exception",
        example: "resolved",
        enum: ["new", "in_progress", "resolved"]
      },
      type: %Schema{
        type: :string,
        description: "The type of exception",
        example: "prepayment_required"
      },
      updated_at: %Schema{
        type: :string,
        format: "date-time",
        example: "2024-08-13T22:44:39.593704",
        description:
          "A NaiveDatetime-formatted timestamp describing when the exception was last updated with microsecond precision"
      }
    }
  end
end
