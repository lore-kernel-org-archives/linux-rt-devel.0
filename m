Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534472;
	b=dd2ObUQrR7v4ANCqXjXytvDKxng0f9T5izo/bNOhXoEP9k1spdWUduz08HdpoPh+BLkX
	 aEhd4vIlDUfrkuUbHaNbVxFO2o5YiHVKCT7GVt63bth/dKEDE1cY67iWorShT+3zI42qF
	 0Ap5vorjjt8ka0fGW6ljm0sD0jXMJ+2eHSMbRptOJ8w5QoNfnT2sFL2c4Wk/YRODK0wfo
	 bh4c8oKyJGc7e+UOQn/wLoXmxXeKQPA3ShsPn6LvXqwoNshaKQHgOBNciAzbcpwLwrZkP
	 veghS1ahQFDb02oUBlUumbfsBLFAprgwYD7q7zQGIXshBsK8ZG6vdQcQ+YBBXxMG4aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534472;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x7ZkrgPEEPHuLN/9BI5O+yxAdAk8B6xn6c8Iv6abIRo=;
	b=h8lZWHS0GdBFiieCe8uC0bprYY2aC1UlviDAbp+UCmozjoE/djCiq4rtjnKa/WDEDOUR
	 jVvVJv8AjHlHSNuT/MaRPR66nUoHOcwQQEL8DaMm1PUdVybVk+EP03c010YF6Y41sNI34
	 q8dhcOz8/eJu2OfiJ8h4hI8RwH/97MQp9CCnv9TpwnHghd0r4t48szF5BOi0kXRH+L07r
	 SIZw/zzpzX/Mbf3HlXNJCMSaXPGNhgB+0CMRNrhS5WyeT4GVl+5cYtT3ZNoF/LUxxAD8l
	 aMNkipKuhj/kSU/cz9UEAt52vHMXx8qMt5pbDUW2PBBCXYmqWVl4gJngUoXSeGnLNSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=FUymb0gY;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37447606A329;
	Thu, 17 Dec 2026 19:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37447606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=FUymb0gY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797534471;
	bh=x7ZkrgPEEPHuLN/9BI5O+yxAdAk8B6xn6c8Iv6abIRo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=FUymb0gYkSVmkk2fpKAfEL8t6Pt33DsMh65/dibYlQNPWbXSmQJtSC97ziioDgEln
	 WEW5m6T+CAHqnzPaeSS/m0noGt8I42i9NJH47inKyVeQJ6JY+Ph1UYwE234dXsLN8s
	 Y+T/hvtifeMXuq5Dtpw9O6nRGYGq79plLKW9q35+vv3JxJGQZDRybCtII8OzgMdwLX
	 YIUsWt/x5lXsy0UFBPv/o9ENDwU6+DnOahz7/1tOr4ksZp8btesxfPjSDTVwOi6lP8
	 fLN1EIYWeud6j8WPBkQuEaZ7mXhAXPT0/1hOYITvb9E2xFbafl33cbhCZ2iLD1BNwz
	 H6/aZ1iANngig==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jr0fb1MWJzhYd;
	Thu, 17 Dec 2026 14:07:51 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 7/8] selftests/futex: Wait for the waiter to block in futex_wait and futex_waitv
Date: Thu, 17 Dec 2026 14:07:49 -0500
Message-ID: <20261217190750.953160-2-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-275965@kernel.org>
References: <20261217184253.949709-1-mathieu.desnoyers@efficios.com> <20261217184253.949709-8-mathieu.desnoyers@efficios.com> <sashiko-outbox-275965@kernel.org>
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

> Could futex_wait.c and futex_waitv.c reuse the existing helpers in
> tools/testing/selftests/futex/include/futex_thread.h instead of adding
> futex_wake_blocked()?

futex_wait_for_thread() waits at most 1s for "futex" in wchan. Then it
logs a message and returns 0. On a loaded system, the wake can then
still come before the waiter blocks, and the case fails. That is the
failure this patch fixes. futex_wake_blocked() repeats the wake until it
wakes the waiter, for up to 5s. The next version will keep it.

> Can this timeout check return early when now.tv_nsec is less than
> start.tv_nsec?

Yes, by up to 1ms. The next version will compute the elapsed time in
nanoseconds.
