Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460003;
	b=3vPFTeX2V9gVOMWda8YerRgGAD0Jz2FUXXK6dQ11FWVlfPk7eZaFQiAtF/KgBL7uZUjG
	 yxOgBC80c2kayQiWPvbLAJW3WNUQ59PfmhCz2BYcBGjco5pacV7+b8sGZ/jxRPay9u9vP
	 Ea85wYodQYnKTLpYjTLQ4cXeAaQz9z5aukQiArJCqlTJSWLNIM5pR14e5rQdkCiEyNzvs
	 Hn828Eo5pHFdaZwhpoh3SZMsQ+3NbxrESzh3W+s7spvtZmrn2cuLAbAGspN+r59qTprUc
	 EW01dM/X1S15xjpveuEspAwR5NMi9/+YmzZ2u6d5/b84YG7T64CW7cFNWwsJpnzTFcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460003;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3nNB3VJi7noVszlONSMbOV0g5uOlxiOXKZoqYN1cJhk=;
	b=N9u63OojVZCIMcp999V0qgP8iwaFysO1MELnkFUp6LkFoqXhtSIprWhyk3vQpRfFn9is
	 cPrV+ycg5fr4+ltGicpzxd+C57B9kRMhSSimQqwWk45mG6QQMA2FL2dDfD+DK7bHOZCaG
	 d4hcnsfpYSKZeJKWd8kUpGaXoDPYS2SFfy6Ol7Wq0RujVGHOd0SEuC4nCrCCsBW3W2cvD
	 uhnBe4+SQVPwKOgYU8Ria7PbjZEYy9I40afyt2l2ZtfCitUqzDxxm0x7gVL1o2j7S79Jg
	 xNu4GHl87Ja4RyEWeLKwzXJMqp5ljoWJvCatvSwad4ZIMgf13T5ZOkjDS9VHl/AY0hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=AxzYxJWz;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D94F606A691;
	Wed, 16 Dec 2026 22:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D94F606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=AxzYxJWz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459995;
	bh=3nNB3VJi7noVszlONSMbOV0g5uOlxiOXKZoqYN1cJhk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=AxzYxJWzJ6svTrFuIXdcLuzojOlgxCwXTHzXoQe0Z/Bcfmp2d1exV/miC3BmrHpcn
	 JAdwG5PPNY+rrWR+sXtXCkjgel3YnDeXl8sL59Dn4gkHiOGaC3hZIKDnKqHruGKnqi
	 VIfmBkTjEYsxN8D82g+uQ7JZC7hB2Jo67IC+/KZ3+r9Tjkd6TK/MgYOmKi086ehIGI
	 6LwNnjqqGNrkgZmuOEgwdRk96ouN4x2WQf3tmBQHfijqWOqEl/qdbCrj8eFhHvbgSM
	 5a2UlQSgMgrM/XLj4ppufsFoHaLzEaM1GjpqpWPe6UyoWbSTpFiVB6xfWd3e34hqJm
	 lWm4Cx7Bq45aA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6M29jszgqw;
	Wed, 16 Dec 2026 17:26:35 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 29/58] selftests/sched: Test cpuset moves in deadline_bw_test
Date: Wed, 16 Dec 2026 17:26:09 -0500
Message-ID: <20261216222630.904622-15-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-268970@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <44849476d460686bb9978e4185db4cba50287744.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-268970@kernel.org>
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

> Can move_vs_rebuild() mask bandwidth-accounting corruption as
> KSFT_SKIP when rebuilder() hits -EBUSY?

Yes. Rewriting sched_rt_runtime_us with its own value fails with EBUSY
only if a root domain counts more than its capacity. That is the error
the case looks for. Since v16, rebuilder() exits with 1 on any write
error, and the case reports it as a skip. In the next version,
rebuilder() will exit with 2 on EBUSY, and the case will fail then.
Other errors still skip.

> Can became_deadline() silently invert the with-room and no-room
> variants under non-default bandwidth settings?

Each branch checks the right rule for the room that P has. With the
default limits, the two variants take their own branch. With a larger
fair server or another sched_rt_runtime_us, both can take the same
branch, and one rule is then not tested, with no message. The cover
letter lists the default limits as an assumption of the selftests, under
Known limits. The next version keeps it.

> Should move_affinity_changed() and move_affinity_became_deadline()
> wait for the 0-lag time and check bandwidth recovery after reap(pid)?

They check their rule during the case. In a run that passes, the thread
is asleep when the reap kills it, after two periods or more of sleep.
The kill wakes it in a new period with its full runtime, so its 0-lag
time is about its exit. The next case, move_died(), probes P first, and
that probe waits three of its periods before the probe of the root
cgroup. The next version keeps it.

> Can dl_sleeper_tid() miss the SIGUSR1 wakeup from late_killer() in
> move_died()?

The window exists, but it is a few instructions long. move_died() waits
1ms before it releases late_killer(). The thread is a deadline task with
its full runtime, so only a task of higher priority on its CPU could
hold it there that long. If it happens, that try does not test the death
during the move. The reap kills the thread later, and the check of the
bandwidth still holds. The next version keeps it.

> Can the repeated probe(root) loops and 2,048-thread spawns push
> deadline_bw_test past the 600s kselftest timeout on large systems?

The reply to this question on v15 still holds: probe() costs more with
more CPUs, and the run time was not measured on hosts of 128 CPUs or
more. The next version keeps it.

> Can early exits in frozen_moved_switched(), move_back_cpu_offline(),
> and move_isolated() pollute the next test case with lingering 0-lag
> bandwidth?

Each of these returns follows a FAIL, except the skip when cgroup.freeze
cannot be written. The header comment of the test states that a case
that fails can leave bandwidth counted. A later failure can then come
from the first one. The next version keeps it.

> Can reap(pid) immediately after w->stop = 1 drop an error count on the
> final server_put() in server_write_vs_rebuild()?

No false result. A lost count needs the only failing write to be the
last one. The bug that the case tests makes total_bw grow at each
rebuild, so once a write fails, the later ones fail too. w->writes == 0
needs the writer to never run during 300 rebuilds.

> Does the path-length check in affinity_moved_asleep() skip silently
> without printing a reason?

That path cannot be taken. run_p_cases() already built cg_p, a name of
the same length under root, in a buffer of the same size. Each case of P
skips if that failed. The computation of bw duplicates bw_of(): style
only. The next version keeps it.

Thanks,

Mathieu
