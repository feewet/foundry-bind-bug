## Foundry bug reproduction

This repository is meant to minimally recreate a bug when generating bindings using `forge bind`. I'm fairly certain the bug is caused by trying to generate bindings for contracts that exceed the contract size limit.

To recreate the crash run:
 
`forge build && forge bind`
