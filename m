Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460004;
	b=fqfnjZAU2C4hX7r+4XUVD2c6z6GcqDBfTV/0BokRGS2eAb5Qgu18Cr7mmfWZtb7u6Xog
	 FRJsh4+wNnodaYRTtF/pJnkd/aLWKSP7q0fIZ8EbOcca0HXn5366MUInjfk4S2vkIKQbq
	 o93Rzcxl0oSp/gnyQC2GsM+2ClHkN+kZWZs9bfl4yTAhpgOCUu53JG6JU0d/LKyC+fQRG
	 XQfkC7UvqH4HeTFYjKBDo5sGI/dVd5D0Ncf9oDbZWuh+e31Z8OkFh+aHZqFhrOGbza9Cw
	 gM7A7Bnk4hPHN0/mdOEcfXj/Td+BBVQvJnV//bVk3NAgwvo3GljXyB1g8avENV9Op7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460004;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pMqPFdR4zKebXrPcz+/ABKnDnD7w80SH+M84ihTfODI=;
	b=scdE4wV8G5Xv3bGUa10r372LMwrcrMzXYh7LIclwJfn6sgX6LgbJUONnzsK+jP0YM96N
	 y30I0z7d1hISO+Fxh/YhJDE4EqWbzOmgQwSEyLoOboXCKfAAKYpN4rdBUN8OkVJWPxZ3D
	 tAu41+Ko4x6VmYWMU8fs02f9iUC/6pFakyuL9OEEFgOIrE3hClnqnzGANc7nObTbG3P+a
	 KJWAaXjb/vB3xJsYp2834LJLVbST58+Rskw1LKnpDyp46zz+bY88GyaiCarFa2bdLKiF4
	 IlV1VHWLzTYmBYZ4i9ydDa61m/8JF7llOAFqm145I7g9xHNEi9gWVn9BDng2V0tDKJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=LsliOW9N;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9895F60A2609;
	Wed, 16 Dec 2026 22:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9895F60A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=LsliOW9N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459996;
	bh=pMqPFdR4zKebXrPcz+/ABKnDnD7w80SH+M84ihTfODI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=LsliOW9NFtfkiAwZNR1uImihup2hjMs83MuOOcfnthsUbldA5yq3ix0VLm4LWLPOW
	 anDYjrBoB/Zn403Qe1IRgzD47gNDyw9Pwm6XLnOgoMzZXsGgTAQoCzEkipV+jrIWZs
	 0GCvsTSGidIZFJ0LuJ4r9tOr1are5pz9KsamXodsim96UTfyhqlqB4deyJZht9aAPh
	 qd9v9M5I6RnjU7GBV4h4PhSqcYQmWHA5vZZan9bHJoFc+CBy+wGphJSQZcJJ29XN6w
	 5kJFf7M48QI5jwEb+EO+E1qGrU/JY9B0a74d6Ogxx7PgcyaZzRPw80TAzMG4zBBuCc
	 UwdciiqkDftAw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6N2HsKzhMT;
	Wed, 16 Dec 2026 17:26:36 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 38/58] cgroup/cpuset: Refuse a partition change that moves a deadline task
Date: Wed, 16 Dec 2026 17:26:18 -0500
Message-ID: <20261216222630.904622-24-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-269075@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <5372e65af29b05cb706b3f97416500627819b768.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-269075@kernel.org>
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

> Should xcpus be subtracted from pending when root is PRS_ROOT?

No. CPU 0 in @pending changes nothing: the new mask of a task of the
parent never holds a CPU of @xcpus. CPU 2 keeps the task, because the
rebuild puts it in the root domain of the top cpuset.

The outcome in the review can still happen, by reading. Before the
rebuild, the update of the task's mask moves the task off CPU 0. Its
root domain then spans none of its CPUs, so the move can pick CPU 1, in
def_root_domain. The bandwidth of the task follows it there with no test
for room. The rebuild then counts it there. The next version will state
it in the message of this patch, among the cases left open.

> Can gives contain isolated CPUs from a PRS_ISOLATED child of a
> PRS_ROOT partition?

Yes, by reading, as in the reply on v15. The message of this patch lists
this write among the cases it leaves open: a write that makes a root
partition give back to its parent the CPUs of an isolated child
partition. The next version does not change this.

> What happens when a housekeeping CPU comes online and an invalid
> partition becomes valid again?

