Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549505;
	b=Jl2t9Ib85WHD2kQCQNhU3Cno0rP7cbCDaPGNCYktblrBd/B0PI8cw3+a6p9ZmijKPMOJ
	 QJsGtxouzF+GtyRHia0nYfpuvPAMqJOAFvO+rINvjfQSw1MJgW3W44Zb3AwndwgwjjF9X
	 DA6Wdkcz7Yl1pS46EKD7ydhVAnM/vF2UQvjTw2T9L3bQw8DqxEYmb3Z/0H+YXwBLKwxCj
	 WeK/PUd4ltAwlb53/saA3OrRCFJXziF3vfqiCfjBgTl4s9WqPU/b+CptbgBbuVMSPtBn8
	 AHrsVmfCWVL/IfKOu/izO5HSk1mH5kA5l3E276ZqVxSo8FPKdTQ4kKQw0n911m04dXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549505;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HF8z1AyltDpQA5WutqZHDkIaPgBU7n4VQjhGRNx7/ns=;
	b=toLSpcUioGX4Vyz9aFQnyDOVgWn1aH0K2eH1dFoMj+wAj0VS2+/3EX2kdueXNv8HPW09
	 GPIB1i0l28RsjPXvrSpG9z1RDTWfWfS3UswqzELUv+aprbjFPNnLUCuOEE7HOD+GfsP+S
	 U5AldQ6h0J4ZPZTYf1OQfTXOAdEv+6E3ToBkUAYRT23rCdTTnVKW6CYE/XMTYegLlXlQX
	 36FK1pA1IjIizuJ6bU5Uou1TOYS195CGiNN2LFvsxugGkSc0BzWR7r12/5mgO7mXCgo7a
	 fF5gBczksMUeXHgQ5I3zK7AqZundbVgbvR3xdsfDzOgNZ5Hw4HuxEiViM5Nv3LDNZ0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D4i8WrD9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A37606A31F;
	Tue, 29 Dec 2026 13:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D4i8WrD9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A124E1F000D9;
	Tue, 29 Dec 2026 13:05:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549504;
	bh=HF8z1AyltDpQA5WutqZHDkIaPgBU7n4VQjhGRNx7/ns=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D4i8WrD9wZw9QfFnn1+yOOK6ps0T+/iivEGtJORJoGpqxRfabxV/MVCI0l+l+c4J4
	 /lBx5qljHK0wMTfsvYp4pA89M8REn08Hpir8QNYu2k0dMOQT4wclFdQMA4vvMh2Yvm
	 zzIGWEqsj/Pqs/Ys8O+O2SZWUOVSVEKQ+e+lZlVyFtNLjn6/ZZPWg+WcVVBLzt7Ctr
	 GqmDlW7CQgkEQGHTYwzAlAG7EPvT8ar5rjApm+bcHINFgmFysH9CuTb8P1NW0OFMPA
	 L9YsvpfWGsYEyZJZGpT13Dhsipb3qZaXAysUb/gFx0DV/jZKDMkX6IAaW46RB0MoIp
	 DBiP0rePNI1Aw==
Message-ID: <sashiko-outbox-291557@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/2] genirq/test: Add spurious detection tests for
 threaded edge interrupts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Imre Kaloz" <kaloz@kernel.org>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261229125328.27019-3-kaloz@kernel.org>
References: <20261229125328.27019-1-kaloz@kernel.org>
 <20261229125328.27019-3-kaloz@kernel.org>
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
Date: Tue, 29 Dec 2026 13:05:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] genirq/test: missing irqfixup guard in
  irq_test_start_thread()
- [Medium] genirq: double-fetch underflow of irqs_unhandled in
  note_interrupt()
--

commit e2e221295130b0396c408b2b683fad8ccb36c198
Author: Imre Kaloz <kaloz@kernel.org>

genirq/test: Add spurious detection tests for threaded edge interrupts

This commit adds KUnit tests for spurious interrupt detection on threaded
edge interrupts, verifying that an active thread handling bursts of
interrupts keeps the line enabled and updates irqs_unhandled as expected.

> diff --git a/kernel/irq/irq_test.c b/kernel/irq/irq_test.c
> index e2d31914b3c44..fd8f0b98b3f6a 100644
> --- a/kernel/irq/irq_test.c
> +++ b/kernel/irq/irq_test.c

[ ... ]

> +static struct irq_desc *irq_test_start_thread(struct kunit *test, struct=
 irq_test_thread *thread)
> +{
> +	struct irq_desc *desc;
> +	int virq, ret;
> +
> +	if (noirqdebug)
> +		kunit_skip(test, "requires spurious interrupt detection");

[Severity: Medium]
Should this also skip when irqfixup is non-zero (booted with irqfixup or
irqpoll)?

When irqfixup is enabled, note_interrupt() calls misrouted_irq() on every
deferred IRQ_NONE with local IRQs disabled.  irq_spurious_edge_thread_test()
raises over 160,000 such interrupts, triggering full-system scans of every
active IRQF_SHARED descriptor and stalling the CPU.

In irq_spurious_count_test(), any unrelated shared IRQ returning IRQ_HANDLED
during misrouted_irq() decrements desc->irqs_unhandled and breaks the exact
count checks.  Registering the fake IRQ with IRQF_SHARED also lets another
line's misrouted_irq() poll it via try_one_irq() and break the handshake.

[ ... ]

> +	/* A new action restarts the count, with two of them nothing is taken b=
ack */
> +	KUNIT_EXPECT_EQ(test, irq_test_request_thread(test, desc, &other), 0);

[Severity: Medium]
Can the concurrent reset in __setup_irq() exercised here still cause
desc->irqs_unhandled to underflow in note_interrupt()?

In commit "genirq/spurious: Credit interrupts which arrive during a thread
run", note_interrupt() subtracts unsettled interrupts without holding
desc->lock:

kernel/irq/spurious.c:note_interrupt() {
    ...
	/* Can race with the reset in __setup_irq() */
	desc->irqs_unhandled -=3D min(desc->irqs_unhandled,
				    desc->irqs_unsettled);
	desc->irqs_unsettled =3D 0;
    ...
}

Because min() evaluates its arguments into temporaries and the outer -=3D
performs a separate plain read-modify-write, the compiler can fetch
desc->irqs_unhandled twice:

CPU0                              CPU1
handle_irq_event()
  raw_spin_unlock(&desc->lock)
  ...
  note_interrupt()
    min(irqs_unhandled,
        irqs_unsettled) -> 5
                                  __setup_irq()
                                    raw_spin_lock(&desc->lock)
                                    desc->irqs_unhandled =3D 0;
                                    desc->irqs_unsettled =3D 0;
    desc->irqs_unhandled -=3D 5;    <-- underflows to UINT_MAX - 4

Once desc->irqs_unhandled wraps above 99900, a working shared IRQ line will
be falsely disabled with IRQS_SPURIOUS_DISABLED when desc->irq_count hits
100000.

Reading desc->irqs_unhandled once with READ_ONCE() before the bounded
subtraction and pairing it with WRITE_ONCE() in both note_interrupt() and
__setup_irq() avoids the underflow and data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229125328.2701=
9-1-kaloz@kernel.org?part=3D2
