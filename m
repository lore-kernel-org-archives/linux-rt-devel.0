Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259129;
	b=PVvFbdi4zsuEUNihM13Iyt5lL9iQwrTjfwAE8FRtTRPMWlLIiNTzSXv2Z+HyF9IPu5o1
	 yxxyQ6+ypXTMRFAE2QL3g4WwAj2MdgCn5Oz8njTuKt3/cm91VIYssPPtUL3FIwFan0SwT
	 XCOxklKD2vj4rreawtdw+dRW1AN+8cmhBfoYywUruAMEzlpj4Btfw5RL7ZTfgEI1dlX+X
	 RKPvXMKFZFbMeeGzSam35S36bGZiQGyXvb0DK3M/oSKQd39wPCKPRTmbJEzleRARUv/5K
	 wR0kDs6GSkEBOXlr5a6NhSwxYdX2+/23j3k4m/+Ew4wb/fzRcCwMLtyJFvwmf5YOP0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259129;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=69/Q2UKo7uVsKKVzQ1Vqx8XPZQjFwdV3QHA66XZPMPc=;
	b=StIMOtHLLRrcnbTsaqRX+zqO4D2hQSIs++4wNPeykK5lTpEjQWAPy7fYYt30my1BFVbO
	 b4RkJ4XR/W61i3iydiW514Lu1P1tKeb++j3AC5zd8y9L2sZoeQgOeOJryTNF2eM1FPzq2
	 zbcdnE2L84OucDWn6zVZveD57bv0JXkm+gqP3S1adelsErB9qktIDRVMNRxj/NMsT2sRm
	 T+GVBXTwMCb6/Smsi9OrYDKVKCk2gqFkDxIASG1lbYRnVAC61qZqD3PGzxu/jy1vMtCMy
	 EoxAjQGt2LZvxrbaLt61oAk8LKzhXDNWxteYHyRhStrjgYGl9H/gCQ7lX6dOqEcfWcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=SERCDfJP;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEEDE60A2623;
	Mon, 14 Dec 2026 14:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEEDE60A2623
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=SERCDfJP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259122;
	bh=69/Q2UKo7uVsKKVzQ1Vqx8XPZQjFwdV3QHA66XZPMPc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=SERCDfJPGlt8UTXcANbahvKoEKNlRzm32gG7T/wJCQ+tNrMMCo0AP05bIBSB2lH+J
	 dq/jkUGZytpTfNXq81XZl5qQdJZMOy8fpUEamPF8RAkZmTlSXS3fb5bnJvTIRsq+h4
	 DAZXmpyq8Z0+DHKiXOgH1eebchTz/FDVkLMVUcqd1XPakAFCH21ueWZU8ZYeRZySgV
	 lVft6skVNfDbSBL5G9XFqEE9DI7IrpSjVd0Dk8ALbxAMcSvdcYK7UIjMsJ+Pl2ZbLc
	 9a+OoJnbXJ2XeqJoiMGC+MpA3z0lTf0vm20TmIHKwCJXZ1QoPQsmrLAh4n69uRtY7+
	 aTayAOrIQDGdg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qQ4hSRzgNM;
	Mon, 14 Dec 2026 09:38:42 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 56/58] selftests/sched: Test a deboost during a rebuild in deadline_bw_test
Date: Mon, 14 Dec 2026 09:38:36 -0500
Message-ID: <20261214143837.763930-35-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264228@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <b9c987af104f331077d8dfc83a2fdd11943e6849.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264228@kernel.org>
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

> Can spin_ns() leave T with much more than 2ms of remaining deadline
> runtime on systems with frequency or CPU capacity scaling?

Yes. Without reclaiming, the kernel scales the runtime used by the CPU
frequency and capacity. Below full speed, 18ms of CPU time uses less
than 18ms of runtime. T then has more runtime left, and its 0-lag time
comes earlier than the case assumes. A check that runs after that time,
but before t_go + 180ms, reports "T is missing" on a correct kernel. v16
does not change this. The v16 cover letter will list it under Known
limits.

> Can this one-shot rs->w_done == i check race with W's timeout return
> path and spuriously fail with "W does not boost T"?

Yes. The kernel ends the boost before W returns to user space. The case
could see T deboosted before W marked its return, and fail. In v16, the
case will skip the round only past the timeout of W (realtime_ns() >=
abs). It will first wait up to 1s for W to mark its return.

> Does skipping on rs->w_done == i without checking !rs->w_err mask
> mutex errors in race_w()?

Yes. In v16, the round will be skipped only if the wait of W ended with
no error. Otherwise the case fails.

> Can a backward CLOCK_REALTIME step during toggle_q() wrap d and
> permanently poison dmax?

Yes. d is measured with CLOCK_REALTIME, the clock of W's timeout. A step
back of the wall clock during the write wraps d. The next rounds can
then sleep for a very long time. A step forward makes dmax too large.
In v16, d will be measured on the monotonic clock.

> Even with a monotonic clock, can a single transient stall in
> toggle_q() permanently latch an unbounded dmax for the rest of the 25s
> loop?

Partly. In v16, the case will wait for W up to 1s after its timeout, not
after the end of the write. A large dmax then no longer makes the case
fail. A long stall still keeps dmax large for the rest of the loop. The
later rounds then come after T's 0-lag time and are skipped. If no round
was checked, the case skips. v16 keeps that.

Thanks,

Mathieu
