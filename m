Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580244;
	b=iwW1+P/REXC/ICpgxsCZ9lKiXnhVk8qD4OO83Ka5YkX+BFq+jnWWFJZAqKax13n5oN63
	 xCNyUcOJ7WWr1rAF5tY9B7cm9NJu8FwsqB8GHPl2NHb763fKr70RJBFQT83IQfXkRgUQv
	 sRtp3SZJa76nCqRp7CmqYGfJdD484mkq8rHhGCHMvuOhCjB3P0JypUYKQ0Z2ENruRm9bT
	 x0IvO8dVdKHviFFFT+GgmYlAs7UlEGKILbbLKW/2gTZ9aotohFYJPu0TBfEDsn9U3EPbd
	 EQOrXuFRhNXpni9uLUj39MuTJYovMkbxUepJ/W42WFVpUS78N5zHmglgo24GBYH+kWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580244;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gjp5278hNYKaQEuZOLPJvSB5FuYpRYwKSq5dzNxdEIo=;
	b=Qfr/44zcI4ylGgSQcCFTbkaY86dDk20s5vCufdn7EBFmji9mrE25HcapqedCWOKLxfrK
	 ZJwz8hoFEGN+VqSc2Y5CwC9XLUkL8PfBLo4UoSOv9tMVMxNBDEaO++CSNj7t4mWXvw5SE
	 Pf1PQFztj7C7sry50jqenkbhs5eU+5gDhbzpmfQUbC7RS7HHR+N1979vdPs0qQn/b/J25
	 z17Tu3RGjGZQDC/0ETIt8hHbNEEKPDop6xgQSnWXG30nsX2vsN0NUmZiu/QK0vK2/WMel
	 P5agTCkvPESkAvAOZcKN531npkdyQTZl0D3pHMAPlQ7eZHIXxCaWaL2D8KaRZY9HpuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=HJjzM8rF;
	arc=none smtp.remote-ip=203.205.221.239
