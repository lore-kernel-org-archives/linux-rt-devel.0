Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609710;
	b=vV7AC85+rc30ftX5mUiR5KjGAGJFr0n07LS5iXyooAAU6RcX1fYkw2IbSbpOQsdIEDBd
	 1Ps7NrzekubrBH+SiQkp8vObuETpiNYIEEz/tb8iEz/UXPRUdlZ5EZhv9TEybXIGkegFh
	 43KCrF7J/DjSA1I1G/TW5q47FeUybVVnRGEJ0TsMDAhDC6IKrHr4+0SAIW7YYDtursHgb
	 3+0fBlPmyikO9o2fHbGObyArIJWibXlSNS/Dy3EcO7mpfCAgi/v0k6r8VJ5hKmr9L8HzW
	 q9/QwZE9s53+aa1deXssxgZlZB5SIAD1b1NqD/+/QeydVQmIiWZSoKaI5UKVuoTPy+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609710;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B/0HN7RKKtvn98K3m/dbQuZ303rTK1ACWO+sx/Si5Pw=;
	b=DLk1SWeIQPSQwyRxJybRFPU2lu5gtjaaK6Hdxmf1Fqrgd/bX0PFJu3QwPiICpu4bQJUf
	 XnCDCV6r7ffMLiWo1B1JFXahD/TnrFcdcHnPKBViVXzpsKW2BC3E4+SpPfqFnARgsL80t
	 mv9vK3bMOQV8ORC2zUqHHMqz7IUGtZwhB3BeHJ1hXpSI9TxFJrqH+RSvCUmicPCT9snuA
	 vUgsG+bSNNzBxM9udz0tQLziO7UADhnkHa8nFSFZQ10EGzHvzMOeROrgVoPxrc7fEqb91
	 HKCfuInlFXnpFzUI3bXlIsgxTqfZJrVKgNg3x7VY+ovpUNJS50E8xbb4ksnmjB1DgPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9g3wBtV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D7D606A32D;
	Fri, 18 Dec 2026 16:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9g3wBtV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 635091F000DB;
	Fri, 18 Dec 2026 16:01:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609710;
	bh=B/0HN7RKKtvn98K3m/dbQuZ303rTK1ACWO+sx/Si5Pw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E9g3wBtVYC0Qann6nzKlsJt/hJqtz5b9c0fuGoZ1d7fOklnoAuOB1zE0Fd6g2UUEK
	 S/Q5c8UI6JlLYQMwCO+qdWnYSp3o/0Nx71Slx+dY0+yFOnW/enCIGAgSVXmZrUPvvT
	 yaLVrYxv/AnA20ax5yu8yZ4qn3BccxzLnE2y1xTAAy/nlHz15rt9oYOH4o3FnuR4Tn
	 +eLAs7i1RihG2MpZHQ2DCEgNh7Rxj6+z7RT4IecY9q7o2XLiZJS+IBUBJku5E+2n48
	 cNJss6tAKFvzQhpp3GP4yYV4AsspACpra3FXgRVse93mrr7rO6aS1iolHrHn4oAp1Y
	 u2H2gra1zqvDA==
Message-ID: <sashiko-outbox-278130@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 05/17] sched/deadline: Do not refill a task whose
 timer was armed again
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <ba3172bdd5f8cedbe0dfa9a674bb650b1db5972f.1797608828.git.mathieu.desnoyers@efficios.com>
References: <cover.1797608828.git.mathieu.desnoyers@efficios.com>
 <ba3172bdd5f8cedbe0dfa9a674bb650b1db5972f.1797608828.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 18 Dec 2026 16:01:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched/deadline: start_dl_timer() skips reprogramming stale
  queued dl_timer
--

commit 91139f02489f4a6156e0ee78d9a096dbad768c06
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Do not refill a task whose timer was armed again

This commit returns early from dl_task_timer() if the timer is queued
again when the handler acquires task_rq_lock(), and updates the comment
in enqueue_task_dl() accordingly.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index 17256b5c431a6..7a9deb9a755d5 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c
> @@ -1346,6 +1346,14 @@ static enum hrtimer_restart dl_task_timer(struct h=
rtimer *timer)
>  	p =3D dl_task_of(dl_se);
>  	rq =3D task_rq_lock(p, &rf);
> =20
> +	/*
> +	 * The timer was armed again while this handler waited for the rq
> +	 * lock: the task ran and was throttled again. A refill now would come
> +	 * before its next period. Leave the task to the new expiry.
> +	 */
> +	if (hrtimer_is_queued(timer))
> +		goto unlock;

[Severity: Medium]
Can a task still be replenished before its next period if it goes through
two PI-boost and throttle cycles while dl_task_timer() waits for the rq
lock?

hrtimer_try_to_cancel() refuses to dequeue a queued timer whenever
hrtimer_callback_running(timer) is true, and start_dl_timer() skips
hrtimer_start() when hrtimer_is_queued(timer) is already set:

CPU0                                    CPU1
__run_hrtimer() [T1]
  dl_task_timer()
    task_rq_lock() [waits]
                                        enqueue_task_dl() [boost #1]
                                          cancel_replenish_timer() -> -1
                                          dl_throttled =3D 0
                                        ... throttled for T2 ...
                                        start_dl_timer(T2)
                                          hrtimer_start(T2)
                                        enqueue_task_dl() [boost #2]
                                          cancel_replenish_timer() -> -1
                                            (T2 stays queued)
                                          dl_throttled =3D 0
                                        ... throttled for T3 ...
                                        start_dl_timer(T3)
                                          hrtimer_is_queued() =3D=3D true
                                          (skips reprogram) <-- stale T2
    task_rq_lock() [acquired]
    hrtimer_is_queued() -> unlock
...
__run_hrtimer() [T2 < T3]
  dl_task_timer()
    replenishes p early                 <-- exceeds bandwidth

Skipping the refill in the first callback leaves the uncancelled T2 expiry
armed, so the task wakes up before T3 and exceeds its reserved bandwidth.

Reprogramming the timer in start_dl_timer() even when hrtimer_is_queued()
is true, while taking get_task_struct() only when it is not queued, would
keep the expiry aligned with the latest period.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797608828.gi=
t.mathieu.desnoyers@efficios.com?part=3D5
