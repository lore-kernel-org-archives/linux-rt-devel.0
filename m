Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259128;
	b=BRmtg6JrONvwL1FqUUDmaxAD6Be7yc78M9CmyCi3QlAkX8ZJHpVyqnH4oNiWlGfF3qSw
	 jPQytXZRtGLNaXqa4K/yZUn31rDHNwIUC4TA/d4cQKHC0Yyur1oAEvYb+zbpZ2AMD3TwQ
	 FevJGLs55wMH3OBR8WJD65RYDlsx29ggpcDHQWCiJilB2wFrR9RqM5LSt+7KBtUfjk6ds
	 YTk2DrF1hWvzGcqemzEq43P/nYx3UeWdZH6/F2cOcE5HEdpev089vmE+mAXGUdotKdtMC
	 pbS8j3zAZwpWhM/k9y+pAr7FIyOMO7znA4z9Dml8mw8yD7/N/0PXF+m5Dm4TiBajl+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259128;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bQqTzToGOT0zy6IDu+peTWaFH7hrjsKf9fXGTIafG7Q=;
	b=sGTCTCV2A124BsOVsGjK6pwoWKibKMLbXS6G/UE2dmL41rOzLOeFfpIPMxuGTm64k8XS
	 CVZsKUJL3/P9w+tJKChs0g8ZD1UYFDFasi3WbXSHn9tb/MAC9N/tKQ9I6d+zFQYIQKLaf
	 h8SA+SicYPCb8D5XzvbAnUpMWc2T27wrUIoFMDmtyA2IiXvZ6EX3bCQQFXR7wNl8Iw2+r
	 knNPCktDsaYnOU7YQgGoG9/SIJFvMNHkrROt8rgmHNmZ8IpYgsVvhR0Z0IUETIX3yo/MK
	 LXAYLRmuyLdv/qHGdqN778ZEEyHE+x06sphbpdC3mR1JWa0GXlnLMNgMbqO8qDcKGbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=JCQ9nCVX;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75275606A6A6;
	Mon, 14 Dec 2026 14:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75275606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=JCQ9nCVX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259119;
	bh=bQqTzToGOT0zy6IDu+peTWaFH7hrjsKf9fXGTIafG7Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=JCQ9nCVX9ODE2FjHtAoJXStPHtuP5zLCn4ApwWduQWMfsW9ucLL/CZfRdgOrLa3T9
	 fYwU5wmPaF13UQg2COgL8lvNbLi+Fzs8NXrtw+8pDHgo1mB+E7YZsAC1Gqd18D7YYa
	 KNh+SLCrgvERSI213EFabVkF0syILPsnwLp44vrTXdKGSN+m76eBu5wvEQhXu15kLA
	 Seyv6TderdYpC/XISw3TFOcS2cM0QAfo9OeQmsEBuDArW8zO9SQOvVSYuiuX02iNe8
	 H3uyw/ixzJBzAz4TLHzR3V9Kxe6h1tQhm9ZbiBH0MXRRpRq/GIVTzmqpf4A5fX4ja6
	 Qe5fLIZwWvObw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qM4QXVzfvR;
	Mon, 14 Dec 2026 09:38:39 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 20/58] selftests/sched: Test the root domain rebuild in deadline_bw_test
Date: Mon, 14 Dec 2026 09:38:10 -0500
Message-ID: <20261214143837.763930-9-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264149@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <e7a77c8aa46dd62491e0c0fc071b5eb0ebc4abf4.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264149@kernel.org>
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

> Will fixed-size cpu_set_t masks fail here when nr_cpu_ids > 1024?

Yes. With nr_cpu_ids above 1024, sched_getaffinity() with a cpu_set_t
fails with EINVAL. CPU_SET() also ignores CPUs above 1023. These cases
then fail on such a system. In v16, deadline_bw_test will skip with a
message when a possible CPU is CPU_SETSIZE or above.

> Can these early returns leave departing bandwidth counted for the next
> test case?

Yes. reap() kills the sleeper, which wakes up to exit. If the exit takes
long enough, the task keeps its bandwidth until its 0-lag time, and the
next case can count it. In v16, both early returns will sleep 3 * PERIOD
after reap(), as the normal path does.

> Will comparing after against base_off falsely fail on asymmetric CPU
> capacity systems?

Yes. The case assumes that any one CPU offline leaves the same room. A
comment in the case says so. On a system with CPUs of different
capacity, this does not hold, and the case can fail on a correct kernel.
In v16, hotplug_departed() will take its reference with the same CPU
offline as the case: the CPU of the task.

Thanks,

Mathieu
