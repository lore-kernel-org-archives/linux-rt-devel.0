Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613425;
	b=x8/Oqd9BlcrrPmouv9sInGVxJy5W7qEyTtu3Abtwacqi3Gc+2vrhGC6Ac9E5bYlD/Epg
	 KZdCMlX4fWJKfvZN2JqVDtvRHQnC2i8hM7bhUpUEvuqWlGBfls09cJAWnuhloMMCwXe+L
	 wQvkQq1e00p3eu4yA+T78Zq8TpEQSzgpYEcnSri+mjM+iuMqP+ZYfaXRJlmeBn0vMGqwb
	 k7pXvdwXv3L3CV0J6cucPH/QajxwQKD5xk13y3O3X0b+2MnYBYxqIhHK+kmrloWfwzSjz
	 VSI1/IfHvWDhMm0Z9VPdM6yKycGBDMrHN9z7SoU3GZ86GMZnpJXeOMZnHysULKIdx2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613425;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qOwqLCUYMHQH+uAQQJGKgLYyNM9pC1GR2KgE4Pbr1P0=;
	b=AK9sQvlS5Ue/4SG5zx4wOQ1iLHQwDYEgey2rWbDUjFGAD1vRebabOWCi69rEMV9xTG67
	 i1wsXeshuSis3JZ1izDnS/ItcrHI9WmU9MpxpvjtlGSIzbIc8Qd9zxIla32VV88jPN3Ad
	 Mkc3p9qS26BRbb2/jCQR3hJ5Ru/50RS9d+M/QEAx1+oEFYk6PDDzMgMUzpgZuyuEFT0uu
	 M0uGBpfzhT8Gzf3/7pNMo5OG1QUEShC1IHom+gQe5S8RKgEWTyqKs05wZDU9QgOruFeqw
	 gJ+fpN4YgjWs1ghu82kzZUQv7Y3dV8sSzshJZ/k7DuAjM4Ks9kPU7WCI+A5sCC5jBog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Rg+AxX6Q;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D0CB606A333;
	Fri, 18 Dec 2026 17:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D0CB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Rg+AxX6Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797613422;
	bh=qOwqLCUYMHQH+uAQQJGKgLYyNM9pC1GR2KgE4Pbr1P0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Rg+AxX6Qm2TAG8N370JMmDwJpEI6mkEzF63tIiF0Xq/RbA9O9JLN4WLumMSTbGtCV
	 1QUeSOovwo4U9evP/QhY5xw1edAfD0QFYNU3Y2nyJRUF8No7d3MJxsaNlPC8YtbaJg
	 cgUHqT6S44k/pKm3aF8utj5LNOtJtjCkHqq5vYItLsNpGKsbED+AOB4Vpka6jC+CaV
	 1EGr2Ntb1YtBFqmWKsWNLfos3lBG3q0VwQWER8Wg7XFaXHCx8TJCGpI2xf43sThKr+
	 1jdH3XRjPYYBL8ALPGQa11Rc/TKauAnrwdbui2n2bylcpzAF9omvNWx4U1feXn/tMF
	 4lbDAtoEDLujw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrYrt4PdgzhgZ;
	Fri, 18 Dec 2026 12:03:42 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	juri.lelli@redhat.com,
	peterz@infradead.org,
	mingo@redhat.com,
	vincent.guittot@linaro.org,
	tglx@kernel.org,
	anna-maria@linutronix.de,
	frederic@kernel.org,
	will@kernel.org,
	boqun@kernel.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it,
	tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org,
	longman@redhat.com,
	ridong.chen@linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	shuah@kernel.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	parri.andrea@gmail.com,
	m.szyprowski@samsung.com,
	kayracizmeci@gmail.com,
	weihengqiuu@gmail.com,
	linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	oleg@redhat.com,
	brauner@kernel.org
Subject: Re: [PATCH v1 01/17] rtmutex: Do not stop the chain walk early at a deadline task
Date: Fri, 18 Dec 2026 12:03:33 -0500
Message-ID: <20261218170341.1008468-1-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-278129@kernel.org>
References: <cover.1797608828.git.mathieu.desnoyers@efficios.com> <ccd5cb24d31825db91d02f5da1c15d1cb52734ca.1797608828.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-278129@kernel.org>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Can the walk still stop early when a middle owner is deboosted from a
> deadline priority to a non-deadline priority?
[...]
> Should dl_walk also check dl_prio(waiter->tree.prio)?

