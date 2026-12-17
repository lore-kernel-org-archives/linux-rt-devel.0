Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478125;
	b=ciX2w3cZuvBXcbk7S64FMGn9NuhKg6Hf9GCjPpaEDbuGL9I+XHJoZ2w8sP6nD5dmj4nd
	 MTD9nMFwPqnxAdV507xP6RI7H2UQIkG+VOu1oby2OKvhC0HXqlaqQrlHh3QZCvZohWWjy
	 bAv9U7WTDg7OcYn4QP7ONwCGpk55Q841lC7rNJsvXyswvCPwGDiXkvRQ5PENRwwyBYNGI
	 IMEjbSHq1IP29LxXMC6l8ndelarU1sXr0z40gXpOaPvlXR1J0uTGKur01dxTmiUOCl7d7
	 BTwdR1Ap5OxobXJNSNHe/bZHkh1zuZvNjmR4BvcK2MIpsT413yBrrHH1MwlfETzqV9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=UfYhrZqUZ3EysmaritD5dtJN7G/nJkzJRDFaSuiN9LU=;
	b=OuukwtHiBrnCTJGU5Ds/wLZnEX7I2NdD8TAO0gSmwlinB5qLAoZbmHzRQYhgri1/MaMX
	 uYnTUhXoUKW4FV73b/kphAajT3pjgOhQLPYfFQefmglMMJf8sl8bZP5r3s22iUitBDH6o
	 p+Z5IzLsROWN/CXoDJchbdq7abi162WdUQbu5gGN3vjKsX0wVssoADNCqr0jGh6z+lmNH
	 UtymvJ/w0Ws5tKyIqlmaq8loLJ25xvBXepqWUIzLHHaSj+pbxyjIy7nsewpzeXl0GX0R/
	 2H+lsu5mhOC6LaxnSYfdbW1CKr8dk1YDnmDPiR79aE+Y4x9QL0MYfCiK5mdllK5ywAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AmlqQkxl;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E110606A324
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 03:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E110606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AmlqQkxl
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e263eb939aso435282b3a.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 19:28:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478123; x=1798082923; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UfYhrZqUZ3EysmaritD5dtJN7G/nJkzJRDFaSuiN9LU=;
        b=AmlqQkxlQ3PbiEY5rRZ8qVak5/HFBGcvu/LpV9dz9yAZrhrIjmbYkAxj8MNhF8OfeM
         79shoalMLLQf/qkUgf5d85Ebxd8U8Og7YdIhReZzuH+nit2zV+dUj/zzodWLm6Fq/W6t
         HVu+aFlDG+OL/zPUe/fW8BSefSegX/bRjmYisQiTe8Fa9WlqB9/uj+nt60ST6vxIwK2u
         OqtMg8NmfTwLcf4tvxauWXY7c1vTzWKybrf6l1UwyL9rk2OgYu/tBfa2dCRhQnoSfOWJ
         EW0hblabldJlRMks6Cmqc7AObC08E+a8/ltOrjivgJKof6p3tjejNzTwbVLFUy5D1ca+
         zg3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478123; x=1798082923;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UfYhrZqUZ3EysmaritD5dtJN7G/nJkzJRDFaSuiN9LU=;
        b=m3KxOvcdyIenzDovzw7Oa0To6/iZWiudpiP3joTskdEbq5pksblQXEYEOVVhsdpAlB
         s+F5Y5MmcxpRcdKqTauzUA8+1l842jd9yGI7eU3bU/rCfkwtyS4KabvomAJcgT7T2VXc
         OwRj9clJSsnx/eYRip3FY2ge0eJSIf/9eyfGv/ZkcUBNNUjV4cndhyzqnF4us1SK3Rdq
         x0UkQV0c8M7o/oAaMrEskJNn3g9kY6/gWJjjGKv/T3+zvWAs44KchYLhDCHYCV8t6pkN
         NGCmCrPIF+9SDpmikC22mTWs/Ydg3heVTUqFDQn6oEVk/qRY6QN40s+jPCWPXpyABuEy
         RQgw==
X-Forwarded-Encrypted: i=1; AL+hErEfYZQsAZfYY1IfAtqYIzgqooKEr28LJwSntVabewzGvNcfltgav8Tkv6z1JdMOGbQlARuQ0YeIjaPAodEHHQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEOVtKZDLqMMv4Aaj2W4qOUpaiSrqJvwG1+3ccqOM88TS3xD72Q
	731YOPcEiX87FjZHL33UaAa+j6r5PDzLBdVYH8y6arv4gZml0GxMajuxjAFl+q5E8V0rKP9dYuP
	jAkLd3qLkX7HRWFK96ueBeOVdpQ==
