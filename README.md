# Ecto.UUIDv8

An Ecto type for UUID version 8 strings.

Version 8 identifiers are friendlier to you and to your database when used as
primary keys. Quoting [RFC9562][rfc]:

> UUID version 8 features a format for experimental or vendor-specific use 
> cases. The only requirement is that the variant and version bits MUST be set.

Version 4 identifiers utilize 122 bits of randomness (the other
6 bits are used for versioning) causing records to spread uniformly across
your indexes. Being random they are also indistinguishable. Instead we use 74
bits of randomness per millisecond with the higher bits being time and the 
lower bits being random.

In addition the identifiers can be parameterized per table to add a tag
documenting the source of the identifier as described in the blog post
from Stripe [designing APIs for humans][objectids].

See `Ecto.UUIDv8` for the options.

Example UUIDs:

| Version | Options                 | UUID                                   |
| ------: | ----------------------- | -------------------------------------- |
| 4       | n/a                     | `c52c41fb-da84-4bd9-9bc6-23ac53fa649d` |
| 4       | n/a                     | `804647b2-6aac-4079-bb85-9bb3dd2b1031` |
| 8       | `[]`                    | `01881b68-69c4-89ac-841d-3f5d3e532ff2` |
| 8       | `[]`                    | `01881b68-69c4-8134-a6bc-97642e5b9a36` |
| 8       | `tag: 0xD0C`            | `01881b74-f303-8d0c-84bc-7933009bfb33` |
| 8       | `tag: 0xFEE`            | `01881b75-cbad-8fee-ad2b-485ad44d639a` |
| 8       | `seq: true`             | `01881b77-b689-8939-8000-3b8290bf1f1b` |
| 8       | `seq: true`             | `01881b77-b689-8a72-8004-2a2f17992a6c` |
| 8       | `seq: true, tag: 0xE55` | `01881b7c-48a7-8e55-80cd-70a62c706a37` |
| 8       | `seq: true, tag: 0xE55` | `01881b7c-48a8-8e55-80d3-c5365d794a63` |


## Installation

Add to your dependencies:

```elixir
{:ecto_uuid_v8, "~> 1.0.0"}
```

Note this uses the `Ecto` module name and namespace. If there is ever then
then we will rename the module and bump the minor version, or retire the
library if it's functionality is replaced.

## Performance

This library delegates most of the work to the existing `Ecto.UUID` type
which is highly optimized. The performance can be verified by running
the [soak test script](soak.exs) - instructions are inside the script.


[objectids]: https://dev.to/stripe/designing-apis-for-humans-object-ids-3o5a
[rfc]: https://datatracker.ietf.org/doc/html/rfc9562#name-uuid-version-8
