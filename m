Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460004;
	b=3MfdQjp75Tjyk2GbjOTtXaLUbEp0kTYA2bOEAESJDt0WLZ2PI0xHBrphYXka2TFB2fp/
	 sRzifdjWuk1sX3L7upnRX97cNdrWx2oIDEj7nA8SO08E6JGN8GaRFUg+XeIlBt1Ov7ptj
	 lgicHpQJX1m8eF6zypQWwLhmv+95hULbF7tevqSTd+HUIOCK7NNgfgPQJ1AmFAz2HcAzy
	 zX0LmIMGuommNLTHPVVv0C11ylk+UWxNznB3gzqRjYbI+cFtPdYimcbMBhkXaNaa7q2qh
	 V4pAjFzKqSVEfqpqAfg6GjvMJlEvlY7Wuq3RS33i84FdK9FW8Fvz/iHg7VQq5dLURQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460004;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DKNJ7uR3jRTRaLQ+N73lcO6xXyHJ2hz4WFvw+MBanoI=;
	b=n0EbMz/UbrrxxlzI0P87cpoAnmN38nQlWQf35pphjXaqL3jhEAMNFbJIPkfT+bx8TxkW
	 UvCRZhrbRH53LsZvbkvLlk+BqA+WFYB1Pc3ndXIZJpaLPIKdjEWbBtcYRiyNmlbWWbjmj
	 ansLgh/Bg1dpBGrQbRFuAV8fZUJ81gautiIzHPjmgvRAo+v5X+jW3jLe06tK7fLBYkqtq
	 FhqNSYXaZp144qLboLeGmd0M3E+pgInwvQfeZgg+7Zm3AxnPK7y06UeLumiAEHTcWxH+4
	 yxW6Yso/RIYJg1I3tUhR00/X2rRkQ6MAZZfhDNPloVtSxSOTNGkTFXTO0EdXzxWbj2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=XwKk6bNK;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9177660A2602;
	Wed, 16 Dec 2026 22:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9177660A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=XwKk6bNK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459995;
	bh=DKNJ7uR3jRTRaLQ+N73lcO6xXyHJ2hz4WFvw+MBanoI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=XwKk6bNKTvLgtQ8a7JMWwsz9JN8BZ7sJQXxfpN8sqUEQ9InLyHv9pp6LVdsx/kI0T
	 bkwvFQip9Q45NRc0MW3CRdMrK3HeKbK74OhXD5vhqFF3Bngd5TJL3W1vV3za3m6jgn
	 BmG/pTwfkcRUIzSq7Pg1r5vSNUjp96RAydEZHOaMDpheDxVHMuprFxtuFWCteY6LaB
	 Hfu+7duWCSf2Fkl9ab0QK4HxdGSnHtAzsfsTKsx+FpbRkX9zusUmN+OHPRicekpyjz
	 qRio8L1eOpwYDNTfywfE1hMwZeNvygRaIteVOnQu7cz9yCZWEbz27NGmyLOztzznku
	 Epr2534zNX0SA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6M5LqHzh54;
	Wed, 16 Dec 2026 17:26:35 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 33/58] sched/deadline: Keep a task in the root domain that counts its bandwidth
Date: Wed, 16 Dec 2026 17:26:13 -0500
Message-ID: <20261216222630.904622-19-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-268997@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <5e82e26bb80cc8ab5eb7ea11dd29e95d6a588f2e.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-268997@kernel.org>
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

> Should the dl_task_bw_span() calls in __set_cpus_allowed_ptr_locked()
> and __select_fallback_rq() be guarded by unlikely(dl_task(p))?

For a task that is not a deadline task, the cost is one call, one
acquire load and the read of a line that is rarely written. On x86 the
acquire load is a plain load. These paths already hold the rq lock and
update the mask. The next version keeps it.

> Why check cpumask_subset(msk, task_cpu_possible_mask(p)) instead of
> intersecting msk with task_cpu_possible_mask(p)?

The reply to this question on v15 still holds. On arm64 with mismatched
32-bit EL0, the task gives up its root domain when one of its CPUs
cannot run it, even if another one can. With admission control on, patch
35 refuses most such offlines. A suspend, admission control off, or a
task of the top cpuset whose user affinity holds only the CPU that goes
offline still reaches it. The cover letter lists it under Known limits.

> Can this fallback leave a runnable task with an all-offline
> p->cpus_mask?

Yes. The bug is older than this patch. On tip, when no CPU of its mask
is active, dl_task_offline_migration() also moves the task to an active
CPU outside its mask. It warns if admission control is on. It does not
change the mask. A later migrate_enable() then fails to restore
cpus_ptr, and an offline of that CPU reaches BUG() in
select_fallback_rq().

The next version will fix it in a patch of its own, before this one,
with Cc: stable: "sched/deadline: Give a task moved off an offline CPU
an active mask". dl_task_offline_migration() will give such a task the
CPUs of its cpuset, or else task_cpu_fallback_mask(), as
select_fallback_rq() does. This patch then only keeps the task in its
root domain. Its message will also drop the claim that only a suspend or
an offline without admission control reaches this fallback. A task of
the top cpuset whose user affinity holds only the CPU that goes offline
reaches it too.

> Does cpumask_first_and(cpu_active_mask, span) also need to intersect
> task_cpu_possible_mask(p)?

Yes, in v16, on arm64 with mismatched 32-bit EL0. The next version will
reach this pick only for a task whose mask has no active CPU, and will
then give the task a new mask first. Both masks it can take, from the
cpuset or from task_cpu_fallback_mask(), hold only CPUs that the task
can run on. The span will be used only if the task can run on all its
CPUs. Otherwise the task will go to an active CPU of its new mask.

> Can reading the live rd->span from dl_task_bw_span() race with a
> concurrent sched-domain rebuild?

Yes. The reply to this question on v15 still holds: the task can then
move to another root domain during a rebuild, and the rebuild counts it
there with no test for room. The cover letter asks Juri about that
window. In the next version, the task will no longer run outside its
mask here. It will get a new mask, and its CPU will come from that mask
or from a copy of the span. The copy fails if a rebuild started. The
next version does not change the rest.

> Can this unconditional dl_task_bw_span() lookup on the WF_TTWU fast
> path be avoided on single-root-domain systems?

The reply to this question on v15 still holds. It adds a few reads at
each wakeup of a deadline task, with no lock and no write. On x86,
neither barrier emits a fence. The next version keeps it.

> Does falling back to cpumask_first_and_and() here bypass cpudl and
> capacity checks?

Yes. The reply to this question on v15 still holds. This applies only
when the CPU picked is outside the root domain that counts the task: a
mask that spans two root domains. There, staying in the root domain that
admitted the task comes first. The next version keeps it.

Thanks,

Mathieu
