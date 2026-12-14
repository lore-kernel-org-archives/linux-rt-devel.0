Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270169;
	b=n1azuJUAG/LpywGuj3uQHX1+tHiWqw3Ts3VYW99wdnrt11F8anaDKBWGXGD4ZDVpw7QX
	 MMBgCYHk2jguL8OoNPLiFzIwHra6un5lu6wAFTYIR2k82FnaBfsmcyrLncwUIxoQpKIr2
	 HzLiwmKKCi/agsBSlAbkfQHcKRk+k7I4ee12hSadG3Op2huEXA6hr9OddMurlzfRqWQUe
	 nCrzgUH63X0FXC9aleynimecNy6hMu1OnFKKOR7zy9XzRMmkqBx6B2A8gHs+Gkcx3M9aQ
	 F5BN9ltHUDI87/fd4hXaFOI3lQAoPfQ/VgQhdjnFxdnoJ7T+ty8HwKyNFLbWZbdJlzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270169;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jxgWQT/bNuLMJTIkDpqKMz27RD/eCPlMUoWxWrwh5Ts=;
	b=a7SyAKhl6qTZZozY1UESEH87m9r2MaAP32sQVzLU/93D+OISbykH4YSXWu973ojNSQxg
	 6P19Cp5wQ3nmcbUiDYJlX9GGOUYOvXqWAlOFukHfLnw5pZC4a9MgcP4B7DaLqd1xbqNwW
	 7FRQG7Yg/Or0uWCIV8hQUAsEwtbyGMLAv2fP8sUUVlamPoVctC7ODalZn7mVgdvx5+u/m
	 lKvDyXCZ0O19Dc+9AQdNzvruKSu7Oko9pYC7WiOPhLEoH9AhsHWyhKbpGfsWfIGt9z0OY
	 o+3sPUwnoQ9HrQBn8sD4JOUryEeb+bYrWFDAQe+zemjtr/R0bU/5qIoZPYdt4sJ4cRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELUfvxE4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2BE9606A31D;
	Mon, 14 Dec 2026 17:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELUfvxE4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 525A81F01564;
	Mon, 14 Dec 2026 17:42:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270169;
	bh=jxgWQT/bNuLMJTIkDpqKMz27RD/eCPlMUoWxWrwh5Ts=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ELUfvxE4Q5ooPVIzooy4EhjjqcrlQo1nhpF1UuCkVIrBKSCvRQUDdp5NLhg+voLlR
	 SaKjq+1uiAyCIXexGzRnRoY1jjdHKMUqtbrWql+WAOYN3rJXwppIbye50lHUXlEvkg
	 VEruyBn/PZOo09U254GhMeTDiilQYy63SAA65OHvRlApdXp2cGBAELDuY2KokA/iyw
	 AA96r7c0ZhxQmZi7C0kQanWRSY70V5ezRUOyghvrJptCauzsEK1pQOxuleCPw424oA
	 KXSsyDA5ddJ7eYstsQ9anCdV3hhORUc3wwXSe8y5Z6+6rtDjEa5CvygF6tw3ZkduLA
	 /CRv34pWzmHxA==
Message-ID: <sashiko-outbox-269184@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 58/58] sched/debug: Keep a dl server write out of a
 root domain rebuild
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <826e1c1143b3d2562a7f73b25bde7a1285a59d59.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <826e1c1143b3d2562a7f73b25bde7a1285a59d59.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 17:42:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] sched_ext: missing Fixes trailer for commit 97e1c7d467d0
--

commit 02791c06715b822dd551bdcda9215cf20270eca7
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

> sched/debug: Keep a dl server write out of a root domain rebuild
>
> A write to the runtime or period file of a dl server in debugfs is an
> admission. dl_server_apply_params() tests the new bandwidth against the
> total_bw of the root domain. The enable and the disable of sched_ext
> admit server bandwidth too, when they attach the ext or fair server.
>
> CPU hotplug and a change of a cpuset partition rebuild the root
> domains. A rebuild clears their total_bw, then walks the task list to
> count the deadline tasks again. In between, total_bw lacks the tasks.
> So the admission of a task takes cpuset_mutex, or dl_accounting_mutex
> without cpusets, as the rebuild does. The server admissions take
> neither lock. Inside a rebuild, they can go wrong in two ways:
> - An admission can pass where it should fail. The root domain then
>   holds more bandwidth than its limit, and its deadline tasks can miss
>   their deadlines.
> - A CPU passes through def_root_domain during a rebuild. An admission
>   there is tested against the wrong root domain, and can fail. When the
>   disable of sched_ext fails to attach the fair server, an RT task can
>   starve the fair tasks of that CPU.
>
> A test kept CPUs 6-7 in a partition root. In a loop, it made and
> unmade a partition root of CPU 7 below it. Meanwhile, it enabled and
> disabled scx_simple 300 times. Deadline tasks filled the root domain of
> CPUs 0-5, and the enable attaches a server on each CPU. So no enable
> should pass. The kernel was tip sched/core with "sched/deadline: Clear
> the default root domain in a rebuild of the accounting". In 2 guests of 8
> CPUs, 292 and 295 enables passed. One disable warned "failed to
> re-attach fair_server on CPU 6". With this patch, no enable passed.
> With room left in the root domain, all 300 enables and disables passed,
> with no warning. Lockdep reported nothing.
>
> Fix this by taking cpuset_lock(), then dl_accounting_lock(), around the
> server admissions. They do not wait for a cpuset attach, unlike
> __sched_setscheduler(): an attach moves tasks, not servers.
>
> The lock order holds:
> - The debugfs write holds no lock when it takes them.
> - sched_ext takes them under scx_enable_mutex. Its enable already takes
>   cgroup_mutex there, and cpuset_mutex nests inside cgroup_mutex.
> - No holder of cpuset_mutex waits for the disable work.
>
> Older trees need cpuset_lock() only. Before "sched/deadline: Rebuild
> the root domains' accounting from the task list", only cpusets rebuilt
> the accounting. Trees without commit e7b63427fdb4 ("sched_ext:
> Auto-register/unregister dl_server reservations") need only the
> debugfs part.
>
> Fixes: d741f297bcea ("sched/fair: Fair server interface")
> Fixes: e7b63427fdb4 ("sched_ext: Auto-register/unregister dl_server reser=
vations")
> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> Cc: stable@vger.kernel.org

[Severity: Low]
The early fair_server attach loop in scx_root_disable() was introduced
after e7b63427fdb4 ("sched_ext: Auto-register/unregister dl_server
reservations").  Should this also include:

  Fixes: 97e1c7d467d0 ("sched_ext: Attach fair_server before tasks fall bac=
k to fair on disable")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D58
