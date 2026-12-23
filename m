Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997300;
	b=aMnqonjbaqy933uhmaIMB48fnjlJZcYE/+BgLTpctI/jCMLPL4uHkbMiqJ3N3EtpJoca
	 AD+0nyxMBEA1GXw0OgiAOsqPWcBT1wVzkkQhJLGvTBw/qpQMObT99RoW95HHmPTuDkbns
	 J4sWb4jzcWF6c9YgSwrEi9q8KbpQ5SJP/D9rIw7IogLr8/96A0xH0gIT1/e1ht8v/ypt9
	 /EFf/a5xHKj/ohmOBnskagl+RjlD8/Iml3p43Oh1ee7qb6J2NFt99jpUtTpgmdoyv3L8h
	 dDms2Ikmy1MvcIsHrkKGqXfdCsARzVTnsNBngTyt07UUYwueHqrPFtC5Pe0Rd1rRF9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997300;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XSHtiy1/ZIafRHcGI7aLFFUx7YNwoCDS4NPql+DYRCA=;
	b=dhiSF7V6tXZ6QW/u6eNZOXEJcis+qGug0nWqtMAhzbv8prJOh6H3DC9uyMSWis0kSYx7
	 uuieJHzr6BmFDsRbj+TAXm6xAQoMmuhANU46SghC5M5EW6hVqQZzL2fOmt9HWYFAIbuNr
	 +qkRgdCG0M+u5xT7N+D/ktMvfQUwA4t4fWHV44egj2je7+Xrvppss9K3S8GnAYvEvsyC3
	 KtAmqcU3qdi9AJNbwYteP1qxVvPHO6fHo6hB5D7VUZmolRgfT4iPeuZS0of/FC74cwCXg
	 4N63I0KSXCfD3ohrQ2BEDrwU7kpbRsCn8rU9WoJKdW4Kw7SsK3GGvufIYAiv7fMnp7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQQkPQW6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D98606A336;
	Wed, 23 Dec 2026 03:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQQkPQW6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC31A1F000DC;
	Wed, 23 Dec 2026 03:41:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797997300;
	bh=XSHtiy1/ZIafRHcGI7aLFFUx7YNwoCDS4NPql+DYRCA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AQQkPQW6JOJ/sMVXSvkpVuYlA6b6qteX4vsW6NYSg0Cj20SQ8nEk6FbutOvbZtSgy
	 gPury8BjXz2nG+5GRVbaN/9U2ys0c0QtLjDlUQ8Fu5XuB2rq1vmHZePj8TH4VnPvtn
	 6POCFkL92CddFa/UxJBZUWWkpnPJZTMRw65siy5RwskIhbP9Wp2UgPRnQ607fkJPK3
	 QeE0vilPbUtP6XgUT2/yVTXZd4qIbZb6CB4xXh3MyEvHcBmuLlW2/69Ih61Q8zZp3g
	 WiPvHujx2Lk6giIQtXEyeUJfkGx/7q86IgLZJKJaulKE4m+pQ22d8bEYt7QQVg3m1n
	 J2H6T2B8VhCrw==
Message-ID: <sashiko-outbox-285395@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] mmc: meson-mx-sdio: Handle command IRQs in the
 IRQ thread
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: linux-amlogic@lists.infradead.org, linux-rt-devel@lists.linux.dev, neil.armstrong@linaro.org, linux-kernel@vger.kernel.org
In-Reply-To: <45cc385e0f4acb0495ead182cdf197e64780acda.1797996154.git.shanshanzhang711@gmail.com>
References: <cover.1797996154.git.shanshanzhang711@gmail.com>
 <45cc385e0f4acb0495ead182cdf197e64780acda.1797996154.git.shanshanzhang711@gmail.com>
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
Date: Wed, 23 Dec 2026 03:41:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mmc: meson-mx-sdio: regmap_set_bits() and threaded IRQ leave
  stale CMD_INT
--

