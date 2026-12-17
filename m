Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534472;
	b=oRRUohGnZCvXA0+yd2qMnNifZCeopXBBTiJ7E2N4lznmNMvC4vSIvLuGIvFpYnh2hv70
	 9BoiktDyWT+OInfVbgIDiiCI5r49oLSBnSOyVsGH0NVbs/aCEeyB+SMx14GdUPc/cBq0U
	 mPBtTDAB+Od5r7ZZboOx3vZIyXx0aHtiVv/zv/eKm/Qsri8S5AUuVfz4uasqk0fkH8tbU
	 k2yupm1qT+yaBbLmQJjk3fTzfm+P0Nwve9vK728h+kHgQe7M9PTmFLyECEiuX1JcEs10B
	 c5kQt9MfxWQ32kKAoB4IMko7aaYSjnIRPtEfRINFSle9gVPayeFQfQnxLhIDUSP4zRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534472;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IWpLgQXu18k41fIs/pAe/4s5QDqNvpG1EsuZj+vAVF4=;
	b=Qunae4+58x1ZfrGoC75N4Tgc3R4+yoKPHQKHX1O3LZBNj97ShiL1c7WdjuPfOOo2GkKe
	 7EfcSmwL1rLchOkdKfghiK+EqCx4Xzu27u9dy2/dWGJUvUIBm3JFXPK6C9Sl8DCNSsMEq
	 9fB09iDPJPohqsiflh/ZqCboGSzi4HfrnLjFoqvhHMp64XsEZLaCb8mo7e6DWnJQBNORs
	 fMxdJap54KJgi6hdvqCeRurl92gLiiRF+ZRskmcY3L0LbvyGAcHbJkCVNM42/fH81xVxl
	 /eH3LzHbFL3MVZDt+HTTm0//2Nb1eEMDntfzrYpX3XGqGdEtWs6OwAKXQwDF0hN6a0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=tNchF+gM;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3750C606A32D;
	Thu, 17 Dec 2026 19:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3750C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=tNchF+gM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797534471;
	bh=IWpLgQXu18k41fIs/pAe/4s5QDqNvpG1EsuZj+vAVF4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=tNchF+gMVULAtuqIqaUAxcEiLKozKE4Xxj6+I9TGnWUOZwVjwYigk+SycW7oPqmb8
	 WNz60nIgIn4qih4YrcJ4ppYs5nA1WwSBphMKyCVzXU2QbJDHs6i+s4GObNMJm+iXsV
	 0AJ4CxOt8KgQvz5l+dCDvsUWlDll+WWZTQWg3d3lCIuYd6f6Y+8/0CrMQNuUVW4ale
	 HaHVQouX7LkALHo7NNZS4wLUyoA6PDAZUA7QT+/oYicWQthRHCMl8zlhYzScCnd7m2
	 Q5cmhqkFpyWuguJmXjFIdzF3Lz8iQ4c1wjLqVCeQIbLKq030SWOxW0zfpPTJwI2llN
	 folACuFx3eWEw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jr0fb0byfzhGx;
	Thu, 17 Dec 2026 14:07:51 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 5/8] selftests/futex: Test priority inheritance on PI futexes
Date: Thu, 17 Dec 2026 14:07:48 -0500
Message-ID: <20261217190750.953160-1-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-275959@kernel.org>
References: <20261217184253.949709-1-mathieu.desnoyers@efficios.com> <20261217184253.949709-6-mathieu.desnoyers@efficios.com> <sashiko-outbox-275959@kernel.org>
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

> Can building the chain sequentially here hit the 30s kselftest_harness
> timeout or push run.sh past the 45s default kselftest timeout on slow or
> debug kernels?

I measured it on a kernel without lock debugging, in a VM with 1 and
with 4 CPUs. The test took about 1.2s with the default max_lock_depth of
1024, and about 4.7s with 4096, the largest depth it runs. About 1s of
the first time is the 1ms poll for each thread. I did not measure a
kernel with lockdep or CONFIG_DEBUG_RT_MUTEXES. The next version will
keep the chain as it is.

> Does SKIP() here overwrite a KSFT_FAIL recorded by EXPECT_EQ(join(...))?

Yes. In the next version, the test will return without SKIP() when a
join failed, so the failure is kept.

> Will pick_cpus() fail with EINVAL on systems where nr_cpu_ids exceeds
> 1024?

Yes, as answered on v3. timeout_owner_running and signal_owner_running
then skip, and the other tests still run. The next version will keep the
fixed mask.
