Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141948;
	b=IHOJS9t5Sv/hd+V5KR//XSgkSGbBBzOZLY4UrJXE25vUWyp3l3QrX85ZLY69hhConN4M
	 vtKTUrzmzSCl+1Blpa65LDhEURIl6VBN5SK5E1rjfPSZvroTlj6xMpOls4wq0IXx7fL9z
	 Y2ZG8sm9znpPn+VVj2e5r+HhIDDPPrfGWrTV1/JrEyv44AKTqeEURzF914WMCsoxhowPv
	 D7+kIKR9JdeBDtM5J86F0l3dPdh73qpSk4CTK7r1Mhtzq7oyK6rZzkdNAneh9NvHklvK/
	 7TFQo0tpbDXmPGcMUmS0wua2CCmJ8V6nSZgVf3/XC9La9AUJ0O/5qJKTJnkgtDevO/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141948;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OnQ/r4C9SviCAZSusbppRLyLRqJyu2mUC0SHkX3hBLs=;
	b=vQdAk1Vl5+X67wpFXaek4t2AAb2vOrlmbZ9faIRhAANMEKGTGp2avyr7mB+k7I8Vi2WM
	 7cOaTPRUn/jgsbLkC74snwHOO907cWpSFU4G+6WfjUnQIOzMt15L5s2U8oK5zl2Y9twVI
	 1zSwT1felEKTfnpS6YUk/k3jvsoEUS7Eco9ukfkVL89kgxMBkpkhwr1gMNeysHZ4jpxyT
	 yobyDvHcaZYapvYnHjX/qMieCLNL5/vVT6FGQ0E4wGYa9FP7lP+dsxEvsv/Wc4nQp5vCa
	 ISmuPqB79AReGcHdrYxo3ZVm/LnR7uiYNl/rLauJ247B/2G9ze9InjoWgzNwN2RLV3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=T6VN3XvP;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD37606A6BE;
	Tue,  1 Dec 2026 16:19:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FD37606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=T6VN3XvP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796141941;
	bh=OnQ/r4C9SviCAZSusbppRLyLRqJyu2mUC0SHkX3hBLs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=T6VN3XvP1iqc5FgnoOnR5ud6hbXpQyRwTWL8MNxDHbRqZzxe5mYQ6ZGzURJBxZ2wh
	 Yie2Lp9Me015aFQRMUXNYMe5W5OXrqcdyxc8wzP1DX3BM/6LS27Pn3628hiyECZAiE
	 qDNqmyeYjjZACFFEi/uf5BNJ+cxkc1evcQFn58FOgdDX1Depnm2KwYfsqXuoIyAM2D
	 o2tsDOPoPrPgA27Yvn9NJUL9ZN7kUTOYFEzVNK0UsosX107ssNSbvrSgEjAEqvDQ4Z
	 +T7eScS52Zi2Xb+YOt0MP6z2TXn16XROtdnxuVNKqHRIrvjr/EoY3XHdKzyC5RVw4X
	 1VOszC96HzHUg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jf5g92Zd7zZ62;
	Tue, 01 Dec 2026 11:19:01 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v12 34/43] sched/deadline: Cancel the replenishment timer with the parameters
Date: Tue,  1 Dec 2026 11:18:55 -0500
Message-ID: <20261201161900.284450-10-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-237994@kernel.org>
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com> <bf332219b2e9744e536502a4eb04baa0674e4fa8.1795771148.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-237994@kernel.org>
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

> Can dl_task_timer() advance dl_next_period(dl_se) before cancel_replenish_timer()
> is reached, extending a departed constrained task's bandwidth reservation by
> an extra period?

Yes. This errs on the safe side. The refill starts the next period of
the task, with runtime. A task that comes back during that period runs
in it. So its bandwidth stays counted until the end of that period. v13
leaves it as it is.

> Also, the commit message says that a constrained-deadline task that overran
> by little reaches its 0-lag time before the end of its period and has its
> timer cancelled at the 0-lag time, which does not match counting the 0-lag
> time from dl_next_period(dl_se) and keeping departing constrained tasks
> until dl_next_period(dl_se).

You are right. The second bullet holds on v7.4-rc2. In this series,
"sched/deadline: Count the 0-lag time from the next period" puts the
0-lag time of an overrun after the next period. The first bullet, a task
that yielded, holds either way. In v13, the message will say that the
second case holds on v7.4-rc2.

Thanks,

Mathieu
