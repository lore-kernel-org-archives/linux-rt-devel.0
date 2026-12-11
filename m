Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010021;
	b=1w5oF+vgqTfVOAdlG9MwIRbW6c/7zuBI7bN67zD5aU4nNR5OfEAxjQsXByDPeORSzHN+
	 BVXK3STgxCYRy6E6FUGZxG3HTLvvd/QQi6kYoeCJlKNwfO8HRPbmyLMPeKeTOZ4YFIia7
	 GVk5iHNHggCEyPosXwgY3YDR0/yK6PVWQKoHt0ycCQd4ppj8rXDI2ikS1D91KIPvnn5wP
	 sA5yAADiPZ9cnxbX2qoHsd+EGZ2LCI8m3/btEIn7ynZS1bwwi2J8uDrX0pCsx07kfC4nc
	 nfWdzbGNe2cSDqL6ZjPxFto/L9XG3t5krSGLqYAygY9MDHGEUOhlun7zWsWSk8Wh1ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010021;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p9Jtq2qwTvPsPhJw0i1wztCcd7t3nFLrIt2zes23XTw=;
	b=BY9C0SNT1x4XQKLgPa0+hJDcHWtoaiX7C/Xw4WUWMaPB1pA2I7GMc1WYWNAcYmNMpDWM
	 xHmEV95ZcwuTkzvYWqirkjE0id5VuB5OpTLpIoyvekpWsLux1Ha5mGsSCkknR5GI99ZIA
	 ExbF8xeHuOrEQhK1XuhL0ET8YwsKLtg5Gt52dLptVpP+2Uxmn8LfkTbcxhNa9yRXvBlzT
	 siDlCyPt80XkZzYRfMDJEDEWtBRcHYxqWevqg53BsBaG+EmapTsqIEKbKR1dw3da3Kj1p
	 9UttLgUO+txvtn8k/raRrgTZvtY7EYoiva9QYfQPRELvLIzAcz3xXMqONUjAmFBMPhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tjy444Kt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55190606A31A;
	Fri, 11 Dec 2026 17:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tjy444Kt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC17B1F01562;
	Fri, 11 Dec 2026 17:27:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010021;
	bh=p9Jtq2qwTvPsPhJw0i1wztCcd7t3nFLrIt2zes23XTw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tjy444KtuX66hw3+01Kp6KiE3miHWuKUx3L1Vk1BjE4evrUBwYi8pLUXCHmdwX5KD
	 rUfC5N4263p3y1BjKFv4yYkv3waZpgwwPBGUJMU76UFkdG9aKpu5tnZIl3h8aTGf0q
	 apOUleRNVoysw/yCw9zxHyu5M3egt8xlgkF/M+KKj9FvB/twiIIVM/T0+in7icZbBY
	 hoBuVMg2O1NY5OV9BHzeFhE/CHWzhX+W7+oSN5puxPD+ID8Vnbh4QV5kK/lnA6itL7
	 VgopxwtrjuwcyrNH8QB7fWK2pF1JoZbl7aMU483fV1dORxSq8Q3BCoc3+abZ1h0I43
	 wI7r/POSJ9OzA==
Message-ID: <sashiko-outbox-264117@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 03/58] sched/deadline: Replenish a throttled task
 boosted while asleep
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <7dc9934e315c844659d5e53c301795679248670b.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <7dc9934e315c844659d5e53c301795679248670b.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 17:27:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched/deadline: dl_task_timer() repays pre-boost overrun with
  donor params
--

commit 359f6c441a3219a94b781901305952a9d4900539
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Replenish a throttled task boosted while asleep

This commit changes dl_task_timer() to return early for a boosted task
only when it is queued on the runqueue, allowing a sleeping boosted task
to be replenished.  It also returns early if the timer was re-armed
while waiting for the runqueue lock.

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

[Severity: Medium]
Can falling through to replenish_dl_entity() here push a boosted task's
deadline far into the future when repaying its pre-boost overrun with a
smaller donor's parameters?

If a SCHED_DEADLINE rt_mutex owner overruns its reservation and blocks
with negative dl_se->runtime, then is boosted while asleep by an urgent
waiter with a smaller dl_runtime and dl_period, dl_task_timer() now
calls replenish_dl_entity() on the sleeping owner:

kernel/sched/deadline.c:replenish_dl_entity() {
	...
	while (dl_se->runtime <=3D 0) {
		dl_se->deadline +=3D period;
		dl_se->runtime +=3D runtime;
	}
	...
}

Because replenish_dl_entity() reads runtime and period from pi_of(dl_se),
it repays the owner's pre-boost negative runtime in the donor's smaller
increments, pushing dl_se->deadline multiple donor periods forward.

When the owner wakes while still boosted, update_dl_entity() sees a
future deadline that does not overflow the donor's bandwidth and runs
the task with that postponed deadline instead of the donor's urgent one,
causing priority inversion.

If the owner's overrun is large and the donor's dl_runtime is small,
this loop can also run for many iterations in hardirq context under
rq->lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D3
