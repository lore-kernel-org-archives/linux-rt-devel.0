Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460002;
	b=DamlKXd0rft6NWm6cmJuCvYJWgO2I2p+4SjdcrtnKp1H/K/lHFdOA+AflxmQIbKiFPMO
	 19MN2q/7cxkz77oz7noTRjt5XMldJgjkbBTKRZqy83EglkHGKwDJ3MrtgVlV20uXBkN79
	 hvv+tiXMOLkJJzQizVD0+DLjMuFvKnbmU0xCsj4yBi963F39O9YVtQLeDUD47/3I83K9a
	 VcD5ucwylUinXLkHSfd/zFjn5hSsIwLy4zbdlEK61CLM1MjIvGl3YQ/Td/PoHH/TY4iOf
	 SyvFXdHMypb/XEumweHOiXxKh6jBVhL/WJ1DPtcMLf+hE2YHUH6wrvzW66S37A6MSbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460002;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Tfqth0U2P/Fr5R2kcFjwFTaSMHBplCojtkMRc27rRHA=;
	b=rCJCvVMZWr3kEppMcW7cGKKtB4XXF2UQ4lsldK7qb+BGJU7lX9ZMtkAzMcMoAeJ29akV
	 az57UIh76PYwFe6nJhFbv55+tH6uLfZ5dSYE46Lfmfl9BIrofqoUFxXxwPglhRRWhtezo
	 rJVJSuC7LPA/Uv/DKq0T9I1HMUwY1aInieJTUpAfVrtB61AAWbDdp4cqsqje1EwbAAwZA
	 vCNcKIMK/vAflC/3YwZSkV8WxKhmopI9+2GcL/uT0OtwtnChkrQhygbqpVQXBUhDJJiVC
	 aTefMVW7+3Si5Zl7vQztjDg62sSkCW+/7kyKXiTzis8f9Q6N5EtB6pApJ0hMfm7Q6gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=hNISt1iO;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58867606A68F;
	Wed, 16 Dec 2026 22:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58867606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=hNISt1iO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459995;
	bh=Tfqth0U2P/Fr5R2kcFjwFTaSMHBplCojtkMRc27rRHA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=hNISt1iOpEXOPCB4s8E00uyB/wFWIcEF2XwfTDWmIvvPyoUmTJIB9NCEnq/biSAD2
	 m+T3WlnCdeiq3xShYR7VnR2DbWEkKFY9kGD4anR1S/FY/ptY/MX/kPuN+EIqFj4yb7
	 BJfU7BbWlLN+3sw5W6z4AVYMoDuGeaq0gvX0Zs3TjlcrwGrzQbTGRNjaRiibCeM++i
	 YWm8lQhSXkxdEHFPzArw6QvaFt3o5G5MSF7N7gJJAANIEMjxr0+qevQiMHCmzFL/Zg
	 Uz0yqzk24AG62GpOUNhYx7Czl9SKyb/wU35YHRm41lDLXQDX+UeheKNbz1dGBy9ig+
	 ptW9vt3eVJSug==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6M0gHGzgqt;
	Wed, 16 Dec 2026 17:26:35 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 26/58] sched: Make sched_setaffinity() wait for a cpuset attach
Date: Wed, 16 Dec 2026 17:26:07 -0500
Message-ID: <20261216222630.904622-13-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-268963@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <4da338c9f2a2ea16395a85a4cc84e96743701963.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-268963@kernel.org>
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

> Can task_has_dl_policy(p) here and dl_policy(READ_ONCE(p->policy)) in
> sched_setaffinity() miss a PI-boosted deadline task that still holds
> deadline bandwidth?

Yes. A task that left SCHED_DEADLINE and was boosted back before its
0-lag time does not wait for the attach. Its mask can then change
between the reservation and the move. The cover letter lists it under
Known limits.

> Can jumping back to retry: apply a stale pre-deadline user_mask to a
> newly-deadline task without admission control?

No. After the first call, ctx->user_mask holds the previous
user_cpus_ptr. The second call restores it on purpose: that is the
rollback of tip, which also clears SCA_DL_CHECK there. The retry only
adds a wait for the attach and a new read of the cpuset mask. So the
mask stays within the cpuset that the attach set. A deadline task that
loses this race on tip takes the same path. Its bandwidth leaves its
root domain only if the new mask holds none of its CPUs. It then moves
with no test for room: the cover letter lists that under Known limits.

> Does the lockless READ_ONCE(p->policy) here create a KCSAN data race
> with writers that update p->policy without WRITE_ONCE()?

With the default KCSAN options, a marked read against a plain aligned
write is not reported. tip already reads p->policy with no lock, in
sched_getscheduler() and at the start of __sched_setscheduler(). Marking
the writes would be a change of its own. The next version keeps it.

> Should cpuset_mutex be held across the entire __sched_setaffinity()
> call, including GFP_KERNEL allocations and affine_move_task() waits?

The hold is real, for a deadline task only. tip already holds
cpuset_mutex across affine_move_task(): cpuset_attach() and
cpuset_update_tasks_cpumask() call set_cpus_allowed_ptr() under it. A
migrate_disable() section is a kernel section, so it bounds the wait. On
tip, sched_setattr() of a deadline task holds the same mutex. The next
version keeps it.

Thanks,

Mathieu
