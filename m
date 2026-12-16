Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460004;
	b=FQGZWJ73x8CLILO6MIjCoE8MoELqEYfcRPvvJyQF6VDY34Sy8iMsAR14R3RGzfIzmR4R
	 vnDtbvX3vgX9V/5ENXl9ervmMSglcGl14xJp63+ySS0J6StpcyYI0VOaZ7nwPb0XOkpyZ
	 N6OisUbVmPQsEy3vCiMX5bpCpBKg4Sy/nCXY8RyMcu51Z2CcYL3/YE8KF2PSbmCgQPYVM
	 zJFDz8LtGo443NmfWRDKnZAfBNy4fWyaKCd7mMB+nnYERQxIH7ahwY/UXmCxZx9FTkrEL
	 O9QeL8YrJfRiXxzfM1iljH7D8jzORg4fpk4Zqil8zndNTagMzrbnUYnC+hyAtYdut/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460004;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c0lx8bBa+aSrqV1UMEXDK4ag/NDkeJYBVmYwDudpWcI=;
	b=aEE96QXzUMFFhHI7Y3hVfzO8UrgRCEFzgmwk6nhq4hd7O1v+sraeD1IiAKggSvJB/Ku/
	 cFFmAJ+oZK0cjlM6XhosW/N9yzwpMe7adGuhibIbzO4xLQPdYXGYA1rfra0/pSIr7dY8O
	 xv/dhCNkDL8MQha54vv9w4BiW14G4x/asHKmsO3M0wC2tC/4MdesOFacXrswcpFd9yj2L
	 RCvgtEu7lUQQ46WX5l6RlOC0ASfNM81Whc1AwJdXNgyAgIWZA3/mJiPIRYtKwMQYKWjRE
	 cEmgGZ7ig4ZDBYxs9akbrPnJIEBTYC3B234itrWL35AXAf40XqkO/lzaP+ca+w5IY/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=n05dNkC7;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9171B60A2600;
	Wed, 16 Dec 2026 22:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9171B60A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=n05dNkC7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459996;
	bh=c0lx8bBa+aSrqV1UMEXDK4ag/NDkeJYBVmYwDudpWcI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=n05dNkC7gNMpfkJdJXEpTXGO+aCFu9MnYk4enZ8SGgmAStqW7uPC2+mU+w5kw8Jhu
	 BolEqjfbX5e1fX5w1klLfaNyiUW6B1hj1+LfabgIY5wMtG3UaWYjln40ELZkZMk1Sz
	 pb7CdQQbJPX6yZSkEJXEL9HItxxqB0/1rmsvEtM+lYzoqU3mr4ANX2JnemdByuIXUw
	 YB9Cvg51bnJKa9VUR34HSm3M5pd/yFc4uuFXZjktUJRP6q0SOBSTkfTJBDhaKquzb6
	 xRVTvnNG1hws6cI2ILh8MUnEXOd8eb/VS2a195hPtCHIBhJToBcN5cdLAHgWuN5EsH
	 OpIf70BpUaWAA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6N0dnlzhMR;
	Wed, 16 Dec 2026 17:26:36 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 36/58] sched/deadline: Add dl_task_keeps_root_domain()
Date: Wed, 16 Dec 2026 17:26:16 -0500
Message-ID: <20261216222630.904622-22-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-269008@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <64f5da71ef206341ec09bea66b632d3c5b4879a2.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-269008@kernel.org>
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

> In dl_cpu_last_of_task() (called from dl_bw_deactivate() and added
> in commit "sched/deadline: Refuse an offline that moves a task
> to another root domain"), can filtering on task_has_dl_policy(p)
> skip priority-inheritance-boosted tasks that still hold deadline
> bandwidth?

Yes. This is the same question as one on the previous patch. The next
version will test p->dl.dl_bw in dl_cpu_last_of_task(), in place of the
policy.

> Can !task_has_dl_policy(p) skip priority-inheritance-boosted former
> deadline tasks that still hold bandwidth?

Yes. A departed task that a boost brings back has the class and the
bandwidth, but not the policy. A cpuset write can then take it to
another root domain. There, dl_task_move_bw() adds its bandwidth with no
test for room. In the next version, dl_task_keeps_root_domain() will
test p->dl.dl_bw in place of the policy. dl_task_bw_span() then tests
the class, under pi_lock.

> Is the unlocked plain read of p->policy in task_has_dl_policy(p)
> a data race with concurrent policy changes?

KCSAN does not report it: the read is in kernel/sched, where the
Makefile sets KCSAN_SANITIZE := n. The answer of the test does not
change either. __sched_setscheduler() takes cpuset_mutex for every
change into or out of SCHED_DEADLINE, and the caller holds it. The next
version no longer reads the policy there: it reads p->dl.dl_bw with
READ_ONCE(). dl_bw becomes non-zero only under cpuset_mutex. A release
can clear it during the check, which then gives the outcome of a check
made just before.

> Can checking TASK_DEAD before acquiring p->pi_lock race with an
> exiting deadline task clearing its parameters?

Yes, as in the reply on v15. But KCSAN does not report it, unlike what
that reply said: the read is in kernel/sched, which KCSAN does not
instrument. The outcome is that of a cpuset write made just before the
exit. It can get EBUSY, and the same write passes once the task is gone.
The next version keeps it.

> Should dl_task_keeps_root_domain() intersect new_mask and user
> with task_cpu_possible_mask(p)?

This is known for arm64 with mismatched 32-bit EL0. The cover letter
lists under Known limits that the cpuset check tests CPUs that the task
cannot run on. A write can then pass the check and still take the task
out of its root domain. The converse holds too, by reading, for a task
of the top cpuset: the check can test a narrower set than the task gets,
and refuse with EBUSY a write that keeps the task in its root domain.
The next version will state it in the cover letter, next to that limit.

> Does dl_tasks_hold_bw() race with sched_rt_handler() when admission
> control is toggled?

Yes. The outcome is that of a write made with admission control off,
which finishes after the sysctl turns it back on. That is known. The
message of this patch states that a change made with admission control
off can take a task out of its root domain, and that the bandwidth of
the task follows it at its next wakeup.

A write of -1 does not fail, by reading. With -1, both
sched_rt_global_validate() and sched_dl_global_validate() accept the
infinite runtime, so nothing rolls back.

The plain read of sysctl_sched_rt_runtime in dl_bandwidth_enabled() is
the same as on tip, for example in dl_task_check_affinity(). The next
version keeps it.

Thanks,

Mathieu
