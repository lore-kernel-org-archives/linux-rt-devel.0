Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141948;
	b=1V+yPSNvQ6ywUQG6wIiujqXdHzYHpdeLcTNvUQRENwo2QJA8N18oAMGmwWfkYYPaOe38
	 Vb133hDsZfDw3OUAVVzuLYBy6lmhTeoMRLTwXAZuHIuFLFG5emMPllrbaMBHqGAO3k7ez
	 GT0EKUIUpnsj4Z9OO9qPX5hpRfv4+63Qi/MsM5OHW9fPd74humNfJp7adtQzcUO9NLXOQ
	 kH4gOYeBc040jWFFF99qawrMPddGXoesrUoAI5QgxCwOXHUFUZOuWeD8GnHhG+AA7LMK1
	 UVCohKhsHpXYth1nBV9Se5hA6uBLCKBCDkq8lQCuZ6Nlu2eO2it+VTs878nDIcbkKdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141948;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1H/a/5mMf2IQ4BC2lbyLDKZYdTR2sh7uXNXdULqEOQ8=;
	b=28hFiCU1DJsItJkb3DvB+yxdlr9xtzSmSUPgrcEoNP7/yLHmxdhlmheSB0gSQgTAoJEP
	 LC8Q2cbe0/Ip7Ijy9uFpGHkIJuAqjXHVujRzv/CFtIXPw80NIyMmOvJoWhIQQ5QXgO68l
	 xyrKHRsADipIcXno5wZVHNREbY1QsHwF/i7DwAAWtI+K9jOGjqfC945TDSICFIhDp1eUT
	 n8IWS/9rKVP+3Ru+Pie7/s+LV8319VXtmYN6TXyHCFOTK4zqlk9yRt6GReGU1dCwKUTwc
	 zeJH2roJLR2nKBoiZcWqxbdr9ioxWjAMlZOLoR5A7W+mpxVPLk6+Hkp8BDYXH6xweIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=v+Hpd4SP;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 304A3606A6BF;
	Tue,  1 Dec 2026 16:19:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 304A3606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=v+Hpd4SP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796141941;
	bh=1H/a/5mMf2IQ4BC2lbyLDKZYdTR2sh7uXNXdULqEOQ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=v+Hpd4SPndPx74pbFFGQo9yDzMmZhVECqNRlSsJOsY+peb+Fi+b4cK+mkR09WLA1f
	 6zoCaF/2TPzwo7fGQnVIBPqTCQT+j0bMvJfOjcYvnzyfFjfbHW5w4b/vzFUpFBpus0
	 ry0HG61MP8piv10xM+/dAER3SK6SyTakN2TCduDIKvE3YtvVbvLpjRPQtOFy46GY75
	 yKYYUsBAKgeDtTLui29OXksEyOP4Fj6r7ud51grNt26teFFy7LhHduYWcGYVuXAwqg
	 2Nk9lRJzTqoSEtKLDjVYcDtEunCVbymbxfsHBTJeE3MoNDtKeoms5YKqmJf+eNhgjO
	 nKnx72drd1hsw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jf5g90ClSzYHq;
	Tue, 01 Dec 2026 11:19:01 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v12 30/43] sched/deadline: Start a period for a task that enters the class blocked
Date: Tue,  1 Dec 2026 11:18:52 -0500
Message-ID: <20261201161900.284450-7-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-237979@kernel.org>
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com> <36173003b241b9b994997ab4edce8a5cff1895ad.1795771148.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-237979@kernel.org>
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

> Should __setscheduler_dl_pi() also call dl_boost_blocked(p) when
> !scope->queued and p->dl.pi_se changes?

Yes. The PI series, which will follow v13, will not add that call. Until
p wakes up or its donor changes again, the waiter node of p sorts by the
deadline of the old donor's period. On v7.4-rc2, a blocked task gets no
period from any donor. The cover of the PI series will list it as a
known limit.

Thanks,

Mathieu
