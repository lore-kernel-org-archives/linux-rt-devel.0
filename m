Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681332;
	b=AFBFvfRSAY4hg5DCMsSsF8PLOYgIxnQFSPz24EqOkb7oH2OLhGbqrodEP8MgkE5OdnK/
	 r1qIcMY9n3lUZ+oDQi246oF2uDFb3fmL+IuJsOjgwHA9TqoUOJxR3a1lPLBiuKZAuqafc
	 u5ELI8wAF1NURqxPKWxYnzijNGDL6sslgxU4ttgGhmaO0TGEkg4L/P5QSXxO2aY2UFJ2P
	 IsJGvCEflBJJCwz5Tq25DRdyRQMl8FBK0JBiSumuSjY+elFIayOU70/sLHGO789rIZz00
	 DezXxTKR1n9zj8PN55XiBEM2KyqjzCI3Gr3DG/MJ8Mu84cdAAziIDug4iW3ECKa0Xlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681332;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Nry7ruxWyxU0sVITwjQCO030IcT4UI9i5LP+uZYk1gE=;
	b=MJKKL7RxaTCx5aH7lgl7aOKop9V17bKkscMsz4jDMNZuwbUbrY9Y2uGkLCVZ6/wuw3SC
	 3Cx3WXRHJNViLpW1KuDdfGvT70mKiT+XbJ5/1gxNbLgcfVG474uKJ73BnglWmiJCRpy39
	 N0BvfiSYhXWIw1yc3YZeHxgHjvVrk7SV4b27vYMqKzSajc6i4HmuTyvT2HgJU7NBvlRQB
	 RfmwU6gqQSTMjJisGZ7hyJmoaoirGwmUic61/4fzXi83h++eqJyLyc31ITW5d3wDxgbAM
	 D/5guJdhxt+Bhx0dGQxyob88gf0SUic8vrEVCODvdoHQ2I4nMkovWFKpa27uoVhbOGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=mVu0tt8v;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C771B606A6A5;
	Mon,  7 Dec 2026 22:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C771B606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=mVu0tt8v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796681325;
	bh=Nry7ruxWyxU0sVITwjQCO030IcT4UI9i5LP+uZYk1gE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=mVu0tt8v/dyrS2Re6HDfKh2MqaCt1Iz/u8hL5fVRMe1pFojXt7yRBaJOuz+WwY5F4
	 Jaj/U01d46xKKnT5B1cz/aREr/UyYOKBvyk/lSDmQMdzSpG4PaqsgLROxcjtED+rvD
	 ko2NdtynNwlNsBwDSmXnQKh/qbT8UvEsyISvKcHrmm4obdrOcJb9sxaySLmhsB1KL8
	 iW0pvA+5jQot3PQLhXasKVrEAr2ZCgkn72IMCMDZMvQEpUXaVKc3Ay7lk7Z4LOgMuV
	 VflaTp9NxwCSiuMMWaAYH3SfGniLFBlhR0WQkaUDPgLvAvVufaRNdwPw9VsI4/5jAS
	 y0YkO3BRtf2eg==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jjx7x2pylzbYP;
	Mon, 07 Dec 2026 17:08:45 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 28/39] sched/deadline: Cancel the replenishment timer with the parameters
Date: Mon,  7 Dec 2026 17:08:34 -0500
Message-ID: <20261207220841.513911-11-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-248271@kernel.org>
References: <cover.1796296313.git.mathieu.desnoyers@efficios.com> <a964d363f461144804e77eacf4f137ef295041fc.1796296313.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-248271@kernel.org>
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

> Can switched_from_dl() wipe the deadline that dl_release_params() just
> preserved for a constrained-deadline task?

Yes. The block that clears it is the one that resets a task boosted into
the class. It tests dl_runtime, which the release has just set to 0.
This comes from "sched/deadline: Keep the deadline of a departed
constrained task", not from the cancel of the replenishment timer here.
A task that ends its job with sched_yield() reaches it. In v15,
switched_from_dl() will test dl_runtime before task_non_contending().

> Can a racing inactive_task_timer() call dl_release_params() a second
> time and wipe a constrained task's preserved deadline?

Yes, when the CPU of the handler stalls before task_rq_lock(). In v15,
dl_release_params() will return when dl_runtime is 0: the task was
released already.

> What happens if dl_task_timer() fires before inactive_task_timer() on a
> departed constrained-deadline task?

dl_task_timer() refills the task for its next period. At the 0-lag
time, later in that period, the release keeps the new deadline with no
runtime. The review of patch 8 asked the same, in its second question.
In the v13 review, I answered that a task that comes back before that
deadline runs in that period. Since "Keep the deadline of a departed
constrained task", this holds only if the task comes back before the
0-lag time. After the 0-lag time, it has no runtime until the period
after. This errs on the safe side: the task loses runtime, and the root
domain admits nothing too early. v15 will leave it as it is.

> Does cancel_replenish_timer() handle a dl_task_timer() callback that is
> already running on another CPU?

Not always. The window does not come from the cancel. A late handler
can wait for the rq lock while the timer is armed again. "Replenish a
throttled task boosted while asleep", earlier in this series, lets that
handler refill a boosted task that sleeps. If the task is then
deboosted and woken before its next period, it runs on that refill.
The task gains at most one runtime. In v15, dl_task_timer() will return
early when the timer is queued again: the new expiry handles the task.

Thanks,

Mathieu
