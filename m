Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141948;
	b=4TkuteH4Vmv2sGt3m58Y5ZYKk5pIDMCmDy/LTpn8Xt7KiSPPWdhzXsm/DmOED/MOPKxN
	 Ey0q1BwiBfbLfD2uxKOwCubKM23Uo+dCyPk3BYso5G95h31UOMPUTtUs+/QEK0eHoHu5L
	 npUs+Dh/G4RBumZwSc0naIoopr94zZrT/ay2Ev6YNJk9286VVO82bOLnfXR/A2q6sO9kg
	 pHm4BS456iXAAXW5D3vXDO9aMhhKhIlK7T5/LZU1w6Yz3ykya8n8SSvPVdQuZGgwqpFCK
	 flsUbMlx0RAN/F/iqlxxFCw19CQBfam9XNRMveIv8cFvq708fAzDyBP2DAXusPr5EMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141948;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fLOQ93uKC+1KRzi6PS67Gik2Gc3a94azTGy/sbWxXSw=;
	b=Z27yOIBY2QKDqXiLD7mqffIrhJ+G8jsrvpIyM1tQXTwtS1jE+xxYeQhiksutZkr2I6Tj
	 U9dfw04I6KCC+VmzdWIqLXNubLO2RW0gZLxo2L4efWqSCafaoTkQ26NWXbSIyBFY9M0FW
	 giQk+dLB/xTnIV2XtsnJM+DVLp71oI5TrPriCWNMNFWKKH0CC2yXghbgkd6XsxYSHl2a0
	 iBTyEBzDhGbHhAFGbo9MIOIqa2FNPcOa3f2vMzhe7BFJk3r2gPdvHWDdNreq3ZV68hhR6
	 U86O/aXWpPLVaAs0YHYktRfXNdoVbBDmuATtlEVj66/4EZKUw2ux/PPfehky/shPAlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=sGzC+Wp7;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D7F660A2607;
	Tue,  1 Dec 2026 16:19:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D7F660A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=sGzC+Wp7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796141941;
	bh=fLOQ93uKC+1KRzi6PS67Gik2Gc3a94azTGy/sbWxXSw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=sGzC+Wp7C8nJS+d76350Rh5Mzn8L4qc91fr8ebM4J0qdgwAN7xRx9x5o8XGBlRMuo
	 ZueRjK7/OMBvTCPW5E76rVFbYUikReooL+QaItW+DZR92g5IHsto8Kd0Rt2NGYE67L
	 pj+LGb2RICLphJ5fwNq3IEKl/impAUJWMSBug4M2Xdz3LmBbM17il0GOsOCwz9EJgx
	 B7NMMzCCIrL1ut0sx52ioM6Kn0AERJ8T9lCEcMfDLlEC5E/hd0CQAqQqc8vHTYWO6S
	 AoSuGzfb2Xobrh+MuuaIctXBJfE9ZRqYucPlmESZ37h2OWlg/wY9jPj964SrZxS9TN
	 1IdqEIFgNCO4A==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jf5g94xc5zYX6;
	Tue, 01 Dec 2026 11:19:01 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v12 41/43] sched/deadline: Run a boost held at its first refill on a donor period
Date: Tue,  1 Dec 2026 11:18:58 -0500
Message-ID: <20261201161900.284450-13-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-238044@kernel.org>
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com> <5b1fecd307f51ac34910dc854f64c64a63dbb7e3.1795771148.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-238044@kernel.org>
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

> Does holding a boost on its first refill emit trace_sched_dl_replenish_tp()
> twice for a single replenishment?

Yes, in v12. In the PI series, which will follow v13,
dl_boost_donor_period() will set a new donor period itself from the
donor's parameters. It will no longer call replenish_dl_new_period() for
it. The refill then emits the tracepoint once.

> Can clearing the donor's parameters corrupt dl_se's period and saved
> boost_* state?

It can, in a race with the donor leaving SCHED_DEADLINE. What is left is
one stale set of boost_* values. In the PI series, the next held boost
will not take them as they are. dl_boost_donor_period() will fit them to
the new donor, or start a new donor period. Your points 2 and 3 behave
as on v7.4-rc2. They are the refill from the cleared parameters, and the
second reads of the donor's parameters. The PI series leaves them as
they are.

Thanks,

Mathieu