Yes, by reading, when B is not a deadline task. M then loses its
deadline priority, so dl_walk is false at M. The walk stops there at
the top waiter check: A is no longer the top waiter of M. Tip stops at
the same check in the same case, so this is not new. It is not specific
to deadline tasks either. With SCHED_FIFO tasks, O keeps
the old priority in the same way.

The rtmutex series posted on 2026-12-17 fixes it, in patch 4 [1]:
"locking/rtmutex: Do not stop the chain walk at an owner whose top
waiter changed". That patch removes this top waiter check. At M, the waiter
of M on L2 still has a deadline priority, and M no longer has one. So
the walk requeues that waiter and deboosts O. With that patch, dl_walk needs no check
of waiter->tree.prio.

The cover letter of this series names the conflict between that patch
and this one, and the fixup.

[1] https://lore.kernel.org/all/20261217184253.949709-5-mathieu.desnoyers@efficios.com/

> Does skipping these early exits with !dl_walk break transient
> ww_mutex cycle termination on CONFIG_PREEMPT_RT?

Yes, reproduced. The setup is a kernel module on a PREEMPT_RT kernel
with CONFIG_DEBUG_RT_MUTEXES and CONFIG_PROVE_LOCKING, in a guest with
4 vCPUs:

- P1 holds mutex A and ww_A.
- P2 holds ww_B and waits on ww_A.
- P1 asks for ww_B, wounds P2 and waits.
- A kthread spins with preemption disabled on the CPU of P2 for 300ms.
  P2 cannot run and back off, so the cycle stays. The test forces this
  stall to hold the window open.
- A SCHED_DEADLINE kthread P3 then locks A.

On tip af472be82873, P3 gets A once P2 backs off, about 300ms later.
With this patch, the kernel prints three things in turn:

- "Maximum lock depth 1024 reached task: wwc_p3";
- "rtmutex deadlock detected";
- a WARNING in __rt_mutex_slowlock_locked().

P3 never gets A. It is still blocked in rt_mutex_schedule() 3s after
the cycle resolved. Each kernel gave the
same result on 3 boots.

On tip, the walk stops on its second lap. P1 and P2 are blocked, so
their deadline does not change, and the waiter priority check ends the
walk. dl_walk skips that check. The deadlock check at step [6] of the
chain walk does not fire, because A and P3 are outside the cycle. So the walk goes round the cycle until
max_lock_depth. The message of this patch says that max_lock_depth
still bounds the walk. That is true, but here reaching it is an error.

Juri, one way to fix it: keep the early stops at a task which waits on
a ww_mutex on PREEMPT_RT. The walk then ends the cycle as on tip. The
cost: on PREEMPT_RT, a change of donor is not passed down past a task
which waits on a ww_mutex. So the bug which this patch fixes stays for
chains through such a task. Something like this, on top of this patch:

diff --git a/kernel/locking/rtmutex.c b/kernel/locking/rtmutex.c
index 8f43b9d0b0da..fc8cd9ce76e8 100644
--- a/kernel/locking/rtmutex.c
+++ b/kernel/locking/rtmutex.c
@@ -808,8 +808,13 @@ static int __sched rt_mutex_adjust_prio_chain(struct task_struct *task,
 	 * the same, and the checks below cannot see it. Until deadline
 	 * inheritance is reworked, do not stop the walk early at a task
 	 * with a deadline priority: walk to the end of the chain.
+	 *
+	 * On PREEMPT_RT, a walk through a transient ww_mutex cycle ends
+	 * only at these checks (see above). So keep them at a task which
+	 * waits on a ww_mutex, even if a change of donor then stops there.
 	 */
-	dl_walk = dl_prio(task->prio);
+	dl_walk = dl_prio(task->prio) &&
+		  !(IS_ENABLED(CONFIG_PREEMPT_RT) && waiter->ww_ctx);
 
 	/*
 	 * Drop out, when the task has no waiters. Note,

With this change, the same test passes in 3 of 3 boots: P3 gets A once
P2 backs off, as on tip, with no warning.

Thanks,

Mathieu
