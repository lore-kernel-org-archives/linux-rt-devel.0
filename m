Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532975;
	b=qcC8DsY61jD2pHluLA+b9YBiykL/Csw5+be0+ptH4fEYNvMD/O6Fh1XkhALAY2LGJlMD
	 C+piejvlyd5U3W79hvRfIqDKgCVi2hr5QHZzskLSrK25nlTrCXgsHXEsITeyLb5bJYNxE
	 dCtF62PYcTPEZ3PC5jOfKU5csVSMnNO1YLITLD+KgmPN9epAQ6L3yO9H+oVqzKE6x73YV
	 LG91sptaK+KOdJjollpj3hwgyVZLaKJ0HSsAkZwvop33l9NqMcso9TvJLCJtjINiU7ac2
	 kDsfxdWSicuQk5bj1EdYjgdUqJzdn72TJQe8uS4Ln6Gd1Aie8Vh7uChXWOc1RomILWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532975;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M1PG8ux8qAi12IM2wfPsiIb9OjPgkMD4fjqFs74PZcA=;
	b=qaEcpN3oh0CpxYD9PPLmOurrpHflw6an9IUdxSK2+Xkv7YULqGQFpttAtyl4zjuP3NRK
	 qb08/I5qtSFULfzC9+7zBkyJC2qo44d2+TZJuP0anxMiF9/W5OuNge5vJxb8tf4Cb/r4L
	 XpD4b2mK4nd44eCf0CzTELWMfh0yZIRk/nCdvWdlDdvaP8TtMYNxYhJmw9bFM3+0lTa6e
	 boLg60bykYfBRpP2/i7gAtr0FXDzphUGgq/x24FYdp9QkkB2Z63wRNG1uB5Sv1N/atqns
	 K602swbYuTw+UlQmPT9XhyR58GTYmoJ5+6VbrV0E1GmFh9MEmS0WxXSWvX58RvPuPOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=loNPBtkq;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41691606A334
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 18:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41691606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=loNPBtkq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797532973;
	bh=M1PG8ux8qAi12IM2wfPsiIb9OjPgkMD4fjqFs74PZcA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=loNPBtkq77NMfU4boShFOTCt2dBNtnfUohk57b0CcfAqc0FFKn3Xeqq8BxqmUgAeX
	 HgqiRmXz45PHNOc7/dVDrFStEXumpyApp1OHSRsTxEFnWx0XuIJihc5e2ZJhZUmgnf
	 iaJiv7FndBezhE7pwnsyz225719TcfhcC65q8CC8grfC+1zUOFIBpp4ThlPnQ1bWqH
	 P8d5e+pvxYxVArGreE3YuF8j+58Ph/WnsfvciNwDUGLDk2NWez2GaYD6g9FZZIxNde
	 /TaTlpFbBLtBptftwAUZiS0MyXsJP+KjhVIm3ZhdB0fTrDlvCFxfciM3ILk8MVKvQo
	 4jEeFtqx5y3lA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jr05n37dhzhdX;
	Thu, 17 Dec 2026 13:42:53 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: peterz@infradead.org,
	tglx@kernel.org,
	mingo@redhat.com
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	will@kernel.org,
	boqun@kernel.org,
	longman@redhat.com,
	rostedt@goodmis.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	dvhart@infradead.org,
	dave@stgolabs.net,
	andrealmeid@igalia.com,
	shuah@kernel.org,
	juri.lelli@redhat.com,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v4 2/8] locking/rtmutex: Initialize the ww_mutex context of a waiter
Date: Thu, 17 Dec 2026 13:42:45 -0500
Message-ID: <20261217184253.949709-3-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217184253.949709-1-mathieu.desnoyers@efficios.com>
References: <20261217184253.949709-1-mathieu.desnoyers@efficios.com>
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

rt_mutex_init_waiter() does not set rt_mutex_waiter::ww_ctx. Only
__rt_mutex_slowlock_locked() sets it. So the waiters of PI futexes
and rtlocks keep the 0x11 poison of CONFIG_DEBUG_RT_MUTEXES, or
random garbage without that option.

The futex code for FUTEX_LOCK_PI performs a RT_MUTEX_FULL_CHAINWALK
during locking:

  futex_lock_pi()
    rt_mutex_init_waiter()
    __rt_mutex_start_proxy_lock()
      task_blocks_on_rt_mutex()
        rt_mutex_adjust_prio_chain()

With PREEMPT_RT, rt_mutex_adjust_prio_chain() then wrongly assumes
that it is a ww_mutex, due to the garbage in rt_mutex_waiter::ww_ctx.
It does not report a deadlock, but expects the caller to handle it.
Two threads that each block on a PI futex the other holds then sleep
forever. Without PREEMPT_RT, the second one gets EDEADLK.
FUTEX_LOCK_PI also blocks on a chain of SCHED_OTHER tasks deeper than
max_lock_depth, instead of returning EDEADLK.

Fix this by clearing rt_mutex_waiter::ww_ctx in
rt_mutex_init_waiter().

With this patch, FUTEX_LOCK_PI returns EDEADLK in both cases. The
futex_lock_pi_inherit selftest added later in this series found
this, with PREEMPT_RT and CONFIG_DEBUG_RT_MUTEXES. Its deadlock and
max_lock_depth cases cover it. Without CONFIG_DEBUG_RT_MUTEXES, the
bug would depend on what the stack held before.

Fixes: 6467822b8cc9 ("locking/rtmutex: Prevent spurious EDEADLK return caused by ww_mutexes")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: stable@vger.kernel.org
---
 kernel/locking/rtmutex_common.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/locking/rtmutex_common.h b/kernel/locking/rtmutex_common.h
index c38b7bdea7b3..1f56d40c3e66 100644
--- a/kernel/locking/rtmutex_common.h
+++ b/kernel/locking/rtmutex_common.h
@@ -218,6 +218,7 @@ static inline void rt_mutex_init_waiter(struct rt_mutex_waiter *waiter)
 	RB_CLEAR_NODE(&waiter->tree.entry);
 	waiter->wake_state = TASK_NORMAL;
 	waiter->task = NULL;
+	waiter->ww_ctx = NULL;
 }
 
 static inline void rt_mutex_init_rtlock_waiter(struct rt_mutex_waiter *waiter)
-- 
2.47.3

