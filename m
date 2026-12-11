Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011194;
	b=qVNp+jlROyIMAH6qrlg2VVMKvt4wb+QeN/iZsiJvdOu1X2YzFJEtiZXseXQpvtLgHlEt
	 8nHqjajEEgCWm6nY7MOaTsS70Kuw3YSGrcQY1VrnHhIc5QlxEBFzgN8RK7T9o5ozLfv5c
	 8CYyBspK108xUJqla8uvFyN1oNBbkmFFgxAuKEJtdmUkF2AhCEUpanmexlVYQmfNRmkNy
	 D0FwC6WQhKhJSR0rq9Qj3iQf3khGkeVErpOWuYZ28iF7o1YoFgxP95ytbYLtgf91DhNyw
	 WjzcpfOchfpvQnHfo/sMzcYHrwB9bvv0hAB2TxuDUNdGpCYaLvaIyddG1D74B+lBAxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011194;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nilVqz/ArXGyiG65jglD0lfcJuO87E0s7XlXRiCPdJY=;
	b=P6EUs6EzN58+ZhsDNPIkDghRybUJWIbPcm1ZJpK3/GjO4i2J7qKbBv6hyXNCGBFXf6Ux
	 4Rx3bH0cu7vIkIgv6xUlyPnzLtnzodtRxfPkeVQubaTgMCPPXssEu5uc4cYhkXBj4wzBR
	 I7YmGGmQ+a8AuVp+td8aGOMjvy2gAFCotzn6E8ndGKWFIxw18vxn88q753Td2rjPylAU+
	 5+qg1FkStJjO6VIrIQdYE6WgPteKGoEbToprwpvT4FdZYmvV5t39t4t0H+G8ZhXqSqxN1
	 MlsYrSU3+w3cIeIL4L+qV0otYRCm0AfF1wr948/FN9LkzS98a0UdQmh/LcHvPLyiWJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H8S9v9cC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AADE606A31A;
	Fri, 11 Dec 2026 17:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H8S9v9cC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3ADD1F01564;
	Fri, 11 Dec 2026 17:46:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011194;
	bh=nilVqz/ArXGyiG65jglD0lfcJuO87E0s7XlXRiCPdJY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H8S9v9cCS9dhWXw4BCV2kalqp//gC0GL/PwZf3vX12zv5ohsLgr/rKX6H9LYAHN2F
	 tfExBkPeweBoZD5oQWBynFV00t3PpVmLO1/0rtI2W/LMFJt9I/8Hbe6/zE1mHLbQbQ
	 we/kksNqmjuIYE1FKLfoR5/8G3BuJ1SPOQh10cOwqhfBgkRmbWiwkRkjYQwf4DOmDe
	 dL25l4nI4RXF0KOzXCETB6dNKUVZUfY37str5MGAvqJMQ9pZG9JCtAKUbMjOoUKplZ
	 kyfZhtGYc6KE6SAEEVFcNZV6Qs7RMyCk0UG5S5i/TCw5Rjg65c+xd6OreeOzW3yp7M
	 ZyNkGcK3iEyXw==
Message-ID: <sashiko-outbox-264166@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 30/58] sched/deadline: Use HK_TYPE_DOMAIN_BOOT for
 the isolated CPUs of a rebuild
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <c7b3b13197a6600a6f4de738dab7aa4d72e848c5.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <c7b3b13197a6600a6f4de738dab7aa4d72e848c5.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 17:46:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched/deadline: dl_get_task_effective_cpus() miscounts
  isolated kthreads
--

commit efbb4f2fa18c9a1eb208bb96fcf8eae2def08a7f
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Use HK_TYPE_DOMAIN_BOOT for the isolated CPUs of a rebuild

This commit switches dl_get_task_effective_cpus() from HK_TYPE_DOMAIN to
HK_TYPE_DOMAIN_BOOT so that sched-domain rebuilds only treat boot-isolated
CPUs as belonging to def_root_domain.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index 0072ebac357fc..f03009eb08fa3 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c
> @@ -3935,8 +3935,13 @@ static void dl_get_task_effective_cpus(struct task=
_struct *p, struct cpumask *cp
>  {
>  	const struct cpumask *hk_msk;
> =20
> -	hk_msk =3D housekeeping_cpumask(HK_TYPE_DOMAIN);
> -	if (housekeeping_enabled(HK_TYPE_DOMAIN)) {
> +	/*
> +	 * Not HK_TYPE_DOMAIN: cpuset updates it after the rebuild. During
> +	 * the rebuild, it can still leave out a CPU that just left an
> +	 * isolated partition. That CPU is already in a new root domain.
> +	 */
> +	hk_msk =3D housekeeping_cpumask(HK_TYPE_DOMAIN_BOOT);
> +	if (housekeeping_enabled(HK_TYPE_DOMAIN_BOOT)) {
>  		if (!cpumask_intersects(p->cpus_ptr, hk_msk)) {
>  			/*
>  			 * CPUs isolated by isolcpu=3D"domain" always belong to

[Severity: Medium]
Can this miscount a SCHED_DEADLINE per-CPU kthread pinned to a cpuset-isola=
ted
CPU when no boot isolcpus=3Ddomain option is set?

cpuset_update_tasks_cpumask() skips PF_KTHREAD and PF_NO_SETAFFINITY tasks =
in
top_cpuset, so a per-CPU kthread like ksoftirqd/2 remains in top_cpuset whi=
le
pinned to an isolated partition CPU.

Without boot isolation, housekeeping_enabled(HK_TYPE_DOMAIN_BOOT) is false =
and
dl_get_task_effective_cpus() falls through to cpuset_cpus_allowed_locked(),
which returns top_cpuset's non-subpartition CPUs rather than def_root_domai=
n.

On a sched-domain rebuild, the task's bandwidth is charged to top_cpuset's
root domain instead of def_root_domain, allowing def_root_domain to over-ad=
mit
deadline tasks and causing top_cpuset's root domain to reject valid tasks w=
ith
-EBUSY.

The later commit "sched/deadline: Count a task in the root domain it runs in
at a rebuild" fixes the active-CPU case, but the misaccounting still happens
if that pinned isolated CPU is offlined while another isolated CPU keeps
def_root_domain active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D30
