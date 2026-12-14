Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259129;
	b=E+bWv5mw+SJ6DjvqGwLf3pme1xPyhwywADubt9zReY4K4DfgQtYYASCtjdCKpiSkwtMV
	 oOi2oyw5D5qbjSfZPsUshPNpHjqSknqFLIotd3n3bSQyztm03kLzvdwHafK5WdIZxrjYt
	 rctpw3MPu0gPqZuXugujfuwvi9FsHGvuV41wR14kOZx3TtUkH8+N5nqMc4TUIXoV/CHhS
	 I6KqSRYxUyNE70GV60rmhXjYbqmo01BE14nMbdUOuqP1pMtE/r7vRZE1sXAVC88dSyD1k
	 HZMa6lUs6CHZQ6diczhvLRCPye6h4UWFrjpLCDeKu1WKOpgXyi8AjbUoyDwj4/crMoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259129;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3az41QB4mYe3Qn6SnxVo24CFFVwGOz9HnIEr5KTu/0E=;
	b=PJZQ/RB3VY6jFI0FiFzfQyoaTTimvs4KlgjVFgb6jAIFEPRALtSNHWKO0y3kfNcFZfxf
	 gyyuM0yO6W7ikhx4wWqocyhZ0QVz6WLmUk/EFUnVF8FlSgCZupylAYMNfn+umLXKJvyDu
	 G+mmQkVS43pWqkyYHiHz8aitxfacVePsw1uRxbJC4uKYEuzKnxdtAp0a/m71xhzAPV+BK
	 LTHUGTG85R7TWzaHNyCqUJK8S3eVVhaTqQ3aNlW6267uwSw8TOoNMKwMuEQ1JOO1mBmNy
	 UR6kM58Q4IsiFHlwdPZvFQccPpMsf+WqBYnlbkvBKIUQ0VbX52bKC/oBa/DSAYMDONA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=MdhYIXFK;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABEE760A260B;
	Mon, 14 Dec 2026 14:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABEE760A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=MdhYIXFK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259120;
	bh=3az41QB4mYe3Qn6SnxVo24CFFVwGOz9HnIEr5KTu/0E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=MdhYIXFKLE6LSLg/43p9nOxVfOzRo7jfJY7DO+zDxlonOX6UTjVh6DdieX3zLGoz7
	 +0hKMZ/r6J9iTxoX+DqWTiTOSWD6gJJNlc7rPEGqNfYIl7jYFoJ0V8V9qGvr5ploDC
	 KppOuFUvlRiHAQeH5tcfcxhVXZ889er0OJ9HbR7Ywb/bnk2SoQqFSaUTxVkz6vFFEb
	 ls39kDj/AinTRDTa10cCNwQorM77w7Mco5uXSlKdUQ6lce9IVX/8ahGUuzUupMZJZF
	 JhTHXukfbfzJFvWN/vBMNTbCfJYwGhD31k9rl5zEAieqLGEDAqyuO1nT18FZ9OSRwH
	 xQaUJyMrMOZXw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qN4t2ZzgLV;
	Mon, 14 Dec 2026 09:38:40 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 33/58] sched/deadline: Keep a task in the root domain that counts its bandwidth
Date: Mon, 14 Dec 2026 09:38:19 -0500
Message-ID: <20261214143837.763930-18-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264189@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <9831360b5757e84f2069f38fafd74c28e356f62b.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264189@kernel.org>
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

> Can cpumask_subset(msk, task_cpu_possible_mask(p)) reject a root
> domain span that still has an active 32-bit-capable CPU on asymmetric
> arm64?

Yes, on arm64 with mismatched 32-bit EL0. With admission control on,
patch 35 refuses that offline: dl_task_leaves_span() makes the same
subset test. So this happens only during a suspend, or with admission
control off, where that check is skipped. The task then runs in another
root domain, and its bandwidth follows with no test for room. v16 does
not change this. The v16 cover letter will list it under Known limits.

> Can cpumask_first_and(cpu_active_mask, span) migrate a 32-bit compat
> task onto a 64-bit-only CPU on arm64 systems with
> arm64_mismatched_32bit_el0?

Yes, on that setup. The new fallback to the span ignores
task_cpu_possible_mask(). tip has the same gap with admission control
off. Its last fallback is cpumask_any(cpu_active_mask). v16 does not
change this. The v16 cover letter will list it under Known limits.

> Can reading the live rd->span from dl_task_bw_span() race with a
> concurrent sched-domain rebuild?

Yes. The span is read before the rebuild starts, and the rebuild can
change it before the pick. The task then moves to another root domain
during a rebuild, and the rebuild counts it there with no test for room.
The cover letter asks Juri about such moves during a rebuild, in the
question on patch 31. v16 does not change this. The v16 cover letter
will add this race to that question.

> Does calling dl_task_bw_span() unconditionally in select_task_rq_dl()
> regress wakeup latency on standard single-root-domain systems?

It adds a few reads at each wakeup of a deadline task, with no lock and
no write. The barriers are an acquire load and smp_rmb(). On x86,
neither emits a fence. The test keeps a task in the root domain that
admitted it. v16 keeps it.

> Can overwriting cpu with cpumask_first_and_and() bypass cpudl_find()
> and capacity filtering on asymmetric CPU capacity systems?

Yes. Inside the span, it takes the first active CPU, with no
cpudl_find() and no capacity check. It applies only when the CPU picked
is outside the root domain that counts the task: a mask that spans two
root domains. There, staying in the root domain that admitted the task
comes first. v16 keeps it.

Thanks,

Mathieu
