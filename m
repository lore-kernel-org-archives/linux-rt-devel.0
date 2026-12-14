Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259129;
	b=kIaRLmAK2QQq5IkJEa/XWz7aSNuqyHMJSycD1QPVLzVwgV9UpQ6yjunGuYTVqGMV5Y+S
	 IxqVpWEIFa07Tqp/ehN7woKWaVpI6t5TuBtMUMSfsw6gIrv/t6eBjtyQ8e/HHFhSN4j0r
	 804eB0L7o5BR7AAjJkvT2rgbepypJYePrgOWiiQx3DPsVFY1Vy9re7ie7fUkNF5axM9Tu
	 eU83EmoQ4nKID+F7Wc/rzrnVfaAeCrYr7LTsWlY765WNGmNp9y6O6lj3xpJZ7/H58t4v+
	 iKj9sfW8NpkQzmnsD2evFfVPswYhf65wFTaroDeIeDtNy10vAY3OMf4RBxIcRQi3wQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259129;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MLegkquqHrOldOrzWZh6Tw/2uD0lRMSVHq8+lJPRpb0=;
	b=K0abfSXt9/uaz/guGDBDRAKrsIC+rWmAO/xnYRo6E3fjwIAh1qBBpHh/0ZilttJd0hQa
	 IqDEZUMcq2YgFadRNVGVXfZUR/B+M8MIZG4yEl6YfVPksw+kYN5HKCjvItCMLj5ULCiNQ
	 fLouIGfMeh1IQyz7Fz1OWMo2Yt4rZPdFAX39VivT6Gk4rSQiIT7U3/Fovs5F9J1v7fAXv
	 zSmPgLOY3WPNLUpyjUJ6PCUJRkRc6jKcZk6sRpeNvaVvXLYunbA+jh389Lytc9SD3H2sl
	 YkVDc2MuA0GjWPFoxJWePV5SBQNbuq+7+0NnvRfY+0m3YFT0TumQ/yzr1HKbMXMAYOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=q7y1gh3E;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96281606A6B8;
	Mon, 14 Dec 2026 14:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96281606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=q7y1gh3E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259121;
	bh=MLegkquqHrOldOrzWZh6Tw/2uD0lRMSVHq8+lJPRpb0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=q7y1gh3EW5GqDt1KZ+PnUIVo1pcQvVB0hjb/KrtZsLT+1h/ugT8yjIkwQPa0qIYhw
	 D9wd1Q0vVkCGCdSGIZS+WcvlaO8I2JMrcIG5aqmY6T5QqgWRPxUckbDTpsjKivv/II
	 zQW6L6u/vkVxRoO0jhytubpGXEkdlLNx3b3NukZsbIMPTDuIEns8xUchxbbirK9i8I
	 bAIz+kRD/8RgGof9E36736y5sbQRUdjZfnJDxAUqj4ytUihOlbh5AifjW6n0/vBt7j
	 u+N9x0zO2y+hUHJiy9T4pzCbp3T6LZZa7bO0TAhIwam8X2jS1u53BIfF0ZNh+UVazv
	 2fJgQKetunV7w==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qP1zwwzgNC;
	Mon, 14 Dec 2026 09:38:41 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 38/58] cgroup/cpuset: Refuse a partition change that moves a deadline task
Date: Mon, 14 Dec 2026 09:38:24 -0500
Message-ID: <20261214143837.763930-23-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264205@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <3780fc85db5f7de134271a458c5d5cea71c80964.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264205@kernel.org>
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

> Should dl_tasks_keep_without() return true immediately when
> !dl_tasks_hold_bw()?

Yes, it should. The walk gives the right answer, but it costs a walk of
the cpusets under @root at each partition update, and during a hotplug
update. In v16, dl_tasks_keep_without() will return at once when no
task holds a deadline bandwidth.

> Should xcpus be subtracted from pending when
> root->partition_root_state is PRS_ROOT?

No. This case is intended, and the comment above @pending describes it.
R grows and makes its child P valid in the same write. Without @pending,
a task of R that keeps only the new CPU would keep P invalid. cpuset
would not try again after the rebuild.

