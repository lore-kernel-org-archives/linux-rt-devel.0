Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259129;
	b=zc+dC57HXE3ohHb3OwqJzDYBmINtyv9laEDCAozlQdgXpwsha5uuwFgv9tQsjt5ObY5V
	 YDpkrnK6sKFAQ38xr5WHfgFKK3rD4O6RLqRmhi/coUGdYQzmi+LCuh9AYrZBQm7EZdmUc
	 bNcqwre/nBVODQG55qOne7b5b+7iRYzQFWbZkMk5hin5rHVEQXnN9ZuW09BJDy3oW9NFt
	 yQqeMIJRXx1dZNGoIOi+4ZkUey7S/xx99pFkQBPlf99aMZth86QfQQHBt+MwbcjG3B4wd
	 n7t6ebUScq1F4Ugv+jVohnaiKoiBodq5rSVyY2yWAwahtTn7ew7P+GRA81P19bXwH2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259129;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=opjIvDru/Tb842wrLruFgmXqYKk/YEsQBGNwOQuKgds=;
	b=0NbZH8DDgZNgHHr6v6jh9ZhgyfUwhI1m1iErtk9X/xcgPENT/qY/6suOtTXkXjEuDHSh
	 jOrZ3txFxykMHdScc0lwhwvuSZdAqjilksxoijl1twor2JdysL1I+Y0SnGbZPMgtXoPmM
	 IhwEPyvVHrNMz+U5p1xqHCVlpzinJXQwGtv9KLX/KQQ5kfmbNc8g+ZcIg9LYtKS7lqYzL
	 go0lLQ6vNoWa50p+XOOQLmKCb50laLNRrqgPfPVPiWbpm0lSbGPKvytO5V+9I0IK0wQQZ
	 uukmRD1oqLEprddPNTzA7gv5UxWtw5fUjfxG25wD5ER7cSbx0TKoxpW/nSbgCP9f/cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=U7Qe9T6n;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC4D60A2601;
	Mon, 14 Dec 2026 14:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DC4D60A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=U7Qe9T6n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259121;
	bh=opjIvDru/Tb842wrLruFgmXqYKk/YEsQBGNwOQuKgds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=U7Qe9T6nCY0iPAYKLUTxV6S3VvuF6KIv9IWnNuqkwUlKvpI2h3JpJg3ZN8FtRMjcg
	 Il+CnhsOC5VCeB2MuCpusOzQxxodMQ7ojPbEgr0lCB3plLOkh8jfZRP+lJ2Lwhs8zt
	 7E1TX5VjmQdP5oLmKn0KOtwAf5bIiSwTinlQFgK+64qsB5+B+V4QoXMOVHXuxfeuiO
	 23evFCUI1vSE/cxwFQNVkpEyxlcYMyHTvNKfQNv5M0xfaxkEL9h689IwYqBB2vqhzW
	 DYMSb2VWRRH/wt43j6FeBa7mCmL+h77vAzcTfOaAeBlNKuCGwSbRAMDIqx1SXgWEYN
	 RZkGClExSOdMg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qP16cfzgNB;
	Mon, 14 Dec 2026 09:38:41 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 37/58] cgroup/cpuset: Refuse to take a deadline task out of its root domain
Date: Mon, 14 Dec 2026 09:38:23 -0500
Message-ID: <20261214143837.763930-22-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264202@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <5b48b4f41fe551e006ec6526592aef3081daae35.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264202@kernel.org>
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

> Should dl_tasks_keep_cpus() intersect new_cpus with
> task_cpu_possible_mask(task) before calling
> dl_task_keeps_root_domain()?

Yes, on arm64 with mismatched 32-bit EL0. cpuset_update_tasks_cpumask()
gives a 32-bit task only the CPUs that can run it. The check tests the
whole new mask. A write can then pass the check and still take the task
out of its root domain, with no test for room. v16 does not change this.
The v16 cover letter will list it under Known limits.

> Can passing an active-only new_cpus for top_cpuset allow a partition
> change to bypass admission control when a task's user_cpus_ptr
> includes an offline CPU?

Yes, by reading. The check does not see the offline CPU of the user
affinity. set_cpus_allowed_ptr() then fails with -EINVAL, cpuset ignores
the error, and the task stays on a CPU of the new partition. The rebuild
then counts it there with no test for room. v16 does not change this.
The v16 cover letter will list it under Known limits. The last paragraph
of the review is the cpu_active_mask question of patch 36. In v16, patch
36 will fix it.

> Can skipping only is_partition_valid(cs) here spuriously return -EBUSY
> when a cpuset.cpus write revalidates an invalid partition root?

Yes, in one case, by reading. With isolcpus=domain, the CPUs of the
parent are in two root domains. If cpuset.cpus.exclusive is set, a
write to cpuset.cpus that makes the partition valid again gives its
tasks the exclusive CPUs. The check tests the mask that a member would
get, and can refuse the write with EBUSY. Writing cpuset.cpus.partition
again makes the partition valid without that check. v16 does not change
this. The v16 cover letter will list it under Known limits.

Without isolcpus=domain, the trial mask stays in the root domain of the
parent, and the check passes. If the write makes cs valid again, it
splits that root domain. The cover letter asks Juri about that case:
the new root domain is not tested for room (patch 38).

> Can this loop perform O(D^3) work inside a single unbroken
> rcu_read_lock() critical section on a deep cgroup hierarchy?

Yes. A delegated cgroup v2 subtree can be deep, and its owner can write
cpuset.cpus below its root. v16 will fix the three causes.
dl_tasks_keep_root_domain() will return at once when no task holds a
deadline bandwidth. The walk will skip the cpusets below a cpuset whose
mask stays the same, unless that cpuset is an invalid partition root.
effective_cpus_below() (patch 34) will find each cpuset by the level of
its cgroup, with cgroup_ancestor(), so its cost is linear in the depth.

Thanks,

Mathieu
