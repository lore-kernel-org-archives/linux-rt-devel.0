Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012394;
	b=BtwQXcdOkKEjAkvt/1E1VfVWH3G18D79hkUj3q6Cx6ISeTcNYzju7DTlx1SnW0HzgNpE
	 mIaHsrBZABuU19HYLncojL5GzhCWjAK4QBZpzl1aV8mNjus7aFiq4TfeOYieTt1oQITMU
	 y9LHTbn2pKEjR10FRp8htmJa0l3855dSk6czewv9gwj+I5C9TEypPan34OomZazrab/HW
	 Ejfj8Aox9oxZ4vz8QUz/uvwO3UcWBqAKH1pWoEa2wXornZuGdEWHH4TZ+Ti+hXbxQAZfB
	 r5ZolpxcXthkAavEOjwX0adf89RbDm/g59Tz24NT4reSyK2nD/HZ1NqgXoSEJiVrtkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012394;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6tkX/cRHlmiCZpef1E3PZLySjQ5T6GHlb1VHJS6xWf8=;
	b=vP6Uj4ho2KYGjvn9lkg10jidRSO1FncHsXkXRYwG+6Pz24S0dELoGfJqwaYsTVd4RkQr
	 9OgPpFvB/2LVcgKwXal2xto//1WzXT135byav8gjesLLW4fOty1Oh9waBMvNZTaAft3ss
	 sckl3+zyWIxw0H4rapPmZl0PNjqv+lKG+O/3iyM52bVUSiFU49MyGTPjzN80yXVPsH5j6
	 kBJ4RHmObcg1LaocHXfeaqYH+l3Ks6291lVbScgXnvpGwS+LBbVXSjC5nmsgjpK0BdoWc
	 N95VhgkWlRPtIrhgYh9woylytB0oy+NtAObAaZbomLvxBYtVSnpJwsZzg5iUVPrE+FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c1fmBia+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06C7F606A31A;
	Fri, 11 Dec 2026 18:06:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c1fmBia+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F2A81F01563;
	Fri, 11 Dec 2026 18:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797012393;
	bh=6tkX/cRHlmiCZpef1E3PZLySjQ5T6GHlb1VHJS6xWf8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c1fmBia+UfU+RwPnFFmHDNuKjOZwXCB5Xx52DjSTBxoaH91DF6018zjWuiHdiJSPJ
	 IiivfOR5dlgDM/HQ9oIQuEy8E5TUnrVmh/jo9GeqOP6OjH36QjV9SHOyeoMbKPPhw+
	 K64ehLYBTQbej6fckl3TEAD35nYKapfYyzw1IO1HPtZy6vg5yPUCPCj6pSGpucqP7N
	 vLYqKVfuHw5lbOz4kksFr1/Gzjjc6KYFckaif7EmHFa9ZlSEqZ0zerhWW04kGT2ViE
	 WWr1LRbCNnVvx6iYO0nNfQ3gVVPUoPSGvoxVrHsZ1ttIpqf/o1kvDgAUj9vNIgPXy6
	 fesJQ8AEXBjSA==
Message-ID: <sashiko-outbox-264213@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 45/58] sched/deadline: Throttle a task enqueued with
 no runtime
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <206c296305a9d677675ec9bb8fb0b8f0b5cc967c.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <206c296305a9d677675ec9bb8fb0b8f0b5cc967c.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 18:06:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched/deadline: missing trace_sched_dl_throttle_tp() in
  enqueue_dl_entity()
--

commit ef57d5096f042acabe8f5afa190f8f0e829b5c98
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Throttle a task enqueued with no runtime

This commit throttles a SCHED_DEADLINE task in enqueue_dl_entity() when it
is enqueued with non-positive remaining runtime, so it waits for
replenishment instead of running until the next tick.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index 0a34a552b8ceb..f26494ca7ffc0 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c
> @@ -2962,6 +2962,22 @@ enqueue_dl_entity(struct sched_dl_entity *dl_se, i=
nt flags)
>  		setup_new_dl_entity(dl_se);
>  	}
> =20
> +	/*
> +	 * A task can be enqueued with no runtime left before its deadline,
> +	 * for example when update_dl_revised_wakeup() leaves it none at a
> +	 * wakeup just before that deadline. It would run until the next
> +	 * tick. Throttle it now, as update_curr_dl_se() would.
> +	 */
> +	if (!dl_server(dl_se) && !is_dl_boosted(dl_se) &&
> +	    !dl_entity_is_special(dl_se) && dl_se->dl_runtime &&
> +	    !dl_se->dl_throttled && dl_se->runtime <=3D 0) {
> +		struct rq *rq =3D rq_of_dl_se(dl_se);
> +
> +		dl_se->dl_throttled =3D 1;
> +		if (task_current_donor(rq, dl_task_of(dl_se)))
> +			resched_curr(rq);
> +	}

[Severity: Medium]
Should this path emit trace_sched_dl_throttle_tp() when throttling dl_se,
as dl_check_constrained_dl() and update_curr_dl_se() do?

During wakeup, ttwu_do_activate() runs enqueue_dl_entity() before
ttwu_do_wakeup() emits trace_sched_wakeup().  When a constrained task wakes
just before its deadline and update_dl_revised_wakeup() sets runtime to 0,
dl_se is throttled until dl_next_period() without the throttle tracepoint.

With CONFIG_RV_MON_NOMISS enabled, the nomiss RV monitor misses the move
from sleeping_nomiss to throttled_nomiss.  The following sched_wakeup
transitions it to ready_nomiss and arms its deadline timer, which then
fires a false-positive deadline miss while the task is throttled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D45
