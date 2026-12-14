Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259128;
	b=VTVyZ4aBT7AEfGZy4BwculURiyExPhtG8yrexFKVV/+sZJRiaQw4Yk/197M3mzu0VKL/
	 ggvSHY6Q0Hm6D5KK5MNyCICLf3D1DE9m0j52KVA+eYua4eTwzQ1DVuAHx3Sk86DKa+TTP
	 qfyJ7wCDtRDMlFEkezOW4bJTRztzK07hgIlqbywW+dw0KfW45hbPfgEisJWnWKIN10FXH
	 aC6Eriu+A67+zJ0jIkaMe5WIiRx9YIUbOLA6DBd/cASInMdL4wB/moudXI1rRCH7NVonv
	 /m1HdpD/I+tRdplBIKfJKLt1x+vpZK2SCWc4Vq/MidHWDoMu9E6ZcXGQjcoeAaG40fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259128;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8EyO8xT4QtgLTxOj1BYjVifQYhi1P6nmSBKyv10V/mo=;
	b=VQ4K9PNoMz2MtA8kXf+pcphO7EpBdHMwYfv854tUIAI23yykWgQzs0f+U17KhH09nSPm
	 2GG9I1IMAHGSfBUf0ES+tG9Xox3dl7eoe59FfJ+GuKeq4NmvWakgwIvUG29CBAVYgFMsd
	 aAnXYVKQxyjK4BpN9qVGztq9Ri0ut6Wb6WvopTxopuiWyfFJ8dY6XpZBCDDzMfSpAuTWo
	 vOKnC2kbXFmlnYLxVgvALV0gnFS8gHmOP+VedVUKMTsS/OSi6z5qetvVaL2GxKDfHdh2T
	 GGCARP1SIHBa2CVI6K1rZx4XemoYIhsiDQmDgNc9Wg91t7Jq3fu8or41CflVzkcg2QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Wey96y1Q;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75071606A69C;
	Mon, 14 Dec 2026 14:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75071606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Wey96y1Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259120;
	bh=8EyO8xT4QtgLTxOj1BYjVifQYhi1P6nmSBKyv10V/mo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Wey96y1QC1h5wgNk3TVI71JlPLeS5oVLDtrqv4j7nFKCui3LOdZjc/W74uWaNYUco
	 EHcQIbfCgpj2hDVu+oHn5ugKNKPj24Yl2WrdFvRtii2buUcYTlaEo38yJJ7ay9mPgj
	 z18/a3bGi442kPY7hkTmDb1tzQAxD22JvGJ+BoFoMncDbUrAculPF42xdks1oFu5Sy
	 u6umOqwakmRe/Uyv4VgjqJFP5AIZMn98Abwv5UvMLN2j8LBxBEupDxiYkFWPODQYLv
	 RF2UFJzsfVmuYOTrWuOBHt6l7VogqRI5V70rLRQ+3bwt+droMesUl4RLYm1NkibqaI
	 M8QdPabmUlM7A==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qM6xB3zfvS;
	Mon, 14 Dec 2026 09:38:39 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 26/58] sched: Make sched_setaffinity() wait for a cpuset attach
Date: Mon, 14 Dec 2026 09:38:13 -0500
Message-ID: <20261214143837.763930-12-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264161@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <462b59d4bf2dd0d1380d84ad166c0fc2719896c1.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264161@kernel.org>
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

> Should this lockless read of p->policy use READ_ONCE()?

Yes. The read is meant to race with sched_setattr(). The comment above
the loop says so, and -EAGAIN handles a change. But the compiler may
load p->policy twice, once for the flags and once for the lock. The two
uses can then disagree, as described. v16 will read it once, with
READ_ONCE().

> Can this retry loop livelock if another thread repeatedly toggles p's
> policy between SCHED_DEADLINE and another policy?

Yes, the loop has no bound. Each retry needs another thread to make the
task SCHED_DEADLINE after the read at the top. That thread must switch
it back before the next read. The loop ends when the changes stop, or
when a read sees SCHED_DEADLINE. Meanwhile, no fatal signal ends it.

In v16, the loop will take the deadline path after the first -EAGAIN,
whatever the policy. It then runs at most twice.

Thanks,

Mathieu
