Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533859;
	b=JcUvb8NTjYQS6vV4DvQPaIFk1zsaSptmzEEXwDILj+DbH3TNZBwFYcsbZ/Odmj3KJkva
	 I3PKISCDSk0OOakaBAm5PzUq1GIOPAwnp3m9l3bPLTgzmvdy9VHvoHx514dy51Wb3vUAt
	 sBljjPj+LKjtqHYFgIlD0dRa3ifvByznV2iGNXVAoRsv+ISs4+cWKZB+zFpIhsbPSb7Hi
	 5ciN8lVt/t4zGSA0Mh/YIaETjNDGq2FtglIDL9Fvn1yajeL03GhCkVlapuRoi6BW9nnvC
	 kAAmiOExFV8Z05bdv0zd04yh3qvk4sQlKBQtNnHdb2yTxjd7Sl7PGhz8NlxsnuwPpgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533859;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SW54VRKgWle8JWFmtFma+ELy417oxA7Oiaq1WPLMCqY=;
	b=PLm/9KxHBhRsI8qvde8C/a5dWRzAmsQE12WHYG+sOMQQMEp5yxzcMvi9VDsHP5nymQOT
	 ZZcGJkQ1sD6RjDXlo7nIOtXymC8DuBSwxxIFXrqJOn2vOFHAKiyvY/otKRjMhvcSvTMD0
	 S6sWo0FLjcESEaMETjr46mmjar8xhDRqOcBUNeHtQlNc9cOPK14vgidS5wLPeDudwNSoI
	 XOdwqBDVLJ6xd61DXfCbwRHvp+c/98+qcIGHPvOBtTxjDGvgFVbMqAkisKAb31nzGjaev
	 rJyX4xMTbYR4m6IA2c5VJwMovuiSDubnykDDpXhER2GqttbiUaQFOa11bfCODteEC2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MNFW978F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C0F3606A31D;
	Thu, 17 Dec 2026 18:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MNFW978F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F36E81F000D9;
	Thu, 17 Dec 2026 18:57:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533859;
	bh=SW54VRKgWle8JWFmtFma+ELy417oxA7Oiaq1WPLMCqY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MNFW978FiERfcIZ8GmYHDs2WQ2TH+/t5KgOh1x7ikhRdKnyDuC4Qp34reul6jf4VW
	 VkeT3yOsVMzrmvAI4wmeP+LZ7tB1T3jHAZh18NgcSEHcBsNWLFUC2Z5dFl6WAtOZhL
	 M7L2Hd6ptyyc166CCmD7dXCGQIwgBjFJ6NYi49X09ObDmY7igMFxkv7wFQigAjl3wz
	 OkvFc/zo4GM6UklremV81Ma4y4yZjUrcNyLPo81dWylHZ+vqPggP73SAKA/UbA4v/i
	 bAMB1VMcaSOB2BNNcX0TUzXRujUKsQJfCv9GfrzwAhV3D8VqTUq0cJJYAhVqfKUO7n
	 MeLhuahbUty3Q==
Message-ID: <sashiko-outbox-275965@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 7/8] selftests/futex: Wait for the waiter to block in
 futex_wait and futex_waitv
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261217184253.949709-8-mathieu.desnoyers@efficios.com>
References: <20261217184253.949709-1-mathieu.desnoyers@efficios.com>
 <20261217184253.949709-8-mathieu.desnoyers@efficios.com>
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
Date: Thu, 17 Dec 2026 18:57:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/futex: duplicate waiter sync in futex_wake_blocked()
- [Low] selftests/futex: early timeout truncation in
  futex_wake_blocked()
--

commit 026dd2ca7c8f7b407fde68ff8d39210b3dc9b0b2
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

selftests/futex: Wait for the waiter to block in futex_wait and futex_waitv

This commit adds a futex_wake_blocked() polling helper and updates the
futex_wait and futex_waitv selftests to use it instead of a fixed 10ms
sleep, while also joining the waiter thread in futex_waitv.

> diff --git a/tools/testing/selftests/futex/include/futextest.h b/tools/te=
sting/selftests/futex/include/futextest.h
> index df33f31d69940..bc76b5a2dbadc 100644
> --- a/tools/testing/selftests/futex/include/futextest.h
> +++ b/tools/testing/selftests/futex/include/futextest.h

[ ... ]

> @@ -118,6 +119,34 @@ futex_wake(futex_t *uaddr, int nr_wake, int opflags)
>  	return futex(uaddr, FUTEX_WAKE, nr_wake, NULL, NULL, 0, opflags);
>  }
> =20
> +/**
> + * futex_wake_blocked() - wake one task once it is blocked on uaddr
> + * @timeout_ms:	how long to wait for a task to block, in milliseconds
> + *
> + * A thread that was just started may not be blocked on uaddr yet. Call
> + * futex_wake() every millisecond until it wakes a task or fails, or unt=
il
> + * @timeout_ms have passed on CLOCK_MONOTONIC. Return 1 if it woke a tas=
k,
> + * 0 on timeout, or -1 with errno set.
> + */
> +static inline int
> +futex_wake_blocked(futex_t *uaddr, int opflags, int timeout_ms)
> +{

[Severity: Low]
Could futex_wait.c and futex_waitv.c reuse the existing helpers in
tools/testing/selftests/futex/include/futex_thread.h instead of adding
futex_wake_blocked()?

Commit 6c4a1b972643 ("selftests/futex: Provide thread creation and
synchronization helpers") added futex_thread_create(),
futex_wait_for_thread(), and futex_thread_destroy() for this pattern.

Both futex_wait() and futex_waitv() sleep in kernel functions whose wchan
starts with "futex", and futex_thread_destroy() already calls
pthread_join().  Extending futex_thread.h to allow a longer timeout on
loaded systems would avoid maintaining a second polling helper.

> +	struct timespec start, now;
> +	int res;
> +
> +	clock_gettime(CLOCK_MONOTONIC, &start);
> +	for (;;) {
> +		res =3D futex_wake(uaddr, 1, opflags);
> +		if (res)
> +			return res;
> +		clock_gettime(CLOCK_MONOTONIC, &now);
> +		if ((now.tv_sec - start.tv_sec) * 1000 +
> +		    (now.tv_nsec - start.tv_nsec) / 1000000 >=3D timeout_ms)
> +			return res;
> +		usleep(1000);
> +	}
> +}

[Severity: Low]
Can this timeout check return early when now.tv_nsec is less than
start.tv_nsec?

In C, signed integer division truncates toward zero, so a negative
(now.tv_nsec - start.tv_nsec) / 1000000 overcounts elapsed time by up to
1 ms.  For example, with start { 10, 500000001 } and now { 15, 500000000 }
(4999.999999 ms elapsed), it evaluates to 5000 + 0 >=3D 5000 and returns 0.

A caller passing timeout_ms =3D 1 can time out after 1 ns without sleeping.
Computing elapsed time in 64-bit nanoseconds or precomputing a normalized
deadline timespec avoids the truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184253.9497=
09-1-mathieu.desnoyers@efficios.com?part=3D7
