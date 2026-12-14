Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261992;
	b=w7o7weiRpIqXoC04hc3VTBRsl8ful4Jv/3HYtfZxYwhb0SXZeI7Rb3E7yZjVQOTZNlbV
	 2M44oOoS4YovkX4rq3GNWgUfVnA+dguVYdzwEFz5EmvZiA1n9XoP2N2u7+va4Yyu1cYbl
	 lpdI+wSB2H9tnCuskaRKXRLQ+oBwD/0M2JevnIVfwNxNMqD6qKGsQ8C04dWEAu7nDXlJY
	 tZk5YvluqF5qwPyS9E1JH3PfObzWMsofnae0T+MosqxvLZHlk1PX6bgl8tyqPD65jr99e
	 dEf9KCxdSCC/z3nRcGB67zFiHZ6LhZ+7uKBIFs7Td1es1VYPhJjgP5u+YuNb1uQyRig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261992;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MJYs2K9qy3zHU/KsFCwVdPfOuDgpIePB3E9ts5g24BE=;
	b=AOTJeJa+la+gmM05IDg2nOL9xWbaIeFIcdhwHUjdO8HZ5mmwjK4L4VS6U8gqomYdd3RH
	 XzU9v+DoL6pP/TlNVjCG9AqtTa1P0Y3FVTRbR5W0RDYJDVaeaOm0OYONjxPVNYT75zVZ/
	 hoi0tp8jXlfHRQxi67m8C7jdu/td6p8TBfHoa1pXXQA/RIMwhWEVAXb876r6dCsyzGEHW
	 7yEM46vSNnuNxA0ZXhzeVEq1j2MZoeXXEbx5dQdIb0HA3k+9BRQEgsP+y3hsW8soFhx2k
	 e0TAUwdkHgcvtSZ/95dOMc9yY3pxS2jp2mDp2Oo53qO5VtjaZcMbOp7Sg8F/nsAH0zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdIIAEsW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9995606A31D;
	Mon, 14 Dec 2026 15:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdIIAEsW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E92F1F01564;
	Mon, 14 Dec 2026 15:26:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261991;
	bh=MJYs2K9qy3zHU/KsFCwVdPfOuDgpIePB3E9ts5g24BE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cdIIAEsWSOh4nRGbqBTY66HIJxF1FB02MBYt+X8W8NeBVgGtY7SIMbYuEKjTP2cDK
	 fN7ABoycwboocn5xzCAGg/k1mzsbdKcja21boH2F3Cg0fKy6Bg6MOH8WfzwIaDqU5w
	 1sirrHEv97QA9DV8GuaYaWN+jnQZ0ATqera7zGfQ8IgEUxNXQVBKYgHLp/gVPjm9vh
	 IgNqDr9k9XWfLhyqnCL4UpOYEOYfPsr9zewenKsCfpinWP5TjKkiIfn6/fbWY335my
	 1muY17f7SfPPsKUx4almKEmHIidvPQ/NWy29aavMIViRg+5T9zv2rXtlFJrpmpPKhW
	 bfQE/Dki9IHJw==
Message-ID: <sashiko-outbox-268864@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 13/58] sched/deadline: Rebuild the root domains'
 accounting from the task list
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <f2bd32bdcccfa93f154efa9998fbdcf52ef67e06.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <f2bd32bdcccfa93f154efa9998fbdcf52ef67e06.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 15:26:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] sched/deadline: unmarked data races on p->prio and p->dl.flags
--

commit 6f337e4388360e628bd7e73701b5ca5f864df88d
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Rebuild the root domains' accounting from the task list

This commit replaces the per-cpuset deadline task walk in
dl_rebuild_rd_accounting() with a system-wide task list walk gated by a
global dl_nr_bw_tasks counter, and adds dl_accounting_mutex for kernels
built without CONFIG_CPUSETS.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index 5805a30492b4d..16176f80c45ae 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c

[ ... ]

> +void dl_rebuild_rd_accounting(void)
> +{

[ ... ]

> +	read_lock(&tasklist_lock);
> +	for_each_process_thread(g, p) {
> +		/*
> +		 * Test the class without the task's pi_lock, and take it only
> +		 * for a deadline task. A task enters the class under the locks
> +		 * this rebuild holds, or by a boost. A boost brings no
> +		 * bandwidth of its own to count.
> +		 */
> +		if (dl_task(p))
> +			dl_add_task_root_domain(p);
> +	}
> +	read_unlock(&tasklist_lock);
> +}

[Severity: Low]
Can the unlocked dl_task(p) check here cause an unmarked data race on
p->prio under CONFIG_KCSAN?

dl_task(p) performs a plain read of p->prio while holding only
tasklist_lock, whereas rt_mutex_setprio() and set_user_nice() perform
plain writes to p->prio under p->pi_lock and rq->__lock without holding
cpuset_mutex, dl_accounting_mutex, or tasklist_lock.

Separately, dl_add_task_root_domain() reads p->dl.flags via
dl_entity_is_special() without READ_ONCE() under only p->pi_lock, right
next to READ_ONCE(p->dl.dl_bw).  That races with the plain store
dl_se->flags =3D 0 in __dl_clear_params() under only rq->__lock when a
dying deadline task clears its parameters via do_task_dead() ->
dequeue_task_dl() -> task_non_contending() -> dl_release_params().

Annotating these accesses with READ_ONCE()/WRITE_ONCE() (or data_race()
for the unlocked dl_task(p) pre-check) would avoid CONFIG_KCSAN reports.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D13
