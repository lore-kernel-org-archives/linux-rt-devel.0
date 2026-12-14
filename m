Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259129;
	b=gpZ+jg/DHJm+CfaTxBE4Qcc2mTZlUxRlf4DDGgGK3Z/xaJ65eHeS5/vvZojLzNrbUXKM
	 Kc0B1yBJgnMaRCc2HQrWx4pJubLYV4UawYD1BM10O3VjhU7M5M6WuNpoppIV9eQD7C2Hj
	 cj2gr+C87YTJYyyzkDjjHtKcvA3C7ZvCPa4iZQrAn/3G/ufHJ0vUpqV7TXVk9iStUjFzx
	 qAu06T6MUz8lAUQr97JqTFqgyzvz29tx1jIRn0pd/qddUnD/cE3DhvfQHcIDTvhyZ23IF
	 f/6pF9IqPjL0TsUv9bZcg1w7jm0DwMyQ0yE/BvkrKb27ZlDLpqrc6knGshc71sREBPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259129;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AkRjpgdtTWls3Uzj0JiPBPOyD8bS6UM6e2CxEzZaX/8=;
	b=JnG1GQcJ1OlWag5Sak/zdfj9/pL16ad5wgeqC6f5dVvBONec0ORCD6hdQMmR7+ZBXj5l
	 5YeJYIpAL00507EZZkNtf6yKgRE6kbPyArVvZ4rWzkciMGnRHeXkKg36sHnDrAJULxSg5
	 rmrTvktvE3LLhxy4ajANZeItY3ttlxlgPHqC8tdYpFXa/u6iglSHB/AGznmwzWAGWMCrF
	 qiQPzQ45HY/SdoMF8asue/pznoR/uGxIot6TVatcPUc1qHk5UmhABY6CW8RIIdT/sXy3e
	 hgkT5DJDD3NEYUXSv5WaKMJkd5jIDAbLrWPndfasQmLJSl2l+35771Vfb2U+4bo1JBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Rf7raps5;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF2260A260C;
	Mon, 14 Dec 2026 14:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABF2260A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Rf7raps5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259120;
	bh=AkRjpgdtTWls3Uzj0JiPBPOyD8bS6UM6e2CxEzZaX/8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Rf7raps5UYTkI4ZvrkqjDTq1RwnUVyk2ZdRTyXvXewblpWrHTgJEILAOkoNdt0pUE
	 g8dKp6VoTeJuEYjR0Z/LhWT+regMfP6kXVYV+rsO0g8ABz+m5japao+Nbc++78v1Wi
	 2QAQhWBAC/4ThMROmRjSA1zw83aYwQAUVTCMbbyF4577D6QWnvG10581WYbHecfWJi
	 ++Wx4iqYJftEx/voRCKuk5TN5UkMt4ouoLhOxFetAWdDwRlRaYeViR/9iu6utLjXvX
	 j/fHBfqQ6Zda6LkLSIa3LQ1aolsKzr8wNJwm2lpgb6D+uD6cFcm5bcCD+9I92NCMh+
	 wAmQPOHxB4gtA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qN5hv5zgN8;
	Mon, 14 Dec 2026 09:38:40 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 34/58] cgroup/cpuset: Add the helpers of a deadline check at CPU offline
Date: Mon, 14 Dec 2026 09:38:20 -0500
Message-ID: <20261214143837.763930-19-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264220@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <9fd4cc9cde110a126b44213af34872171de1bc41.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264220@kernel.org>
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

> Can effective_cpus_below() cause soft lockups or RCU stalls on deep
> cgroup hierarchies?

Yes, on a deep hierarchy. The walk starts again from @cp for each level,
so one call costs the square of the depth. Patches 37 and 38 call it for
each cpuset below the one written. Patch 37 does so even with no
deadline task.

In v16, effective_cpus_below() will find the cpuset of each level with
cgroup_ancestor(), so one call will be linear in the depth.
dl_tasks_keep_root_domain() will return at once when no task holds
deadline bandwidth. It will also skip the cpusets below one whose mask
does not change.

