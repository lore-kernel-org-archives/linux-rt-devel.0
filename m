Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460003;
	b=QOa+yB5TPY5Mz1UI6LrFekipLOSoezWelHvqCnxekmwuTUFO0/CUjeTk6IlzRWAdzIGk
	 u7PFKh9HrG+kyOyst5m+pQtK28oxSLnEsfImYoPS6Vi1LEW6Zil9EkgbcE68OQya8RBh/
	 rV/J9UrHGmXsQX8Rc653cZHST3JNij2TBtKD+v7RDxQtf80TAcfPr85zmzApcyFG1ciC9
	 iJRAo0FUlKfTbX2Q9USA9b3r4hA7xvUh4KfTlftzTVldhdyOXS2C+hx4H5sp2piiZw7mK
	 RBrqQxHq3oI3ESwcsXkR2O6MPZKvtKVdsRWzTmgPCRwSBFIUzBLZR5szpTachAnDn0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460003;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6r/Yvs8DSlrsGW744yBde14q82zwie8yJfrKVDkavVw=;
	b=W9Tmho/SgtQ+SermkBT7fWBTzQrgVIC/btNi4oWdPzDWIq4dAnXT2hlDLc1Gv1zHLkoE
	 mfdR1HTNv7E/miysEM/Pn7989xQF0IV23JfKTklnya5OxVntuGXzsnWN9kmQtTYiSQaXo
	 qfRwPkmPwwAqkZQTg8FO8Vq+EW1qWr/TK7bXhR9+FJlWQHdeqLj6DUFQCVO+hZxt25Vh9
	 4v70UY5uzTcoLcXqZKixgseJ76uZdG+a0RnmNV5bDazYrvnJq2AIP+5XpCo/URTRsTjRk
	 u4tT4EvsLYVvA9QBML30omtvrX+95aNTrXpY6mR9dbWhzAU2TWAWmkcBuqPBR/jPttw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=CLE3id3p;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D9A1606A693;
	Wed, 16 Dec 2026 22:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D9A1606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=CLE3id3p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459995;
	bh=6r/Yvs8DSlrsGW744yBde14q82zwie8yJfrKVDkavVw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=CLE3id3pIcIEiACAUv1ET3uOQt76h0BgMTfQdiY4LbmgvHQzCNoIwIDwVAAj/X7lJ
	 Ouw5gQlGbAdGrBgk3bSbVPnRRO/Dk5J4zr/+zahjesrZOc3EC75HYBomU0opExLpb7
	 vdZsp5twtN743UCRsBBjmc3d6cNSR7qu7WEY6H9vBW5auWBP3rZYaDxGdtFAuU4JvN
	 0mvTUCmaJGXdEKJWAPRKiNzlsFdhHYq7gAfhf1yx0qe08FWV1zKrjdvo8VBn69z8ss
	 xytcinWhcTKKjRq9H/zhtqsuOnG8zpFwr2TCz8sQzJ61NvtIQEHqTzLdTUqVSW7unZ
	 ZAzspktvzOm7w==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6M1Pk0zgqv;
	Wed, 16 Dec 2026 17:26:35 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 28/58] cgroup/cpuset: Reserve the bandwidth in the root domain a task moves to
Date: Wed, 16 Dec 2026 17:26:08 -0500
Message-ID: <20261216222630.904622-14-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-268966@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <dc3a0eee452b3fd2066e59173cfeffd93222c2c6.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-268966@kernel.org>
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

> Can calling dl_bw_alloc() once per CPU in dl_attach_cpus cause O(C^2)
> root-domain updates when many deadline tasks move into the same root
> domain?

Yes, in total. Each call is one O(span) section, as on tip. The count of
calls is bounded by the count of moving deadline tasks and of CPUs. This
needs many admitted deadline tasks, and happens once per attach, on a
control path. The next version keeps it.

> Is reading task->dl.dl_bw here without task_rq_lock() or READ_ONCE()
> a data race with __dl_clear_params()?

The reply to this question on v15 still holds: KCSAN can report the
read, but there is no wrong result. dl_bw_alloc(cpu, 0) fails only in a
root domain that already counts more than its capacity. There, the sum
read before the release fails too. The next version keeps it.

> Can cpuset_can_attach() spuriously fail with -EBUSY on this cgroup v2
> no-op attach path?

Yes. cpuset_can_attach() reserves for a deadline task whose counting
root domain has no active CPU in its new mask, whatever the attach
changes. In a cgroup v2 attach that changes no CPU or memory mask,
cpuset_attach() moves nothing and gives the reservation back. So the
reservation can only fail, and refuse with EBUSY a move that changes
nothing.

In the next version, a cgroup v2 attach that changes no mask will
reserve no bandwidth.

> Does this unconditional taskset walk defeat the cgroup v2 fast-path
> optimization in cpuset_attach()?

The reply to this question on v15 still holds: for a task with no saved
CPU, the walk reads one field and takes no lock. cpuset_can_attach()
already walks the same taskset at each attach. The next version keeps
it.

> Can affine_move_task() leave a runnable deadline task executing in a
> different root domain than ctx->dl_bw_cpu after set_cpus_allowed_dl()
> moves its bandwidth?

Yes, on arm64 with mismatched 32-bit EL0, as in the reply on v15.
force_compatible_cpus_allowed_ptr() does not wait for the attach. The
cover letter lists it under Known limits.

> Does sched_setaffinity() miss waiting for an in-progress cpuset attach
> when @p is a PI-boosted non-deadline task carrying departed deadline
> bandwidth?

Yes, as in the reply on v15. The wait tests the policy, and
cpuset_can_attach() reserves for any task in the class with a
bandwidth. The cover letter lists it under Known limits.

Thanks,

Mathieu
