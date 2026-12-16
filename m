Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460003;
	b=LatMS83bGIr7CWvUcsCnc1Km8MgiAzlFS5rbWVSAPEXgtoBvvFaQ11YgdgiknlsJrJcv
	 4t9zTBv4XWF/8tODNtb8bnpytwYSQeWfGxoD9Dxu57Fxe6JMr+SMpkt2kJjWBCGiKA77D
	 Z90TtcdVeZMilT4xTAWQ1Wia7PR8Mp4JYnfFRHV0f8vDdTZWbsa7q7UrZVQJvB2ZqhWa1
	 mBmFuovj44EqPX87kmPB4kPKPbIUSovMvgD4kBwHCw9nevOi0LID7vkM6vKywtxMLOiGw
	 J0XylBBz3OFiaGYW54SXX/F4jes0QQ8te8nEKqu1BjtB2VHubTUBcx8RMdcpWNyfBgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460003;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ddgiS4R0Kz6j4/sb34i+N8SYpCbw5ab/Vmd9GTNTBPo=;
	b=c38pT/sK2+qOQ4lwwkNoShBYrgoKAn5AqTDnOKJ/rb9CdPovmSjIjDUgjGp92RtLf14o
	 bwlrlr3lY7Xj51WdWYYf16TWZSLtOqrsImWqgn2ujl7h9xGiGjGFca2t2C91Jq9ESLfnS
	 OWF87p24BefLjKFO08ciupt5mTZfZufeVoDGwwNHr6Ttz0JayduXYJm7G+odd99uuiSxU
	 b1mR6SJz3va5+1mhMyUjyGUPMO2q0UpVi66UbwFkccDd9hTCEXThsJUfTMsYfnEQ4V5hQ
	 wf9vWN0K1vDqS0KIP6k1ZZLKnRILekLvSFeabUzBxPkApM+WQjuZPQ5eGBqOo03NsrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=s4DzcVf8;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F4CF606A337;
	Wed, 16 Dec 2026 22:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F4CF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=s4DzcVf8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459995;
	bh=ddgiS4R0Kz6j4/sb34i+N8SYpCbw5ab/Vmd9GTNTBPo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=s4DzcVf8F+mjRHmoeLkeXzqer3eYXhnUO3u2WXfc13k4lcc83vihU+OYLPUFh1ndZ
	 S9rrgTxcnHoQKEOYbIoyBsKfhYb5G+NAx/RGOXTq4TkN2N6A7OX+Han1kSFyoW07Ja
	 Fv3vn4XmTDPSV5xq6NFusddfkU9vBM++ixHtXQRLyom4SAbz7voF32Hoa1P8qsQ+5F
	 kYGjftWC1uTz+QI1aGQIJK+Ji7k5hFnCimnM6LORTWLAwl5qZhEC+4zLUOVPxofN1F
	 NhLsJOHdFHTnE28JYUjGkG6Y6Iw2OP2OP+K9gg6etUR0FyYeuK6p/7zb1VUToLkPU1
	 aHlL4gwHoY9tw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6M30lZzgqx;
	Wed, 16 Dec 2026 17:26:35 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 30/58] sched/deadline: Use HK_TYPE_DOMAIN_BOOT for the isolated CPUs of a rebuild
Date: Wed, 16 Dec 2026 17:26:10 -0500
Message-ID: <20261216222630.904622-16-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-268972@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <8dff844b1204d7edc1e9a72b9a2c9089bfa944e2.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-268972@kernel.org>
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

> Can switching to HK_TYPE_DOMAIN_BOOT cause dl_add_task_root_domain()
> to panic on BUG_ON(cpu >= nr_cpu_ids) when offlining the last
> boot-isolated CPU?

Yes, on a tree stopped at this patch. The CPUs isolated at boot can all
be offline while an isolated partition keeps the default root domain
active. A task allowed only on the CPUs isolated at boot then gets an
empty mask, and BUG_ON() fires. The next patch removes the BUG_ON(). In
the next version, this patch will take the active CPUs of the default
root domain in that case.

> Does this regression miscount SCHED_DEADLINE per-CPU kthreads pinned
> to cpuset-isolated CPUs into top_cpuset's root domain when no boot
> isolcpus=domain is set?

The reply to this question on v15 still holds. At the end of the
series, the rebuild counts such a task on an active CPU of its mask, in
the default root domain. The offline check refuses an offline that
would move it. That check is skipped with admission control off, as
you say. The cover letter lists this under Known limits.

Thanks,

Mathieu
