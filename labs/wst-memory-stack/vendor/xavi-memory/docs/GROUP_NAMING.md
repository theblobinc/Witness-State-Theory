# Witness group naming

Canonical witness correlation terminology is now:

- `group_id`: scalar membership of one witness/observation/chain.
- `groups`: aggregated group records.
- `group_count`: number of distinct groups.
- `holdout_groups`: groups withheld from learning/promotion.

The previous `group_id`, `groups`, `group_count`, and `holdout_groups` names are retired. No compatibility alias is part of the canonical Xavi-Memory contract.

Migration policy: historical backup files may retain old vocabulary for forensic comparison, but active source/tests/runtime schemas must not emit it.
