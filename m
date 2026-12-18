Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609671;
	b=gufyhcIxZb+tQWM7Q7HJ8y/8cv62JR08lCzeQsaZB+38TMH2ZX0tshTzJrqfthlfzq0O
	 aaXgBz6dJd/NEENw3VWFqMeJ1+bwV7XWACqkofpMomLL4J8YaFteW/PokdqC17GOgatk/
	 gAHLlqeO4RXurHBUllaLyEA1DF/VljtJ4gGy4EY9rOgvlhUAj+T8EuF20tF7R8K9ybNvI
	 cPbZ75d9PXS/D0jqaAPgEaMJKkxZewfkQrJJ6EuG3WR6Jt7zRHEqcw3iTRNSLVgg2hYQ/
	 xjsQvWkft8DUcwQIfbpM0vUYBfI4E59o2LLV5cY03KFW3elk4H8HV7ZdarIazwK6nhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609671;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tp1d3WvD4MxprsWwwdpHpEf5hlfCUyHKzZtaR12apYU=;
	b=MY1Bozo1L3BJOxMkuGOZe2/h6WmFKk4YS+libJf1DetwYccSzXy9x4o+CK2R7hziMVla
	 QzO6VSqyXaXIzl0oySczlNXOXfo6eRkDYz7vvQGajGONQ1KPIuSOufT4NFahObQbejg+5
	 rE0GOi/vrFBgG+ntYpSK2f3nz9kjboVfnkl97Kx6uOQ7VfMiaH8ZQc0lbJCpHd4uiDU+K
	 U6oCTuGcAWOTl2YbWPPC7F2l+dhprVhw4UOIQTarEIPX/8iN74qM6IhrVSC0M5C7eNBpy
	 u5k775JYseKKfMaua+jHMJZQgEqiPFufgjFbduTRjzC6xnoHyDMNAr2hBur9aVz8USA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NQC0a6+B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5734606A32D;
	Fri, 18 Dec 2026 16:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NQC0a6+B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 739521F000DB;
	Fri, 18 Dec 2026 16:01:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609671;
	bh=tp1d3WvD4MxprsWwwdpHpEf5hlfCUyHKzZtaR12apYU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NQC0a6+BROFtogLpPjKWwmtIPy9Edgt9y1cldtWK5c4ZGxauCPxgahaTVr2AnWQR1
	 8zHoVnZc6uJ+dfYOXDieWRnaMRCLsqNs13wdSpRgQg5JNbCKDXiNNy0SGIr5U+N9f1
	 2B6CjIWAvmmqnHD9+XWZeNSal8AeWj7QxN+6BZPFRb1aj6B8Y0xMbIo5G+7gEktXmz
	 iNam896QCnQHwb3IhWeZgxJCiV3fJ453oO/SDn0alz47Ldcd4PcFqwlGFnw5DTFhSW
	 dcr5I+19QWIxG828iNjy5XUpCR7TVDpUWyAtdDCxTnst8HOzoutGZcWXoRrEMT7Cge
	 YhMUbo6tiZrbw==
Message-ID: <sashiko-outbox-278126@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 09/17] sched/deadline: Admit a returning task without
 the bandwidth it holds
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <90edd99c05eaa786d02caec9ddad8aacc91c5f20.1797608828.git.mathieu.desnoyers@efficios.com>
References: <cover.1797608828.git.mathieu.desnoyers@efficios.com>
 <90edd99c05eaa786d02caec9ddad8aacc91c5f20.1797608828.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 18 Dec 2026 16:01:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] sched/deadline: u64 underflow and admission bypass in
  sched_dl_overflow()
--

commit 9f5e7e32e0630dff9f4bbe308a91e54e34512bf5
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Admit a returning task without the bandwidth it holds

This commit updates sched_dl_overflow() to pass p->dl.dl_bw as old_bw to
__dl_overflow() when a non-deadline task re-enters SCHED_DEADLINE while
its inactive timer is still active.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index 11e62e5b10d65..deeafebdafd62 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c

[ ... ]

> @@ -3994,10 +3995,18 @@ int sched_dl_overflow(struct task_struct *p, int =
policy,
>  	cpus =3D dl_bw_cpus(cpu);
>  	cap =3D dl_bw_capacity(cpu);
> =20
> +	/*
> +	 * A task that comes back before its 0-lag time still holds the
> +	 * bandwidth it left with. The new bandwidth replaces it, so leave
> +	 * the old one out of the check, as for a task that stays in the
> +	 * class.
> +	 */
> +	old_bw =3D hrtimer_active(&p->dl.inactive_timer) ? p->dl.dl_bw : 0;
> +
>  	if (dl_policy(policy) && !task_has_dl_policy(p) &&
> -	    !__dl_overflow(dl_b, cap, 0, new_bw)) {
> -		if (hrtimer_active(&p->dl.inactive_timer))
> -			__dl_sub(dl_b, p->dl.dl_bw, cpus);
> +	    !__dl_overflow(dl_b, cap, old_bw, new_bw)) {
> +		if (old_bw)
> +			__dl_sub(dl_b, old_bw, cpus);
>  		__dl_add(dl_b, new_bw, cpus);
>  		err =3D 0;
>  	} else if (dl_policy(policy) && task_has_dl_policy(p) &&

[Severity: High]
Can passing old_bw to __dl_overflow() underflow dl_b->total_bw - old_bw +
new_bw or bypass admission control when old_bw is not accounted in dl_b?

While p is outside SCHED_DEADLINE with inactive_timer still armed, moving p
to a different root domain via cpuset attachment or CPU affinity leaves
p->dl.dl_bw charged to the previous root domain, because cpuset_can_attach()
and dl_task_check_affinity() both skip non-deadline tasks.

When p re-enters SCHED_DEADLINE before its 0-lag time, __dl_overflow()
evaluates dl_b->total_bw - old_bw + new_bw in u64 arithmetic against a
root domain that does not include old_bw.  On a full destination domain,
this lets p bypass the cap check and overcommit the domain.

In that case, dl_b->total_bw is corrupted and switched_to_dl() cancels
inactive_timer, permanently leaking old_bw in the source domain.
Similarly, if dl_b->total_bw + new_bw < old_bw, the subtraction wraps
near U64_MAX and causes spurious -EBUSY rejections on mostly empty domains.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797608828.gi=
t.mathieu.desnoyers@efficios.com?part=3D9
