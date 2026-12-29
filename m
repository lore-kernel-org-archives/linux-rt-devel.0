Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549569;
	b=2Wj8Fky4jsESlpp1YsxwYWtfKaN9OIAw2ND9W73AnufMJq2rK8N7/rSp5jw/aswwb5oZ
	 HSWoY7QQcuT46g4e0teBSM891nRl5QKrE6r2Cycf1d+nqMssZ71ClwzjXq774RAAZR/2l
	 BmfzgEDByQb+I7zOMdfI4GOc1+iDNucTPYlTp7ByQGuwx37+MNC2gYVbuB+YMqUxOpyAV
	 vl7TZsA5xAvkXSRizjbAl1yKFxFzLuSquRDSJWxDe+TixkXXEl0wSsjiVxxMS7568EXLx
	 /pgHtwyBFnLjhjnP+psGdr8AYWIBC/tarfQP9PdzpAapIXjDg3tPjokSmteSZnnW6pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549569;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1saGcBr3A7hXYvZOD3/A/+Fj0HxSrDQla20MgVpTHUE=;
	b=YhdNWF+d2rwVX0GkD9BrGA1NWC6m1dI86o3UvLMlONvtka3qGYL7gBW3L4AvclTKmt0F
	 62bVJI6HCB8EjX1Nm7lExPXzSHygNEcxY8OVXiUugja9g58S9A7D1E64nOdoClKFRJzh6
	 VkcPyXzFQ47hvul3afvcL4YTKdMFs369l89i6POmcurskmLKkuEKoWWu87BPOzxGXWK0x
	 4mMukihMH/a4Ra2tacXLkgbwEFwXtMWO5WmVVnQlwgBOclpGv+D6bMwTm+zuGPdlKyUuh
	 zusvTb6nAxZZpIhk4fBzs5ZIIzI7SxhuH2/7YNX7Hf/8BtTQtnTwOKQ6E877zhAJBfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PuZVTF7C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D7D2606A31F;
	Tue, 29 Dec 2026 13:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PuZVTF7C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4FF71F000DA;
	Tue, 29 Dec 2026 13:06:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549568;
	bh=1saGcBr3A7hXYvZOD3/A/+Fj0HxSrDQla20MgVpTHUE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PuZVTF7C9CZXb7BJM6DFjjGf5jUDpKpATuNaxEpFqRJr1PNshJ/vCQyrQoJTIWDij
	 gCPzkZc+9C/9r/eIm9Vv6zlFsdUPQxEZh+wsoXq6Sfi2yKfZg644cZN3vaNRbQJ2o7
	 Hh/fpC9WBdhiqWmoZyP0au/mekhq+mf13cegQHezxj3DJfwp76TFxpR1R6zLAE5C6b
	 h9pf6L5XXIN/P68zC+5wh644LafPQuEVVjDT1UGNMWnWML9tQv6BxGTcodqP+iS2El
	 UIY8vGCeo1vS0M6IqW+RSs8CT0faafhAau6vjF/StQDtpaVOF45jySlsfVdHBfJ9+b
	 Uk0Ixr6LSy1pw==
Message-ID: <sashiko-outbox-291561@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/2] genirq/spurious: Credit interrupts which arrive
 during a thread run
Reply-To: sashiko-reviews@lists.linux.dev
To: "Imre Kaloz" <kaloz@kernel.org>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261229125328.27019-2-kaloz@kernel.org>
References: <20261229125328.27019-1-kaloz@kernel.org>
 <20261229125328.27019-2-kaloz@kernel.org>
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
Date: Tue, 29 Dec 2026 13:06:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] genirq: underflow on irqs_unhandled and irqs_unsettled in
  note_interrupt()
- [Medium] genirq: note_interrupt() misses action->secondary causing
  thread race
--

commit 7e0bbb18de5bcfdcad2e2a3420284b1ab09cfe34
Author: Imre Kaloz <kaloz@kernel.org>

genirq/spurious: Credit interrupts which arrive during a thread run

This commit tracks edge interrupts that arrive while a single threaded
handler is running in desc->irqs_unsettled so they can be credited back
when the thread returns IRQ_HANDLED.

