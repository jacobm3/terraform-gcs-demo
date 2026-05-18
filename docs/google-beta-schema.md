# google_storage_bucket (google-beta v5.45.2)

Generated with `terraform providers schema -json`.

## Top-level attributes

| Attribute | Type | Mode | Description |
|---|---|---|---|
| `default_event_based_hold` | `bool` | optional | Whether or not to automatically apply an eventBasedHold to new objects added to the bucket. |
| `effective_labels` | `["map","string"]` | computed | All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Terraform, other clients and services. |
| `enable_object_retention` | `bool` | optional | Enables each object in the bucket to have its own retention policy, which prevents deletion until stored for a specific length of time. |
| `force_destroy` | `bool` | optional | When deleting a bucket, this boolean option will delete all contained objects. If you try to delete a bucket that contains objects, Terraform will fail that run. |
| `id` | `string` | optional |  |
| `labels` | `["map","string"]` | optional | A set of key/value label pairs to assign to the bucket. |
| `location` | `string` | required | The Google Cloud Storage location |
| `name` | `string` | required | The name of the bucket. |
| `project` | `string` | optional | The ID of the project in which the resource belongs. If it is not provided, the provider project is used. |
| `project_number` | `number` | computed | The project number of the project in which the resource belongs. |
| `public_access_prevention` | `string` | optional | Prevents public access to a bucket. |
| `requester_pays` | `bool` | optional | Enables Requester Pays on a storage bucket. |
| `rpo` | `string` | optional | Specifies the RPO setting of bucket. If set 'ASYNC_TURBO', The Turbo Replication will be enabled for the dual-region bucket. Value 'DEFAULT' will set RPO setting to default. Turbo Replication is only for buckets in dual-regions.See the docs for more details. |
| `self_link` | `string` | computed | The URI of the created resource. |
| `storage_class` | `string` | optional | The Storage Class of the new bucket. Supported values include: STANDARD, MULTI_REGIONAL, REGIONAL, NEARLINE, COLDLINE, ARCHIVE. |
| `terraform_labels` | `["map","string"]` | computed | The combination of labels configured directly on the resource and default labels configured on the provider. |
| `uniform_bucket_level_access` | `bool` | optional | Enables uniform bucket-level access on a bucket. |
| `url` | `string` | computed | The base URL of the bucket, in the format gs://<bucket-name>. |

## Nested blocks

### autoclass

| Attribute | Type | Mode | Description |
|---|---|---|---|
| `enabled` | `bool` | required | While set to true, autoclass automatically transitions objects in your bucket to appropriate storage classes based on each object's access pattern. |
| `terminal_storage_class` | `string` | optional | The storage class that objects in the bucket eventually transition to if they are not read for a certain length of time. Supported values include: NEARLINE, ARCHIVE. |

### cors

| Attribute | Type | Mode | Description |
|---|---|---|---|
| `max_age_seconds` | `number` | optional | The value, in seconds, to return in the Access-Control-Max-Age header used in preflight responses. |
| `method` | `["list","string"]` | optional | The list of HTTP methods on which to include CORS response headers, (GET, OPTIONS, POST, etc) Note: "*" is permitted in the list of methods, and means "any method". |
| `origin` | `["list","string"]` | optional | The list of Origins eligible to receive CORS response headers. Note: "*" is permitted in the list of origins, and means "any Origin". |
| `response_header` | `["list","string"]` | optional | The list of HTTP headers other than the simple response headers to give permission for the user-agent to share across domains. |

### custom_placement_config

| Attribute | Type | Mode | Description |
|---|---|---|---|
| `data_locations` | `["set","string"]` | required | The list of individual regions that comprise a dual-region bucket. See the docs for a list of acceptable regions. Note: If any of the data_locations changes, it will recreate the bucket. |

### encryption

| Attribute | Type | Mode | Description |
|---|---|---|---|
| `default_kms_key_name` | `string` | required | A Cloud KMS key that will be used to encrypt objects inserted into this bucket, if no encryption method is specified. You must pay attention to whether the crypto key is available in the location that this bucket is created in. See the docs for more details. |

### lifecycle_rule


**Nested blocks below:** `action`, `condition`

### logging

| Attribute | Type | Mode | Description |
|---|---|---|---|
| `log_bucket` | `string` | required | The bucket that will receive log objects. |
| `log_object_prefix` | `string` | optional | The object prefix for log objects. If it's not provided, by default Google Cloud Storage sets this to this bucket's name. |

### retention_policy

| Attribute | Type | Mode | Description |
|---|---|---|---|
| `is_locked` | `bool` | optional | If set to true, the bucket will be locked and permanently restrict edits to the bucket's retention policy.  Caution: Locking a bucket is an irreversible action. |
| `retention_period` | `number` | required | The period of time, in seconds, that objects in the bucket must be retained and cannot be deleted, overwritten, or archived. The value must be less than 3,155,760,000 seconds. |

### soft_delete_policy

| Attribute | Type | Mode | Description |
|---|---|---|---|
| `effective_time` | `string` | computed | Server-determined value that indicates the time from which the policy, or one with a greater retention, was effective. This value is in RFC 3339 format. |
| `retention_duration_seconds` | `number` | optional | The duration in seconds that soft-deleted objects in the bucket will be retained and cannot be permanently deleted. Default value is 604800. |

### timeouts

| Attribute | Type | Mode | Description |
|---|---|---|---|
| `create` | `string` | optional |  |
| `read` | `string` | optional |  |
| `update` | `string` | optional |  |

### versioning

| Attribute | Type | Mode | Description |
|---|---|---|---|
| `enabled` | `bool` | required | While set to true, versioning is fully enabled for this bucket. |

### website

| Attribute | Type | Mode | Description |
|---|---|---|---|
| `main_page_suffix` | `string` | optional | Behaves as the bucket's directory index where missing objects are treated as potential directories. |
| `not_found_page` | `string` | optional | The custom object to return when a requested resource is not found. |