> Does partition_populated_offline() miss tasks in child cgroups where
> +cpuset is not enabled in cgroup.subtree_control?

Yes. It copies partition_is_populated(), which has the same gap:
cgroup_has_tasks() counts only the tasks of the cgroup itself. So cpuset
also sees such a partition as empty. It keeps it valid with no CPU, and
select_fallback_rq() then picks the CPU of such a task.
cpuset_cpus_allowed_without() predicts the CPUs of the parent instead.

The outcome found by reading is a needless refusal of the offline. A
partition that is not isolated has its own root domain, and
dl_bw_manage() already refuses to take its last CPU while it holds
deadline bandwidth. For an isolated partition, the fallback of patch 33
keeps the task in the default root domain when it can. v16 does not
change this. The v16 cover letter will list it under Known limits.

> Should partition_child_lost() avoid walking the descendant subtree
> before checking whether new_cpus is empty or any valid child
> partition exists?

Yes, for the empty test. The populated test is needed only when CPUs
are left. In v16, it will come after the empty test. When the partition
loses its last CPU, both callers then run the walk once, not twice.
This matters because cpuset_cpus_allowed_without() runs it for each
deadline task that has no CPU of its mask left, under pi_lock with
interrupts off. The walk still runs when no child partition is valid.
v16 keeps that.

> Can cpuset_cpus_allowed_without() race with cpuset_bind() on
> is_in_v2_mode() and top_cpuset.cpus_allowed?

It can, but with no effect in practice. cpuset_bind() runs only when
cpuset moves to another hierarchy. cpuset has no child cpuset then, so
every task is in the top cpuset. For the top cpuset, both branches
compute the same mask. Only the arm64 fallback for 32-bit tasks reads
the mode a second time. The reads are plain, so KCSAN can report them.
v16 keeps it.

> Does cpuset_cpus_allowed_without() predict the wrong cpumask for
> tasks in top_cpuset?

No, in practice. With admission control on, sched_setattr() and
sched_setaffinity() require the mask of a deadline task to hold its
whole root domain. At a CPU offline, cpuset does not change the mask of
a task in the top cpuset. So such a task loses every CPU of its mask
only when @cpu is the last CPU of its root domain. dl_bw_manage()
refuses that offline first, before this function runs. Returning false
for the top cpuset would make this explicit. v16 keeps it.

> Can dl_task_in_cpuset() race with scheduler updates when reading
> task->policy and calling dl_task_holds_bw(task) without
> task_rq_lock()?

The race with sched_setattr() is known. The message of patch 35 lists a
task made a deadline task during the offline among the cases the check
misses. The cover letter lists it under Known limits. The other reads
have no lock either. dl_server is never set for a task. dl_bw changes
only with the parameters, as in the race above. KCSAN can still report
the bitfield word. v16 keeps it.

> Does returning false here miss cgroup v1 root domain splits when
> offlining a shared CPU?

Yes, by reading. On cgroup v1, two load-balanced cpusets that share a
CPU form one root domain. The offline of that CPU splits it in two.
dl_bw_manage() tests the room of the merged root domain, and nothing
tests the two new ones. One of them can then count more than its
capacity. This is not new: tip sched/core does the same. v16 does not
change this. The v16 cover letter will list it under Known limits.

> Does cpuset_offline_moves_dl() miss invalid cgroup v2 partitions
> that transition back to valid during the offline?

No. The hotplug update makes an invalid partition valid through
update_parent_effective_cpumask(). From patch 38 on, that path runs
dl_tasks_keep_without(). If a deadline task would leave its root domain,
the partition stays invalid, with the reason "Deadline task would leave
its root domain". The message of patch 38 states this for a CPU online.
An offline takes the same path.

A parent root domain that shrinks below its admitted bandwidth is the
case of a split. The message of patch 38 lists it as open, and the cover
letter asks Juri about it.

Thanks,

Mathieu
