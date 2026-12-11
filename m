Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013076;
	b=GpkXF6rOLI3Whm1U842BDHcw+x6n5BoxWbaOdtQffG/S9wdqj7FBhnd7DAiajBfzYHPp
	 BQv0op/NhXOzWOgxhjKrbgMQUCSKuXpNHXAiUrfwV6Kflmte4Qs0lHWZlPNG75xx23UXa
	 /Vray8E7im/q7pzj3HqnGiy9Cyr5aghvLsQWjEkvhJfHJ5mpbmxH//xIl+K6KgUyDcU9f
	 yHOCHWS22KfGvjbWecYv1PnpiWBmzyItpjlOFqIEtqqAb2GYDG8lUEw/pjsEP4amuXHyq
	 wbhd5UaDl75s+BcRMFi4IfxaMUzlBZOyAnIKh1p3c4Z/SiHvvVdQI8ILlVdWOt3lxLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013076;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TRdfs4B+gdDbNuH8KwLW5vW1nnU/nt2eJ9f3Tt05sN4=;
	b=C3jCz97uP04Qf5Z4f068hYHAnMtprcyhe1bY9tg0vTgvUnXnQ5EoLuQkA6TOOKuwoecD
	 FNTClbUVZZecuUZtGE5ForLnJecNaGpV/LIfd/E8HNrExM8N0DBn+p7ZZ/Sfb+76xSAXG
	 xL5ELi4L2VndJRuaidWD+CABLLi4C3otnAeu627VwzqxPbpShFzUKwSzF5Chd0pr3S4rr
	 yuV7uyU2FM+w6Dnlj8GcP/ns1Pt4cAtZxxSANCCuey13YxoZLCbpmE3fTTxFGDEBmRW5l
	 EShp0oEqW4BXS6wyi4XFzoT74o/Luu/IoNCvHIRJMphA0Ax+SZgZdcWhALoUoNwcM1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCEpEXFj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72316606A31A;
	Fri, 11 Dec 2026 18:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCEpEXFj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA6911F01562;
	Fri, 11 Dec 2026 18:17:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797013076;
	bh=TRdfs4B+gdDbNuH8KwLW5vW1nnU/nt2eJ9f3Tt05sN4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FCEpEXFjrqW1osxvd+leqU706QsBupR+k3hyl4HxAkfFkXRAWaoj03tvw/zKAA6wr
	 kr7T6yRkOAdjAE7tTDRsDah7gSJVB/9MEbi9Ei9uePtynNdfie4OVj0c/IiQd3XpbL
	 +IrIwgQVAQN787hH79qdzetQsiaLUaK/GdQTgBEOzg+7b+RyNaSUEBLIOX3kPW6BiO
	 h0RkUB3T4y0nNkjLjTQQRHWXhTX4zks6gd8gO3ockkgs57pIj7rXg5fR2y1Rx83LTp
	 sqrQ14/TD+qXwyLeZEMx04XqlPwzfo6NqMGc0Q1KvrSEq8sw9CmZsGvDK/tZKB2pRJ
	 yZ5CtzsM//mMQ==
Message-ID: <sashiko-outbox-264257@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 51/58] sched/deadline: Count a task that departs
 while a rebuild walks the tasks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <e694a0c00247ba389ecb9af233de0f58fd216fd6.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <e694a0c00247ba389ecb9af233de0f58fd216fd6.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 18:17:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] sched/deadline: dl_add_task_root_domain() duplicates
  dl_task_count_bw()
--

commit 2aeed6ad541f6c4f2c7a3a0bb6559bf41af1f1ea
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Count a task that departs while a rebuild walks the tasks

This commit counts a departing deadline task's bandwidth in
dl_task_depart() when it leaves SCHED_DEADLINE or dies after
dl_clear_root_domains() and before the rebuild walk reaches it.  It adds
dl_task_count_bw() to perform the root-domain bandwidth addition and
dl_task_count_cpu() to select the target CPU using RCU-safe cpuset
lookup.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index f9e9784e9f560..6934522f869de 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c

[ ... ]

> @@ -418,6 +420,24 @@ bool dl_task_holds_bw(struct task_struct *p)
>  	return dl_se_holds_bw(&p->dl);
>  }
> =20
> +/*
> + * Add the bandwidth of @p to the root domain of @cpu, for a task that no
> + * root domain counts now. Record @cpu, and set the dl_bw_gen of @p to
> + * dl_bw_gen, so that the walk skips @p. The caller must hold
> + * dl_departed_lock.
> + */
> +static void dl_task_count_bw(struct task_struct *p, int cpu)
> +{
> +	struct dl_bw *dl_b =3D dl_bw_of(cpu);
> +
> +	lockdep_assert_held(&dl_departed_lock);
> +	raw_spin_lock(&dl_b->lock);
> +	__dl_add(dl_b, p->dl.dl_bw, dl_bw_cpus(cpu));
> +	raw_spin_unlock(&dl_b->lock);
> +	dl_record_bw_cpu(&p->dl, cpu);
> +	WRITE_ONCE(p->dl.dl_bw_gen, dl_bw_gen);
> +}

[Severity: Low]
Can dl_add_task_root_domain() reuse dl_task_count_bw() instead of
open-coding the same sequence under dl_departed_lock?

dl_add_task_root_domain() resolves dl_b, adds p->dl.dl_bw under
dl_b->lock, records the CPU, and updates p->dl.dl_bw_gen in the exact
same way (and dl_task_move_bw() repeats the same sequence).  Calling
dl_task_count_bw(p, cpu) avoids duplicating the bandwidth-counting
sequence and drops the local rq and dl_b variables in
dl_add_task_root_domain().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D51
