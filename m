Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260593;
	b=49QFZFbIKfpHxVcnNmHStOrXPZ8CVGSXVzgM+uLLwz4kOrmo91dP2ZeuqLhRA/MfZRTO
	 TnSCaj7PIdlFAdyoe/BsTqxKdVOmTXMxm9gzxeW+oYZouqmRioYc0H8bBiSVQK4B+SkPB
	 ZWch0Dl1v6h/7i/76UdaZ2CWbU0vk+KmRDkOUU9W1eIZgPAK1UJxgNNTSfu0ObviAeEbi
	 DiQosVE7mqbCtuGcckVn1cexH4pJFsCEPze+l/xEqfbhR1eZHrCd+Xr/6PLL7qjKXB8Ka
	 VpILJOCz5MEkT47Ye3zkLNwigoZEga1s4HAaEakwBK/7RLlmdinY9X62fgUFTXHESTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260593;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gf2byeilT8NtP3KjFNy9RliaxIBKzsJ5CO/IKBbdADs=;
	b=lgPQCM0XWMPpUPJbip8JTE11JEBaPLyj13SsX1EfqlcwWZ8q7SdHYMfaNNsBhWLMpsC+
	 YuJJx2QIJaAWCv0GeJIFSD5KOcTcrLvjO2/sMKCo6EVtCC/vlN5POz35wF8xMfP2paqvd
	 BLRRa73PCCb9i9n7J4qPXZ6EBdd6Ne1ua5HjyAdt+5wEMDD6wo0DpMxRkh0dSwfHap8ou
	 HgfSPWGCMEzckFKLPmvaw03/n0UJENHNsuwcVCotEunN8RpeSLcevtAAP5ITqv7h8bVya
	 ti0hKZwchZ0proan8SoxBDUjIkDyT2Cl428SQ8oKLZbRqsp7eShyACv16+JNQUkVSUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqcwmNZ+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC7E9606A329;
	Mon, 14 Dec 2026 15:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqcwmNZ+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DF3B1F00936;
	Mon, 14 Dec 2026 15:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260593;
	bh=gf2byeilT8NtP3KjFNy9RliaxIBKzsJ5CO/IKBbdADs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DqcwmNZ+6YbZFY/4Ycv3RaC5rE9gQPWV08Z9MT+1JZ/Dixf7KjSxUScuR5ugtEuz9
	 x45ZN+35MnAhCozarkJn6B3wxBt1+W/27AWstQaK/8/G35KrS+FJvejIdTdSYlmtO7
	 MW91grFf6vfHuOqgl98mHKfJ5Wg4a7gQZsx4crVnUnNzfaXG085SD22TnkyVKlzzbB
	 BFOKHDmC+U6HxJJWGkNXYWoaPMH+TMRJ203ii5ufpVt+WBT9Bz7mwvBNlKmsz3kyqh
	 0h5MhFSv3u0RY2teWC9ORchC9gv8de4BfvGswTHj1VwdCl7GrFPHcom9Unji44fOzo
	 afGM2fcPKBtpQ==
Message-ID: <sashiko-outbox-268802@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 03/58] sched/deadline: Replenish a throttled task
 boosted while asleep
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <c6ffd05c6ca4b6bff30d147de25b0b923be7efa5.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <c6ffd05c6ca4b6bff30d147de25b0b923be7efa5.1797258820.git.mathieu.desnoyers@efficios.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 15:03:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched/deadline: dl_task_timer() repays pre-boost overrun with
  donor params
--

commit 68f2d5291857c9130d31e12242a4d881a45c4f8d
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Replenish a throttled task boosted while asleep

This commit changes dl_task_timer() to skip replenishment for a boosted
task only when it is queued, and to return early if the timer was
re-armed while waiting for the rq lock.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index e02f117b214f6..67dd22e5061b8 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c

[ ... ]

> @@ -1363,10 +1371,12 @@ static enum hrtimer_restart dl_task_timer(struct =
hrtimer *timer)
>  	}
> =20
>  	/*
> -	 * The task might have been boosted by someone else and might be in the
> -	 * boosting/deboosting path, its not throttled.
> +	 * A boost overrides the throttle. enqueue_task_dl() lifts it when a
> +	 * boosted task is enqueued, so a queued task needs nothing here. A
> +	 * sleeping task can be boosted and deboosted before it wakes up.
> +	 * Nothing would lift its throttle then, so replenish it below.
>  	 */
> -	if (is_dl_boosted(dl_se))
> +	if (is_dl_boosted(dl_se) && task_on_rq_queued(p))
>  		goto unlock;
> =20
>  	/*

[Severity: Medium]
Can falling through to replenish_dl_entity() here repay a sleeping task's
pre-boost overrun using the donor's parameters and postpone its deadline?

A sleeping boosted task with dl_throttled set accumulated its negative
runtime on its own reservation before the boost.  When dl_task_timer()
calls replenish_dl_entity() while the task is boosted by a donor with a
smaller dl_runtime and dl_period, the repayment loop uses pi_of(dl_se):

kernel/sched/deadline.c:replenish_dl_entity() {
	...
	while (dl_se->runtime <=3D 0) {
		dl_se->deadline +=3D period;
		dl_se->runtime +=3D runtime;
	}
	...
}

Each iteration advances dl_se->deadline by the donor's period, pushing it
far into the future.  When the task wakes up still boosted,
update_dl_entity() sees no overflow and skips replenish_dl_new_period(),
causing priority inversion with that postponed deadline.

Previously dl_task_timer() skipped the task and wakeup called
replenish_dl_new_period() directly.  This regression also lets a large
pre-boost overrun spin in that loop in hardirq context under rq->lock
when the donor's dl_runtime is small.

If the donor instead times out and deboosts the task before wakeup, the
task wakes with a small donor-sized runtime slice and the postponed
deadline, leaving it throttled until then once that slice is spent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D3
