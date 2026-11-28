# Clean and reset the source repository after delivery

The owner explicitly requested a dedicated task in this repository to remove large and unnecessary files and reset its history; previous history has no retention requirement. This supersedes the history/teaching-material preservation portion of ADR 0001. The previously approved separate `evanscastonguay/skills` destination remains in scope; no rename of this repository is assumed.

Publish the complete implementation context and tickets before implementation. Once the new collection is delivered and the necessary context/provenance is preserved, the implementer will reduce this repository to useful migration records and a concise pointer to the maintained collection, then replace its default branch history with a clean root. Deleting files in an ordinary commit is insufficient because the historical blobs remain reachable.

The cleanup must account for other branches/tags, stale links, old clones and GitHub's retained pull-request/cached objects. Verify a fresh normal clone is small and report what remains reachable or server-retained; do not promise physical deletion of every GitHub object. Old history need not be preserved through an archive tag or branch that would keep the large blobs reachable. The cleanup is future implementation work, not an action performed while publishing this handoff.
