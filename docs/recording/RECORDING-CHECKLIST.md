# Recording checklist (every lesson)

## Before
- [ ] `git switch lesson-NN-start` on a fresh clone; `make setup` green
- [ ] Terminal: 18 pt+ font, a clean prompt, no shell history, notifications off
- [ ] No real account IDs, emails, IPs, or company names on screen. Use the synthetic values from `*.example` files.
- [ ] Cloud lessons: budget alert set; `make teardown CLOUD=…` ready
- [ ] The course map is open in a corner, with the current block highlighted

## During (the five beats)
1. **SEE IT:** show the finished result of this lesson first (the 30-second demo moment)
2. **UNDERSTAND IT:** metaphor → picture → real term
3. **BUILD IT:** I do, we do, you do (pause the screen with the you-do checklist)
4. **CHECK IT:** run the checkpoint command, show it green, and show the `git diff` against the tag
5. **REMEMBER IT:** ask the recall question and light the block on the map

## After
- [ ] Tear down every cloud resource and screenshot the empty console
- [ ] Cut the tag (see `docs/labs.md`) and update CHANGELOG and PROGRESS
- [ ] Change the lesson file's status from OUTLINE to RECORDED, with real expected output
- [ ] Clip the demo moment for content (see `docs/content-hooks.md`)
