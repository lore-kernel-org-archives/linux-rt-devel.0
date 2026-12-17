Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498913;
	b=ZIEJg7z22JyHpcGQIY1bZoD+3fP7yP/keY1WQs16ID5hmfvs5XdNgfk1R6JfXccrfSOO
	 JwNLtwXh9i6KzMKSFkhULlDnnXdB4a+Khrv4Dzp1EJBjbYbkHevHMR12LlIDn5dgcWWP1
	 v1uovrg8DSCxH2h955fbS4O2GD4rJKV46Bqa/JG7K/Tcrz0pDaBMhztPXHXcsaSydmTAt
	 8dMjDfuuy4UTU/Zw9/qiBn8fGrHsNg0n57R0uZVFw+iW0VWyl2ddvtOhgZZglytC025o7
	 Jm3ocbk1sAcGcmUlkvhLwR+25PTswqEnipOGuxsqcVlRmviWkqOHxXFW60JRSYlA4dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498913;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+41JbDtPc+jF5VhGCIGZ3XJdrxGRcFgRSKYYov0m3qU=;
	b=U1lES56ldYT5+Z/b/AL/pH0OL0Jp0HE0frCMfADE1PMYOo3TXShxgGFE+MKwYtetMsVV
	 BrWcDm1ZV5b0PBsIWUVMLNJwtoN9gGBsZ64uY5rCpza0NdUHIa8L2cIsIFrU6eo6aZ6RD
	 UzVF8vwFwyIMJgV28+q/5Io6QgiWmu8sstRrevLqiDWjirV4/reZ4lyz2LD8VidYf3u/g
	 gENjstyehNlCrEeGh+myNwwrrMVAS1toiQ5UTdpfqUl2IlQXZG+VhKKWXtCswbv4D45sz
	 IoqQfvTo3NwO/SChUd2EtdhGlTpQO5xfnZIi+l7d3USsaowlb6qntu+XyHzJd5wuHJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FjaQLi6a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 351C6606A32D;
	Thu, 17 Dec 2026 09:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FjaQLi6a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8624C1F00936;
	Thu, 17 Dec 2026 09:15:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797498912;
	bh=+41JbDtPc+jF5VhGCIGZ3XJdrxGRcFgRSKYYov0m3qU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FjaQLi6aTpbPPVuCAxCCpU8OEgss4PjOKm/o9fYNVrsKo/aiP95vgb7rKJpTAyMks
	 pubh4wLhwHDCWajznk5MLICKtJtWXqAo5mxz2ANNAelxBn+W6he4SKaj2cabrmr7eP
	 0cAz5GsamrscdQMz0+q6GHXFr4LDy7rBOW0TamJBGFeTFk/gW8vTvSIHWU+FFb4qhN
	 f6mDGXrOVKOifZIyb1Yq0qwwaf4tT/Zxm/tseI8xUX5Kjn8dSbcSMNz264xZH+Du/g
	 MzVuAvI0pa8LAlFOeSMcsRKO2V8b7U7dA0nlCwxRdjFkPw2cS6w8VqCHvXPUHiGU1A
	 QwRsokJhHpoZQ==
Message-ID: <sashiko-outbox-274873@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] mmc: meson-mx-sdhc: Move IRQ handling to threaded
 handler
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: linux-amlogic@lists.infradead.org, linux-rt-devel@lists.linux.dev, neil.armstrong@linaro.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261217090319.409380-1-shanshanzhang711@gmail.com>
References: <20261217090319.409380-1-shanshanzhang711@gmail.com>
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
Date: Thu, 17 Dec 2026 09:15:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mmc: meson-mx-sdhc: stale host->cmd load in
  meson_mx_sdhc_irq()
--

commit 626e68abb9d171f64c76ac2f2f4d821bf93ac457
Author: ShanShanZhang <shanshanzhang711@gmail.com>

mmc: meson-mx-sdhc: Move IRQ handling to threaded handler

This commit merges meson_mx_sdhc_irq() and meson_mx_sdhc_irq_thread() into
a single threaded IRQ handler so regmap reads no longer run in hard IRQ
context on PREEMPT_RT.

> diff --git a/drivers/mmc/host/meson-mx-sdhc-mmc.c b/drivers/mmc/host/meso=
n-mx-sdhc-mmc.c
> index fb49ea71289e6..424b8e51ca6c4 100644
> --- a/drivers/mmc/host/meson-mx-sdhc-mmc.c
> +++ b/drivers/mmc/host/meson-mx-sdhc-mmc.c
> @@ -538,7 +538,7 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *d=
ata)
>  {
>  	struct meson_mx_sdhc_host *host =3D data;
>  	struct mmc_command *cmd =3D host->cmd;
> -	u32 ictl, ista;
> +	u32 ictl, ista, val;
> =20
>  	regmap_read(host->regmap, MESON_SDHC_ICTL, &ictl);
>  	regmap_read(host->regmap, MESON_SDHC_ISTA, &ista);
> @@ -546,6 +546,9 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *d=
ata)
>  	if (!(ictl & ista))
>  		return IRQ_NONE;
> =20
> +	if (WARN_ON(!cmd))
> +		return IRQ_HANDLED;
> +

[Severity: Medium]
Can meson_mx_sdhc_irq() observe a stale NULL host->cmd here now that it
runs in threaded context?

Because meson_mx_sdhc_irq() is now preemptible and regmap_read() acquires
a sleeping spinlock_t on PREEMPT_RT, the thread can be preempted or block
between loading host->cmd at function entry and reading MESON_SDHC_ICTL
and MESON_SDHC_ISTA.  If a spurious interrupt wakes the thread while
host->cmd is NULL and another CPU submits a command in that window:

CPU0 (irq thread)               CPU1
meson_mx_sdhc_irq()
  cmd =3D host->cmd; /* NULL */
  /* preempted / regmap lock */
                                meson_mx_sdhc_start_cmd()
                                  host->cmd =3D cmd;
                                  regmap_write(..., MESON_SDHC_ICTL, ...);
                                  regmap_write(..., MESON_SDHC_SEND, ...);
                                  /* hardware raises ISTA */
  regmap_read(..., ICTL, &ictl);
  regmap_read(..., ISTA, &ista);
  /* ictl & ista !=3D 0 */
  if (WARN_ON(!cmd))            <-- stale NULL, returns IRQ_HANDLED

This triggers a spurious WARN_ON and returns IRQ_HANDLED without
completing the request via meson_mx_sdhc_request_done() or clearing the
interrupt status, hanging the active MMC request.

Loading host->cmd after the "if (!(ictl & ista))" check avoids the stale
NULL and orders the load after the regmap lock handoff with
meson_mx_sdhc_start_cmd().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217090319.4093=
80-1-shanshanzhang711@gmail.com?part=3D1
