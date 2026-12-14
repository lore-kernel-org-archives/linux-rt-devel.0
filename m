Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259129;
	b=vre5hSfDyV0ZUOdgYowWaG7hJXnoYrM+4rgD4JtB1RIFlr05CnQsHA/rQUd0lAIEDfTh
	 DvLM1+9qplYs3H7A6DL/br+3jtGqJzSaf64J6Mya7rYHm+QlHaf0F9lE8RLnCRuiNCrI7
	 Ml8PTU5VwXIzmugea37jghms+3o4Zzbrfl2wI9tnBDYVqr7naOPY7SAwnpPsR6Cqozubq
	 YuUxXwmtBUOG/nlAeeyJcWFaun3GMsgB61ndjNq5xMUMqFot+gQgHetmkRLn6WWCpzT96
	 jVGFvVHTobTU37fC4ErL1DX20hfdOtJEQz/1tPfCm6HRiRZygBDaG6NPejaEvtgRmJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259129;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1sLuKEEmdND08EfLNpQCmEj6UV7B7qeTPDWR9Mp4xN8=;
	b=Cp+hJX3rZBhsZ8xPJ5rnCE58M375U5BTlubflDBYWsKiTRLSgTmizs7BKVMYoZAsUnoy
	 QZZ3wT5BrAl69yTHoOSJ1FkRGm9+R4k8MtwpJzCkhMbA7JM5FInxUIpHrYXFDCCiP61Al
	 ka50OSFis/NwsfsrcrDlBv+nCjMW7Y+6RwOczgv0Ua1qywfWxmaLa5drW/8whf9uckfhK
	 AA0r1ghQ9C1gkFdYcwQv2udOMj6YDuNmACsZDgNMBqsFMqqB4N4Mabm2n79fBH6nhxFVo
	 W8ps4CYyeJR7g6ik86Lin7TZaOKUderiLuwU6D8ICdir1EzL1Ytf8XiTuSWaVmuq3QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=kNkk2Fh4;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB2FA60A2618;
	Mon, 14 Dec 2026 14:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB2FA60A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=kNkk2Fh4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259121;
	bh=1sLuKEEmdND08EfLNpQCmEj6UV7B7qeTPDWR9Mp4xN8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=kNkk2Fh4LzwK6lognjL/Xq+JU3hrinTgJWU4DUt0bq2iDNmfWCXul7i8DzAzQ26yM
	 VYAuM33+cdybiMaTBThj0tFeeIq3MNg4ExQ6XSfFI5wlbVInM1GZnX6dqlhQl6GExf
	 hKQnZfuz0ervU2bkHB+rigHnXK3WXtmOA2O1+gl9WeR8e9xkgmUuqIh8xQHDNJKaSk
	 f8dl+VoubEuzTCVaIhbG0C97xrmnEeZaJ86TLFm2wwNIOmWR1oy9uRPYZh9EgIqpG+
	 t5Z6o3xOJQ/VXdeNO4E8Nu8mP1ZmDETg36bU5w+kUZcPFPJUlWdRpJq+X3E2LjqWa9
	 ZwB9yBRNbQxuA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qP6FRszgLZ;
	Mon, 14 Dec 2026 09:38:41 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 48/58] sched/deadline: Keep the debt of a task across a change of parameters
Date: Mon, 14 Dec 2026 09:38:29 -0500
Message-ID: <20261214143837.763930-28-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264277@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <5a2e77518adb6184d703f93c08f0a3a5fe5d31bd.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264277@kernel.org>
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

> Can replenish_dl_entity() advancing period_start and deadline for a
> departed constrained task cause it to be throttled for an extra
> unused period if it later re-enters SCHED_DEADLINE?

Yes, by reading. dl_task_timer() refills a departed throttled task and
moves its period to the next one. The release at the 0-lag time then
keeps that deadline. A task that comes back before that deadline has no
runtime. It waits until the end of a period it never ran in. The
message of patch 9 and the cover letter list the same outcome from
another cause. There, the task reaches its 0-lag time before its
deadline. Only the task itself is affected. v16 does not change this.
The v16 cover letter will add this cause to the limit of patch 9.

