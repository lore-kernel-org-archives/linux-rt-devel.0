Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681333;
	b=IYIbLv0fmgcvgW9gsx7O0qPv3dK3/fgKRG1vDvYxEJSkEwNJyzIS+S4XdTRC5cHAYKxG
	 BPnM229Csw9jYjCMApgzzOLp9aCD7sx0DGjIWm27f5oufvDHAHBtYaJHFegmXEMLJC6uQ
	 PiUZl0BE18latqT3fflVjCnpAfzX5e1+0ALpbL3ypBnoIH7Q90MQYQ24on+St2+DHEo5T
	 LjeHjVdI92ZRDfrnJtqDcKNDbIuqtpApcLdPH3vUIbPLOCu0wsT8/UgQ3R9loc00pnvQl
	 Vplj22XPk2VR2RDz/X/3CvQQ+6dlpsyM2V7A7XwFm6pTfls1Eg+GK1Yeng8YUoAMu5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681333;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mNeC0RkOdpe3BmuYJnuHP9wbrA0KvXa9jYaniG1/dJE=;
	b=He7qAclWId79Um/hJZPKyVhlTIbNb7LKnTWbsSovaKUnaeK/RrNMd5Pjs7sfnRMwVfxE
	 LAqidourSGI5HEIJp8y9oghYvpgISc7ZZ9Z1QFzzkEzR3OlMXC9kS2j+oNwYYoqJ235js
	 V3IJ/KXK4Xx8m4YSx+f3yfIWrPU3uEw6k5BvoLjF7qLcoL9MYfGM0P4ly//fCzgrByduo
	 QBrUfggiErnS8x9S7XqS/mTLGtv5uI6CKEB0k0lqlYXCTS4J0qiLYqPz4jL7FA3zCZDtP
	 pMhRSHVEd7kxpHCiQBKt+14JgK8y3nS4CJLlQiy+nvNdKjZVkCFeiwI6PWmG2Sc+5ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Gf3OUvcW;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B1E260A260E;
	Mon,  7 Dec 2026 22:08:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B1E260A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Gf3OUvcW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796681326;
	bh=mNeC0RkOdpe3BmuYJnuHP9wbrA0KvXa9jYaniG1/dJE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Gf3OUvcWTpi70COTG4TWWuYH+P9s3znIkU6Hv91IyvZuA04x1nDd/96VOSg8Ka8S2
	 G4KGg9yoczt/jJ30cwcuos8sN5Po8PEniwO8EjkUAqEpBJ458LyFHrZ5SkY/4ZXrpR
	 nuKBJNuu5cjDna0s+ILTkhu7AKgq0pogrXCDkUOzpXzsH5wA7iBmf/JTofeYRgUX35
	 2mkhOLDfqrfxZJQn+NR1c7Lyq52Yds9TKrYd1nuV3pJ6m5KCZSYpj0ia8Ybw3+WSLx
	 GL8p1klubBiDo0befmn7Vyc/3YCqTVDYlfZOsr5ujut9TYJYs7Ced8qOxElLghcNoS
	 G03tfEbDU8ouw==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jjx7y3swTzcGt;
	Mon, 07 Dec 2026 17:08:46 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 38/39] selftests/sched: Test PI against hotplug and rebuilds in deadline_bw_test
Date: Mon,  7 Dec 2026 17:08:40 -0500
Message-ID: <20261207220841.513911-17-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-248338@kernel.org>
References: <cover.1796296313.git.mathieu.desnoyers@efficios.com> <ceab3fa46a86f65e713bb4f465dfd302910f82ab.1796296314.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-248338@kernel.org>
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

> Can publishing rs->w_tid before set_deadline() race with the parent's
> startup check in pi_deboost_during_rebuild()?

Yes. v15 will set w_tid after set_deadline().

> Should missing PTHREAD_PRIO_INHERIT support skip the test instead of
> failing it?

Yes. v15 will skip the test.

> Does calibrating dmax before starting race_t(cg_r) miss the 1000-thread
> tasklist walk?

Yes. In v15, each round will raise dmax to the time of its own write.

> Can this continue allow pi_deboost_during_rebuild() to report KSFT_PASS
> after executing zero rounds?

Yes. In v15, the test will count the rounds it checked and print the
count. It will skip if it checked none.

> Can an early timeout of W trigger a spurious "W does not boost T" failure?

Yes. In v15, a round where W already timed out will be skipped.

> Can an uncapped dmax push this total_bw_of(cpu[0]) read past T's 0-lag
> time and cause a false failure?

It can. In v15, a round where T is missing will be skipped if the read
ended after the earliest 0-lag time of T.

> Will polling total_bw_of(cpu[0]) every 5ms scale poorly on large SMP
> systems?

Yes. Each read walks every thread, for each CPU before cpu[0]. In v15,
R will be on low-numbered CPUs.

Thanks,

Mathieu
