Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460003;
	b=WBgZIX/XfTrZC3p7qDbkdIZZrOM6+AgNGnHmpQcPCMVCLQKVp8q52GJhM/kHKgRki5C9
	 8zumYP+j7IFgVhButUkLkLUHfETf9Xl6aLaeYv4/9UzRfG60xZCyjMjSSL5tYZN+Ei2MV
	 4IIRLHPq+kbRAI0jCkxaA4REoO8jDcp1f+1eq+NW1NqxabtdyzuoxpkKUlV7azoy7Cx9N
	 rZXbCCxM1mw+P8dKJxTJ/qSCPDnyu36qGZ/k9wtoomARHkpByKKOXjEVBQsXhtzKzzWQX
	 8iiuzKKIq7HTUJfbHi68k91fNCzh3ADUd9IttfYcc3rWYS1NoGD8mUP0NAWMVsGa59w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460003;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wP9xEAbvRqQgotfIltlHGy2YzkSZ09I6VwUJFs4MX7o=;
	b=OlSPO8Ln8PFGU9u1TOQAp///En10TBa0Rjat58BKdH+GgEa4G/rzXD5LIH5/BzvAv0YN
	 NpxQWfVlP/DG+l7+HNeleq6JM2gBmScZAJ5eZqNsxLXurUlCKQhw9pUZ2I7o/qG0CFda0
	 3CEeWtWXRx28I9Hqc/pDpzh1cNluJ9H0FxslRaij0nYJv6SKeUH03ucmfy1UpKKCUCxZ4
	 XQNM6YiIoOjuZYJMMWDkh5Z9LnkhGQTnrTsklx37daGdznoDVBt9e974wM/l1gbcOL5hi
	 FNjU+NlHzr+WvQnMOIb47MhtA4OsKldZ4OE5TqigF8R2K4o7bQnFQkuzGv/NIo9Jdfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=jT1DIgV2;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D88606A693;
	Wed, 16 Dec 2026 22:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72D88606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=jT1DIgV2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459995;
	bh=wP9xEAbvRqQgotfIltlHGy2YzkSZ09I6VwUJFs4MX7o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=jT1DIgV2YzjBC8UQwtnQqmWeFdIUXX/8cvAVClJS6L1X5P0KrPEY4PesZS99wzBQc
	 XgcM0osY8q9R0OeTaLeYVWSi8foMkid+yHO5WHQ2c5rF1gqTE2+K3zVJ6u2WYMk1kZ
	 N/Ri/CurewfvPJxNCrCz6G6A0e14SbJGftDYO0FC6MO9nvypEw7mMRVRRwPD8Vh487
	 UlSluC2pSvEStA/NapVoQflrDziuJNo/F8W+8C/secGTtyBwjzQ3pMhqTX6GlFTG6y
	 hp66WWJBbjyyYha1U5ZyA0YlhLs0tI8QvIhe971hKSJZsl0XoI5FCP0PcCtE7jQvZF
	 QyPHwndKB7T1Q==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6M4bQYzh53;
	Wed, 16 Dec 2026 17:26:35 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 32/58] sched/deadline: Move a task's bandwidth to the root domain it runs in
Date: Wed, 16 Dec 2026 17:26:12 -0500
Message-ID: <20261216222630.904622-18-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-269001@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <4b5bad71690e081c66f05cdcc494cf7f37247ce2.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-269001@kernel.org>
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

> Does placing dl_bw_gen, dl_bw_rebuild_seq, and dl_bw_walking
> alongside dl_departed_lock and dl_nr_bw_tasks in .bss introduce false
> sharing on SCHED_DEADLINE wakeups and migrations?

The reply to this question on v15 still holds. The writes to that line
come at an admission, a departure, a release, a move to another root
domain and a rebuild. These are rare next to wakeups. The next version
keeps the layout.

> When dl_bw_move_blocked(p) skips moving bandwidth here (or in
> dl_task_bw_elsewhere() and dl_task_move_bw()), does
> dl_task_rebuild_cpu() actually count the task in the root domain where
> it is running?

No, not in that case. The task stays counted in the housekeeping root
domain while it runs in def_root_domain, until its next wakeup, move or
rebuild. The message of patch 31 states it as a limit, and the cover
letter asks Juri about this window.

The comment below the guard holds. During the walk,
dl_bw_move_blocked() lets the move through for a task that the rebuild
left out. The walk then finds its dl_bw_gen current.

> Can dl_task_bw_elsewhere() move a task's bandwidth into
> def_root_domain while a newly activating CPU is not yet attached to
> its final root domain?

The reply to this question on v15 still holds. The move can happen, but
the counts follow the task. In that window, the task runs in
def_root_domain, which then counts it, and dl_bw_def records that side.
The rebuild counts the task on that side, on a CPU of its mask in
def_root_domain if it has one. Its wakeups then keep it in that root
domain (patch 33). What is left is a move into def_root_domain with no
test for room. The cover letter lists it under Known limits.

> Should dl_task_bw_elsewhere() and dl_task_move_bw() check
> task_has_dl_policy(p) so a PI-boosted non-deadline task cannot move
> its departing bandwidth across root domains?

No. The reply to this question on v15 still holds. The bandwidth moves
with the task, as for any deadline task. The old root domain no longer
runs the task, and the new one counts it until the 0-lag time. The new
one gets it with no test for room. The cover letter lists that under
Known limits.

> Can dl_task_bw_elsewhere() pair a stale dl_bw_cpu with an updated
> dl_bw_gen and skip a needed bandwidth move?

Yes. The reply to this question on v15 still holds. The task then runs
in one root domain while the other one counts it, until its next wakeup,
move or rebuild. The cover letter lists this race in its question to
Juri on that window. The next version does not change this.

> Does reading cpu_rq(bw_cpu)->rd on every SCHED_DEADLINE wakeup and
> migration cause remote cacheline bouncing even on a
> single-root-domain system?

The reply to this question on v15 still holds. It adds one read of the
rq of the CPU recorded with the task, which can miss the cache. It takes
no lock and writes nothing. The next version keeps it.

> Can dl_task_move_bw() race with cpuset_can_attach() and cause
> cpuset_reserve_dl_bw() to double-count the task's bandwidth and
> spuriously return -EBUSY?

Yes, by reading. dl_task_move_bw() does not look at the reservation. If
the task runs in the destination root domain between the reservation and
cpuset_reserve_dl_bw(), dl_bw_alloc() tests that root domain with the
task counted twice. The attach then fails with EBUSY if the root domain
fits the task once but not twice. The accounting stays right: when the
reservation passes, set_cpus_allowed_dl() moves nothing, and the whole
reservation is given back. Patch 33 keeps the task in the root domain
that counts it. So this needs a task that a rebuild left out, or one
that already runs outside that root domain. The next version will state
it in the message of this patch.

Thanks,

Mathieu
