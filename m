Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460001;
	b=PPDf59DuSwOm2kHIrg15YzfEmmmNOmjfOg6Tbdl0mvFJQpSSJWe3oj7yrKs2Or9WefyS
	 Qp+x03qbhUKDaGl2FAbFOALRkC/UtQdaWwITZPpaxG7wTNgt/oEzevRobXbqupmv0vi6A
	 k+3CtXtjWhSg+/Bz1vgyJK3Bee1rhvIFyxVE4/9MfmBTYHmZKwaOiKi80wwe3lz7b90jt
	 UmKs+n91EFri/wjnETyAN8xZkuyEqUps558J4eC40KSkVxvS3molK9ZpzjVNWO7FGcMFd
	 3DaHdJOocSQFwE03Nq/r/y/W1F4IGulzQMv8e7PURte+73UQwRKZGNgpwxw+bo0ha4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460001;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CBp2IXOWlNXNvst2bh8XD5vE/sdKwiQXb6dTxBzfiD0=;
	b=dh0U8hNTj26wpDGSFYolBgf2voT/8TLUdRExtLPlHfGA6iGpAyubFENqO/94abSAZ56a
	 X2zRk0USmPWyFQIpgetT9bjdYPNvwDP+x2vbj3NBPwmiI2BDWmIhEGaCP8gKHH/5Fnj7k
	 h7kFYpHlvJ3XaaxIV5DRjS1icAi9iShsM8wfdUQLvMaTkqQp4MnSTGbKaU3cIlmPbnHq0
	 8fnAJQwuDc9HBPTlmzh5MvC5wFMNCAz0tujjWNNsd/Jhi+RBw0v5qQrXG5F1hIwg5qdWB
	 jOcFu4DQVPL2A1QqnPxalMKGOws5sCOJ1WkoffG6zCt/72Ptu77bzQyenWhG8KWt7bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=JjGf19Hb;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FBDD606A32E;
	Wed, 16 Dec 2026 22:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FBDD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=JjGf19Hb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459994;
	bh=CBp2IXOWlNXNvst2bh8XD5vE/sdKwiQXb6dTxBzfiD0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=JjGf19HbVkDirhxfNUH98oSRvrW5YW4D7kDsX+ty1BPh8o2KNykoJ9ed4b6rPHYht
	 wIvcQYE+a0c+zjBxWqxXA+MbMn8xoVrSpLm+DtbUnDyDZi0VgcCsDoVE3Atl7bpncb
	 KMJuJ8Auq98/0+WhAAUyfWUC9iJQzz5802Ug/WsdWnz65mtmOgFJ6aZCLnLVtdt2iR
	 Z1EkJ9i6amdZJwaeZjpLfwS5hSUJRyOnPt2gnkEHiOhf3jXv6xG1p6kzmHcDwGYQZS
	 9BwFvpeRmQUdRRQ4hCMJ4Iv/V2f+135XtoA/hKyer6I7SWpvMVjRqCgU75A+Dp3vyc
	 aBttfXh69vyHw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6L0YrdzhWp;
	Wed, 16 Dec 2026 17:26:34 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 09/58] sched/deadline: Keep the deadline of a departed constrained task
Date: Wed, 16 Dec 2026 17:25:58 -0500
Message-ID: <20261216222630.904622-4-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-268847@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <9bc3e33d5f205d12642c5f5ee30e646e8a80ef6b.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-268847@kernel.org>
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

> Can keeping dl_se->deadline here cause task_non_contending() to pin
> unused bandwidth in dl_b->total_bw?

Yes, until the next period that the kept deadline and the new parameters
give, and no longer. The reply to this question on v15 still holds: for
the 0-lag rule, the task used all its runtime in that period. If that
period has started, dl_time_to_zerolag() returns -1 and the release is
at once. In the next version, the message of this patch will state it as
a limit.

> When a throttled constrained task with a runtime overrun leaves
> SCHED_DEADLINE before dl_next_period(), does dl_release_params()
> preserve the next period's replenished deadline?

Yes. This is known. The cover letter lists it under Known limits. Only
the task itself waits one more period.

> Does checking !p->dl.dl_runtime miss a PI-boosted constrained task
> that still carries its own static parameters?

The reply to this question on v15 still holds. The test is for a task
boosted into the class, with no parameters of its own. A deadline task
deboosted inside the class also keeps the deadline of its boost. The
next version keeps it.

> Can a departed constrained task wipe its kept deadline with zero delay
> by bouncing through an implicit SCHED_DEADLINE reservation?

Yes. The release with the implicit deadline cleared the kept deadline.
A return with the constrained parameters then started a new period at
once, as without this patch.

The next version will keep the deadline, and the start of its period, of
an implicit deadline task too. Back with an implicit deadline, a wakeup
after the kept deadline starts a new period, as in the class.

> Can preserving a future dl_se->deadline while zeroing runtime and
> dl_deadline break priority inheritance for a sleeping task?

Yes. This is known. The message of this patch states both cases as
limits: a boost while the departed task sleeps, and a return before the
kept deadline, which gives no runtime until the next period. The next
version does not change this.

> Because dl_release_params() discards dl_period while keeping
> dl_se->deadline indefinitely, does mixing an expired deadline with a
> longer new dl_period affect other tasks beyond the noted
> self-throttling?

For the bandwidth: see the first question above. The task holds it
until the kept start of its period plus the new dl_period, and no
longer. A return after that releases it at once.

For the blocked task: yes, by reading. The kept deadline makes it look
like a task in its constrained gap, so dl_check_blocked_params() leaves
it unchecked. Its waiter keeps the old deadline. This follows from two
stated limits. The message of this patch states that the kept deadline
does not age. The message of "sched/deadline: Check the new parameters
of a task blocked on an rt_mutex" states that a task in its gap is left
to its wakeup, and that before this series every blocked task kept an
unchecked deadline until its wakeup. The next version does not change
this.

Thanks,

Mathieu