X-Received: from pffj5-n1.prod.google.com ([2002:a05:6a00:c2c5:10b0:89d:3267:4348])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:3c8e:b0:8e1:ee46:aebb with SMTP id d2e1a72fcca58-8f211328939mr296924b3a.12.1797478123120;
 Wed, 16 Dec 2026 19:28:43 -0800 (PST)
Date: Thu, 17 Dec 2026 03:28:29 +0000
In-Reply-To: <20261217032833.1541166-1-dylanbhatch@google.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261217032833.1541166-1-dylanbhatch@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217032833.1541166-2-dylanbhatch@google.com>
Subject: [PATCH v3 1/5] livepatch: Check old_func in klp_check_stack_func()
From: Dylan Hatch <dylanbhatch@google.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>, Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Shuah Khan <shuah@kernel.org>, "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Thomas Gleixner <tglx@kernel.org>, 
	Clark Williams <clrkwllms@kernel.org>, Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>, 
	Jiri Kosina <jikos@kernel.org>, Ian Rogers <irogers@google.com>, live-patching@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Dylan Hatch <dylanbhatch@google.com>, Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"

During an unpatch or stacked/cumulative-replace transition, a task in
the previous patch state calling a patched function enters the ftrace
trampoline (ftrace_caller) and klp_ftrace_handler(). After
klp_ftrace_handler() selects the previous state's target (func->new_func
or prev->new_func) and writes it into ftrace_regs via
ftrace_regs_set_instruction_pointer(), ftrace_test_recursion_unlock()
re-enables preemption via preempt_enable_notrace().

On preemptible kernels, this can synchronously enter
preempt_schedule_notrace() -> __schedule(SM_PREEMPT) (or an interrupt
can trigger preempt_schedule_irq() in ftrace_caller before the return
address slot is updated). Until ftrace_caller transfers control to the
redirected target, the stack frame unwound by arch_stack_walk_reliable()
still holds func->old_func + MCOUNT_INSN_SIZE rather than func->new_func
or prev->new_func.

Because klp_check_stack_func() only checks stack entries against
func->new_func (when unpatching) or prev->new_func (when patching over a
stacked patch), klp_check_stack() misses the pending redirect and
transitions the task while it is preempted off-CPU (via
klp_try_switch_task()) or inside __schedule() (via
klp_sched_try_switch()). When the task resumes, ftrace_caller jumps into
the old state's function with task->patch_state already switched,
breaking per-task consistency and allowing klp_complete_transition() and
module unload to proceed before the task enters func->new_func.

Fix this by also checking func->old_func in klp_check_stack_func(). An
unswitched task during unpatching or stacked patching cannot legitimately
execute inside func->old_func's body, so seeing func->old_func on its
stack indicates it is still inside ftrace_caller / klp_ftrace_handler()
and must not be transitioned yet.

Fixes: d83a7cb375ee ("livepatch: change to a per-task consistency model")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261125041900.3243569-1-dylanbhatch%40google.com?part=1
Signed-off-by: Dylan Hatch <dylanbhatch@google.com>
---
 kernel/livepatch/transition.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
index 2351a19ac2a9e..22b2a81df3bd9 100644
--- a/kernel/livepatch/transition.c
+++ b/kernel/livepatch/transition.c
@@ -205,6 +205,8 @@ void klp_update_patch_state(struct task_struct *task)
 static int klp_check_stack_func(struct klp_func *func, unsigned long *entries,
 				unsigned int nr_entries)
 {
+	unsigned long old_addr = (unsigned long)func->old_func;
+	unsigned long old_size = func->old_size;
 	unsigned long func_addr, func_size, address;
 	struct klp_ops *ops;
 	int i;
@@ -225,8 +227,8 @@ static int klp_check_stack_func(struct klp_func *func, unsigned long *entries,
 
 		if (list_is_singular(&ops->func_stack)) {
 			/* original function */
-			func_addr = (unsigned long)func->old_func;
-			func_size = func->old_size;
+			func_addr = old_addr;
+			func_size = old_size;
 		} else {
 			/* previously patched function */
 			struct klp_func *prev;
@@ -242,6 +244,16 @@ static int klp_check_stack_func(struct klp_func *func, unsigned long *entries,
 
 		if (address >= func_addr && address < func_addr + func_size)
 			return -EAGAIN;
+
+		/*
+		 * A task preempted inside klp_ftrace_handler() or ftrace_caller
+		 * before the return address slot is updated still has
+		 * func->old_func on its stack even after
+		 * ftrace_regs_set_instruction_pointer() redirected it to
+		 * func->new_func (or prev->new_func).
+		 */
+		if (address >= old_addr && address < old_addr + old_size)
+			return -EAGAIN;
 	}
 
 	return 0;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

