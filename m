Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460004;
	b=XbUBZCIWxcGlIE/oT3oOhWmsGwohO99PWmzxbJ7EXhd3g0Hs5za1YerCyVO8IgVJ7zB9
	 dbqqE1PXreIMUYG85QrjtLxqVwb6ZZWI21h6UfaBc+oW/KxZKm3QSYpD9i/kUGnfd5BnS
	 DW/1w9bFRyan9/Re4/jrvssVmTjxeiIHqM8o4Diw6GSq9DEtvD+baiEfPtZVh5ZV7THBI
	 0NGItXMP9vOWyue2ugwYPI4pw1Jdlin3RbGO6rZGdvktJXwD0iMBelLb17uFPnaVo0c/m
	 nzFZeWUf8JvPUAyrRBTrQS2BdaVTCs8x4OOf5/AUkaQ3VZOmf8xMFvDAITiOqo4FhQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460004;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+KmORM67yt5Ws3CLET/1Y/FsPs57qMo6X4ewhxlK4QU=;
	b=P62CVFBvoI067ds9aMzx4vD1HHBxdGoQYfBNPE0ESZRM4p1liqI1dAVIcqHtetojF2lC
	 PgvofT8tmVqMPPv7HF0Xfw3CNORKVwS0k8l0nKxSaUP7LbL9hXrCthxDkx2HTRfBq6RVf
	 3mq4A6x5+MIAdcLlXWyaPVnytkUu65t053U1FKQUlGe9cmfm+vcEhh5cq1rL9VMpB+8EQ
	 +I++IEOVsY5rmZRkXfGeK7SqS63EvSkifgvrnNMBueX4B9nyer7l2TMRad9936WUHsuWD
	 +IPCytCraT0a5bJ/FvnOyRRHnmKuEp6E/c6N47rPsBoUIEeR7mowliExUD5G0nVOE9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=gg8SLeOY;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 917EE60A2605;
	Wed, 16 Dec 2026 22:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 917EE60A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=gg8SLeOY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459995;
	bh=+KmORM67yt5Ws3CLET/1Y/FsPs57qMo6X4ewhxlK4QU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=gg8SLeOYfw0u8zoSNV6ugVdQ3DrXvnWHqjI1LvFcY97iL/JZJ0JYaDG9aSab/nnNi
	 yOltGr6y1x7SlqosiLyUqUMJ9gTgGcbab4EIBGIESNg5JFdPuNSG2lXZzLXUvCah5r
	 G9xbTpWzD+SbC9rQKKefhz/schBnPw0Ftpsi1rEpfpl3A5F7aR+B8y/PyClwTpssuK
	 IfhdnE3fxzDF0ghlrTH08EJyZjuaK6I+AwKvQTZsSbkp4z7nyw84grfsvyKj2c2NJa
	 b+RGGJIHbDQe4qk2F1Mut/7U4Ddfz3wcCcaqb07t0g+ZvpjXmWlVhobnZJBm7DGoYf
	 TeWiX918HNhhQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6M3p5Xzh52;
	Wed, 16 Dec 2026 17:26:35 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 31/58] sched/deadline: Count a task in the root domain it runs in at a rebuild
Date: Wed, 16 Dec 2026 17:26:11 -0500
Message-ID: <20261216222630.904622-17-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-268977@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <d4636aa30b772dec56ae4487b959fe5ad94920b8.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-268977@kernel.org>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Under CONFIG_SCHED_PROXY_EXEC, can calling task_is_blocked(p) here
> race with proxy-execution wakeup and misaccount a proxy-migrated
> donor's bandwidth into a foreign root domain?

Yes. __mutex_unlock_slowpath() clears blocked_on before the wakeup
takes p->pi_lock. Meanwhile, the task can still be queued on the CPU of
the mutex owner, out of its mask. The rebuild then counts it in the
root domain of that CPU. At the return migration, migrate_task_rq_dl()
moves the bandwidth back, with no test for room. Until then, the root
domain of the task does not count it. The window is short: the
unlocker wakes the task right after the clear, and admissions wait for
the end of the rebuild.

In the next version, the rebuild walk will test p->is_blocked in place
of task_is_blocked(). p->is_blocked stays set until the wakeup, as you
say.

> Can this for_each_cpu() scan cause avoidable remote cacheline
> contention under global tasklist_lock?

The scan reads, and writes nothing. It runs only when the CPU the task
is queued on and the CPU recorded both miss, once per task and rebuild.
A rebuild already does work of the size of a cpuset per task in the same
section. The next version keeps it.

> Can sched_dl_overflow() bypass admission control and leave a
> rebuild-omitted task uncounted when sched_setattr() changes its
> parameters without changing dl_bw?

No. That call adds no bandwidth and changes no count. The task was not
counted before the call, and it is not counted after it, so no
admission is skipped. The message of this patch states that a task with
no active CPU stays out until a later rebuild, its offline migration or
a cpuset attach.

Thanks,

Mathieu
