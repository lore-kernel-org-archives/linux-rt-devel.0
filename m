Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797066321;
	b=a2JagXdrBgzg5GIhv4p7ecaenTzr3P+pwwm/SHMhuPmRMQrbuwbGaueJyvvy6qv6j7jI
	 V+Wka//ZLXsgQjxwosjQjwa5skZ3xlDUyq2kpr21TqIQBL+cwt6nUxVE9hP8/ZGkA8uYz
	 PJHjfqHLrkmq2Q2x+wWFuOvlNq01gbecmbNFcGluwEv7fpyHOEDTYsYvdRxdMJlZzxyth
	 v4SIeWOhGutqe0ApBzqR/if9PqLwrfYz4j9yfBEcd1JA/NERxzl0V0aFjIha+OTPudmjk
	 J0sLaoYGNnv6Hb3UBptKSTcnK2F0alhiOAue4TJggD3+dRX2MzJqbbqYzgFx23soh9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797066321;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZVc6/q5HhfXOVRgtBClef0NzI89/OIEWRVTh3k2QKZA=;
	b=yJkmt6yWA3sJgmA/TxuqMyHd+7ISE3VipsedZem8XJjOoZ3u7uTCTEdcLpB9wjTlrP3W
	 mhPbuJj1sUeH6+k71qZB0yLFywrYB2p+4lEbadlsQUo4GSdSrVrgIrcRQkUhabNn1wjIe
	 MM2vip+QlCbpwjLeVGSeMwLvK4S9/9RWBD9KhOhe83Kn3FoxVOiUYLST91y2By2Jy+5qZ
	 8ZkDu2b0ZRrM0P88w8ojMB/poTFMUxeCh+wZ99xwsVQZQ67RhpYcSuO/9cqyKX6sQThZu
	 gV16+5iZbvZnSfYBh/+ETEoyGoV6sldha5s7jYXTLvRK+354HFMuw0SkkEedqLhgEsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iNwIpEh7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F95606A31A;
	Sat, 12 Dec 2026 09:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iNwIpEh7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07F081F00936;
	Sat, 12 Dec 2026 09:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797066321;
	bh=ZVc6/q5HhfXOVRgtBClef0NzI89/OIEWRVTh3k2QKZA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iNwIpEh7emOGWXL3FrA0TVkJ3tZqNNE3uJCK2ajsrrz1NDNsJtiitPU/ZzO6NDwYh
	 EFT4oC2kURouznFERxQ8FCyPEoDfIoRDN72XFumX2D6v3HTrW0duCuBvSfK2E75vUA
	 xKiK05fAEUGQuVfZbcKNF9ebtm+rx9L15kc/r4uqrr697mJcJwMkXqFuA6srtt6ibc
	 Wr02dEfGotUdHPmCL9XBn20Uu5gj//N0845/XxvBjIzIuNBvUBSPeqttiwPUO9Jnym
	 RqPCwxiOCAO6UHl68sFhgACgGETLs0LDXP5KcN57rSqghbfszt1RKSGyE0UZFIpw1L
	 DfExawJcpYrrg==
Message-ID: <sashiko-outbox-265258@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] spmi: hisi-spmi-controller: Use raw spinlock
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: linux-rt-devel@lists.linux.dev, mfd@lists.linux.dev, linux-kernel@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261212085118.67875-2-shanshanzhang711@gmail.com>
References: <20261212085118.67875-1-shanshanzhang711@gmail.com>
 <20261212085118.67875-2-shanshanzhang711@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 09:05:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] spmi: hisi-spmi-controller: Fixes tag cites move commit instead
  of origin
--

commit 77363992421f77d08bd39ae6eeca1c540fd96c37
Author: ShanShanZhang <shanshanzhang711@gmail.com>

> spmi: hisi-spmi-controller: Use raw spinlock
>
> The SPMI transfer lock protects the controller registers and the bounded
> MMIO polling loop used to complete a transfer.  This operation is reached
> from PREEMPT_RT atomic contexts through child PMIC drivers; for example,
> the Hi6421v600 IRQ chip callbacks run with the genirq descriptor raw
> spinlock held and access the parent regmap, which forwards register I/O
> to this controller.
>
> On PREEMPT_RT, spinlock_t becomes a sleeping lock, so taking it in these
> paths is invalid.  Use a raw spinlock because the critical section only
> performs MMIO and never sleeps.
>
> Fixes: e562cf3aea3e ("spmi: hisi-spmi-controller: move driver from stagin=
g")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

[Severity: Low]
Commit e562cf3aea3e ("spmi: hisi-spmi-controller: move driver from
staging") only moved the file out of staging with no code changes, while
the spinlock_t locking was introduced in commit 70f59c90c819 ("staging:
spmi: add Hikey 970 SPMI controller driver").  Should the Fixes tag be:

  Fixes: 70f59c90c819 ("staging: spmi: add Hikey 970 SPMI controller driver=
")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212085118.6787=
5-1-shanshanzhang711@gmail.com?part=3D1
