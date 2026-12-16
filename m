Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460002;
	b=UVOZ+WuYrpePeLvk+Frzlg2FDrrNuA7XhZiOtZJXIjy7mZHIWH4R9oWO9x1kj4DJKpjz
	 TLnFZdMnCT4GYzDO3DXRm6kNih0sFpnsOU2pz0klpZJjRQIcSRbHo2Q3hufqf0v/zLTNt
	 TJfJJzwcfpy0+FEAEKGJ/R7PLHnwQ9YS/rrEUF0rNJCXMnQi7uh/bmWYVVDovv+a4ETxm
	 RHV9ZqBKjdT2lxxG+t2g7BJtgkDgUj26TbK2CsgvD81rlxTuaHj9eak3qDDhO27ke6KV8
	 u+jHEi+ZfHAzksRvD0VxtJyFLyxFbaBkoDX/dfxGylsVTxLLkgi6bdDlwaEk1RQd9iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460002;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bJs2HSw58oBz+8p+jlfnl8WidkwsRT7Cx08m2Cl9zjo=;
	b=bDVrYsTaBhVm/FYhJoVD+OIM6gXYOfPnQ0GAK4m6g5qr86qN+Kn8AOXCXN7GDyDE/lek
	 dB3jchaNcRJgbI1Jy4jWOiSo5OGQydpvbznFco3HkT7pjOy0SzDngGTBp56sG9uLd448g
	 FFzA1nYj0Yi6mQaAwbe0mfoUGaC7lHFkSqmGyPU+hoaBeizfSvDOHvY9qAGeENo/ud8YG
	 ouNugdWFRl5raQ4k3QjCPk9+r5r19NA0A+PxxxRn2UqgGjDJvkG2Iom9J8q5Ic2XoCta/
	 WlgJs0Dsf8xywyKDUkugdgbRaeWW2COGs3XDWzZh0FcNYZerDXryXk6DVcwbD6f75EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=MHf1KEqo;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F1E7606A69E;
	Wed, 16 Dec 2026 22:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F1E7606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=MHf1KEqo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459994;
	bh=bJs2HSw58oBz+8p+jlfnl8WidkwsRT7Cx08m2Cl9zjo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=MHf1KEqoKtKnuXgR2JNZCe3wWS35RZfQTb3wvGQbfdC7NEKohzlQq+JPgCS4chicO
	 LySduIs/4mPh8vim9dkHgPvmzUqllkCyMLidwrX4EEpiVfD7t/CM+1k+ZUH3M7KG18
	 hZZUQ1InDV/nDWcp404LMS6G4JxrxfxGv98X3HBxBDPsT89H6cMFw9hErgO4HtD2Ed
	 ypZwji3zEtz/GsEVkYJQvuHru443HrHjikPRzIXHxML/ogC7pkmPeJx0UWsRrV/y1i
	 Ga6SjHx2A1GU0Ei9/NHvekLywWPQCcBw3CDoUURARhvaHfqXw1uSwNB2ysbuskRJ5C
	 FB1TEMLNu9OQg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6L5JmGzhWs;
	Wed, 16 Dec 2026 17:26:34 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 20/58] selftests/sched: Test the root domain rebuild in deadline_bw_test
Date: Wed, 16 Dec 2026 17:26:04 -0500
Message-ID: <20261216222630.904622-10-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-268909@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <aaa2f53b002e852a74bb4c00d009379f11b3f35b.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-268909@kernel.org>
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

> Should this error path wait for the reaped sleepers' 0-lag time before
> returning?

It could. This return follows a FAIL. The sleepers ran 1ms of their
30ms, so their 0-lag time is about 3ms after their start. Little or
nothing stays counted for the next case. The header comment of the test
states that a case that fails can leave bandwidth counted. The next
version keeps it.

> Can hotplug_departed() silently pass without exercising the root
> domain rebuild when CPU offline takes 50ms or more?

Yes, for the first part. The task has used its runtime, so its 0-lag
time is about its deadline, one period after its start. If the offline
ends after that time, the inactive timer releases the bandwidth before
the rebuild. The case then passes without testing the rebuild. In the
next version, the case will measure the time from the start of the task
to the end of the offline. It will skip past 90ms.

The second part is real, but it gives a false FAIL, not a missed
rebuild. The room for the task is checked with hp_cpu offline. If the
task runs on a CPU of larger capacity, the offline of that CPU can be
refused with EBUSY. The case then fails where it should skip. The next
version will state it in the message of this patch.

> Should the child set mv_state[0] = -1 before _exit(1) here, as
> mover(), sleeper_on(), and departed_owner() do?

It should, for the diagnostic. The case fails either way. Without it,
child_up() waits its 5s and prints "the task never started" before the
case prints its own message. The next version keeps it.

> Does this possible-CPU check need to skip the entire suite on systems
> with 1024 or more possible CPUs?

It skips more than it must. sched_getaffinity() with a cpu_set_t fails
when more than CPU_SETSIZE CPUs are possible, and four places of the
test call it. The other cases could run, and CPU_ALLOC() would let all
of them run. The comment above the check gives the reason; the message
does not. A list of possible CPUs longer than buf makes the test fail
with a message, so it is not cut silently. The next version keeps it.

Thanks,

Mathieu
