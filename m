Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259127;
	b=x4dTYqsGTjPykBL5JNn/F+rYa5TvZzK7k8Inuun0XwnamF1/GaKjB4vIM48lcOVi6ujC
	 IOy8D2cd6wGn3TZ6CV5ooYmlP+d6OsUIzVNQIibiOq3Tb+Y6NTcDhMhf/hpYaPtWrM8iM
	 OO4e/OfyXK1UXBKr1PetdKj+j/24yHCyvSOrlwl9YRsccvxUXvHgzXmaNNnLbmlqOxvTB
	 Zon/GQklXdDAQP2FUtnG0mMX2Hof6Ry7Hj+a28pq+D8ZHI/csIwOwPLcoVln0y6EP64Hv
	 dnHnt6ZbSqEilUMEQ1t51Z4/r0IO+ObBgeDy7NQP6mKzZZGdVhukXQxwqavEJHy/IZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259127;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XAESL+/HWfYOEDZV9fUlrzSJObocACLH2SvXt9fvyIE=;
	b=CHSuYXAqtQAOd6XZUBFQbnEOh2M5qNOuVOSCoK0QYgpZlkPwumgCd/vH7HuEGvt/1BHt
	 1gWmzZ347z+XvHjdnWQ3T8NPrBK2sfdJsRw4NEKifhWNAME8q8KcE+QdvUq0x60kVvIpo
	 Lv9Nece0xvj95KSch+2Xu/G2E9qHQj/JT0QHsvkk2/wOC7bU+89GC/h3XIt6sF70I23Lw
	 obit2UCBHiM3lLp8dmiFXAib8AspUHDA54koGmwN9V7AXGfzxAmK1z0NSgTeJpoxZCHU5
	 dX6QLDRENyrBEMZzg66fbj+xudfB4iXsvMhk190awvmQ1R3aR5PPsyfsJVaXF4vnYSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=TGdfzULj;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB03606A697;
	Mon, 14 Dec 2026 14:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EB03606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=TGdfzULj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259119;
	bh=XAESL+/HWfYOEDZV9fUlrzSJObocACLH2SvXt9fvyIE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=TGdfzULjIXIqXAilrsTXzUh2o2LFosFji5BMUBVH+T6VFA4UVUAqvQ9B9SaZKadDX
	 q9VF9pNPsC4SJrmXkqUtD13CO0NZrj4Jt9RshZZNFoimqNKeN49J4cwVroK4rCcGxO
	 UHFdqHXpjgeHObhvwU7OUru2ikGEX8vxK/9bcaJlxMXQGKU1ox4FhuGV6aleeGwej3
	 uyGJzraqqJkdR8hALTf9u0TwYbkGqboXo21pPbZd5f8ZCXVXkaKYpTj1d1qWVaPF9/
	 LlZJ0zzf5bLi03OjUQwF5sIZ6zcCjyCJ5OcP+eZZdw1mP9PmbwL67Cs+e6PFQSzUQd
	 EIh4aeuaNEdvw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qM66cJzfZF;
	Mon, 14 Dec 2026 09:38:39 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 23/58] sched: Make deadline policy changes wait for a cpuset attach
Date: Mon, 14 Dec 2026 09:38:12 -0500
Message-ID: <20261214143837.763930-11-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264155@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <96699cce20b0dbbce7ac8752235445e8637329b9.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264155@kernel.org>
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

> Is this a data race on attach_ctx.in_progress?

Yes. It is the same read as in wait_attach_done_lock() upstream.
wait_event() reads attach_ctx.in_progress without the lock. The value
is only a hint. The loop tests it again under cpuset_mutex. v16 keeps
it.

> Could cpuset_lock_no_attach() and wait_attach_done_lock() share a
> single wait loop?

They could. wait_attach_done_lock() is the upstream loop, unchanged.
This patch adds the killable form beside it and leaves the existing
callers alone. v16 keeps the two loops.

Thanks,

Mathieu