> diff --git a/kernel/irq/spurious.c b/kernel/irq/spurious.c
> index 48d3ef35e763f..6bf61681a6672 100644
> --- a/kernel/irq/spurious.c
> +++ b/kernel/irq/spurious.c

[ ... ]

> @@ -272,6 +283,16 @@ void note_interrupt(struct irq_desc *desc, irqreturn=
_t action_ret)
>  				desc->threads_handled_last |=3D SPURIOUS_DEFERRED;
>  				return;
>  			}
> +			/* Pairs with smp_store_release() in irq_thread_fn() */
> +			settled =3D smp_load_acquire(&desc->threads_unhandled);
> +			if (settled)
> +				WRITE_ONCE(desc->threads_unhandled, false);
> +			/* Counted for good unless there is exactly one action */
> +			action =3D READ_ONCE(desc->action);
> +			if (!action || READ_ONCE(action->next)) {
> +				desc->irqs_unsettled =3D 0;
> +				settled =3D true;
> +			}

[Severity: Medium]
Does this single-action check miss action->secondary under forced IRQ
threading?

Under CONFIG_PREEMPT_RT or threadirqs, irq_setup_forced_threading()
splits a handler with both a primary handler and thread_fn into
action->thread and action->secondary->thread while leaving action->next
NULL.  Both threads can run irq_thread_fn() concurrently on edge IRQs:

CPU0 (hardirq)          CPU1 (action->thread)     CPU2 (secondary)
                        irq_thread_fn()
                          ret =3D IRQ_WAKE_THREAD
                          ... wakes secondary ...
                                                  irq_thread_fn()
note_interrupt()                                    (handling burst)
  irqs_unsettled++
                        irq_thread_fn()
                          ret =3D IRQ_NONE
                          threads_unhandled =3D true
note_interrupt()
  settled =3D true
  irqs_unsettled =3D 0  <-- credit lost

Clearing irqs_unsettled before the secondary thread returns IRQ_HANDLED
leaves handled edge interrupts counted as unhandled, which can disable
the line.  Running irq_thread_fn() concurrently also breaks the
release-acquire ordering between threads_handled and threads_unhandled.

Checking action->secondary alongside action->next would keep forced
split-threaded handlers out of the single-thread accounting path.

[ ... ]

> @@ -297,10 +318,15 @@ void note_interrupt(struct irq_desc *desc, irqretur=
n_t action_ret)
>  				 * account for it.
>  				 */
>  				desc->threads_handled_last =3D handled;
> +				/* Can race with the reset in __setup_irq() */
> +				desc->irqs_unhandled -=3D min(desc->irqs_unhandled,
> +							    desc->irqs_unsettled);
> +				desc->irqs_unsettled =3D 0;

[Severity: Medium]
Can this subtraction underflow desc->irqs_unhandled if __setup_irq()
resets it concurrently?

handle_irq_event() drops desc->lock before calling note_interrupt(),
while __setup_irq() resets desc->irqs_unhandled and desc->irqs_unsettled
under desc->lock.  Without a single READ_ONCE() snapshot, the min() read
and the -=3D subtraction can interleave with that reset:

CPU0 (note_interrupt)                 CPU1 (__setup_irq)
tmp =3D min(desc->irqs_unhandled,
          desc->irqs_unsettled);
                                      desc->irqs_unhandled =3D 0;
                                      desc->irqs_unsettled =3D 0;
desc->irqs_unhandled -=3D tmp;  <-- wraps to near UINT_MAX

Once desc->irqs_unhandled wraps above 99900, subsequent handled
interrupts keep incrementing desc->irq_count until it reaches 100000
and disables the working IRQ line.

The same race exists in the try_misrouted_irq() path below, where
desc->irqs_unsettled -=3D ok (and desc->irqs_unhandled -=3D ok) can wrap
from 0 to UINT_MAX if __setup_irq() runs during misrouted_irq().  These
plain accesses with __setup_irq() are also unmarked data races.

Snapshotting desc->irqs_unhandled once with READ_ONCE() before writing
the clamped difference and guarding the misrouted_irq() decrements
against zero would prevent the underflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229125328.2701=
9-1-kaloz@kernel.org?part=3D1
