Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267193;
	b=ACEF5Rm4sUgSF7Zk8rft76bAp3MEfo1sGzIRUKsQE2gbf/0M7FdSKKhH49d8sqr0zdsi
	 uXezCSuB1C7s6TRvQV1TxEC2eFPoTeLhb2XqLUn3l5JfixzAoJ0SlGmB9Frgrfm0qt9at
	 ssNRDkRLZmtdVKOSFC/e2xjOGYjiQaXu7LSG5nvhYrdvBjSZPSMq6WMrX+2MUvEXGrlxq
	 qt+3IjaYhLEdCpgx8dgURNS6+vLo7S8DtDGL34MFDKo8ZdTI3XuG5Fr3kjOheg08uOBGX
	 Rj6S/bRm6yGx3XeFKwB8kywDCJOI6GUPMdh8EjfDFdzISy7cMKj+Wj1h9lqQEqnVYRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267193;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cnSyGz164kuiPj+S7JFS3LL25zLeEZBspuByWkS6PBs=;
	b=pb+4Kakpni9DX6uG6MGdR8RONWMdmIsWzl19p0pN17vmy7aHXYExYsmQ6ER+5Gnf+zlR
	 kKjDcPgpEeIastEMAKJzi0s219xqk6RuQVv8sr+7aujNwRjfNQunKYQxEo4mtCvsYgu3n
	 N/aquDAWxiyhF0ijcEF8KWWAb/42IeiPT15Z/+5lOZwc3TDbS3KErSQYuMQnbeE58Lp2u
	 oguclIgTFhvoGm4Sl7bPsRfG62OdjjksdN0UGjYSx0LxqaLyOTlkCIDgnhIsmPmzT62W4
	 Um1larPscTOg0oaj0CLDbac37pLqmJjn/y4sDXwZeBD0v1BU5UhaNoQvAPHOHTlsKaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4TZdQ8L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57877606A336;
	Mon, 14 Dec 2026 16:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4TZdQ8L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A49911F0156A;
	Mon, 14 Dec 2026 16:53:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267192;
	bh=cnSyGz164kuiPj+S7JFS3LL25zLeEZBspuByWkS6PBs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j4TZdQ8L7zPFoSPMRKrMxNW+XHDfXYz4hiyKfSGQrn7NcFrgierq9YY8twiyAGBXL
	 REReCOnf7riouOTsS+GjcfoS/I6IJrrf0hWDkzHHQ3fqzogJTw6worTx0GvG7liIqt
	 l5QhXCgHQdIZjyMNfFBx9LYqImDVw/qrMW1pM5J0XEKoLLXe6Gj/et6T9hWISv4eIq
	 K718fRqceoqo2vmgf4x3f+RwP28e4G5RYBRzPHjT89+Lxm3jzD+9v0TFVGMogPcXnw
	 fucBgdiduGbPGs/tKYpp1KtseWhaX9N0eS8RF7oLqeFVwgmOifF0/z1rbXO7xu222j
	 dbAVfm44RoUzw==
Message-ID: <sashiko-outbox-269061@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 41/58] sched/deadline: Cancel the replenishment
 timer with the parameters
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <137d95b9231ae392e40b8c1c32763681b6bd442f.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <137d95b9231ae392e40b8c1c32763681b6bd442f.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 16:53:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched/deadline: cancel_replenish_timer() skips re-armed
  running dl_timer
--

commit a5eed3c5fff27d5a138392970d4831fa90dbf9a6
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Cancel the replenishment timer with the parameters

This patch cancels dl_se->dl_timer before clearing a task's deadline
parameters in task_non_contending() and inactive_task_timer().

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index eb19aa4de2abd..c50139eafa803 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c
> @@ -815,6 +815,7 @@ static void task_non_contending(struct sched_dl_entit=
y *dl_se, bool dl_task)
>  				if (dl_task && READ_ONCE(p->__state) =3D=3D TASK_DEAD)
>  					sub_rq_bw(dl_se, &rq->dl);
>  				dl_task_release_bw(p);
> +				cancel_replenish_timer(dl_se);
>  				dl_release_params(dl_se);
>  			}
>  		}
> @@ -2677,6 +2678,7 @@ static enum hrtimer_restart inactive_task_timer(str=
uct hrtimer *timer)
>  		}
> =20
>  		dl_task_release_bw(p);
> +		cancel_replenish_timer(dl_se);
>  		dl_release_params(dl_se);
> =20
>  		goto unlock;

[Severity: Medium]
Can cancel_replenish_timer() leave dl_se->dl_timer queued when an earlier
dl_task_timer() callback is still running on another CPU?

start_dl_timer() only checks !hrtimer_is_queued(timer), so a task can
re-arm dl_timer while a previous dl_task_timer() invocation still has
base->running set.  When task_non_contending() or inactive_task_timer()
then calls cancel_replenish_timer() -> hrtimer_try_to_cancel(),
hrtimer_callback_running(timer) is true, so hrtimer_try_to_cancel() skips
remove_hrtimer() and returns -1.

CPU0                              CPU1
                                  __run_hrtimer()
                                    base->running =3D timer
                                    __remove_hrtimer() /* is_queued =3D 0 */
                                    dl_task_timer()
                                      ...
                                      task_rq_unlock()
start_dl_timer()
  !hrtimer_is_queued() -> true
  hrtimer_start(timer, T2)
task_non_contending()
  cancel_replenish_timer()
    hrtimer_try_to_cancel() -> -1  <-- still running, not dequeued
  dl_release_params()
                                    base->running =3D NULL
                                    /* T2 stays queued */

If CPU1's dl_task_timer() had not yet taken task_rq_lock(), it sees
hrtimer_is_queued(timer) and exits without removing T2 either.

The stale dl_timer then survives dl_release_params().  If the task
re-enters SCHED_DEADLINE and throttles before T2 fires, start_dl_timer()
sees it queued and skips reprogramming it, leaving the same early or
delayed replenishment bug this patch aims to fix.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D41
