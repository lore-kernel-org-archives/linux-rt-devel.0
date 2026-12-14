Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269384;
	b=PXXpm5CLynL1A0ShzFMI3y32g1VqWj+Vsg8Sef0LlJXTlSWRK2Xaf73BadyZCVJAkDlt
	 oKCuNB4A39o/BSy9RPz3aCdvV+0RzF5w3K3jUQXIi+NHCDFJUT5q+u1OB8WRWv2pjCdGI
	 oGqiUVhBu83QCLQ/s8va275dtS/nk/gbiYZfbzDLJvvywNZOnS4FQHiCLVpGu/Di3+dLy
	 ts+fQ+zg1O0nE9hQ8xiEtBkxSxde05+zYZB8d0LPa+QCPnvrreQFGO6vdqS72zg39a4AR
	 sszAihEdUDDr2J+r+pBWw60cHzd/StkfoRTS1Pjd7BF+i/Ji3V74JKB0y8FvwYS/wbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269384;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i6OvAUbt/w/AofwkXirpAPaJ+x8xsr/3IMMEOABuB0w=;
	b=2M82aqtupvJPsurSkr4OZ/nzdjdDe9G8ajzxYxBroUz9aelWnnqFp6Jv+9s+owr4bZNz
	 FlM416yj1jLK7Et9bJ00SNP1IYs+jcXUaqZXp+bRO+daTHzZs+gpZBNa2xvL3LBjA6TxH
	 +CI8naCWAdEi61PjaMgEMniojK/Gqd/zIAl4rP1TI5nNC3TRZ5kQos44xnGpdHCgZ+Yxx
	 ItmXAlNpKNDQzFxpwOpcgPlDja9z3yGsovg+uJQ/QrCEdEX598q3Zqd3HFpOFYsRWjnat
	 Hhkg8q85plVxTB+EIG6gmBW2T2c9AowaPPtUX6ul4yMoBhO0l8/fDLGfL2X2wEx/Aiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qr7a2dF4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3527A606A31D;
	Mon, 14 Dec 2026 17:29:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qr7a2dF4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C53AF1F01564;
	Mon, 14 Dec 2026 17:29:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269384;
	bh=i6OvAUbt/w/AofwkXirpAPaJ+x8xsr/3IMMEOABuB0w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qr7a2dF4H7TjgvwR3VViHAFrvS9g25tYDR6WupOu4r3xi4cAEzIfl/wcJnlElfKx4
	 bXmWzpnuZoa/DaLBMLvBkj5AkJgzPAQrxnjrQmiKDImjREYLwGB1o4E9FJKGLx4sRI
	 YhJSv4SRygxyAveh3g9CVfu1asf1dCKsOO2ag0DFmy7VY5qFfn3unSrQCid+fWRxmG
	 KneUrmiiCvwJOyyUGYbAiPXufZSSxwSfEjsi/eo2+JI4B3jX6LSXTDDOVhGH9DVbgN
	 WPBEaNfkeiYLZJQ1NTGBaukJzhUDS6XYPQq61WujWdWeJEKzD2LiseN85RdywwMus/
	 x8wd1wJie7CUQ==
Message-ID: <sashiko-outbox-269153@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 54/58] sched/deadline: Count a task that departs as
 its CPU goes offline
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <c16a2707cd7d1ca048663264b1896fd46eed2b28.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <c16a2707cd7d1ca048663264b1896fd46eed2b28.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 17:29:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched/deadline: race miscounts unhashed task dying in
  dl_clear_root_domains()
--

commit ca4b1d7d64643e17df6a0c3d46c4fcc503b1dd6d
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Count a task that departs as its CPU goes offline

This commit marks deadline tasks that depart during a sched-domain rebuild
in dl_bw_skip_gen so dl_clear_root_domains() counts them on the CPU the
task-list walk would pick rather than relying on their recorded dl_bw_cpu.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index 9890d2bb8abd0..a9b8e9f3bcc3e 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c

[ ... ]

> @@ -4976,15 +5011,25 @@ static void dl_clear_root_domains(void)
>  				goto left_out;
>  			goto count;
>  		}
> +		/*
> +		 * Count a task marked through dl_bw_skip_gen on the CPU the
> +		 * walk would pick. dl_task_depart() or dl_task_undepart()
> +		 * marked it while the sched domains were rebuilt. It was in
> +		 * the class then, so it ran on a CPU of its mask. The mask is
> +		 * read without the locks of the task, as above.
> +		 */
> +		if (dl_se->dl_bw_skip_gen =3D=3D dl_bw_gen) {
> +			cpu =3D data_race(dl_task_count_cpu(p));
> +			if (cpu >=3D nr_cpu_ids)
> +				goto left_out;
> +			goto count;
> +		}
>  		/*
>  		 * Skip bandwidth that an earlier rebuild dropped. It is not
>  		 * counted now, and its release removes nothing
> -		 * (dl_task_release_bw()). Count it anyway if
> -		 * dl_task_undepart() asked for it through dl_bw_skip_gen: a
> -		 * boost brought an exited task back into the class.
> +		 * (dl_task_release_bw()).
>  		 */
> -		if (dl_se->dl_bw_gen !=3D dl_bw_gen - 1 &&
> -		    dl_se->dl_bw_skip_gen !=3D dl_bw_gen)
> +		if (dl_se->dl_bw_gen !=3D dl_bw_gen - 1)
>  			goto left_out;
>  		/*
>  		 * Drop the bandwidth of a departed task whose CPU is inactive.

[Severity: Medium]
Can an exiting deadline task that was unhashed before the rebuild still be
counted in the wrong root domain here?

Suppose task p has dl_bw_cpu =3D 0 in rd_old, runs on CPU 1, and is unhashed
onto dl_departed_list before a cpuset rebuild moves active CPU 0 to rd_new:

CPU0 (rebuilding)                 CPU1 (exiting task p)
                                  exit_notify() -> release_task()
                                    dl_task_unhash() -> dl_task_depart()
                                      /* dl_bw_rebuilding() is false */
                                      adds p to dl_departed_list
dl_bw_rebuild_begin()
  /* cpu_active(0), skips p */
                                  do_task_dead()
                                    set_special_state(TASK_DEAD)
dl_clear_root_domains()
  lock(&dl_departed_lock)
  dl_bw_gen++
  /* TASK_DEAD, skip_gen unset */
  __dl_add(dl_bw_of(0), ...)  <-- charges rd_new, sets dl_bw_gen
  unlock(&dl_departed_lock)
                                    __schedule() -> task_non_contending()
                                      dl_task_depart()
                                        /* dl_bw_gen already matches */

Because dl_clear_root_domains() already updated dl_bw_gen, the late
dl_task_depart() does not recover.  Until p's 0-lag inactive_timer fires,
rd_new is charged p's bandwidth (potentially failing admissions with -EBUSY)
while rd_old is missing it (allowing admissions beyond its capacity).

Would marking already-listed tasks that satisfy data_race(dl_task(p)) &&
READ_ONCE(p->__state) !=3D TASK_DEAD with dl_bw_skip_gen =3D dl_bw_gen + 1 =
in
dl_bw_rebuild_begin() close this window?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D54