commit 77ea05615baeffc3251c42e2b744d86e46476838
Author: ShanShanZhang <shanshanzhang711@gmail.com>

mmc: meson-mx-sdio: Handle command IRQs in the IRQ thread

This commit removes the primary hardirq handler and moves IRQ status
reading, response reading, and interrupt acknowledgment into the threaded
IRQ handler so spinlock_t locks are no longer taken in hardirq context on
PREEMPT_RT.

> diff --git a/drivers/mmc/host/meson-mx-sdio.c b/drivers/mmc/host/meson-mx=
-sdio.c
> index 1ee0d28db1005..83ae131060929 100644
> --- a/drivers/mmc/host/meson-mx-sdio.c
> +++ b/drivers/mmc/host/meson-mx-sdio.c

[ ... ]

> @@ -681,9 +665,8 @@ static int meson_mx_mmc_probe(struct platform_device =
*pdev)
>  		goto error_unregister_slot_pdev;
>  	}
> =20
> -	ret =3D devm_request_threaded_irq(host->controller_dev, irq,
> -					meson_mx_mmc_irq,
> -					meson_mx_mmc_irq_thread, IRQF_ONESHOT,
> +	ret =3D devm_request_threaded_irq(host->controller_dev, irq, NULL,
> +					meson_mx_mmc_irq, IRQF_ONESHOT,
>  					NULL, host);
>  	if (ret)
>  		goto error_unregister_slot_pdev;

[Severity: Medium]
Can deferring the MESON_MX_SDIO_IRQS read and ACK to the IRQ thread allow
a delayed meson_mx_mmc_irq() to steal a newly started host->cmd?

With handler set to NULL, irq_default_primary_handler() only masks the
line and wakes the IRQ thread without claiming host->cmd or clearing
MESON_MX_SDIO_IRQS_CMD_INT.  If a command completes right as its timeout
fires, TIMER_SOFTIRQ can run before the woken IRQ thread is scheduled:

CPU0                                  CPU1
<hardirq>
  irq_default_primary_handler()
    wake irq thread (CMD_INT stays 1)
<softirq>
  meson_mx_mmc_timeout()
    meson_mx_mmc_take_cmd(host) [cmd1]
    regmap_clear_bits(..._CMD_INT_EN)
    meson_mx_mmc_request_done(cmd1)
meson_mx_mmc_start_cmd(cmd2)
  host->cmd =3D cmd2
  regmap_set_bits(..., CMD_INT)
    /* tmp =3D=3D orig, write skipped */
  regmap_write(..., MESON_MX_SDIO_SEND)
                                      meson_mx_mmc_irq()
                                        regmap_read(..., IRQS) [stale 1]
                                        meson_mx_mmc_take_cmd() [cmd2]
                                        dma_unmap_sg(...) <-- active DMA

meson_mx_mmc_timeout() disables MESON_MX_SDIO_IRQC_ARC_CMD_INT_EN without
ACKing MESON_MX_SDIO_IRQS_CMD_INT.

In meson_mx_mmc_start_cmd(), regmap_set_bits() from 59472e8c2943 ("mmc:
meson-mx-sdio: Switch to regmap for register access") passes
force_write =3D false to _regmap_update_bits(), so the write-1-to-clear
write is skipped whenever MESON_MX_SDIO_IRQS_CMD_INT is already 1.

If meson_mx_mmc_soft_reset() does not clear MESON_MX_SDIO_IRQS_CMD_INT,
the delayed IRQ thread sees the stale bit, takes cmd2 with stale status,
calls dma_unmap_sg() while DMA is active, and completes the request
prematurely, risking DMA use-after-free and data corruption.

Using regmap_write_bits() in meson_mx_mmc_start_cmd() and ACKing
MESON_MX_SDIO_IRQS_CMD_INT under host->irq_lock in meson_mx_mmc_timeout()
would prevent a stale interrupt bit from surviving into the next command.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797996154.gi=
t.shanshanzhang711@gmail.com?part=3D2
