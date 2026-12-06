# Team 5 · 4 分钟讲稿（12/8 Section 1 合并展示）

老师 12/4 的公告：每个 section 只交一份合并稿、只演示一个产品，每组 4 分钟。
12/6 Noel 在 Teams 群里定了交法（班级仓库 `final/README.md` 和 issue #28）：

- 每组把 `slides.pptx` 和 `handout.md` 放进班级仓库的 `final/section-1/P05/`，一组一个 PR，标题 `Final deck: S1 P05`。
- 截止是周一 12/7 12:00 代码冻结，之后 Team 7 拼合并稿。展示在周二 12/8 08:30，LH2。
- 演示只用共享网站，演示页要有链接或二维码、3–4 个步骤，再附 1–2 张同样页面的截图备用。格式照 P03 的稿子（第 9 页演示，第 10 页截图）。

| 文件 | 用途 |
|---|---|
| `Team5-P05-4min.pptx` | 我们的 5 页。第 5 页是备用截图，放映时已设为隐藏（和 P01 一样），讲完演示翻页会直接到下一组。每页的英文讲稿在演讲者备注里。和班级仓库 `final/section-1/P05/slides.pptx` 是同一个文件 |
| `handout.md` | 一页讲义：3 个用户故事（含验收标准和线上检查）、障碍 IMP-P05-01、链接。格式照 P01、P03 的 handout.md |

讲稿合计约 500 词，正常语速 3 分 40 秒左右，剩下的时间留给演示时点页面。可以一人讲一页，第 4 页让操作电脑的人讲。
页序照 P03：章程 → 用户故事 → 障碍 → 演示 → 备用截图，演示放最后，讲完直接结束。

## 第 1 页 · 章程、角色、愿景（约 55 秒）

**中文提示**：开场让每个人报名字；说清楚目标和“三种答案”，再用一句话讲愿景，最后点一下角色和工具。

> We are Team 5, P05 AI Matching. [Each member says their name.]
> Our charter: improve the fit between students and placements, with AI-assisted recommendations that can be explained. Today every student gets one of three answers for every open internship: can apply, one thing to do, or not now, each with a reason. Our vision in one line: every student knows where they stand.
> Alghala is our Scrum Master, Che the Product Owner, Maha owns the data, Leonard the interface, and Yonghan testing and the Scrum of Scrums. We built on Supabase, the database all seven teams share, with a pretrained model called gte-small, and GitHub.

## 第 2 页 · 三个用户故事、四个 Sprint（约 60 秒）

**中文提示**：每个故事只说一句话、一个数字；Sprint 一口气带过；最后一句指向讲义。

> Three user stories, each checked on the live data. A co-op student sees what she can apply to now, and why: Layla can apply to 30 internships, and 15 more need one thing from her. A student created by another team gets AI-ranked results straight away: Mira was created by Team 1, not by us, and P05 scored her goal live. And the coordinator can check any result and answer a student’s question: 25 questions, each linked to its result.
> Four sprints got us here: a prototype; then the shared database and real AI; then integration into the class app; and this sprint, the coordinator’s replies saved to the database and Matches in the student menu.
> Our MVP: for any student in the shared database, an answer, a reason and a Top 3 for every open internship. The acceptance criteria are in the handout.

## 第 3 页 · 障碍、回顾、经验（约 50 秒）

**中文提示**：Team 1 就排在我们前面，他们的障碍 IMP-P01-01 和我们的是同一件事，所以开头一句带过，重点讲我们怎么解决、为什么提前交付。最后一句引到演示。

> Team 1 showed you our key impediment from their side; here is ours. At the first handover on 16 November, P05 could not read Team 1’s students: different field names, 14 skills instead of 44, even one job ID meaning a different job.
> We made the shared database the data contract: one owner per table, a field mapping, and one read client for the whole app. The Scrum of Scrums merge plan scheduled that client for 28 November to 4 December; we delivered it on 23 November.
> Retrospective: since then every database change is a numbered migration, and every open question has one owner and a date.
> What worked: agreeing the data before the screens, and testing what we claim. Next time: agree the app on day one, and give every dependency an owner and a date. Now the demo.

## 第 4 页 · 演示（约 75 秒）

**中文提示**：提前在电脑上打开共享网站，停在 Student → Matches。幻灯片上的二维码直接打开 Matches 页。

