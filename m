Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460004;
	b=N82jn8xKHVclBf5Ds53b9tAVKQlmXyNTu+dQvVP+UZxSrkXUnNLyjw+zxFkpXsvwWrz7
	 1kEiVwIMFSF3gg5iSAFqk2hjVRs+PWwrqogIuLp90QECUZIw5h/p/x8CCFSQJ29PM1oww
	 UzuXyBg7WLf6iFAYEzF9hq/kxOUh1W+7ivP+8+uhB67/UoMqkueGM97QQm1L7nhp4HzPH
	 vorKnVpYlAlBJpQpzWDyTkhTlAar1EpbnyUFYJj9I+htAZNZ3BsALTJOBp/bG59/p4gcK
	 +ddl4+DMaHKIkiIepgkA8fw4FK6PcNCZdWS9F6P2euPFrs48I1qfLP3YYsHcT3GIO/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460004;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+4VOuYPdHh9abxedvL0isSj03bPdQHZWe/C4ZeSg9sA=;
	b=CqZJ3Vb17SMyNNM+sOcNnGu6VPD7vvAvl3RMBnSlOJz3W2OXiR3xwDwrpNf5zI8nD6MF
	 AGdxPHNCZoijRRNUD6pKNVCFz2yynBBwp3bi4xS5CdOEqlW0c2V6ItT4xqM4Tytbpv/7S
	 naWl3uXsf3soDshABdwuw7jTXqy1tJXkjcojp5uQWkIIoHQ+5FsP41qavUSlZ26KJ4iHQ
	 fHNe6zrV2rtk4TCuYJ1r5YwJxoFbsJO0NH+MlniACWzv/sldj+N9FJkt+93wXPKEiYyaa
	 4jGcu3sH5CI/Lls19+OZlLP6wvGoKm/IQpM5bQ7HgafYf4MmsQ9ctgxFuWrrXcidqcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=JnrPLcUr;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9585160A2606;
	Wed, 16 Dec 2026 22:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9585160A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=JnrPLcUr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459996;
	bh=+4VOuYPdHh9abxedvL0isSj03bPdQHZWe/C4ZeSg9sA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=JnrPLcUrw/3odNRKN6fGyDQChQHH47Jia/HjY5Sksfa5YZjdH0JTOfur34DqRYU11
	 4fLyO+BwGmCJ3T83n6mhKgulMizaZZGpEe7stMqcC6il+TZy3acAwR98cQLZCyYsZL
	 QHA1NSlihDgJ3+QWyafbcDNhrYt4dkt31UncchuRMXQwzEPX74dPDbbHdbnTsCgm0W
	 k5M1uWgdFF0LksxnYbB6oOTJCjofSZbpFWZlu1MDOVxXuHKxs0tY/y5jn7kJj13vkH
	 LfFVvQIJOGV1RoT3kdM6rh4UwxgkFNQdvUv+fCGTYoov9YFcamRUTmX/ViSl9lUwmu
	 XTB7bfN/5Mbog==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6N38BkzhMV;
	Wed, 16 Dec 2026 17:26:36 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 39/58] selftests/sched: Test the root domain of a task in deadline_bw_test
Date: Wed, 16 Dec 2026 17:26:19 -0500
Message-ID: <20261216222630.904622-25-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-269056@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <ebc1ecd6809223a3048936533ed00b79c05ddc3f.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-269056@kernel.org>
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

> Can fallback_case() reuse cs_setup(), cs_make(), partition_has(), and
> cs_cleanup() instead of open-coding the same cpuset setup and teardown
> for deadline_bw_b, deadline_bw_b/c, and deadline_bw_q?

The reply to this question on v15 still holds. It could, and so could
the other cases named. These are cleanups: what the cases check stays
the same. The next version keeps them.

> What happens if task_cpu_of(pid) returns -1 here?

No false pass in practice. fallback_case(), spin_offline() and
rebuild_waking_keeps() reap the child only after these reads. So
/proc/<pid>/stat stays readable, even if the child has exited.
task_cpu_of() then returns -1 only if that read fails, or does not
parse. The next version keeps it.

> Does requesting 90% runtime for SP_ISO_WAKING leave enough headroom to
> take one CPU offline when nisol == 2?

The reply to this question on v15 still holds. With tighter limits, the
offline is refused, and the case fails on a correct kernel. The cover
letter lists it under Known limits: some cases assume the default
limits.

> Should setup errors here print a skip reason, and should fork_child()
> or enter() failures be reported as KSFT_FAIL rather than KSFT_SKIP?

They could. These are setup steps, before any deadline task is in place,
so the results of the checks stay right. Only the reason is missing, and
a failed fork shows as a skip. hotplug_asleep_setattr() returns
KSFT_SKIP only when hp_cpu < 0, and main() then skips the hotplug cases
before it calls them. The next version keeps it.

> In gives_back_case(), isn't CPU h in isolated partition Q, and
> therefore in the same default root domain as i1?

Yes. CPU h is in Q, so both reads give the default root domain. The
check that the comment promises is done: the default root domain counts
the task. But the housekeeping root domain is not checked while Q
exists, so an extra count there would not show. In the next version,
gives_back_case() will read the housekeeping root domain at a CPU that
no cpuset of the case takes.

> Does assigning cs_make()'s return value to err misreport a cs_make()
> failure as an enter() failure with EPERM?

Yes. A failed cs_make() prints its own error. The case then prints a
second line, with a wrong reason. It still skips, as it should: only the
message is wrong. The reply on v15 said that v16 would fix this, but v16
fixed only the first call. In the next version,
partition_root_swap_gives_back_refused() will test the result of
cs_make() on its own, so a failure prints one message.

Thanks,

Mathieu
