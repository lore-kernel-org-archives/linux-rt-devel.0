Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460004;
	b=jbAoz6awp3WROhv58SA58Q6l+b4Rk2Z3bFHH+sdAGSyNz63u7ON2Uu3JvFjIanhDuzq6
	 k111bqUNUmNWN0v+PQw38bq/jJqcOpqgHQaxijROZhL5eYPlvwr5N4+cA0yVyO13fx95/
	 FXvkhFrI98wYL0+4tMsb5H0nXlHNRVI6+sA3k5dtnLws8ZSPIOzC6HnHsliKB0RK/T9JW
	 yknAVrKenqyUh2TxHwG8Jo1R6qV+q+BO4pjqAB9mPzDDBWX44Q4lglKe97a9ZCbRSEAm2
	 O2DwbbpttKE8Q7wNXu5CWCh+DorwqqCEt/H1DevpFYETK6stX3eXpF75t6DBfBmLkZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460004;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mQ2feo/JjDeLHV5oCcSQzM2wFRtwNj/CkZEMsjwtgnU=;
	b=za6tJoJb8ljgw2bIWho30Q7eKd0SQzz6VXgX22ElTcnOJ46msirNNy/Q5sbGyyYKMPXQ
	 dWPKqBeUjVJ8B8qfu9NimMomLC9hybb3qqRq132ylbMHWh+9jQdeW68hic9LszDS94U/+
	 sxeiWjFfpU8Ou6SlrI7yXzK1ehhZRtdq8f+P1APSwXzr+oYDFMvy8bh4EG3PI0OLvgSdq
	 nWgjtI5pls0gDpiYVQw7t5NDL9/b9UqkNjC+z9rexe/7srZ9ab5iHUbx5jtpLpdmtlu6U
	 /utY7Gp+4THVu8XpLhRKSi/MARHjwYVn52fTdkaNkJ75iIhI4lYOYKFoLVOZQ+oafPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=jCRxqjOT;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7FC6606A6B7;
	Wed, 16 Dec 2026 22:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7FC6606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=jCRxqjOT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459996;
	bh=mQ2feo/JjDeLHV5oCcSQzM2wFRtwNj/CkZEMsjwtgnU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=jCRxqjOTZeqKdcT9y4pHkrH2tQpgHoWu4L6IWc9CvBqs6Br+uKDc4xDWw/pvWZ1QR
	 Jex8r7b1r+96DTT1MnTWmDk0riXM1BfcX4mzI2E5EUKqn5a1+BGvL0Su3fjaXuuRGt
	 j7xoTl8SiR6oGaFzCyODMY+I0VQ9hAIRbvwQyN7zjClllFzVL0qH7GX4DaXKcv1P4p
	 9E1Zc4p1rKgIh/Bi1RzS5ngvyu48+FCeQCKL4kRwbAKrY54KepkOGKwrxUmWQr2LpE
	 ohJUJvhpGoeyoCDVrhlLTeOmUWPlYm1eTll7hDjkkSZUEpel1nlu5bMoHHMZ1U5VmF
	 jsb7qJRcX5eeQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6N5YLgzh7P;
	Wed, 16 Dec 2026 17:26:36 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 49/58] selftests/sched: Test parameter changes in deadline_bw_test
Date: Wed, 16 Dec 2026 17:26:22 -0500
Message-ID: <20261216222630.904622-28-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-269130@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <ab619a5a6c2d55166b78c4e25493869e08e47a8e.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-269130@kernel.org>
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

> Can deadline_widened_asleep() fail spuriously when HRTICK_DL is
> disabled?

The reply to this question on v15 still holds. Without HRTICK_DL, the
runtime of a running deadline task is checked at the tick, and these
cases can fail on a correct kernel. The cover letter lists it under
Known limits.

> Should constrained_after_job() skip rather than fail when the host's
> configured limits do not leave 90% free bandwidth on P?

The reply to this question on v15 still holds. A check of the configured
limits up front would tell a host with too little room from a leak of
bandwidth. A sched_ext scheduler that keeps the fair server is one more
such host. The cover letter lists it under Known limits: some cases
assume the default limits of sched_rt_runtime_us and of the fair server.

> Does constrained_gap_change_running() need a sleep past H's initial
> period before creating T, matching period_rule_case()?

Yes. Without it, T wakes H in the first period of H. If the start is
delayed, the wakeup can shrink the runtime of H, or throttle it in its
gap. T then runs sooner, and the case fails on a correct kernel. In the
next version, the case will sleep for PERIOD + 10ms after H is ready,
before it starts T.

> Can run_p_cases() avoid repeatedly scanning the monolithic
> /sys/kernel/debug/sched/debug file for every metric and poll
> iteration?

The reply to this question on v15 still holds. Each read costs more on a
large system. The wait after a case ends as soon as the values settle,
and stops after 10s. The next version keeps it.

Thanks,

Mathieu