The rebuild then splits the root domain of R in two. It counts the
task of R in the new root domain of CPU 3. That split has no test for
room. The
message of this patch lists it as an open case, and the cover letter
asks Juri about it.

> Does checking only part->partition_root_state == PRS_ISOLATED miss
> CPUs in gives that belong to an isolated child partition?

Yes, by reading. partition_xcpus_del() gives the parent's state to the
CPUs given back, those of descendants included. So the CPUs of an
isolated child of @part leave the default root domain too. The check
looks only at the state of @part, which is not isolated. So it does not
count these CPUs as leaving the default root domain. A task counted
there can then seem to keep a CPU there. v16 does not change the code.
In v16, the message of this patch will list this write among the cases
it leaves open.

> Can a CPU hotplug online still move a deadline task out of
> def_root_domain through this path?

Yes, by reading. The new CPU stays in the span of def_root_domain until
the rebuild at the end of the hotplug update. The check runs before that
rebuild. A task counted in def_root_domain that keeps only the new CPU
then seems to keep its root domain. The rebuild then moves the CPU to
the root domain of the top cpuset. v16 does not change this. The v16
cover letter will list it under Known limits.

> For a remote partition, does dl_tasks_keep_valid() miss intermediate
> ancestors' cpus_allowed masks when computing parent_cpus?

Yes, by reading. The message of this patch and the cover letter list
the wrong estimates as a limit. Both say that no such write is known.
The example in the review is one: the invalid partition takes its CPUs
from its parent cpuset, not from the top cpuset. v16 does not change the
code. In v16, the message of this patch will list this write among the
cases it leaves open. It will no longer say that no such write is
known.

> Is trialcs->cpus_allowed the right offer mask when cs is not a valid
> partition?

No, by reading. A valid partition below a cpuset that is not a valid
partition is a remote one. It takes its CPUs from cpuset.cpus.exclusive,
not from cpuset.cpus. So a write to cpuset.cpus can get a needless
EBUSY, and a write to cpuset.cpus.exclusive can make a remote partition
invalid with no check. In v16, the offer will be the new exclusive CPUs
of @cs for every cpuset. The CPUs that an invalid child of a member
cpuset gets will still come from the new cpuset.cpus.

> Should gone also intersect with cpu_active_mask?

Yes, by reading. effective_xcpus can hold offline CPUs. A partition left
with only offline CPUs is not "gone" here, but tasks_nocpu_error() makes
it invalid if it has tasks. Its deadline tasks then move to the root
domain of its parent with no check. In v16, gone will test only the
active CPUs offered.

> Can a write to cs invalidate a grandchild or deeper partition even
> when gone is false?

Yes, by reading. The check covers a partition that loses all its CPUs,
and the children of @cs. cpuset can also make a partition further down
invalid while its parent partition keeps CPUs. The reasons are
PERR_NOCPUS when the parent has tasks, and PERR_HKEEPING. A failed
update of a remote partition does it too. Its deadline tasks then move
to the root domain of its parent with no check. v16 does not change the
code. In v16, the message of this patch will list this write among the
cases it leaves open.

> Does running dl_tasks_keep_parts_below() when cs itself is being
> invalidated cause spurious -EBUSY errors?

Yes, by reading. When the write makes @cs invalid, dl_tasks_keep_valid()
checks @cs and the cpusets below it already. dl_tasks_keep_parts_below()
then checks the partitions below again, against the new exclusive CPUs
of @cs. In the example, these are empty, so it refuses a write that
moves no task. The outcome is a needless EBUSY. In v16,
dl_tasks_keep_parts_below() will return at once when the write makes @cs
invalid.

> Can the partition validation and dl_tasks_keep_without() checks be
> computed once per write instead of repeating them up to three times?

They can repeat. A write to cpuset.cpus is a control path, and each walk
is bounded by the cpusets and tasks below the parent. Computing them
once would mean passing results through
update_parent_effective_cpumask() and remote_cpus_update(). v16 keeps
it.

Thanks,

Mathieu
