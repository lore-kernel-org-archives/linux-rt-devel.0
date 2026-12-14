Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259126;
	b=bO+dY9ojBmX9q2UMqCHISojNMU7F13LbFxOByLFvSQ/C7RD2l7kJdHzPb4z36Mdd5Fli
	 aU12hz+UFHjyl+2ZqKiRBWlbgsSDjJhRBktyka50SxDCmLRq+CwCzhFdcFUCqRKQI4Trn
	 QuA1WZLoRk3BiPdNBEZfQd7zLs6lD2gsTW4vb22IKMfFglB7swMJi5ITc6HJUpaVTfmiD
	 2ZhgJOn2DfKpQ9sA5faBOZv3/nWtu/pScQvPGUPrFUHHkguoPNbQdZm9npUDiqJhOtzit
	 +KsoTQvKu+yPxgfuaUlTLZNnop3VTOgGTCfI2ZD3pz2ZfMtPNUaUSAzHwLQxkFTc5vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259126;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DfkbXZu15TDEnlNDVBtxb4IPkGHKEtUR0S25rHZPKLA=;
	b=vhpHpWKdtihKNPYNROToQKgAVEKEuF9ZYD7E7NZ900AAT2WlwQ36fKOuoiL/mF/+ys4L
	 LUJVufv3gs32tvX9u/Wd6C9jS+EFAQzQ743zTh2u83AZC0qJmyAFX5M/IvpG5XU1tGWst
	 MOhq/r2RbZisD39UsmlWn+ymsrySWAxn+anIDAB3FEMXWRobr4l+wHzH6mckVzrvOWLhm
	 JTQWWdBOQIN9IUKzeOWnpedNluLZTL3jEpy7dJJcUDn8nSnlTBa4X8JCbbkYyiSE4RBaF
	 LWIKB8KG878vsfdLyyiS07HrOyPvgZqTlmzgKOlTV0NOd9MgTPxgaXx5vkIR4ZIWQjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=KVBX2l6G;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2009F606A331;
	Mon, 14 Dec 2026 14:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2009F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=KVBX2l6G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259119;
	bh=DfkbXZu15TDEnlNDVBtxb4IPkGHKEtUR0S25rHZPKLA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=KVBX2l6GWj4+2+iFkVPqm+MfWyLqXroAPEKOsZsGuA2ntJbanRAtxmVZYghaXhf5P
	 kWJwcH2qrrKlhMhckvEuk174QG2E7Ellv2qbWKVPzGfs5LXmRoK3OnBasqyElEci+Z
	 zW1gThQyUVEiLSzdcLI7Ct35MGzWoQwjR8XPz0m6QhncAMKX4WM41drwd2ZUNmVA0B
	 uqiGMT00vrfcqWEtYktQWmbVpd+DTyA6szxq2dQDM06L+EcPjZQR/ozwuGPbZvIVQZ
	 wJVZUaX8c9wh+OVFpeSxmcHp82xs+uxY64TSMfaDYdREfdCmj8J5Cakta9DFzLKnON
	 RWWPRploZcOYw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qM19k7zfZC;
	Mon, 14 Dec 2026 09:38:39 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 12/58] sched/deadline: Keep departing bandwidth across a root domain rebuild
Date: Mon, 14 Dec 2026 09:38:06 -0500
Message-ID: <20261214143837.763930-5-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264129@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <bfe267c12f8644130a6287138c29b3e7729e0bb4.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264129@kernel.org>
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

> Does nesting dl_b->lock and __dl_sub() inside the global
> dl_departed_lock break per-root-domain lock isolation across cpuset
> partitions?

Yes, the lock is global and nests dl_b->lock. The message of this patch
states why: a rebuild frees the root domains. The cover letter asks
Peter whether one global lock is acceptable. v16 does not change this.

> Can holding the global raw spinlock dl_departed_lock with interrupts
> disabled across dl_clear_root_domains() cause long stalls on large
> systems and unrelated partitions?

Yes. The message of this patch states the cost. Interrupts stay off
while the clear walks every possible CPU and every departed task. For
each CPU, dl_server_add_bw() also walks the span of its root domain. So
the cost grows with the square of the size of a root domain. Upstream
does the same, one root domain at a time. Here, all root domains are
cleared in one section. The cover letter asks Peter about this lock and
its cost. v16 does not change this.

Thanks,

Mathieu
