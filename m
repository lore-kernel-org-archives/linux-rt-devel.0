Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617425;
	b=Kg3devpQFJCth5CJlNTXKYRWjbmPwveFuIweLNdLn5UF5STE5vT2ECiLy8JRj+ji27Pj
	 gTboa6WMa2pYcA8BiuW4z6ntJrXMaibknp+H4+jHadu4wnDzGGVfQ2WGXWyKBCVg/DBMo
	 1g4qbKRa84DV/u34zuCFM91GxJle15pyxVHtxdkRn1PyNy5t9kmqBHUn+YmM8VDQGBZtG
	 9FdOjLKdclnSNICMzP1ZXqfpzSzkhxD61Y92dQcb+v8r3lcuUIJuwyc9Zd7pvyyMlqUGO
	 7x2xrmr3eb/bzALEMYJ5vqAmSwYnZwsrdUNxuNng7AtmG1xVPLaWBr24Mbb0gmgSXBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617425;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ze/VLQOw3CZHIsYunXN8XahvZsxHP0KwaSeGf2En1d4=;
	b=3o144G0MPiEbSJTifgoxMp/7iHM2aHFESg2N1DVWldmm/25Ex/qgNrEp0EMkAPp3ikqt
	 4hX6M5KkM5L9yf9J+hd29nclYwDO/upzm228tRgcFplFX9d23PjqYWUyaB/KVowYRiiBj
	 cXd4bSlToDIp5fFNHobVjt2AU8VEwkcKDiqT41iaNTTMzpG/ykWzsI0FztqQS2Gu6HnI9
	 nadXluX7DMVtC251BULxR7RkTCyrD/LchZ8DpzO2QP+SdVfQunZs6PPoLgDa7tgovtEqp
	 k9kWTWAzRG8MjkqmJMHNUQYez8pxJ4L0eBEXKbCWZV/R3up2MhXp5AfoZGq2LvUZF3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Ref4tJLr;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B7E606A32F;
	Fri, 18 Dec 2026 18:10:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74B7E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Ref4tJLr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797617423;
	bh=Ze/VLQOw3CZHIsYunXN8XahvZsxHP0KwaSeGf2En1d4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Ref4tJLrVBzBTFRDIdcsLcG6OQo0wo4VVtfBYG0JcLKqGa8U33yUgIV3pE5bAJZx4
	 57LrKROFcCoi6BU09MU0/IdaLMiTFK9O1aIO8R0Qi6+o6pr+ZIsCbjED6E5j+CgDM3
	 A9yqD6lMDJngA6B7cwkt9WmJVXnwp94sXCKeYMGFhevK+xGzo6M5cvxruxbwOrQG0L
	 hSxJ3MiwVGoTkg9eg+zmOurdENWoYUvHH8k02wtpinn91ZTgg7yATGm/04t78fgYFh
	 MnV9QH710JG9pa0yJYGEIrCObq6pMT3KDo0/P8npggAZNr1yRB8s/fCmF/pjqBDjjf
	 4xaD6BRU2OOtw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrbKq1HHTzj8N;
	Fri, 18 Dec 2026 13:10:23 -0500 (EST)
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
Subject: Re: [PATCH v1 01/17] rtmutex: Do not stop the chain walk early at a deadline task
Date: Fri, 18 Dec 2026 13:10:19 -0500
Message-ID: <20261218181021.1015753-1-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218170341.1008468-1-mathieu.desnoyers@efficios.com>
References: <cover.1797608828.git.mathieu.desnoyers@efficios.com> <ccd5cb24d31825db91d02f5da1c15d1cb52734ca.1797608828.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-278129@kernel.org> <20261218170341.1008468-1-mathieu.desnoyers@efficios.com>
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

The fix I proposed in my previous reply also needs a patch from the
rtmutex series: "locking/rtmutex: Initialize the ww_mutex context of a
waiter" [1].

rt_mutex_init_waiter() does not set ww_ctx. So the waiter of a PI futex
keeps a stale ww_ctx: the poison of CONFIG_DEBUG_RT_MUTEXES, or stack
garbage without it. On PREEMPT_RT, my fix then takes that waiter for a
ww_mutex waiter. A change of donor is then not passed down past the
task which waits on the PI futex. I have a test of a chain of PI
futexes, not posted yet. With my fix alone, it failed on PREEMPT_RT with
CONFIG_DEBUG_RT_MUTEXES. With that patch and my fix, it passes in 3 of
3 boots. The ww_mutex test of my previous reply still passes in 3 of 3.

[1] https://lore.kernel.org/all/20261217184253.949709-3-mathieu.desnoyers@efficios.com/

Thanks,

Mathieu
