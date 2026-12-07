Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681330;
	b=fVaWHtnRpug6xjL+q3opjTRGu/wlV6gPJVun5tMkFhCdwBCIeb/Eo8PNbgwT4rfSro+f
	 ZybTUrX+GeC7HgtCEZAEkQEAb4wsZZ0JRQhCGtYvzFogmPa3hpv5cun+8Y5a7/BUFqCUe
	 +KQKiJ9H/0fPV8B+rspL7M872MCztdTI0ynkIXF/PoatD14qQVaF+lznCGzBPqNzHfYZd
	 6GVO/wbL0CgckH3/DKF+AasohvKltQ1wRZ9VsGko1MdrVBzKlbIWSe9RSAgmjveUg416P
	 7QMdA1xURqJ3ITrNw77eSQmhVTzAioCnnsJ7o+bjKHfIzx7uRI7LSgnirULbMfMOjmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681330;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hW7l6YIdLVG6DgH18m+pHaxpWbIwE1UyiwVQEhBmzzA=;
	b=CLEli0VK+n2RJF3NRWCuafZ2ExJbT1OudjMzTTmc/gecgHItLKjP8RbhSBXHUavqmo6W
	 s57WDZZguWUQls2mDSLTURK+4YjlvfIgVmaR1GnCvTIrdgRYVHvUqHr3HLn60YmTT6uOV
	 zjyNi2lLEtgc9WuhAwZvpER7OuEl/OTsCFKBW6UmWac/61B29MWpDYyayQOkIAGD0oUF3
	 kwG1qltNzxt0J+9FutAuPW5WA8159yACskjCfjZnJlgDo3cb5qZMuT5Q5uyg44BnNhsvi
	 /bRjT8PoMD0Y/hSWRAztIrGpjDFEHkiAEutsNmjb3lpbQoqufebmTlFFTgJfogVe28g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=LsXWwPSR;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C06A606A32D;
	Mon,  7 Dec 2026 22:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C06A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=LsXWwPSR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796681323;
	bh=hW7l6YIdLVG6DgH18m+pHaxpWbIwE1UyiwVQEhBmzzA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=LsXWwPSROjABrArH9US6/uNXOIg0YM/96knQutBwb01MwQKQbwLRV6kqWRGPZYj6z
	 PG/hMXNRmv0JWaRxNaRl6W6b8wS6wrOVpcPm9FLihFlgpZdbckV/KoBmjhcI2q2R6y
	 5a3PVaSF+n9ZyHpdZPuoZwv7E0jCmBEWnSUvezijHa5Qk52nHNfGXLaK+nt7xxi9MF
	 kgT4OgXJhrTaC+OShKlbnqKIvmlu9NqrSN/m6FV7WM77SxRC1VVodvw9cSXQ+q28FS
	 VWglnCvO+8kHm+CDdHq28QSRnR5hYcbUt7mjKqOFR0ekFaAH/f6qGqraUW5QpJcEEQ
	 pfKHDtEVbkjNQ==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jjx7v3rNbzbYJ;
	Mon, 07 Dec 2026 17:08:43 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 01/39] sched/deadline: Hold a reference on the deadline donor of a boosted task
Date: Mon,  7 Dec 2026 17:08:24 -0500
Message-ID: <20261207220841.513911-1-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-248140@kernel.org>
References: <cover.1796296313.git.mathieu.desnoyers@efficios.com> <22d46c764dc269349e9d1cbb90c880d349974d2a.1796296313.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-248140@kernel.org>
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

> Can calling put_task_struct() here recursively acquire rq->__lock?

Only with Tiny RCU, and only where call_rcu() does not defer. Under the
rq lock, interrupts are off. With CONFIG_RCU_DEFER, call_rcu() then
defers the callback, and does not reach resched_cpu(). Without it, as
on the stable trees, Tiny call_rcu() calls resched_cpu(0) when the
current task is the idle task. resched_cpu() takes the rq lock again.

So it needs all of these:
- Tiny RCU (one CPU, no preemption) without CONFIG_RCU_DEFER;
- an interrupt while the CPU is idle;
- an exited donor whose last reference is dropped in that interrupt.

With one CPU, a spinlock never spins, even with lock debugging. So the
kernel does not hang: the outcome is a report from lockdep or from
CONFIG_DEBUG_SPINLOCK.

The last condition gets rarer in v15. v15 adds the patch "rtmutex:
Pass a deadline donor change down the chain". With it, a change of
donor reaches the owners down the chain. An owner then keeps an exited
donor only when a chain walk stops at max_lock_depth before it reaches
that owner.

In v15, the callers will put the old donor after they release the rq
lock.

Thanks,

Mathieu
