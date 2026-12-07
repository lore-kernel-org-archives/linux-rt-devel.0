Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681331;
	b=ND2Rqc6yghNAatN2CyiOVlHkg25Yw78n566/GxyGOvulKa4S9cj0HfyDomrK+N5l1wVH
	 pUxxBdfu7JznaStEO0znZFxVBlqkV0eKg39F7S0x9gw6OJixXzXuh2wq4c6Qjmsf070tI
	 +7glWTdDJYILY+/bBcMM10e3Hvu5wftB6YSshPxLa1JWrDwNgUFPvvx2zggFJTn6a4Gud
	 cZOuKz6lav8H1oULXHb8crcKwjv4UVAKlL6eIAoANOEuMgSa3jlPqfue4sXun/rKAd5ik
	 72gBZ3ezZe4xNXVaBo2OZ8iXB+YhlJSVTn2vSWMHFduqJhoDsOwy6s4fJ5LRI9Zjv0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681331;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+g1ihkUOwMT5LEM/B5ig9L6UQKViuJ2bzk71gzdK6oA=;
	b=mpGrinzDA0uMA8M2OqtecD54AuX2rqFsJ/zv6qJlra+hbIDbsrp1/KsFJTUOh/FXgmeA
	 3FXZvsl1xAPPze3CfTCpqj8a4iUukzPwj4ZG3+KZ3NAs4qA2oau1UlPapG5Yj9hlCBRAh
	 CSstwmaQPyeYcA3eoAR8T5p8luPvaeVzOibL4jrfwLZqGU4lYwd3SjtnKSmzyFGWEZiDn
	 tzSNxsmamy19cosjVL13CXkn5zRblIeIHMEKxEn/nWm0U4Y2vVXzQ5hqLKJQVhamMvoeH
	 FQMiBejGa19su+KpM4jgcqtAh9ObIb01DtmViJ0mQ/E6uwAgR2/dZSjUEQwun8A4S3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Nb0nzWxL;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6E39606A339;
	Mon,  7 Dec 2026 22:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6E39606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Nb0nzWxL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796681324;
	bh=+g1ihkUOwMT5LEM/B5ig9L6UQKViuJ2bzk71gzdK6oA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Nb0nzWxLmOHbL6J67n17K1dul8ul4QrMZUNmSDfLms+hTpz/CzQEkIiXanQ5m+D5C
	 9qlLGE5cuF2S1LASlRBzuQ52cviq/I1N954+zSuuRJW9sjCMyDgvbLuBoppgIzQrnS
	 koJUYv5XNg4OWOtcCW3ld+s2HEQcWtVoI3tFEnPvz2nRwwQmUyxIS0pz9SbRaGMKyQ
	 lqvmTqlJ4aDfm5ST0zwsSX67kL0mEznpiycErc2WpdeG5e5RnPStTndlgOJx9em+iJ
	 LS/Jjh1AkxmnbpZKWptqI5K/HuyQIEJfpxcAF30kXYHUpkFo8XRJs281WwA3ikZsq6
	 dBNBxzojkwOqw==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jjx7w1x8xzcGp;
	Mon, 07 Dec 2026 17:08:44 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 10/39] sched/deadline: Rebuild the root domains' accounting from the task list
Date: Mon,  7 Dec 2026 17:08:28 -0500
Message-ID: <20261207220841.513911-5-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-248162@kernel.org>
References: <cover.1796296313.git.mathieu.desnoyers@efficios.com> <ddec085e0ec25b6837ef177f0de1532e017d7d89.1796296313.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-248162@kernel.org>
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

> Can src_cs_head be removed now that nr_deadline_tasks and
> oldcs->nr_migrate_dl_tasks-- are gone?  cpuset_can_attach_check() still
> adds oldcs to src_cs_head, and clear_attach_data() only unlinks it
> without reading or updating any source-cpuset state.

Yes. Nothing reads that list any more. v15 will remove it, and make
dl_add_task_root_domain(), dl_clear_root_domain() and
dl_clear_root_domains() static.

> Can the unmarked reads of p->dl.flags and p->dl.dl_bw here race with
> __dl_clear_params()?

Yes, and KCSAN could report it. With patches 11 and 12, as the review
says, the result stays right. The last schedule of a dying task calls
dl_task_release_bw(). That clears the record of its root domain,
dl_bw_cpu, under dl_departed_lock. Only then does it clear dl_bw. The
walk takes that lock before it adds the bandwidth, and skips a dead
task with no record. So each value the walk can read is safe:
- 0: the release already ran.
- Not 0, and the release ran: the walk skips the task. A torn read on
  32 bits is in this case.
- Not 0, and the release waits for the lock: dl_bw stays as read.

In v15, the read of dl_bw will use READ_ONCE(), and __dl_clear_params()
will clear it with WRITE_ONCE(). The flags are tested as on v7.4-rc2,
also under pi_lock. v15 will leave that test as it is.

> Does holding read_lock(&tasklist_lock) across for_each_process_thread()
> here introduce a latency and lock-contention regression when a deadline
> task is active?

Yes. Without PREEMPT_RT, preemption is off for the walk, and fork and
exit wait. In a 64-vCPU guest with 10000 threads, the walk took 0.7 to
1.2 ms. v7.4-rc2 walked the tasks of the cpusets that hold deadline
tasks, with css_task_iter, which can be preempted between tasks. A
rebuild follows a hotplug or a change of the cpusets, and walks only
when a task holds deadline bandwidth. The message says that fork and
exit wait. v15 will also say that preemption is off, and the cover
letter will list it as a known limit.

A list of the tasks that hold bandwidth would avoid the walk. It would
need its own locking on the paths that set and clear the parameters.
"sched/deadline: Keep a reaped deadline task in a rebuild" also relies
on the walk: release_task() cannot run while the walk holds
tasklist_lock.

> This isn't a bug, but cpuset_locked now tracks dl_accounting_lock() as
> well (and only dl_accounting_mutex without CONFIG_CPUSETS).  Renaming it
> to dl_accounting_locked and updating the cpuset_mutex-only comments in
> __sched_setscheduler() would keep the locking documentation accurate.

Yes. v15 will rename it to dl_locked, and update the three comments.

Thanks,

Mathieu
