Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681332;
	b=fDQkKylUhZVnyKELQ24xRu+/HC/IYUmUQTPS97PeFM678bJJQdkn369eiVfG0z3eJKl8
	 PF7P19l+5uzJDmEEwtyR5yS5ED7BsBu4CMM0o/6crJqovq6HsD1nerdgoxqRpS2CQHb50
	 9RBA10vCywcbzwS71J4R0T4SmZv6Swbvyq+9t2Kv0uSBzVIbhpIX6frGO6zou+YX8Wc2u
	 mCXekBnmFujipumLbzpM937K7Ke5KS4+9H3+HjZ8EmLL2Ic5+aL7mfaDSGg60xYkS4Odr
	 swoELEKnYK4sBNCFTHVtgUz8hRfFccs14VrUVWY6heoQp+5leU+n0qSngxjqdNu8EXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681332;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fWOgoCFwHDhWUEBcuSgr9qotR+hoQKwpqrn5Im/CaUo=;
	b=np8YfyyIdjzWuxByVTWwFFXFG6lpSUiiA16164JIdaMGs4q/DbjUyhZ8opmaRyNNFIhc
	 JwBu/uGS40lYZAoWvqGjOKGh6b3IHLVPPSo6Y3aZEYSc6/uNLrCQyEsOEJS7CBECKyFFB
	 JALCXRx2Uw5pY0QIXZOZKyyLvAVWAnrMupgC9wBivSgIy/sHOze+p+lboI7LCCdp/yBL1
	 maH4iCn/7yQhY08IN6x5rRtXjVhirdi/8l/mKGuJw/G+oQ72xoFMwq10fQ8q/w4cTX2Qg
	 Uiz/0TJ5PjIhNHqm+5OW9a9R0D4AAd3KRrYBg4LBWV79cn5aFvo67LUPFeetgVlCHRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=pdIgQhgj;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B35B9606A692;
	Mon,  7 Dec 2026 22:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B35B9606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=pdIgQhgj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796681324;
	bh=fWOgoCFwHDhWUEBcuSgr9qotR+hoQKwpqrn5Im/CaUo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=pdIgQhgjno9BZVBiy4iY8rOdfZ9ZoBX9Vg/3OnFL/Huu1XVIyP2tCRQVCmcQyPBIs
	 pUDmkhYavU+5bTSxWPe6KizPTQBaki+pZYkpSp9+nDn23APHnZc9NzoWxapgt0ehzu
	 FqmxlBQjoRINEufUpywirvrSxcp4AgoELDjVOZvMFiUpQ7CvhCGAlUEWCmKRL0oWBP
	 zDonIujVPWeBqoD+7AE1Y+NPXiIudG2QFYMFha3YuRE4IS2lkc8xhc9WE2qowuaS1Y
	 BMkkzm/6XERSdD+tzBAALDStl3jzCxD8FkTlnwnsHNTJ7ojSQlaOpC2Evqi7Zq78rd
	 BUGsjohYExBnQ==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jjx7w4Z6qzcGq;
	Mon, 07 Dec 2026 17:08:44 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 13/39] selftests/sched: Test SCHED_DEADLINE bandwidth across a root domain rebuild
Date: Mon,  7 Dec 2026 17:08:30 -0500
Message-ID: <20261207220841.513911-7-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-248180@kernel.org>
References: <cover.1796296313.git.mathieu.desnoyers@efficios.com> <223b82dcc06380b475bb5299f51e0a07da9cab5a.1796296313.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-248180@kernel.org>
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

> Can sending SIGKILL before set_other() in reap() leave a 0-lag reservation
> behind for the next test case?

Yes. The kill wakes the task into a new period, and it then keeps its
bandwidth until its 0-lag time. v15 will switch the task to SCHED_OTHER
before the kill. The task has not run yet then, so its bandwidth is
released at once.

> Could tolerating EEXIST here skip the root domain rebuild when a stale
> cg_q partition is left behind?

Yes. In v15, main() will remove a stale cg_p and cg_q before the cases.

> Will this hardcoded 600ms/1000ms threshold cause false failures on
> asymmetric CPUs?

It can, on CPUs whose capacity is too low for that task. In v15, the
test will first check that P, just created, admits such a task, and skip
if it does not. A refusal inside a case stays a failure, so a leak still
shows.

> Does capping online[], isol[], and hk_set at CPU_SETSIZE (1024) break
> moved_after_switch_out on systems with online CPUs >= 1024?

Yes. In v15, the set will be sized from the highest online CPU, and
the per-CPU arrays will be allocated.

Thanks,

Mathieu
