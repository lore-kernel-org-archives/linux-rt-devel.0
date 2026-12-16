Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460004;
	b=JloxFruIK/vuyotqdvCK/IWDPtRBxBgvn616AvWQw91MTqz/ZGwSZTIuUbN3C5E5MhUD
	 HaCsZGio9PNr6BT0tOfdgMlOqaqUVAx/u3NAUxLlvIuAFHoNV7QuQdZpKNlHDspsQZTiX
	 HfbBoC1jCEInsLpAmcTci6WoLMpmv19wvqlfV4ytzfoxDqnyh1T3e2wt95AcLT9CDenuu
	 +4x+BjLYyHnVDlWw/6OF1ro1h8PuDSl6NZMocMUkrj1w9SSFxK88mHsJLWhOi4M9sA9be
	 s8jOF6EX16yGoDJV531E2hy4kRCCHYF1r7A7seIxfrcEJlxKv5nN2C6vZb/fb+vc0Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460004;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vsWs51xaI8I+8kIkRiROAsPOTJFZO0sNmWyktSfl7jU=;
	b=rW24kmlXD/JHHtSWlolqNfUMwDIxPUu1JiL9jKwtWcs98Va65Wc9t1PLG1UDRAOJSfll
	 5z4vMH0RiFc8CfwYyVCyCRBxpB6ZwJz7axO4nyHftmHvTy5cIVr0JXAyePqMzSNY/KKj4
	 MYcX7c0xo+NruBS9imCGW9nt3Tj1OqGPplrMJiPdYCqek3d98vuefg/rpa1yTeCylnxRP
	 cVW6hXg/UsizeizBfFcnd69D5CTpUxxyp4tSpmvW6RpSBNNiWGeh0cH2sIoesUh7DGalx
	 0SGix2oiwTgiO3Swhvo605gdv6Uh7tg9+nf3dxriCInAsUWFbwm98g6+r5zRtJYvipA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=ZJ4wBeWJ;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C284C60A2619;
	Wed, 16 Dec 2026 22:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C284C60A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=ZJ4wBeWJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459997;
	bh=vsWs51xaI8I+8kIkRiROAsPOTJFZO0sNmWyktSfl7jU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ZJ4wBeWJrXPX+8MzxvQtG5DynlIi4MB0vA/e7MJJJqb9CH3nm5PNoZ/ut8loDkTCM
	 mLjrREzUt6g7l0Sn+46p6btKQL/7pjGURNr38/9MgXN53esVf2K3FZif5SPtEcV5Co
	 roOYOK2/bpqKVYBlNqJFUj/iiYyZtP/bfUxHpYxqfJotM6kAi5/rTrhglctivfI/5u
	 53O/jqqhb+WYqIpSnDO0IwV59E3yo60z4Aoo65mN4wa97n3RPLkxCMLasmosL7fDa+
	 uSs9bkvGusqM20v2/UHqTkBzzX9zkdxGv2Fcrpc2DHD4OdYmZyhiKr6glkZhrt/mdU
	 /1LsXzSJ6zs1g==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6P03Ttzh7Q;
	Wed, 16 Dec 2026 17:26:37 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 52/58] sched/deadline: Count again a departed task that a boost brings back
Date: Wed, 16 Dec 2026 17:26:24 -0500
Message-ID: <20261216222630.904622-30-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-269140@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <532fa6fdab36b3b7db896ac00e2080fdb815c6fe.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-269140@kernel.org>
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

> Can setting dl_bw_skip_gen here expose a torn read of dl_bw_cpu and
> dl_bw_gen in dl_task_bw_elsewhere()?

The reply to this question on v15 still holds. dl_task_bw_elsewhere()
and dl_task_bw_rd() read dl_bw_cpu before dl_bw_gen, so they can pair an
old CPU with a new generation. The task then runs in one root domain
while another counts it, until its next wakeup, move or rebuild. In
dl_task_bw_rd(), the outcome is a needless EBUSY. The cover letter keeps
it in the question to Juri on this window during a rebuild.

Thanks,

Mathieu