The reply to this question on v15 still holds. The check runs before the
rebuild, and sees the new CPU in the span of def_root_domain. The
rebuild at the end of the hotplug update then moves that CPU to the root
domain of the top cpuset. The cover letter lists it under Known limits.

> Can both loops prune unchanged non-partition subtrees with pos_css =
> css_rightmost_descendant(pos_css), matching
> dl_tasks_keep_root_domain()?

Yes. In the next version, each cpuset will have a trial mask, computed
from the trial mask of its parent. Both loops will then skip a cpuset
whose mask stays the same, with the cpusets below it. They will walk an
invalid partition root as a member. A write then costs one step per
cpuset whose mask changes.

> Can a cpuset.cpus.exclusive write on a non-partition member ancestor
> bypass deadline checks for a descendant remote partition?

Yes, by reading, on both paths:
- A pure shrink of the remote partition gives CPUs back to the top
  cpuset with no check. dl_tasks_keep_given_back() checks only a write
  to the partition itself.
- A failed expansion makes the remote partition invalid.
  dl_tasks_keep_parts_below() checks a child partition only if it loses
  all the CPUs offered.

In the next version, a cpuset.cpus.exclusive write on a member will
check the remote partitions below it. The check will compute the new
exclusive CPUs of each cpuset below the one written, from the top down.
So it will also check a partition two or more levels down.

> Does keeping cs->effective_xcpus populated for an invalid local
> partition with exclusive_cpus set cause CPU hotplug to repeat this
> scan on every subsequent hotplug event?

Yes. At each hotplug event, cpuset tries again to make such a partition
valid, and the check runs with each try. It runs only while a task holds
deadline bandwidth, and hotplug needs root. In the next version, the
walk will skip the cpusets whose masks do not change. The next version
keeps the retry.

> Can passing an unvalidated tmp->addmask to dl_tasks_keep_without()
> cause a regression returning -EBUSY when the write should simply
> invalidate cs?

Yes, by reading. dl_tasks_keep_given_back() takes the CPUs of @addmask
out of the parent, but this write never takes them. In the example, the
task keeps CPUs 0, 2 and 3. The check sees it with CPU 1 only, and the
write fails with EBUSY. Without the check, cpuset makes the partition
invalid with PERR_NOCPUS. No deadline task moves, and no bandwidth is
miscounted.

The message lists an EBUSY of this kind only for a task that would keep
only the CPUs given back. The next version will add this write to the
list in the message of writes that move no deadline task but get a new
outcome.

> For a remote partition, does passing top_cpuset's mask directly as
> parent_cpus ignore intermediate non-partition ancestors?

Yes. The message of this patch lists it among the cases it leaves open:
for a write that makes a remote partition invalid, the estimate takes
the CPUs of the top cpuset, and ignores the cpusets in between. The
cover letter lists it under Known limits. The next version does not
change this.

> Is raw trialcs->cpus_allowed safe to use for gets when cs is a member
> cpuset?

It is one of the two estimates that the comment of
dl_tasks_keep_parts_below() names: below a member cpuset, an invalid
partition gets the new cpuset.cpus of that cpuset. The message lists the
wrong estimates among the cases it leaves open.

The empty cpuset.cpus of the review is a clear case of a wrong estimate.
The check then sees no CPU for the invalid partition, and the write
fails with EBUSY. The next version will add this write to the list in
the message of writes that move no deadline task but get a new outcome.

> Can dl_tasks_keep_parts_below() return true early when
> cs->effective_xcpus is empty or equal to trialcs->effective_xcpus?

The walk does work only at a valid partition root below @cs. It checks
tasks only for a partition that the write makes invalid. So its cost is
that of the walk of update_cpumasks_hier() in the same write. The next
version keeps it.

> Does skipping !gone partitions here miss invalidations of immediate
> child remote partitions and nested grandchild partitions?

Yes, by reading, as in the reply on v15. The failed update of a child
remote partition is the second path of the question above on remote
partitions. In the next version, the check will compute the new
exclusive CPUs of each cpuset below the one written, from the top down.
It will then check the remote partitions below the cpuset written, at
any depth.

> Can the invalidation check be computed once instead of repeating
> dl_tasks_keep_without() up to four times on a single partition write?

The reply to this question on v15 still holds. A write to cpuset.cpus is
a control path. Computing the checks once would mean passing results
through update_parent_effective_cpumask() and remote_cpus_update(). In
the next version, each walk will skip the cpusets whose masks do not
change. The next version keeps the repeated checks.

Thanks,

Mathieu
