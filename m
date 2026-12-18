Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613424;
	b=1vhoqjjfIySzOELLjAn4LdSTgnYLbZLIOU6Jb68l3bFF+G1ad5YoWNzDNgB3QyHgJWn5
	 yswU0vTMaBKr5t/TE0QYXaeiTfT5Ct2VtYHmfowKqbiiip30UbHVzuX7qL+/jgJJIhKHt
	 zya5pyrrqyFUB2hTjA1A65v4KEmQtfGnVhFh3V7TjfjnhH2ijgcwQNhTIBS2J1IZ13ugs
	 k8G58a15Hv0Qa3NtZ+O5B9y3+fWoQkJc+FVBT3hBR2fJD2Mlv6PAVp9/Yl16gV1nT1mBq
	 ZoxrEUBLoebHD3u8r3OlZz5e+AqBboywrdFIGosf9AmUSRBp9Lf5B2T27uaFJMlbkag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613424;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0hrqFWQsQFayUNLTVXAL0J4tkVp/nSmLwPSd2Og69M8=;
	b=ZZg7jW9fJwBd8nHkBN7tQUfTYxb9wn4ScYclZmSoA/x8wlId8T97FutLjWoT2/C6tsAz
	 hP5Xt0Mtl4IbSzWarS79Gq3gyjFso6QDCRVSFlmxjQ8WV3KZi2a/z82BJSP9Q+2QoiWO1
	 WVo+CObe73Mlo3UT04tQSB6ec4/LZLk3GYgDGGACZIyFm65pVTNTyr8hlerpfBoAhF4/u
	 Q8DtnHXy8yq6W7LXGrKWaRfRBqZJW9mRbPGsOj4iGV6ewJEXP49okONKS50EwyrK+69Rn
	 PkvgI/1voHqOsqDt6MQPG50Q+9tcepe5Jfskl7AgOCh1M/BiEWXdYBagPitck1Sr4NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=oGdRRkV5;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E9E606A337;
	Fri, 18 Dec 2026 17:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E9E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=oGdRRkV5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797613423;
	bh=0hrqFWQsQFayUNLTVXAL0J4tkVp/nSmLwPSd2Og69M8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=oGdRRkV5yrA2RhbuoKjQ1f2c5lhWRBFTZ5ZPEaKiPpJtEabdBKqX/h8vovRj2G8Pj
	 opUTKgID8taohGfogDIB1t4w0IYbRqZ2h8qkzaRZm2It2tMEZSjhem5L/fUU9Mo+4W
	 x+4eJSyNzZCKFcgJLXi8kITHuyczBOOGhY0QGj7PmMdSQQCscaemJSF2W+jXXkNNRM
	 qbLr/4PlpEa4bRhFNarHPsnHLBgeDETiwvuQU/pMH7xhlY2GH1RW85AzeVTknxmtaH
	 sqLpY6TkBDNizN930KcMCgnum/q2Gu3mOSqOyjFeNj1qaqGa2Yvf3htzPrFFGQkTA4
	 gEm+71nrweLDg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrYrv2jrKzhHD;
	Fri, 18 Dec 2026 12:03:43 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	juri.lelli@redhat.com,
	peterz@infradead.org,
	mingo@redhat.com,
	vincent.guittot@linaro.org,
	tglx@kernel.org,
	anna-maria@linutronix.de,
	frederic@kernel.org,
	will@kernel.org,
	boqun@kernel.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it,
	tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org,
	longman@redhat.com,
	ridong.chen@linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	shuah@kernel.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	parri.andrea@gmail.com,
	m.szyprowski@samsung.com,
	kayracizmeci@gmail.com,
	weihengqiuu@gmail.com,
	linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	oleg@redhat.com,
	brauner@kernel.org
Subject: Re: [PATCH v1 09/17] sched/deadline: Admit a returning task without the bandwidth it holds
Date: Fri, 18 Dec 2026 12:03:37 -0500
Message-ID: <20261218170341.1008468-5-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-278126@kernel.org>
References: <cover.1797608828.git.mathieu.desnoyers@efficios.com> <90edd99c05eaa786d02caec9ddad8aacc91c5f20.1797608828.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-278126@kernel.org>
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

> Can passing old_bw to __dl_overflow() underflow dl_b->total_bw -
> old_bw + new_bw or bypass admission control when old_bw is not
> accounted in dl_b?

Yes, by reading. The cause is older than this series. A task can move
to another root domain while it is out of the class. Its old bandwidth
stays in the root domain it left. Without this patch, its return
already subtracts that bandwidth from the root domain it is in now,
after the check. That root domain then counts too little, and can wrap
below 0. The root domain it left keeps the bandwidth. This patch also
subtracts it inside the check. So the check can now admit the task on
a full root domain, or refuse it when the sum wraps. The cover letter
states this limit of patch 9.

The RFC series that continues this work fixes both, in
"sched/deadline: Keep departing bandwidth across a root domain
rebuild". The departed task records a CPU of the root domain that
counts its bandwidth. sched_dl_overflow() passes old_bw only when it
checks that root domain. Otherwise it checks the new bandwidth in full,
and removes the old one from the recorded root domain.

Thanks,

Mathieu
