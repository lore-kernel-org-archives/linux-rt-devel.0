Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460002;
	b=TZP1ouR/I6R3qp6e4ZtTI1b5O5aIXJfRwOczJPJ0gKB2nxDmCOgfLaKAREN70w/obYKI
	 ivIDOOpjyZ3fF+kbAscEa1ns+gGY3O3ruz/Bwao+HSNpCQz3NmG013q0ZoeQBTdDlGnCY
	 dqlzFEE8t/0KgxHUtguvGi5iBB0YGSf+nxrayDpdInzMcdjvy+6osm1RkRGC1QiZar2Oh
	 m3tixWzkfMdWLD3IowBWrqx3XQoC4S986oKzu6clGzBC5tnCyElaTLbHPK7j2xVGFud0C
	 rbNOaNAKZ3bSLbgp5O3siuKfRhhycyf43JydRLnoc1X4vrOHidL8y9gSq3IKhAnbWeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460002;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/yUjS02lzQxFrPCWWWp6VP3hQ2X6v9a5ZJMXMUzuHhw=;
	b=sF2ujldpAEROnkDFiVdQbkj8GaZK4SpzpquK4brP6xarjcssxT3JyqaustmoboV1/t12
	 j9ne49l5hUfSqt2z+zq7LM1H/3R474LrUpwofwCVlVmMPtq/RffsjDC+wL1QP3WqLcHEn
	 5/L32B/BRVbJmHWKAEQhA3FDSD68uJkuezllvglui8j8gYWOZIQAK80cIlETrTqorymjj
	 oJNSP1StSJ2x2hOHlluuelzlp9Krh3ukx4YzKHScJTnDR957zuzW3z4qpd7qk/06xWTxB
	 W0/6ememphe64DfZ5XLxJWcGl9ZkU98ADKOe+g64ZynPp+E409E3Y+ezg9pbEUHajbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="R/Wt5pQ4";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7B3606A69D;
	Wed, 16 Dec 2026 22:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E7B3606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=R/Wt5pQ4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459994;
	bh=/yUjS02lzQxFrPCWWWp6VP3hQ2X6v9a5ZJMXMUzuHhw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=R/Wt5pQ4ZaqWVhK/kkrfNW6jxwFTedKuBzd5nnAsGPTGljEsL9kiCMI72IsELGeQL
	 omByogf+bRm7J7yOhNLE2HnoYFZJwyiaFhfyC6RubnMgCJJGiBQCLQ1GOKXln0FdyP
	 r8LGGf0ApSPstAkDePbZpxcU22zFsPq9124hQHDXdrgzfOvFCvNFMqHKPMSug7ffru
	 wWcvYL/R18hsXuCXxWbjiavB13gD6OHf5tQ6T5eLIwpYdRgAUwBazp1nIdeWOm7OIj
	 dlGwhpw7cFjT9oBpvjrN+I6cEdsrhkrDaCGS4bxanQH3N9KpVmIsdhDvC2Hkq5Z9c2
	 BCFtIIJZfp9/A==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6L25x2zhWq;
	Wed, 16 Dec 2026 17:26:34 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 13/58] sched/deadline: Rebuild the root domains' accounting from the task list
Date: Wed, 16 Dec 2026 17:26:00 -0500
Message-ID: <20261216222630.904622-6-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-268864@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <f2bd32bdcccfa93f154efa9998fbdcf52ef67e06.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-268864@kernel.org>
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

> Can the unlocked dl_task(p) check here cause an unmarked data race on
> p->prio under CONFIG_KCSAN?

Both reads are plain reads that race with a writer. KCSAN does not
report them: kernel/sched/Makefile sets KCSAN_SANITIZE := n.

The results stay right. The test of dl_task(p) is made again under
pi_lock. A task enters the class under the locks the rebuild holds, or
by a boost, which brings no bandwidth to count. The flags are tested as
on tip, under pi_lock. dl_entity_is_special() tests SCHED_FLAG_SUGOV,
which is clear before and after a dying task clears its flags. The next
version keeps it.

Thanks,

Mathieu