Received: from out203-205-221-239.mail.qq.com (out203-205-221-239.mail.qq.com [203.205.221.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB38D606A32D
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 07:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB38D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=HJjzM8rF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797580240; bh=gjp5278hNYKaQEuZOLPJvSB5FuYpRYwKSq5dzNxdEIo=;
	h=From:To:Cc:Subject:Date;
	b=HJjzM8rFjGkvR5POK2NuISAn/4SsYiDCf526yy7KqnvK09HYAqzmandw/R+W8BPq1
	 h2E3ihMDs0nJFXiPRhVIZvTU18UqzwU8Bqu5HCjmG6s1mPRB6SQgo5GtLRGylIV09Y
	 XEhflzWC87y1anLAcapu5IeafemCE2ADXFgVUSD0=
Received: from ubuntu-2204-wmy.. ([223.11.53.139])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id CA500035; Fri, 18 Dec 2026 15:50:37 +0800
X-QQ-mid: xmsmtpt1797580237tdy3cryne
Message-ID: <tencent_6A0C3F5F1675105A0D451A7C4A3F6A964108@qq.com>
X-QQ-XMAILINFO: NQjOCQFeM/SFEXz3EOtPR+NJrQQS65t+ZdYSszFqsfkZNPOr+LEwaLnhC0QFP6
	 /NdKJBQ8jmyNOod7ml1jRubVUrLcqFylUCc5vOqsF6SYpB4FRnMdm+BkDrBkYURsG8qFX0ogLdff
	 9Z9JvuXWsSVA7GMfypHdfgL9pTcR3d2GQL4qLheLREVyStoDQZlSQ3FIMI1rKP34vW1W03KFILcg
	 zlKbBIyb8Rjcz+/ozXEs0/coJNrGaQfQvkjb1DHKsU3BtxrjfRCTKcvBAdiyaFQGG7BeNdFuvos8
	 NvUxqw5ZvycQT5XNouzThnIzLZjAKqDPVkvLLmHMAeBkdw9O/AR5gK/Egh5Bkcw4UfqMpq0XsCkR
	 Hk6s5QiP8y8cxdYHSxJp8Hh0Xoltp+zG7X228/77bBRvsfPAuzTC3WMoENGfnbyjEB8WrOEFRsiN
	 X4zfjsuHxAPeLmqWp7yyMN6MBXBjr5uhh5GLTI6S1R8DRdKvpMsu9nS/X3/SaCLaQrEWGIND0cHR
	 GnPL0jKUswoyrRcJkXUwajAuC9NyVU9OYtsF4qYw5OT+5/gc/8WbuhQTErRBEOlOsjyFd8A7AZSv
	 Q8e2D8keZJdmdY2VPjAQvQO46Bj3RDnFcJR+b6/cyljbuYNWFW6upFKQ6l6ZR+KbBJ3pHYcRKBfk
	 uCf4i6ljInQJsCZ/N3DnNLlJ+u5klee7ktvNXY5TVwKD4Nn+DYnt+oc3Wt3Nmft5W1e7RWYGoyzy
	 a8/7CEhdQ/Ly6IBolVoK7njIViQ5dY8MnkhA9GjG1trEd1svdrYxAuXCXMFSCow5XKEs0RAI2+tj
	 ZHtniqQmVrZAF9iuy8YMaDxu7Wf+0O4/PuUWVLAkzcavw3x+Px/0M9mcIb3SEI6BeKhclXK+DcnT
	 0ro5DPz3LakHBMnwQmMowpHTZqZ5YwhLltLfIIXzbpSP7C+pZzzUWE3UxLqoSDFj9VY0ccw+mftn
	 Xivg74lHGjmh4fMoQZP4ftPeaWMZ1xL/KiymwuXL6R6uumCWpkCbr874XQSuRD5tR1sDHJpl4s7Z
	 qdI3B6uDsBQPRprNHT9G2bjy9dwjWO37nKqqh/PlPqC86NhkUJ3QQfH8GCl/5eLNMREXVXbgTZiT
	 l3Tr3BjbdST/9o3JEO3K5JEcGeURAu/f/gRWcCwc4Jpgk8dKHM72poVFq2VNnqM3zOQvmq6dIDkR
	 I72lU=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Wu Ming Yi <1018245506@qq.com>
To: linux-doc@vger.kernel.org
Cc: Alex Shi <alexs@kernel.org>,
	Yanteng Si <si.yanteng@linux.dev>,
	Dongliang Mu <dzm91@hust.edu.cn>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wu Ming Yi <1018245506@qq.com>
Subject: [PATCH] docs/zh_CN: add real-time core-api translation
Date: Fri, 18 Dec 2026 15:50:29 +0800
X-OQ-MSGID: <20261218075029.11719-1-1018245506@qq.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Translate the following Documentation/core-api/real-time/ documents
into Simplified Chinese:

  - index.rst
  - theory.rst
  - differences.rst

Also add the real-time/index entry to the zh_CN core-api toctree.
The toctree only references the translated documents for now.

Update the translation through commit 13d48be7a072 ("docs: real-time:
mention the hrtimer sleeper HARD path").

The translation was drafted with the assistance of Claude Code
(model: deepseek-v4.1) and revised with the submitter; it was
verified with make htmldocs.

Signed-off-by: Wu Ming Yi <1018245506@qq.com>
---
 .../translations/zh_CN/core-api/index.rst     |   1 +
 .../zh_CN/core-api/real-time/differences.rst  | 277 ++++++++++++++++++
 .../zh_CN/core-api/real-time/index.rst        |  23 ++
 .../zh_CN/core-api/real-time/theory.rst       | 129 ++++++++
 4 files changed, 430 insertions(+)
 create mode 100644 Documentation/translations/zh_CN/core-api/real-time/differences.rst
 create mode 100644 Documentation/translations/zh_CN/core-api/real-time/index.rst
 create mode 100644 Documentation/translations/zh_CN/core-api/real-time/theory.rst

diff --git a/Documentation/translations/zh_CN/core-api/index.rst b/Documentation/translations/zh_CN/core-api/index.rst
index 453a02cd1..aaf8301d1 100644
--- a/Documentation/translations/zh_CN/core-api/index.rst
+++ b/Documentation/translations/zh_CN/core-api/index.rst
@@ -30,6 +30,7 @@
    workqueue
    watch_queue
    symbol-namespaces
+   real-time/index
 
 数据结构和低级实用程序
 ======================
diff --git a/Documentation/translations/zh_CN/core-api/real-time/differences.rst b/Documentation/translations/zh_CN/core-api/real-time/differences.rst
new file mode 100644
index 000000000..95be06cc0
--- /dev/null
+++ b/Documentation/translations/zh_CN/core-api/real-time/differences.rst
@@ -0,0 +1,277 @@
+.. SPDX-License-Identifier: GPL-2.0
+.. include:: ../../disclaimer-zh_CN.rst
+
+:Original: Documentation/core-api/real-time/differences.rst
+
+:翻译:
+
+  武明义 Wu Ming Yi <1018245506@qq.com>
+
+========================
+实时内核与普通内核的差异
+========================
+
+:作者: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
+
+前言
+====
+
+借助强制线程化中断和睡眠自旋锁，之前造成
+较长调度延迟的代码路径已可被抢占，并移入
+进程上下文。调度器因而能更有效地管理这些
+路径，并以更低延迟响应更高优先级的任务。
+
+以下各章概述 PREEMPT_RT 内核与标准（非
+PREEMPT_RT）内核的主要差异。
+
+锁
+==
+
+spinlock_t 等自旋锁用于为同时被中断上下
+文和进程上下文访问的数据结构提供同步。因
+此加锁函数也提供带 _irq() 或 _irqsave()
+后缀的变体，在获取锁前禁用中断，确保在中
+断开启时也能在进程上下文中安全获取该锁。
+
+但在 PREEMPT_RT 系统上，中断被强制线程
+化，不再运行于硬中断上下文，因此使用
+spinlock_t 时加锁过程无需禁用中断。
+
+对于中断处理、调度器及定时器子系统等底层
+核心组件，内核使用 raw_spinlock_t。该锁
+类型保留传统语义：禁用抢占，与 _irq() 或
+_irqsave() 配合使用时还禁用中断，确保必
+须保持不可抢占或禁用中断的临界区得到正确
+同步。
+
+执行上下文
+==========
+
+PREEMPT_RT 系统中的中断处理通过线程化中
+断在进程上下文中调用。内核其他部分也通过
+不同机制将执行转移到线程上下文。其目标是
+保持执行路径可抢占，使调度器能在更高优先
+级任务需要运行时中断它们。
+
+下面概述参与向线程化、可抢占执行转变的各
+内核子系统。
+
+中断处理
+--------
+
+PREEMPT_RT 系统中所有中断都被强制线程
+化，例外的是使用 IRQF_NO_THREAD、
+IRQF_PERCPU 或 IRQF_ONESHOT 标志请求的中
+断。
+
+IRQF_ONESHOT 标志与线程化中断配合使用，
+即通过 request_threaded_irq() 注册且仅提
+供线程化处理程序的中断。其作用是使中断线
+保持屏蔽，直至线程化处理程序执行完毕。
+
+这种情况下如果还提供了主处理程序，则该处
+理程序绝不能获取任何睡眠锁，因为它不会被
+线程化。该处理程序应当尽量精简，并且必须
+避免引入延迟，例如在硬件寄存器上忙等。
+
+软中断、下半部处理
+------------------
+
+软中断由中断处理程序触发，并在其返回后执
+行。软中断运行在线程上下文中，可被其他线
+程抢占。不要假定软中断上下文在禁用抢占的
+情况下运行。因此，不能在进程上下文中依赖
+local_bh_disable() 等机制保护 per-CPU 变
+量：PREEMPT_RT 下软中断处理程序可被抢
+占，这种做法无法提供可靠的同步。
+
+如果出于性能原因需要此类保护，可考虑使用
+local_lock_nested_bh()。在非 PREEMPT_RT
+内核上，它允许 lockdep 验证下半部已禁
+用；在 PREEMPT_RT 系统上，它添加必要的加
+锁以提供正确的保护。
+
+使用 local_lock_nested_bh() 还能使加锁范
+围明确，便于读者和维护者理解。
+
+per-CPU 变量
+------------
+
+应避免仅使用 preempt_disable() 保护对
+per-CPU 变量的访问，尤其是临界区执行时间
+无上限或可能调用会睡眠的 API 时。
+
+如果出于性能原因认为使用 spinlock_t 代价
+过高，可考虑使用 local_lock_t。在非
+PREEMPT_RT 配置下，禁用 lockdep 时无运行
+时开销；启用 lockdep 时，它验证该锁仅在
+进程上下文中获取，绝不会从软中断或硬中断
+上下文获取。
+
+在 PREEMPT_RT 内核上，local_lock_t 由
+per-CPU 的 spinlock_t 实现，为 per-CPU
+数据提供安全的本地保护，同时保持系统可抢
+占。
+
+由于 PREEMPT_RT 上的 spinlock_t 不禁用抢
+占，不能依靠其隐含的抢占禁用效果保护
+per-CPU 数据。如果这种继承而来的抢占禁用
+必不可少，而因性能约束、代码简洁性或 API
+抽象边界无法使用 local_lock_t，则
+preempt_disable_nested() 可能是合适的替
+代方案。在非 PREEMPT_RT 内核上，它通过
+lockdep 验证抢占已禁用；在 PREEMPT_RT
+上，它显式禁用抢占。
+
+定时器
+------
+
+默认情况下，hrtimer 在硬中断上下文中执
+行，例外的是使用 HRTIMER_MODE_SOFT 标志
+初始化的定时器，它们在软中断上下文中执
+行。
+
+在 PREEMPT_RT 内核上，这种行为反转：
+hrtimer 默认在软中断上下文中执行，通常在
+ktimers 线程内。该线程以最低的实时优先级
+运行，在任何 SCHED_OTHER 任务之前执行，
+又不会干扰更高优先级的实时线程。如需在
+PREEMPT_RT 上显式要求在硬中断上下文中执
+行，必须用 HRTIMER_MODE_HARD 标志标记该
+定时器。
+
+用户空间休眠任务通常使用 hrtimer 保证精
+确的唤醒时间。定时器通过
+hrtimer_setup_sleeper_on_stack() 初始
+化，该函数区分实时任务和普通任务。非实时
+优先级任务的 hrtimer 在软中断上下文中处
+理，实时优先级任务则使用
+HRTIMER_MODE_HARD，以确保实时任务尽快被
+唤醒，而普通任务无法以大量唤醒（惊群）阻
+塞 CPU。
+
+内存分配
+--------
+
+kmalloc()、alloc_pages() 等内存分配 API
+需要一个 gfp_t 标志指示分配上下文。在非
+PREEMPT_RT 内核上，从中断上下文或禁用抢
+占的区段分配内存时必须使用 GFP_ATOMIC，
+因为分配器在这些上下文中不能睡眠等待内存
+可用。
+
+但在 PREEMPT_RT 内核上这种做法不可行。
+PREEMPT_RT 的内存分配器内部使用睡眠锁，
+而禁用抢占时无法获取睡眠锁。通常这不成问
+题，因为 PREEMPT_RT 将大多数传统上在禁用
+抢占或中断下运行的上下文移入允许睡眠的线
+程上下文。
+
+仍有问题的是显式禁用抢占或中断的代码。此
+类情况下，内存分配必须在临界区之外进行。
+
+该限制同样适用于 kfree()、free_pages()
+等内存释放例程，它们也可能涉及内部加锁，
+不得在不可抢占的上下文中调用。
+
+IRQ work
+--------
+
+irq_work API 提供在中断上下文中调度回调
+的机制，适用于无法进行常规调度的上下文，
+例如 NMI 处理程序内部或调度器内部，在这
+些地方使用工作队列是不安全的。
+
+在非 PREEMPT_RT 系统上，所有 irq_work 项
+在中断上下文中立即执行。标记
+IRQ_WORK_LAZY 的项推迟到下一个定时器
+tick，但仍在中断上下文中执行。
+
+在 PREEMPT_RT 系统上，执行模型发生变化。
+irq_work 回调可能获取睡眠锁或执行时间无
+上限，因此由 per-CPU 的 irq_work 内核线
+程在线程上下文中处理。该线程以最低的实时
+优先级运行，在任何 SCHED_OTHER 任务之前
+执行，又不会干扰更高优先级的实时线程。
+
+例外的是标记 IRQ_WORK_HARD_IRQ 的工作
+项，它们仍在硬中断上下文中执行。延迟项
+（IRQ_WORK_LAZY）继续推迟到下一个定时器
+tick，同样由 irq_work 线程执行。
+
+RCU 回调
+--------
+
+RCU 回调默认在软中断上下文中调用。其执行
+很重要，因为根据使用场景，这些回调要么释
+放内存，要么确保状态转换推进。将这些回调
+作为软中断链的一部分运行可能导致不期望的
+情况，例如在 ksoftirqd 中执行时与其他
+SCHED_OTHER 任务争用 CPU 资源。
+
+为避免在软中断上下文中运行回调，RCU 子系
+统提供在进程上下文中执行回调的机制。可通
+过设置启动命令行参数
+rcutree.use_softirq=0 启用该行为。在启用
+PREEMPT_RT 的内核中，该设置被强制执行。
+
+自旋直至就绪
+============
+
+“自旋直至就绪”（spin until ready）模式反
+复检查（自旋）某个数据结构的状态，直到它
+变为可用。该模式假定抢占、软中断或中断已
+被禁用。如果数据结构被标记为忙，则认为它
+正被另一个 CPU 使用，随着该 CPU 推进，自
+旋最终应当成功。
+
+示例包括 hrtimer_cancel() 或
+timer_delete_sync()。这些函数取消在禁用
+中断或软中断的情况下执行的定时器。若线程
+试图取消定时器并发现其仍处于活动状态，自
+旋等待回调完成是安全的，因为回调只可能在
+另一个 CPU 上运行，并最终结束。
+
+但在 PREEMPT_RT 内核上，定时器回调运行在
+线程上下文中。这带来一个挑战：试图取消定
+时器的更高优先级线程可能抢占定时器回调线
+程。由于亲和性约束，调度器无法将回调线程
+迁移到其他 CPU，因此即使在多处理器系统
+上，自旋也可能导致活锁。
+
+为避免这种情况，取消方和回调方都必须使用
+支持优先级继承的握手机制，使取消线程可以
+挂起直至回调完成，从而在不冒活锁风险的情
+况下确保向前推进。
+
+为在 API 层解决该问题，顺序锁得到扩展，
+允许自旋的读者与可能被阻塞的写者之间进行
+适当的交接。
+
+顺序锁
+------
+
+顺序计数器和顺序锁记录在
+Documentation/locking/seqlock.rst 中。
+
+该接口已扩展，以确保写者和自旋读者上下文
+具有恰当的抢占状态。其实现方式是将写者串
+行化锁直接嵌入顺序计数器类型，形成
+seqcount_spinlock_t 或 seqcount_mutex_t
+等复合类型。
+
+这些复合类型使读者能够检测正在进行的写操
+作，并主动提升写者优先级以帮助其完成更
+新，而不是自旋等待其完成。
+
+如果使用普通的 seqcount_t，更新期间必须
+格外注意读者与写者的同步。写者必须确保其
+更新相对于读者是串行化且不可抢占的。这无
+法用普通 spinlock_t 实现，因为
+PREEMPT_RT 上的 spinlock_t 不禁用抢占。
+此类情况下，优先使用
+seqcount_spinlock_t。
+
+不过，如果不涉及自旋，即读者只需检测写操
+作是否已开始而无需与之串行化，则使用
+seqcount_t 是合理的。
diff --git a/Documentation/translations/zh_CN/core-api/real-time/index.rst b/Documentation/translations/zh_CN/core-api/real-time/index.rst
new file mode 100644
index 000000000..e7a20619e
--- /dev/null
+++ b/Documentation/translations/zh_CN/core-api/real-time/index.rst
@@ -0,0 +1,23 @@
+.. SPDX-License-Identifier: GPL-2.0
+.. include:: ../../disclaimer-zh_CN.rst
+
+:Original: Documentation/core-api/real-time/index.rst
+
+:翻译:
+
+  武明义 Wu Ming Yi <1018245506@qq.com>
+
+========
+实时抢占
+========
+
+本文档面向对 PREEMPT_RT 内部工作机制感兴
+趣的 Linux 内核开发者与贡献者，介绍其关
+键概念，以及与非 PREEMPT_RT 配置相比所需
+的改动。
+
+.. toctree::
+   :maxdepth: 2
+
+   theory
+   differences
diff --git a/Documentation/translations/zh_CN/core-api/real-time/theory.rst b/Documentation/translations/zh_CN/core-api/real-time/theory.rst
new file mode 100644
index 000000000..6b8944f8f
--- /dev/null
+++ b/Documentation/translations/zh_CN/core-api/real-time/theory.rst
@@ -0,0 +1,129 @@
+.. SPDX-License-Identifier: GPL-2.0
+.. include:: ../../disclaimer-zh_CN.rst
+
+:Original: Documentation/core-api/real-time/theory.rst
+
+:翻译:
+
+  武明义 Wu Ming Yi <1018245506@qq.com>
+
+========
+工作原理
+========
+
+:作者: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
+
+前言
+====
+
+PREEMPT_RT 将 Linux 内核转换为实时内核。
+其做法是用可抢占并支持优先级继承的
+rtmutex 实现替换 spinlock_t 等锁原语，并
+强制使用线程化中断。由此，除内核入口代码
+（entry code）、调度器及底层中断处理例程
+等少数关键代码路径外，内核完全可抢占。
+
+该改造将大部分内核执行上下文置于调度器控
+制之下，并显著增加抢占点数量，从而缩短高
+优先级任务从可运行到在 CPU 上实际执行之
+间的延迟。
+
+调度
+====
+
+Linux 调度的核心原则及相关用户空间 API
+在
+`sched(7) <https://man7.org/linux/man-pages/man7/sched.7.html>`_
+手册页中有详细记录。Linux 内核默认使用
+SCHED_OTHER 调度策略。在该策略下，调度器
+判定某任务相对于其他可运行任务已消耗公平
+份额的 CPU 时间后，该任务才会被抢占。但
+新的 SCHED_OTHER 任务变为可运行时，该策
+略并不保证立即抢占，当前运行的任务可能继
+续执行。
+
+实时调度策略（如 SCHED_FIFO）则不同。采
+用实时策略的任务变为可运行时，若其优先级
+高于当前运行的任务，调度器会立即选择它执
+行。该任务持续运行，直到主动让出 CPU，通
+常是在某事件上阻塞。
+
+睡眠自旋锁
+==========
+
+各类锁及其在实时配置下的行为详见
+Documentation/locking/locktypes.rst。在
+非 PREEMPT_RT 配置下，获取 spinlock_t 需
+先禁用抢占，然后自旋直至锁可用；锁释放后
+重新启用抢占。从实时角度看，这种做法不可
+取，因为禁用抢占会阻止调度器切换到更高优
+先级的任务，可能增加延迟。
+
+为此，PREEMPT_RT 用不禁用抢占的睡眠自旋
+锁取代自旋锁。在 PREEMPT_RT 上，
+spinlock_t 由 rtmutex 实现。任务获取被争
+用的锁时不再自旋，而是禁用 CPU 迁移、将
+优先级捐赠给锁持有者（优先级继承），并在
+等待锁可用期间主动调度出去。
+
+禁用 CPU 迁移与禁用抢占效果相同，但允许
+抢占，并确保任务持有睡眠锁期间继续运行在
+同一个 CPU 上。
+
+优先级继承
+==========
+
+在启用 PREEMPT_RT 的内核中，spinlock_t
+和 mutex_t 等锁类型基于 rtmutex 实现，后
+者提供优先级继承（PI）支持。任务阻塞在此
+类锁上时，PI 机制会临时将被阻塞任务的调
+度参数传递给锁持有者。
+
+例如，SCHED_FIFO 任务 A 阻塞在
+SCHED_OTHER 任务 B 当前持有的锁上时，任
+务 A 的调度策略和优先级临时由任务 B 继
+承。继承后，任务 A 进入睡眠等待该锁，任
+务 B 实际上成为系统中优先级最高的任务，
+得以继续执行、取得进展并最终释放该锁。
+
+B 释放锁后恢复原有调度参数，任务 A 得以
+继续执行。
+
+线程化中断
+==========
+
+中断处理程序是另一类在禁用抢占且不受调度
+器控制的情况下执行的代码。为将中断处理纳
+入调度器控制，PREEMPT_RT 强制使用线程化
+中断处理程序。
+
+强制线程化下，中断处理分为两个阶段。第一
+阶段为主处理程序（primary handler），在
+禁用中断的 IRQ 上下文中执行，仅负责唤醒
+关联的线程化处理程序。第二阶段为线程化处
+理程序（threaded handler），即传给
+request_irq() 作为中断处理函数的函数，运
+行于进程上下文，由内核调度执行。
+
+从唤醒中断线程到线程化处理完成期间，中断
+源在中断控制器中保持屏蔽。设备中断因而保
+持挂起但不会再次触发 CPU，系统得以退出
+IRQ 上下文，并在被调度的线程中处理该中
+断。
+
+默认情况下，线程化处理程序以 SCHED_FIFO
+调度策略运行，优先级为 MAX_RT_PRIO / 2
+（即 50），恰好位于实时优先级的最小值与
+最大值之间。
+
+线程化中断处理程序执行期间若触发软中断，
+相应软中断例程会在其完成后于同一线程内调
+用。软中断处理程序执行期间抢占保持启用。
+
+小结
+====
+
+借助睡眠锁和强制线程化中断，PREEMPT_RT
+显著减少禁用中断或抢占的代码区段，使调度
+器能够抢占当前执行上下文并切换到更高优先
+级的任务。
-- 
2.34.1