> Can mul_u64_u64_div_u64(*runtime, old_period, old_runtime) overflow
> 64 bits and trigger a divide-error trap (#DE) on x86-64?

Yes. A replenishment during a boost gives the task the dl_runtime of its
donor. A deboost of a queued task does not cap it. So the runtime left
can exceed old_runtime at the next sched_setattr(). With the default
sched_deadline_period_max_us, the quotient fits in 64 bits. With a
raised limit, it can overflow and trap.

In v16, dl_setattr_place() will cap the runtime at old_runtime in that
product. A runtime above old_runtime means no debt. The cap gives the
same result: the 0-lag time is then the start of the period.

> Can advancing next here without re-applying the DL_SETATTR_WAIT_MAX
> cap wrap ktime_t in start_dl_timer() and drop the task's debt?

Yes, after many changes. The message of this patch and the cover letter
list the unbounded delay. A task that changes its constrained
dl_deadline back and forth moves its next period later each time. With
the default period limit, about 2^31 pairs of changes make the timer
wrap. The WARN_ON_ONCE() in dl_setattr_period() then fires, and the
task gets its runtime back.

In v16, dl_setattr_place() will cap the next period at now +
DL_SETATTR_WAIT_MAX after these steps, and the end of the job with it.
Repeated changes then cannot make the timer wrap. zerolag is not capped
in v16. The start of the period stays within DL_SETATTR_WAIT_MAX, 2^62
ns, of now. The term of a negative runtime is capped at 2^62 ns too.
The sum can wrap only if an overrun, scaled by old_period / old_runtime,
reaches 2^62 ns. With the default limits, that takes an overrun of
about 18 minutes.

> If a sleeping task carrying debt is updated here and then PI-boosted
> before waking up, does zeroing *runtime with a debt-delayed future
> deadline leave it unreplenished on wakeup?

Yes. The cover letter asks Juri about this case for patch 9. A boost
that starts while the task sleeps leaves the task's own deadline in
place. The task is then queued with that deadline, not with the
deadline of its donor. Here the deadline comes from the debt rule of
this patch, not from a departure. v16 does not change this. The v16
cover letter will name this case in the question to Juri on patch 9.

> When dl_setattr_period() unthrottles a queued, non-running task
> here, does the caller miss push balancing and a reschedule when the
> new deadline equals old_deadline?

In part, by reading. The new period starts at now, so the new deadline
equals the old one only by chance. With a new deadline,
prio_changed_dl() reschedules the CPU when the task should preempt. But
nothing pushes the task to another CPU. A replenishment in
rt_mutex_setprio() has the same gap on tip sched/core. The task waits
for a schedule on its CPU, or for a pull. v16 keeps it.

> Does overloading dl_se->dl_new_params to represent both a
> pre-existing pending check and a timing change in this call cause
> bogus period fitting and stale flag retention?

Yes, except for the release case. A flag still pending from an earlier
return to the class makes a sched_setattr() with the same parameters
fit the period of a sleeping task. The task then waits for its 0-lag
time instead of keeping its runtime left.

The boosted case holds too. A task deboosted while asleep keeps the
flag. A second sched_setattr() then fits a period that the first change
never fitted, with the parameters of the first change as the old ones.
For a task blocked on an rt_mutex, dl_check_blocked_params() then checks
the fitted period. That check rounds as in the question on patch 43, and
can drop the debt.

The release case does not happen: dl_release_params() calls
__dl_clear_params(), which clears the flag. dl_setattr_period() then
returns at once with an old_runtime of 0.

In each case, only the task itself is affected. v16 keeps it.

> Does ENQUEUE_CLASS in enqueue_dl_entity() still invoke
> update_dl_entity() on a runnable task re-entering SCHED_DEADLINE
> with new parameters, defeating __setparam_dl() clearing
> dl_new_params?

Yes. This is the case of the question on patch 43. In v16,
enqueue_dl_entity() will run that check on dl_new_params alone, and drop
ENQUEUE_CLASS from the condition.

Thanks,

Mathieu
