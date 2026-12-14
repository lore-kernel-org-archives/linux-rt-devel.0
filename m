Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259129;
	b=yx/fIS269KutBspuR/yLz8aRRzPdgUzBm4J+cKNXn6cTccEh7nHWr7Wny0NpPvhjrU2m
	 gAfJz6peoEQweo+WTUOKNIZZSEHADchAVQwSC+bJbAIWDT1cqxcdSKYrtD9RmkSnQmCs+
	 gRKE5BddnumhstAxhkNHBdvLLPnCLcfxM3aLsFvsh00UXAIOPmw6Pe1XNXxIuD0Zxvnvt
	 tP69SxJQVR3NFI2fmCPVuppa6u3bgtsl5PfQcyRPvYc4CeZpf7zVbnKyUVfVKUe12fD7e
	 d1/RcYrqQnSjHGVSU8xhbSlcXrSkqo8qm9lYAN9jpvzl2Mx4tTiv9Si2Jbk2JvNtgAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259129;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LQ5vwvuJd9/MQKdLwGaCTCP23RdYmBzDrjM8SZl5M+Q=;
	b=lW6PswpQ7u2SfSRcGEqfxxaw4fpjt8cMwJ78YMeaeb2KDfOockruKr96dthVrmUO27z+
	 Z1PzP7El0l3gzIEF5OvSLoVwI+uM1noe0esTsmuPYYAJmkfhmJmi5xUyo9PazzXTtcEZh
	 S3AEIWEjXfXzB8Y/vDdVIQ0s6g66QQa1rS6DPScJflq7F88QHHaGd1A4gMjMAyAZy+5yh
	 bJCSt8yt7tHV6uaLnber/U7JcvyaUoM7MKJC/mRctlxqqpFgv98hXnxxV1hYQ3220reCL
	 pIYapor2PBPGeDxjXVC9ispVcYd7T5jjPXCrkWfZFQnEXbb1mLsZ2eDLV7YS98wxmoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=uRNLsmcJ;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8BE60A2621;
	Mon, 14 Dec 2026 14:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD8BE60A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=uRNLsmcJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259122;
	bh=LQ5vwvuJd9/MQKdLwGaCTCP23RdYmBzDrjM8SZl5M+Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=uRNLsmcJcytk7gkaMgtx6Q2RquTs0SyUSiVLrHc3g8XPfzDbrN7DyJwH2aBfYBcuN
	 irM6vB77VuGXzzd7oLlGZREs0lhUEf7P9g4jycPJsbRBhiHWog5lhLLT/SbwIw0KnT
	 xudot2AmoKirs2shKIdI88XxOxt4f7GZ2B8g5pP6iKIUHK5qzJo5S+L+uOPlKHR996
	 tJlDIRWoXlUjbvNX/9h3WrhBmgBNDJ1oGoi1XpJ2thEQ/JhNOAqOBofL8n7t/o6eAB
	 dCjoB0CPAMIF/cknX7XIWsebnFDHh7pVW+iKnRMNLM9spDM5Px+2ZnB8vUzUDjWzPp
	 9POXjZxTBlcfg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qQ0h7JzgNH;
	Mon, 14 Dec 2026 09:38:42 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 50/58] cgroup/cpuset: Add cpuset_cpus_allowed_rcu()
Date: Mon, 14 Dec 2026 09:38:31 -0500
Message-ID: <20261214143837.763930-30-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264225@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <9fa9ee441612acb6392ce078592ab3b4fac093cf.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264225@kernel.org>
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

> Can guarantee_active_cpus() return an empty pmask when called under
> RCU alone?

Yes, by reading. reset_partition_data() writes the intersection into
effective_cpus first, and copies the parent's mask only if it is empty.
A reader under RCU alone can see the empty mask in between.
__cpuset_cpus_allowed_locked() then returns the CPUs of the top cpuset.
Outside a rebuild, patches 52 and 53 can then count a task in the root
domain of the top cpuset. It stays counted there until it moves, its
bandwidth is released, or the next rebuild. In v16,
guarantee_active_cpus() will go on to the parent on an empty result, as
for a cpuset with no active CPU. The message of this patch will say so.

> Will this trigger KCSAN data-race warnings on cs->effective_cpus and
> subpartitions_cpus?

It can. The reads race with the cpuset writers by design: the message of
this patch says the mask can be stale, and the caller accepts that. The
cover letter lists the stale mask under Known limits. v16 keeps the
plain reads.

Thanks,

Mathieu
