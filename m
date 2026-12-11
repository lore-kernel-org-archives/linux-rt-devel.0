Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010155;
	b=ZUfRuNXGV2ve0DaXlUKkRmDWkgZRJQ5tykAuUIqdpBNZFlgRzLJnm6oLHJY8LyEKPnCq
	 C/C1Aj0awmQM2z8uXEkSCCUSj08RaZoNcD30Mx0IAP2sz5YzkCxCTVd75Fl1NpwvOFlH8
	 /T+x8bHY7i2LS0qsc/nYep03R9KRhVT5dhyai7wKsKPqpuEVHlCtFv2uUvMi1mlOEKd3A
	 RSr9U08+NyW4JScraOoBd4k7p76Ui4AI6CRqlzT2pk9ahDNyySvhZxFFVg97/V2n1nN4a
	 89JDjg/0sXZ75uVMDhXk8CJu4Lp+ozwctJ7Xj6lbiJGfVH6jRmNgS2jUYwEYeDOd0vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010155;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2Q/krwoZDp1fwOmbhqW3m8ns0Q3y3EdBW5c7uLFB9fQ=;
	b=DLNyLnETOV4ymx7LRgOofzF6NBa8902SslJO0/qk46KlbHlVmeG9zx/EmP+u2CX7DbfT
	 U9yl9AgOoT1JAIhi9O5rf5kCVE+MclDIj8ObVxFsLSL5SJIwu60h8hZtt80Tr2OUWHFVP
	 47vG3ugdKx7OK0cyNTzzLEwGySDjwctgV5hhMBoi4+9t6nNfLueaN2sHruGoYaYy3QlTW
	 gpUG8s+UOVtzbP9aIdpkZYsrxUjM10yUbalWfXMkEZabLdgIJg5D5Osg413t0YgKKKMd8
	 nirfTF8rvmD11vKsZSHeNnxUOdFzWooJT6LW4gz7GwszRVBa1tdzKFy+Smmv0IlppWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WT3IhmKq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AB90606A32D;
	Fri, 11 Dec 2026 17:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WT3IhmKq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C7161F01562;
	Fri, 11 Dec 2026 17:29:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010154;
	bh=2Q/krwoZDp1fwOmbhqW3m8ns0Q3y3EdBW5c7uLFB9fQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WT3IhmKqDT4Hna4+roA8qUsRroO0fJsl0HkTolR3UXzENzkXZoSpFq2dVPGYnbNEQ
	 jtf9xuTrxTSipbVNG0yi5ypnd+8BVydTl+dXhxxI4MhjMBfIvcUn+PbUgfThefx6Q/
	 df5U+I4hQOyu4RshBCEGkaqN60EU0UL8bBmpOO37P833e9E2RJsS0SBIJWQx/pdh6L
	 uOU+YwOFR7m9EMelCv8N4+hH/p9sT2DhtqOA+67NjkyALNrtZ2kMxzCgrGHQXxy1Jm
	 L0a5FuZ+xDkzwO/eNfc6a3XkpZmye08rQ253ao/rbAEP8Hc+m7q1ko27WVucksQXaX
	 IZw9C0iYJVdMA==
Message-ID: <sashiko-outbox-264125@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 15/58] sched/deadline: Record the root domain
 holding a task's bandwidth
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <1c56881b365229a4c2f6ae9f92a3027db5231c9d.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <1c56881b365229a4c2f6ae9f92a3027db5231c9d.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 17:29:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] sched/deadline: dl_departed_lock comment omits unlocked
  dl_bw_cpu write
--

commit 1a18fdd60a07a9233f7ed7240cf83e639cd24c83
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Record the root domain holding a task's bandwidth

This commit replaces dl_departed_cpu with dl_bw_cpu to record a CPU of the
root domain that currently counts a deadline task's bandwidth across cpuset
moves, CPU hotplug, and policy changes.

Link: https://lore.kernel.org/all/20261103-b4-sched-dl-bw-fixes-v1-1-dd761f=
e005b4@redhat.com/

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index 137a8509cfe1e..393841ada4275 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c

[ ... ]

> @@ -262,8 +262,8 @@ __dl_overflow(struct dl_bw *dl_b, unsigned long cap, =
u64 old_bw, u64 new_bw)
>   *    starts. The walk does not find it, and it was not dead yet when the
>   *    list was put back.
>   *
> - * dl_departed_lock protects the list, dl_bw_gen, and the dl_departed_cpu
> - * and dl_bw_gen of each task. sched_dl_overflow() also writes
> + * dl_departed_lock protects the list, dl_bw_gen, and the dl_bw_cpu and
> + * dl_bw_gen of each task. sched_dl_overflow() also writes
>   * dl_se->dl_bw_gen without it, while rebuilds are kept out. Take it with
>   * interrupts disabled, under the task's rq lock or pi_lock or in the
>   * rebuild, and before any dl_bw lock.

[Severity: Low]
Should this comment also mention dl_se->dl_bw_cpu?  sched_dl_overflow() now
writes p->dl.dl_bw_cpu without holding dl_departed_lock right before updati=
ng
dl_bw_gen, while rebuilds are kept out.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D15
