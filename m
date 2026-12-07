Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681331;
	b=FY9maJeSaleFs3spYD1zxeAtK4KipS3VAenF3Dn01QefsicpBBWHAKq5hdZ+IG+5Beaw
	 CELaJaixm1gZNJvvjE1n0rsrJsDOsEYlBRNNnEhXFEYiIgL7dSOtFhxNV7MMQOh36Ukur
	 vomzoqsnJj23ZiaHVmc9bq3WlXAqUTNbhJcv9X3t2zlvT4GmRtTxCYeB62CRaKXaRQoCh
	 DirWk+LAQqNfQjDX1DsOgOcEdV1Pj64RurI6hPiu6PZoaqbPwrh0C+tmCDQ+RYGv2HHIm
	 s7gUFYXZaJlefARC0erWEK1jYtiGmghSEaIokkxC6NvWU0qIIkXPlV8wkdLLWkerJNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681331;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TvgC6DZIsk5qb5uEebpmiKGwm/YDL5uhOND3CmxNJVE=;
	b=lnivNoADUKW0HUHOghIOGlastt+7SNpEZwoQzi2Mv5YGgPYjspAROoqBTJzoksH8Ppf/
	 sBblOnBquYTojFrYSkZwrg15HY0+cEd2Q21xYapL1/xtmGfYkCB51TPGaVaBhcMl3WLHM
	 XIntOY6qSk/UkjvHTqq/pllEuq09yIUxaspDAanIZ2+8ndhBsdXXlBA/UuOw4jSTFBz0u
	 XMdjsg3+IxITD8qQylCp0abJzKoCXelBhw9+qGaqonLkuxH160UzsQhVcs/WF+zmjCqwl
	 ZAdJZUB2mXgqhj+PRZ6RI4/0buMavL8fjCRxl/3+fp4ZHxyPsmKYMNj1fzbeOvJ1GXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=jGnQ8PpO;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2346606A334;
	Mon,  7 Dec 2026 22:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2346606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=jGnQ8PpO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796681323;
	bh=TvgC6DZIsk5qb5uEebpmiKGwm/YDL5uhOND3CmxNJVE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=jGnQ8PpOCuvNYKJ4+BVmd+DdmAp+pd5WbmnIvatUKSJYqGQmA9kl/mFr7VpBa8rd4
	 2hIoeVt25AJSj9o/Ch6KhlX78vth1+VFIx3WmYDc88qhFBuESsN/84wA7dS8CESWZ7
	 yRr7222JpndbzhGXwdKJEaKXC2pURoJWFYpzAlwaclaYIoPlwrwpgGjDGbtOGgkk6u
	 RpoVsrps0V4fbjA7ZDuiypufzTAShiko0pWo+cJevbPq4kkcllrBIrBDUEoPYMAWKc
	 MuB3dw3+72KVeV4oiegrAHHk0LBqw3iD/pY31ES53AAE9SHdpKiPtHU+qPqwxU5iBP
	 EAlagrKEjiUMg==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jjx7v57TgzbYK;
	Mon, 07 Dec 2026 17:08:43 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 02/39] sched/deadline: Replenish a throttled task boosted while asleep
Date: Mon,  7 Dec 2026 17:08:25 -0500
Message-ID: <20261207220841.513911-2-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-248109@kernel.org>
References: <cover.1796296313.git.mathieu.desnoyers@efficios.com> <820b6a522c53eef14d41b0893f72e090ad8da92e.1796296313.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-248109@kernel.org>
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

> Should the Fixes tag cite aee38ea95419 ("sched/deadline: Fix races
> between rt_mutex_setprio() and dl_task_timer()") instead of feff2e65efd8
> ("sched/deadline: Unthrottle PI boosted threads while enqueuing")?

Neither, I think. After aee38ea95419, rt_mutex_setprio() still cleared
dl_throttled at the boost, even for a sleeping task. The wakeup then
found a task that was not throttled, and nothing hung. Commit
6713c3aa7f63 ("sched: Remove superfluous resetting of the
p->dl_throttled flag") removed that reset. It relied on
ENQUEUE_REPLENISH, which only a queued task gets. The hang starts
there.

v15 will name 6713c3aa7f63 in the Fixes: tag, and the message will say
why. It will also no longer credit feff2e65efd8 for dl_task_timer()
ignoring a boosted task. That check came from aee38ea95419.

Thanks,

Mathieu
