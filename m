Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460001;
	b=CLayPD/j0W8TCg8YZmjFAh8262YmUvd1KYF7gGlMtiwbsr2S7Y54EG/iqKu/zH/bQ8Al
	 zmN/V85LbHnL1+QShIABMFrdDXUrfmngB80YDk6DYrjPQBsZz/GGKPpdtHoP5XEnYYpGx
	 O+5a72XJasABD5hHMxXWXIO663JbhYDxGYLaYDWE8wmonGYyq5VTqJjJgxjZbytdcJSiP
	 VN9SCORX1t0kb5+evUH7kcBAfFYjHqsQhbAYKPZWSgFD+UCkLVevu1PhL1RJNzOj5FEsJ
	 AzqruB64k+jsN0tzJGfGegyqzvaTnHBH3kY4Q6eOlKb1BgHTVbOtt+Lx/gNv1qb0Nmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460001;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tSd7h/UCA348EoNldr0+sBpWOHHMdclG9QbP03GBM+w=;
	b=Px/33QD8CK3YfjeTCSh6hyFsFEKAo9b1YlNzTsPsvDKRXZ9/XAVbawBcboh9SSv1Bp0b
	 VFgY6+rQHxYdTLrVrHMrqo9MMc2trpUK1P3mx4hfsmi3VG4NIFxIDzZlKy9i8+m2wh1tU
	 s3NKm8ddfh21maW+njNPfE812TUNiuw1gHQ0xf+yRnBMueLossH7cT/6t5DzjrRUURLqs
	 G87/dF/6JbOjMItHzOSqhYhApRXMRCj0HXF1+3PgniidBiqp4txKcYq2PGfQg1is37txM
	 pPWAraIQUyUeNER16BzLDOAKLBMLEuxWnbaPer/nmZyTI7+r04ttVl9TpAEATOr8+Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=GNntAXcW;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F8DA606A324;
	Wed, 16 Dec 2026 22:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F8DA606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=GNntAXcW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459994;
	bh=tSd7h/UCA348EoNldr0+sBpWOHHMdclG9QbP03GBM+w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GNntAXcWye+BDd6NlFDLwE6VRVy1g6zgv3qDmiDnXtymgBqHJ9mXMqd7mb/+2j9R+
	 sC/oaIGcZJ7EbEgnO15Gpy9TwNgly6qVEf6LVqIxiYbKfHRFx9NNSoLYLvTpr5zLDI
	 6HToq1CuB6MJwfbRfbmh+0ilgy38qji1CtpLUoq5mHLIq32GtxMrGFwblEaUIWMK0x
	 HJ7C9nLcnGJNX0+IzFbRR2X8Yy64XcIaFgC5eJRzVz6s08jhrS5e0mmSyq4LSEBF3r
	 JCZoGfkUZrk7jiASwg5G2Fob3JQoKumIQZ+4E/kpOGwbKxrWv06Y0KjvkhUk31uMay
	 n25TlOppAmTEw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6K6qwNzhWn;
	Wed, 16 Dec 2026 17:26:33 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 03/58] sched/deadline: Replenish a throttled task boosted while asleep
Date: Wed, 16 Dec 2026 17:25:57 -0500
Message-ID: <20261216222630.904622-3-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-268802@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <c6ffd05c6ca4b6bff30d147de25b0b923be7efa5.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-268802@kernel.org>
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

> Can falling through to replenish_dl_entity() here repay a sleeping
> task's pre-boost overrun using the donor's parameters and postpone its
> deadline?

Yes. v16 refilled the sleeping task from the parameters of its donor.
Each step of the repayment moved the deadline by the period of the
donor, in the timer handler.

As Juri suggested, the next version will no longer refill the task
there. For a boosted task that sleeps, dl_task_timer() will only lift
the throttle. The timer fires at the start of the next period, so the
deadline has passed. The wakeup then starts a new period, from the
parameters of the donor if the task is still boosted, from its own
otherwise.

Thanks,

Mathieu