1. Student → Matches：先看 Layla 的结果和理由。
2. 点 Mira（Team 1 建的学生），马上出结果。
3. 切到 “With AI similarity”：意思相近的职位往前排，“能不能申请”不变。
4. 右上角切到 Admin → Match checks：打开一个结果，看它用了哪些要求和版本，再看 Questions 里的学生提问。

> As a student, I open Matches. Here are Layla’s answers, each with a plain reason, like “you have verified SQL, which it requires”. Then I pick Mira, a student Team 1 created in the shared database: P05 ranks her straight away.
> I switch to “With AI similarity”: jobs close in meaning to her goal move up, but who can apply does not change. Rules decide, the AI only orders, and a person approves every placement.
> In Admin, Match checks shows exactly which requirements and data versions a result used, and the student’s question about it.
> Same look, same menus and one shared database: this is one product, not seven. The details are in the handout. Thank you.

**关于回复（12/6 更新）**：Noel 12/6 在服务器上配好了我们的密钥，线上检查返回 `enabled: true`、团队 `P05`，所以协调员页面会出现 “Send reply”。

- 练习提问只有一条（CH-Z001，练习学生 COOP-Z001），**回复一次就关闭**，不能重来。
- 所以**彩排和平时测试都不要点 Send reply**。
- 正式演示时要不要现场回一次，由组里决定。不回也没关系，讲稿本来就只说“看学生的提问”。

## 第 5 页 · 备用截图（只在网络或网站出问题时用）

这页放映时是隐藏的。真要用时，在放映中右键 → 查看所有幻灯片，点它；或者展示前在 PowerPoint 里取消隐藏。

**中文提示**：两张图都是 12/6 从共享网站截的：左边是 Mira 的 Matches（AI 排序和理由），右边是 Admin → Match checks 里 Layla 的结果（要求、证据和版本）。

> These are the same pages, taken from the common site. On the left, Mira, a student Team 1 created: P05 ranks her straight away, and with AI similarity the jobs closest to her goal come first, each with its reasons. Who can apply does not change.
> On the right, the coordinator’s view: Layla’s result shows each requirement, the evidence behind it, and the profile and job versions it used.
> Same look, same menus and one shared database: this is one product, not seven. The details are in the handout. Thank you.

## 问答准备：老师说问题会围绕“第四年”和“IPP app 的演变”

**Q: How did the app evolve? / app 是怎么一步步变成现在这样的？**
> Each team first built its own prototype. In Sprint 2 we agreed one shared database as the data contract, with one owner per table. On 23 November the class chose Group 2’s Launchpad as the common app, and the merge lead fitted the first modules into it. Since then each team adds its part through a pull request that must pass type checks, tests and a build: Team 1’s profiles, Team 4’s faculty review, Team 6’s skills training, and our Matches page and coordinator replies. The app was frozen on 7 December for this demo.

中文意思：先各做各的原型，再定共享数据库这个“数据合同”，11/23 全班选了 Group 2 的 Launchpad，之后每个组通过 PR 把模块并进去，每次都要过同样的自动检查，12/7 冻结。迁进 Launchpad 是合并负责人做的，不要说成是我们做的。

**Q: What happens next, for next year’s students? / 明年的学生用的话，下一步是什么？**
> Three things. Connect Launchpad’s own profile and job pages to the shared database, so there is one source of truth. Release our AI vocabulary fix as a new method version, ai-embed-1.1.0, and evaluate the AI with a real coordinator’s judgement instead of our own labels. And add real sign-in, so writes can move from practice data to real records.

**Q: Does the AI decide who gets the internship? / AI 决定谁拿到实习吗？**
> No. Rules decide who can apply, the AI only changes the order, and a person at the co-op office approves every placement.

（这也是老师 Sprint 4 资料里那道判断题的答案：高匹配分不等于有资格，人来决定。）

**Q: How would this scale? / 规模变大怎么办？**（呼应老师开场讲的 Big Dig 和项目扩展）
> The parts that let seven teams work together are the ones that scale: every table has one owner, every database change is a numbered migration, and every AI result names its method version, so a change never silently rewrites old results.

**Q: Did the AI ever get it wrong? / AI 出过错吗？**（讲义里没写这条，被问到再讲）
> Yes. “Customer journey mapping” was suggested as healthcare operations; it means UX research. We added synonyms to the shared vocabulary on 23 November, and it now reaches UX research first. Stored results are never edited, so the fix will be stored again under a new method version, ai-embed-1.1.0.
