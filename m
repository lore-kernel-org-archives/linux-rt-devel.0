Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681332;
	b=c54VuHSAFrHcELRrHEt/VbB4LFVjMbGB54dva3svFtOohkL7R7edwQTqKBKlFcNWsg32
	 t/+E38g9KtdMqr1/aD84H8AfBVgB6NZLRJ+afmOX5EBCgYGSO31yfTtmzoKJTBnnZyisE
	 lQOwGYqPU31+FtMQ3zQ6cKStPGu1ON1n/5dMmNZE1LBhmLgTyj9za5+SBc2PyiSOPs5jV
	 UtqtiOlVpbRr8ibs/An2P7UsjBoqbmIkydEdXhlmYVunPyfL76jXlJGjGDgFI13PBxQqT
	 ApS5Wp3kI9OehWicu7noBRkLZqqyyJKy1sCSKhrVBD04aBd/qt3bKMEBxUiFbY3UdYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681332;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=chg2pQdbIICD0N0KmE7R9sZ0cP1m1koH/5ekPOI+cbQ=;
	b=q62X9HVOeyUDZbuXkB6PCg3fiexPVdtL8e/FMfYop5k3XmATvNky0qL0QiurujK+wXjS
	 0qaOFANuwiL+rfLXViWxGX/LUM5sECn4fr1+Dz/YoG1nC0YKO3ttkCZf2mDqMxqRSDyvG
	 jMlJNHdJTQYQEqa0oFAZmgOiSl6EABMF8qpUOGKIKoa3lqHYtY9qBFka+IDFY5uymWmD4
	 HXRKQsrdPs++4fJFdTgAhS3igAAXQBFEtrYW/6x4flic+9WqpiEp6at1Wqky/Yn0DjCis
	 ZQHFGEIcNSV3jhc5JjFDYBeK8Nk/f33112W91n0N/VwWwXek7+cRkOvJXdupRXTwTIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=fgH5j2GL;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB2FA606A6A7;
	Mon,  7 Dec 2026 22:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB2FA606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=fgH5j2GL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796681325;
	bh=chg2pQdbIICD0N0KmE7R9sZ0cP1m1koH/5ekPOI+cbQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=fgH5j2GLvVE8skoYleBgb8K55TBCS4ZQlD/7BpdUvQOHg9BUcd5xoZNHIgbG6/qWl
	 L8VhPnbpi3hAveh4pliLaAH9qvXz3649cwD0YYa2SpoNV4sZXlQi05cfCnp+Cpur4e
	 f2kT7VmxELiCxsLZDLXzPhdod2AcGSN4u38SQhdoC6DOh4mK3LxME30RvDoSc/DHs7
	 MdKn3JK8zU0S78KeSRePR47fIw3+nXkhbfdK1cuWa4sE5iS75MbKPuYqv96u458PAa
	 1g1YyIHy9z6p9g0f0UO4wS7dJnouJ8z/Y8FH5eLLvm1/ns1YDQOMqtt8qAyWQlGqz7
	 YSvjhaiWnUPLQ==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jjx7x5cLpzbYR;
	Mon, 07 Dec 2026 17:08:45 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 33/39] selftests/sched: Test parameter changes in deadline_bw_test
Date: Mon,  7 Dec 2026 17:08:36 -0500
Message-ID: <20261207220841.513911-13-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-248315@kernel.org>
References: <cover.1796296313.git.mathieu.desnoyers@efficios.com> <79fec47f037759dc9473351f7f718bb6f570a6a0.1796296313.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-248315@kernel.org>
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

> Should err be checked before slept > 15 * NSEC_PER_MSEC here?

Yes. v15 will check err first.

> What happens if probe(NULL) fails and returns -1 here?

The case would go on with a wrong value. In v15, it will be a failure.

> Can wake_after_deadline_shrunk() operate on a stale TID when set_deadline()
> fails in shrink_t()?

Yes. In v15, each thread will clear its TID when it is refused, and
the case will check it.

> Should constrained_after_job() return KSFT_SKIP instead of KSFT_FAIL when
> cmix_a() or cmix_b() gets -EBUSY?

No. Bandwidth that an earlier case leaked also gives -EBUSY. A skip
would hide that leak. So on a system with limits below the defaults,
the case fails. v15 will keep the failure, with a comment.
params_swap_overload() will fail on -EBUSY too: it skipped before.

> Should reenter_pi_blocked_in_gap() skip on ENOSYS and wake the main thread
> immediately if FUTEX_LOCK_PI fails?

Yes. In v15, the case will first check that priority inheritance
mutexes work, as the PI cases do. It will skip if they do not.

> Can the 2ms grace window in rr_t() expire while T is still running as
> SCHED_OTHER, causing a false failure in reenter_runnable_in_gap()?

Yes. In v15, rr_t() will record a run only while T is a deadline
task.

> What if the main process stalls past start + SW_SETTLE + SW_WINDOW before
> any loop iteration sets t0?

The case would measure from 0. In v15, it will skip if t0 is still 0.

> Does skipping these post-case waits when debugfs is unavailable still leave
> random_mix() failing after params_swap_overload()?

Yes. In v15, without the totals of sched/debug, run_p_cases() will
sleep 2 s after params_swap_overload(). A and B end as tasks of 1 ms
every 100 ms, with a debt of at most one tick. At HZ=100, they repay it
in about 1 s.

> Can these pre- and post-case sched/debug reads be combined into a single
> pass and guarded by ok?

Yes. In v15, sched/debug will be read only for a case that runs. The
four waits will be one wait of at most 10 s.

Thanks,

Mathieu
