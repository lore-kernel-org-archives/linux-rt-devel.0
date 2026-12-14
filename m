Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259127;
	b=WaxbNBNgw1evFR/hUkjWTgim/v4ZUKl/Zd+s2LEfmG6zeD0lHeqEqYND8NekP3FT/1VX
	 pfQsifCuBSvkxfUMYSL3NDLH8hdTB+RXfLI17oePk+YDZRIOelRY8YpxFWM6g6ae2t2u4
	 I/F6X3WNa4LVddUbkjG3iKHxcEcWH5icRO87vYeZdCYT6IS3w+VkMFh82cwT+twSFH31s
	 5r2B6Xa4M/IK52rN6d1TF+YI2GPXDU0NND4LqFpwzf4P6Czkt+0IJ9nPSP7IyWikHZeHf
	 rg5WKc7b8BI817ePMo4nUH480gCYf+PLR7LXSPyZigiPstKeF+bP88k073nSxF7IsRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259127;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zXSXjBkX0urx4l1dO7RbpKupZyqG6CD8b+2KNqIHlnA=;
	b=knzD5zmenAGlml12WZGTGUZKqJJg052tVTEksz5e71thEI6nMrLdCJ34atz13TGrnNZK
	 W9VmzyqUYaYVeBrYZYJz8dCaUwzp2RfihCplU+9FD2nHLMEI0Nao3FSMjfulF/onFq/Ac
	 m+f5Ie6LoxjcVl36wzFo66BpeJfKt48xW2ozedjESAv3nnuPLreCKczeVPZK/uhcBfhLH
	 nv1joopGG+g7o3nV0XUH9sPtTD7R+qFnpsboiKq3PolfEryqhoWmiwwsINjrFG+f84ioo
	 OCjJHF1ro5rGPe79n+HNojS4yhKE7GsxShiO2yOtjftkpq87tSiweGCbZpHx1FKTYGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=DHyELNR8;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75241606A6A5;
	Mon, 14 Dec 2026 14:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75241606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=DHyELNR8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259120;
	bh=zXSXjBkX0urx4l1dO7RbpKupZyqG6CD8b+2KNqIHlnA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=DHyELNR8tBOcMT+SPrgGdqEw09RVPDXPY0g8x04aJ3X4mluimpqk1dH0CFvz70zmG
	 UBcMuIGeeCnZ6XZAaEj1DB5MN46d4KH7WJAXdUk6cDHGR4MrmANQdXBEdEfz+VNINu
	 qjaXh5SNDq479EG5JF79mIANcJ0l4VVCVTEM1SclN71y9cLWd8mlP7yBc5L9u+1S6r
	 Ff02kj+5Uae0MYmJCq6RiUaAKoNseIgOYvHI2gYZC+HV8KqVlzT2xSNX8v9/tyzYTS
	 qZ4jJlfU5ojFzGulVXg2pm8yEqaO+nenOfAOiZokf4Rt2dv+3aicoTqEBO4lxHjxok
	 NN19YrDJ8ZG8A==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qN0gwTzgLP;
	Mon, 14 Dec 2026 09:38:40 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 28/58] cgroup/cpuset: Reserve the bandwidth in the root domain a task moves to
Date: Mon, 14 Dec 2026 09:38:14 -0500
Message-ID: <20261214143837.763930-13-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264175@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <9e26024fba22db761acd8f6bfe8167b0abbfaa4e.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264175@kernel.org>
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

> Can reading task->dl.dl_bw here without task_rq_lock() or READ_ONCE()
> race with __dl_clear_params() and trigger a spurious -EBUSY?

No spurious -EBUSY. The read can race with the release, and KCSAN can
report it. dl_bw_alloc(cpu, 0) fails only in a root domain that already
counts more than its capacity. There, the sum read before the release
fails too. v16 keeps it.

> Does this else branch allow a PI-boosted task carrying deadline
> bandwidth to be migrated across root domains without admission
> control?

Yes. A task that left SCHED_DEADLINE and was boosted back keeps its
bandwidth. But dl_task_bw_rd() tests its policy, so dl_task_bw_span()
returns NULL for it. Nothing then keeps the task in the root domain that
counts it, and its next migration moves the bandwidth with no test for
room. In v16, dl_task_bw_rd() will test dl_task(p), not the policy (in
patch 33). Such a task then stays in its root domain, as any deadline
task does.

> Does this unconditional taskset walk defeat the cgroup v2 fast path in
> cpuset_attach()?

It adds a walk of the taskset. For a task with no saved CPU, it reads
one field and takes no lock. cpuset_can_attach() already walks the same
taskset at each attach. This is a control path, so v16 keeps it.

> Can affine_move_task() skip migrating the task to ctx->dl_bw_cpu's
> root domain even after set_cpus_allowed_dl() moves its bandwidth
> there?

Yes, on arm64 with mismatched 32-bit EL0. sched_setaffinity() waits for
a cpuset attach, but force_compatible_cpus_allowed_ptr() does not. After
cpuset_can_attach() picked the CPU, force_compatible_cpus_allowed_ptr()
can move the task to a CPU of the new cpuset in another root domain.
affine_move_task() then leaves the task there, and the bandwidth goes to
the root domain of the reserved CPU. The task runs in one root domain
while the other one counts it, until its next wakeup or migration. v16
does not change this. The v16 cover letter will list it under Known
limits.

> Can sched_setaffinity() race with a cpuset attach for a PI-boosted
> task that still carries deadline bandwidth?

Yes. The wait in sched_setaffinity() and the SCA_DL_NOWAIT test check
the policy. cpuset_can_attach() reserves for any task in the class with
a bandwidth. So a task that left SCHED_DEADLINE and was boosted back
before its 0-lag time does not wait. Its affinity can change between
cpuset_can_attach() and cpuset_attach_task(), with the outcome of the
previous question. The change to dl_task_bw_rd() above does not cover
this case. v16 does not change this. The v16 cover letter will list it
under Known limits.

Thanks,

Mathieu
