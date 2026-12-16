Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460004;
	b=Xcwb2mJbbgjZABp0CKwatC2mdqwS/yJsGbhgQXUjPXE7uosNW4pRBFLnFYzYivZL1rJ0
	 cHjKxxUtBH8Hnd1f/yXfjZofSDAlfihmVcTE5flAXmyO5NcLuDyCIXfvCy3vitNnc1/MW
	 PmiKerPf00DRfKAb47i+SLrpy21PKSZaHmBrxmfWaooiCzXjQ190fxvX+gf/nR12ACFE8
	 YLlzhR2SdNBEbTXy/KMbkISGB68xNpY8ToTgBxsdSyMCYlWSP7lcZ8Ry4PhsHrgn8h+3f
	 rosX/vPr4G2oPteM7gcCOavJTq+jPitkOKYNnXBbSLU1Iwf3HwlplhcY6/CDmsiw3yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460004;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cDux/nol2Z+OrDcDODiJ+ra7/Iv2out1xbx+60b40SI=;
	b=SeecLFZkoTLF1I71mTVEXn/BkzWdAKNYx3YoIPPncaWxIV7CDElRBSzrKaLKKY5ncOEl
	 zCKuG7FGG6Y+yJc60Ss2j8s6FT2uqqBEzZFARCW+wV9U6tiut7UCevMpI++TCtLDV6ULa
	 WxRrdZ2SLmFZ/27d47LaPoA2Zztyexvs0YZ4qaCoa6R+MWByr0oxpuYaWOGVerT93sY1f
	 7QAa9AuqOK7WOg+4k7ruPVPpYqUHgcLXcTENBzQCh88o9YRaTBt83p+I24hvOhPUNyVZi
	 4CQaC27ywCrZ3kz+jG1lrtWFJjnJag9qdv3j28RKyEmEVCMUygYyjQJXFyu7JFD9cpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=cEtX8SNo;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC96260A2617;
	Wed, 16 Dec 2026 22:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC96260A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=cEtX8SNo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459997;
	bh=cDux/nol2Z+OrDcDODiJ+ra7/Iv2out1xbx+60b40SI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=cEtX8SNoLX4yb5dsKp7MgP284uAIi7IkBQ+cYn3EGAQUIkYqXYPaVaYUjwdToR1gk
	 rG+Bb/MOXrijR+XjJXxUxlLtlcYHWrVkzhQRVNF517qOBdXPGjKelGf00VGCFCkJCa
	 ROtVckJya6EnjAPZgeaS12xL5iNBWKixK4uTQvhEKgoDa7vduV2Rips4q7ty8dQMF7
	 0RHx20ox91b7FT33CrANXD/aKO7vdxAz+91CaLX/sD0ncbxqc9WhXIxl2wnLh+nPlL
	 syvX4asYLA3nbjew4vBjluyVy42mB3xXhvYdITUBrYjira0XKTRz8yprA7EuElPPqj
	 x3B5MCUQAAXKw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6P0tRPzh7R;
	Wed, 16 Dec 2026 17:26:37 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 53/58] sched/deadline: Keep a reaped deadline task in a rebuild
Date: Wed, 16 Dec 2026 17:26:25 -0500
Message-ID: <20261216222630.904622-31-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-269165@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <2f3dc5600f744c08b0fc0ac4db6ca3b18783a99b.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-269165@kernel.org>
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

> Does calling dl_task_unhash() on every release_task() introduce false
> sharing and lock overhead under write_lock_irq(&tasklist_lock)?

The reply to this question on v15 still holds: one call and one test of
dl_nr_bw_tasks per reap. dl_nr_bw_tasks changes when sched_setattr()
gives a task deadline bandwidth, and when that bandwidth is released.
dl_departed_lock is taken at a departure, a release, a move to another
root domain and a rebuild. All are rare next to a reap, so a line shared
by the two changes owner rarely. The nested locks are taken only for the
reap of a task with deadline bandwidth, for a short section. The next
version keeps it.

> Is this plain load of p->exit_state a data race against exit_notify()
> on CONFIG_PREEMPT_RT?

The reply to this question on v15 still holds. The read races with
exit_notify() by design. A stale value matters only for a task that
exits at that moment, and dl_task_depart() then marks it. The next
version keeps the plain read.

> Does taking read_lock(&tasklist_lock) here couple all SCHED_DEADLINE
> sched_setattr() paths to global fork and exit contention?

It does, for every deadline call of __sched_setscheduler(). These calls
already serialize on cpuset_mutex and dl_accounting_mutex. A call waits
behind a queued writer, and fork and exit wait for the locked section of
such a call. A deadline task needs CAP_SYS_NICE. Without it, a user can
only move its own deadline task out of the class, once per task. The
next version keeps it.

Thanks,

Mathieu
