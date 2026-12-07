Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681331;
	b=g34vLXSoCTR3POXaFWeqfL1d5I0+vIADlJqkL7adzhBFDPTj0183HiQ7dYmcyWFY4guF
	 7CdoC7WL6ktN+t6tjGE3g+aGt2mJ8qcIuWbIqe7DHSqM4N544Q+ntDurz8wEVeb4W84fD
	 C+ydALgVMuQLf8OdUKD+dcjIVqXd7HplBFcDJk8Exogjoxqr3WeTZz2J5ziq0DXLz7HCA
	 mSX9rO4ep9Qj0FK7dD6viZYxxM9BBWQHcE6BfxXpAyUFeMA0fNPMVR2wt++2+c3w/fsQ+
	 dQtCaZVl9NwBkbW2AvBLE/ZnHSABZfANILbyWnyLUu8I4aallsIr+r0jjTNJDo5zsYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681331;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g2s1Li1yvudhch7aIebUw4O0vnYjKgMQPD1wdSTAO+Y=;
	b=BCdIZTdcSUUEX8NayE9fJOGAMn9suvuP6LfG19NCPKFPK7X6nIrZtZJZftYELyTG751E
	 s7amJMafpwHL8OBuLcD4lqqFWdm2lRG2nWtgj0K5E/ipxwhaXh7dYW5SXyHz6yPHq5w0m
	 dwmIfiipDc+XeIk8qOUwjg6gwTl++fMXL6F+EuWO6Xoibak19Mc4SYLO6NlPLvXPuGxsf
	 NG8W3a63OXRiZa5xdxH1rIciPT45B0Ap9HOJOuzaNzBMa91zyYhgy2LBSkEe/98A8TA2q
	 Dbb6EwVzCKTngs7VzLoH24lsVecDSjzI1QukP9PqHeT0uKOrTpkDaJkgRRqJfD6K/Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=nNqLWzrV;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F1E606A338;
	Mon,  7 Dec 2026 22:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5F1E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=nNqLWzrV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796681324;
	bh=g2s1Li1yvudhch7aIebUw4O0vnYjKgMQPD1wdSTAO+Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=nNqLWzrVkq3Q04KWKbnKw1Yjb0pa40eDwujMMvuFwNGK5QOVO65c30UQk83CkdyER
	 Hui1rHgqnKfavs7E7ON/yCRYmYKq0hvYawKugUgca6cYu4dlQb3yfh5oDfuUe4ihT1
	 5SYjxBc8aESpVAi3mxLmTx+s8mYgo4l1De6+dYmvU63S8S1jxz7tfU0PBT6MMFcPLs
	 YHwNY5eayTqvat8px1/tbTD0JCERlzSJLyiW2GiTDf9UBipvnpTuKp2DS69EWSVzXG
	 DyI+3pQttkPsb7eJXvro5SX751J0jocEiC1xVrHtgq7aQF77nK9S5SEecatmYfEOOy
	 1p9Dlk30dfMlg==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jjx7w0dxTzcKj;
	Mon, 07 Dec 2026 17:08:44 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 09/39] sched/deadline: Keep departing bandwidth across a root domain rebuild
Date: Mon,  7 Dec 2026 17:08:27 -0500
Message-ID: <20261207220841.513911-4-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-248147@kernel.org>
References: <cover.1796296313.git.mathieu.desnoyers@efficios.com> <9ab68e7bb2bf0a109ac26f8976820f96354193f1.1796296313.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-248147@kernel.org>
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

> Can holding the global raw spinlock dl_departed_lock across dl_b->lock and
> __dl_sub() -> __dl_update() stall unrelated root domains?

Only on the events that change the accounting:
- a boost that brings a departed task back into the class;
- a departure;
- an exit;
- a release at the 0-lag time;
- an admission.

The enqueue and dequeue paths do not take it. Each hold updates one
root domain: __dl_update() walks its CPUs. Two partitions wait for each
other only if such events happen on both at the same time. A rebuild
holds it longer, below. In v15, an admission will take it only for a
task that still has its old bandwidth counted.

> Does holding dl_departed_lock with IRQs disabled across all root domains
> here introduce long IRQ-off stalls on large SMP systems?

Yes, during a rebuild. dl_clear_root_domains() clears every root domain
under that lock, with interrupts off. A task of another partition that
leaves the class, dies or is admitted then waits for the whole clear.
Its CPU waits with interrupts off. On v7.4-rc2, each root domain is
cleared under its own lock, so interrupts come back on between them. A
rebuild follows a hotplug or a change of the cpusets. I did not measure
the length of the clear. The v15 cover letter will list this as a known
limit.

> Will splitting a CPU into a child cpuset partition root misattribute
> departed bandwidth and wrap rq->dl.extra_bw below zero?

Yes, until the 0-lag time of the task. The v12 review asked the same,
and the cover letter lists it as a known limit. One detail is new.
While extra_bw has wrapped, GRUB sees bandwidth to spare, and a
SCHED_FLAG_RECLAIM task of the child partition can reclaim the maximum.
That also ends at the release, which undoes the wrap. The v15 cover
letter will add it to that known limit.

Thanks,

Mathieu
