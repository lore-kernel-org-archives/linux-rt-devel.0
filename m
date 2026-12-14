Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259129;
	b=LEQWcpvP4BuMFjyjrjeg3tM/fH5U27VO1bAtkxHkh8r5ntELHejqN4CGa0zVAPCn0GJb
	 dMkZ9Iff0R1Pvsb7UF+zo1QzHJ/+6mjqWe6sMYfIoYp2vXGXQuu3dNLPB4NpIR2OqnIxd
	 4PUlBwsjr2c3m7QXTWgbzs2dInlUL1YnhXAFKYOen7/YD6No/Zw+BLxT4jxxVSdCuzRqi
	 p0CR9MX7BJGsoMm6TuvUCiXbU+RRyyLWea4fEtbgKCIprbwADtQkPeMfP1WBSqLGCh2Qi
	 5gRDeSES8A9Ka8WPPz5j/gb8MWzh/S9M2YfR1un3l6FC4MfXkxNy5tgfZklMXcceatQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259129;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5V7A1meruN0RbDOMzzr5g55LLF312YzxOU0g7ObxXW4=;
	b=xOXwnypFrS4mN/uKsEeU88OpysKzKbejkDJY85gsXedPASs/wJSiLoLywRBI370SVVVX
	 GpdrcOETjC+VLByfTmIYpvuAHlse0l34GB9hvKkpyIxD4EW+DGVfFFtXYhrQ9WQcUZsnu
	 pCibZJABEDUa95kYQQybIPBegEcvWXAnU0nMA7DpsLCAev79XzwtqVnC36ZUkBenfK04u
	 TmlOwi/epHFFVnzHJeSSUA22bm2oOl3hkQuRUCx/2dXssQW4Jc/NC67QZWuGbGuSJ6JFj
	 2sqsfB+HACBZR0NEHpUZAOF75ObeW85FYfl+gOFjZoiva0FSiCAcnoXXoOu7Cbn150Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=wKFOWCJ9;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB3A760A261B;
	Mon, 14 Dec 2026 14:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB3A760A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=wKFOWCJ9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259122;
	bh=5V7A1meruN0RbDOMzzr5g55LLF312YzxOU0g7ObxXW4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=wKFOWCJ9v61XR4cCEz99o2oQHvfFjNd3jKRGaGglKmew/toB3hrtIEhNGFjhQ6Eof
	 K1jZWGWgOtSYsEwkdj5OIOIXIpK/x1Rbgutm+YpAn2OIED/QWZiqe1xHFl5+dtx1ty
	 r6axgB7dwRRuJGa1RZc3ZumAxfgCXyAUJT1nlbNGWjGiH2t95y/yl0X+UbIzBrWzvM
	 Qekl4Y2D8DNpSaC+y9cQDLVNpYUY+QF58RopionnV47ZUBxn/V7e+muwVOJYh2KeLY
	 PvDKA7zf0Hsf4ehOied7eNpG3GeKjJyXna4CJSF0Q2I2Kam0rD52ZWPgLUyHou5YxE
	 GLafkH65JNTYg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qP72HnzgNG;
	Mon, 14 Dec 2026 09:38:41 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 49/58] selftests/sched: Test parameter changes in deadline_bw_test
Date: Mon, 14 Dec 2026 09:38:30 -0500
Message-ID: <20261214143837.763930-29-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264251@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <5190288ea0263eb20345fb2553721f7ea1a3ca7b.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264251@kernel.org>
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

> Can deadline_widened_asleep() and five other new cases fail spuriously
> when HRTICK_DL is disabled?

Yes. Without HRTICK_DL, the runtime of a running deadline task is
checked at the tick. HRTICK_DL is off by default without
CONFIG_HRTIMER_REARM_DEFERRED, for example on arm64. With HZ=250, T can
overrun its 2ms left by a tick, and run about 6ms. That is past the 5ms
limit of the case. These cases then fail on a correct kernel. v16 does
not change this. The v16 cover letter will list it under Known limits.

> Should constrained_after_job() and params_swap_overload() check the
> configured bandwidth headroom up front and skip when the host leaves
> too little room?

Yes, that would be better. The comments of both cases say that they need
the default limits, and that EBUSY fails because a leak of bandwidth
also gives EBUSY. With lower limits or a larger server, they fail where
they should skip. A check of the configured limits up front would tell
the two apart. v16 does not change this. The v16 cover letter will list
it under Known limits: the test assumes the default limits.

> Does this pthread_mutex_init() probe fail to detect !CONFIG_FUTEX_PI
> on glibc?

No. On glibc, pthread_mutex_init() with PTHREAD_PRIO_INHERIT tests the
kernel with FUTEX_UNLOCK_PI. It returns ENOTSUP when the kernel answers
ENOSYS, so the case skips. A C library without that test would get the
1s wait and a fail. v16 does not change this.

> Can these repeated full scans of /sys/kernel/debug/sched/debug inflate
> test runtime on large SMP systems?

Each read of sched_debug costs more on a large system. The wait after a
case ends as soon as the values settle, and stops after 10s. v16 keeps
it.

Thanks,

Mathieu
