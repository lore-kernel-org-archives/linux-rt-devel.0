Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259129;
	b=Y8+mX63zlFTbyCb1WH7kpyE5ooh+0Xafykfjd8uF4MY2XKKs/qn5N+W00eCYfiH3nMrh
	 ghfpiDnZJiRPuYFy8KfN9FoXK6B9eNQuYMmkkhIJZJwVzCLLGhywbfwrjB+wys9HmBERD
	 5JnWvuFDV1WsXszyf/o2+WM4ZSaBIfmFWlbxFSwd+M7KFQ9PFkys1h4rl7nKhTpkEh1km
	 vExut7NhTPdygMheAJRQG75LCBwxyQ+j1sDwmYXynQSo2NESCRoLlscSLPEBvanWrUnrK
	 GwB2X9hzS3OCIDl6BHesv6TqVPSPkUsTMXgOMOTF9zjeEiPrf18Nm0YWTZxZrXzPFVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259129;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GLZEB9Bx4vDYbuLFi5CDC0QmNxFjMDRXro2jjbCSOOA=;
	b=IPz3BvPAvASNA3igppuYK/SD3fmFIdAmH1kQxoVFFKStZSa4xTNchTUyZmigPIJvZsV8
	 rmmO6B/fyRhcgFjMnOVMzuE9qFcpmLe8tSIOjPpacYKJOaUyzq+Q+KawWesItGpiGmG+J
	 vN8rAhbi/vtvGhY26HRYefmkPxT27gG0dvTwOAsKZ0t5oBICuiks3vEVd3SxF5vY5TbmK
	 oQxBXib9Sv2V70J0dJkgK4hRu1Y2Eh1g0lBITBCuuxjFD1lSc1td2Ja1YWEGOibzDGJnb
	 oGRahFt82eYRNZzUy3H3JyzKPgzzjw0RXPE/xgoRqss90a1xjYS1zYkLEB/xzKahMBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="h9/DyZYk";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABED560A260A;
	Mon, 14 Dec 2026 14:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABED560A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=h9/DyZYk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259120;
	bh=GLZEB9Bx4vDYbuLFi5CDC0QmNxFjMDRXro2jjbCSOOA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=h9/DyZYk52OG6FhzEcabMRKmdOISpuMnkqb50358JIE7mQJXk9NQPjI5iMZk0CLRD
	 p+DeG2y6jLNY3XbMm7yzUcyO/c6kF+iOFX3O0E67JPfoAPri7bZ2bF0G5PCqUo1vu8
	 uCqYNouifuykimcF0aAPhjTRSWoV741eDaO14FFYW/Ww7tC4QTNhAsDuRmaHNawCSS
	 EHdJLxI1XRHgk7CHRA+vQDMtBY/BGcFMt9KHT9Gzx42u/5flvvteuqxJpvYj6/55F3
	 u+HDsam6tQbAETSote1haXfBpbGwhpyqRJFhXx/Tlryc8YOXvhQIXxpQL7xc9M9Cr9
	 FCmI5HXvBH6AA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qN41SSzgLT;
	Mon, 14 Dec 2026 09:38:40 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 32/58] sched/deadline: Move a task's bandwidth to the root domain it runs in
Date: Mon, 14 Dec 2026 09:38:18 -0500
Message-ID: <20261214143837.763930-17-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264180@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <e605f68247fe9c2b5473f2e6cb414e2719de5813.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264180@kernel.org>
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

> Should dl_bw_gen, dl_bw_rebuild_seq, and dl_bw_walking be marked
> __read_mostly to avoid false sharing with dl_departed_lock and
> dl_nr_bw_tasks?

No. The writes to that line come at an admission, a departure, a
release, a move to another root domain and a rebuild. These are rare
next to wakeups. v16 keeps the layout.

> Can dl_task_bw_elsewhere() and dl_task_move_bw() move a task's
> bandwidth into def_root_domain while a CPU is coming online?

The move can happen, but the accounting stays right. In that window, the
CPU is in def_root_domain, and the task runs there. def_root_domain
counts the task, and dl_bw_def records that side. The rebuild that
follows counts the task on that side, and its wakeups keep it there
(patch 33). So the counts match where the task runs. What is left is a
move into def_root_domain with no test for room. The cover letter lists
that under Known limits (32).

> Could dl_task_bw_elsewhere() pair a stale dl_bw_cpu with a newly
> updated dl_bw_gen and falsely return false?

Yes. The walk writes dl_bw_cpu before dl_bw_gen, and
dl_task_bw_elsewhere() reads them in the same order. So it can see the
old CPU with the new generation. The task then runs in one root domain
while the other one counts it, until its next wakeup, move or rebuild.
That is the window of the cover letter question to Juri on patch 31.
v16 does not change this. The v16 cover letter will add this race to
that question.

> Does dl_task_bw_elsewhere() cause cross-CPU cacheline bouncing on
> every SCHED_DEADLINE wakeup and migration?

Yes, it adds a read of the rq of the CPU recorded with the task, at
each wakeup and migration of a deadline task. That read can miss the
cache. It takes no lock and writes nothing. It lets the bandwidth follow
the task to another root domain. v16 keeps it.

> What happens when a PI-boosted task with !task_has_dl_policy(p)
> reaches dl_task_move_bw()?

Its bandwidth moves with it, as for any deadline task. The comment in
switched_to_dl() states this. The old root domain does not over-admit:
the bandwidth leaves it and is counted in the new one until the 0-lag
time. The new one gets it with no test for room. The cover letter lists
that under Known limits (32). In v16, dl_task_bw_rd() will test
dl_task(p), not the policy (patch 33). The wakeups and moves of such a
task then keep it in the root domain that counts it.

Thanks,

Mathieu
