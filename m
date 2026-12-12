Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797117736;
	b=YrgMxB3rw8T+qKFFRonByZOIigiIb2WST/+TfWDtnKd9AL91qfbLRtgfvbou6sAHfJIi
	 Ue+AYwpNRWJwA/ThyPzdQ69tBRL/lR/0AvU8bNqsB/AYpB7PK20PRpQeB4dWj8TBVBZzs
	 yOoMvlyRPTBPG/d2QPk7pMb07stTcy3E1RBA8CrTzyh9ULIfi9mmtel75Yo4AZhVETImI
	 Lkp8DktE+Hsukeq9YX99H4tebOTv2f8n/ZtWZbCWx5StgDbd/3y8G5zSgTelrYHFRibdd
	 Z/LxUL1c9xq0sNlbDJmQa7ffDOtyBNhX1mO2JhmUXRF9Q7jWdbMcVpLs2jL3Af6X1ZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zDe0sueKPyKHoI7YrLOtHAnAlCPMrfHLdJvL1YM43Ds=;
	b=03md/p6z4kdYoOHVfkfpFln5J1hMx6kqCt4TwjXv4GBfzH6Of/xMXXdFwNF1lWjFv/Wd
	 RD/qMo46lj01t+wVNJ2diaYVxjlxazIjy2/ndFGkn1bJqLH7uwVElzU0Y2pDVNUlT3Ky1
	 Ls2w3oibAvOWwlIZUBoFbmpIJ8nWIcWV9b0r64oDbLM0XsF4vR6n2CNpSOPLoQNFPQqk4
	 yR0JO06lIz3CnLMblE7MiDn+K4FfuIdHcHGXuXZCjlVa845uHo9gugPNvWFkXcpLsyZ1t
	 7p7H+11SNcMvCMMTKpryLX8Y095GtNVFxXGuQRPHN+YcUaMnOkMgIWu12NQWCVKJOYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b="D+VU8/v/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F24606A31A
	for <linux-rt-devel@lists.linux.dev>; Sat, 12 Dec 2026 23:22:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8F24606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=D+VU8/v/
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b6fc6923f7so21407527b3.3
        for <linux-rt-devel@lists.linux.dev>; Sat, 12 Dec 2026 15:22:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797117735; cv=none;
        d=google.com; s=arc-20260327;
        b=rVPzxlsE0qTQ8CEILNyUc8oP2rEZPiJVGooosf6hiKqknVsCY8F1jfK8VLnW/xEXx9
         B5qUbus1kfudpk2T0+8lRCpnF9TkMRbrGM966eHsBlDQqxLuuqbV01w6ssPUrGoUSvgN
         08M9ig6cW7Sca7g9zmTzKbXIYxj8RN6jf60gMD45jVac2vJab23EfNE/0e0sZ/OzaJ5G
         gJx1bVCxeEADjScZUWXNSJrnBZ34nQj8lbnQXaqXEfraPUvcavrw665ftOYi4MipoWJv
         FTV2itf/dClcmbTtCdxwytB9xpaqPUcH56HfElgVfYXGEDxpNPVshK8kpNHSkBzjsG6g
         etsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zDe0sueKPyKHoI7YrLOtHAnAlCPMrfHLdJvL1YM43Ds=;
        fh=CZZ1JDJcLLiDcjbvllanDhHlk7AQLpTbJy91otxuFW0=;
        b=SJQ47+RUBsiQxhzUe5JuFDGGk7S7FLEMXEZ/eiD1Bu/Q58BiulothTZ3pehpi5MX6I
         n4P+LAV99l6x7LlJmiSEdyy+T0rc6QM9Npcsl7lkjlCOGAxk+MJaU4d0YjcEVub2a0Mp
         zqtZfz8aSkeDnrLNJD8Eqa3kUdOk/MVOZtlGPIunqvXaNCCRGn/802fEsom568FvnoLy
         7v2gp2ET15qzBhMobeVHyRWS6X15DqrRebQQjR/nEIV0DsesnwsJyzPNQ6uRht379s8f
         bfpoRrWwQQe4XjY80/1jbacETTWzjBIvr7wT5dmR+qm73W20dcSrqHQ0u8Q8E5P5KYl5
         0GOQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797117735; x=1797722535; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zDe0sueKPyKHoI7YrLOtHAnAlCPMrfHLdJvL1YM43Ds=;
        b=D+VU8/v/Xcg78ko+YHK8HKlDgKuzrlogAJCdIR/uOGOhX8KBJH5lmLtziyadsl1Bu+
         pXwNTSkZpgbkA7kjBt6+idJfyxoz4BY7QZueo3VyWJPGlW6um/v7+yhJV+NvkW3Zmz5J
         8xy4jjRYdlwHyUJn7Up2YmpW5sT7nen3rrwhlQ7rk0j8xKDfkMcPcVUtvyIfP5X7vApG
         8RFvjeGz8uGRfM+oSDhxDCH2OMd957urOOAdn5PETdk+AUaZZVmI1IZKi4IW9VNmx3cN
         xoSlVG3zTg2z8dFYmpsFSUrRns2tZuglWVGASDWqcp6Eg8LOz/rz6eNUYBU4WcLv2xpI
         tzVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117735; x=1797722535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zDe0sueKPyKHoI7YrLOtHAnAlCPMrfHLdJvL1YM43Ds=;
        b=x+RksLPLJI4vXcABqeUzkF1CdP2QyTRanv+fn1uxuI0ZFEkFXB2+4c2oiS06qNLEOh
         KlJGYTgF8CZ1opXH4dxG/Ey/HH8i8xa5wr4HdY0uRAr4jdL7YI5qmAwqpmPvilzKXSG3
         HjT9wvv6gUwYhGJAm4204KEGECBS7R3HaCCgNBBsBtA5NjWvN16t8gS5Qf8O+l7mqycl
         XVYUD50M30g9NZVx+H3XFBd/Q//yx5g49iZH8qT5S7S6UGUCQlZEeYYaYeFgAjAvtAhj
         WTXxSatVzQ80JF7hRTQxQWWLm+4bHZ2svD+6dNdA8V6Fgyi2fQSBBd8agq9rQKApyGyP
         UYMg==
X-Forwarded-Encrypted: i=1; AL+hErE5d3BEDaxMt3l8ryDDIvdhq/GBdO/CWn7Og3+3DYCEcfm/+rI2lRIILk2+GT8N1Ffg8UJ2eGlcetXarpldZg==@lists.linux.dev
X-Gm-Message-State: AB4q+uG1idvXg1JZ53OfHvnJXfYlBVK+MKjLBedt9hzkAvg2jOFkRQCt
	86YmouC+zQ40Dk3vYcDTB1Y7sO1L6TTkXdarofeKhsvrQoqh4G2DC43BKogGn1vpGeOH9yCbODP
	leXcAhVloYwoyOdtUnwQJhw84XHCfbgE=
X-Gm-Gg: AZFdTZcmE5UTZs1NX69TL11u2bO/aW7bBNjfZzHE4yWHEKs3tpLqAfCjUnHiuaLD6ap
	cHOImgxmDr71Nmih657O7q4HxWLM7rFyRi3W6efz7WFG4csBO3IMSxtKB/UlOlduLrwrICwJq4u
	cySKkuxFj+Pu4QVSc2tsqR+nm2uHNbxOl03H0N0nH/tL0zCxE4MKZbbXOZdwJzL+ZlatnUL+2Mz
	IjVxMT0ctK5aWQLylDV0JhzUMg2wbrAIbV8I33A2Rt8JVsWf4mIpsIBZB0KpF7uA2iNHjBM85TN
	Lq154GMOIpZLj7w10kNZ97lKkKBnTVjma8FJZRHVAMrRQMyNbHVFN3mfBLenKh+BaEhEwxVScrN
	l/NOZVnkCEjV3bPhCWfzdlRcEAoE54Tsdrez8N+9gubrmbmkTJcmv2lWSSr6+TfJSCUMYFCM=
X-Received: by 2002:a05:690c:a213:20b0:8b4:c9bc:e129 with SMTP id
 00721157ae682-8b77272fa4dmr7062127b3.49.1797117734681; Sat, 12 Dec 2026
 15:22:14 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261212055706.33695-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261212055706.33695-1-shanshanzhang711@gmail.com>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 13 Dec 2026 00:22:04 +0100
X-Gm-Features: Aa3M54o4edtf75bcEdcJ9HEP5yE-j-Ry0Uuejgkbesf1QS5Qg9hcCEe3YWsd6E0
Message-ID: <CAFBinCAO+3t2DkNV8qXNybfcG-uQarLW=y32e_+a2jmg0AKCFw@mail.gmail.com>
Subject: Re: [PATCH] mmc: meson-mx-sdio: Use raw locking for IRQ context
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, linux-mmc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	Jerome Brunet <jbrunet@baylibre.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 6:57=E2=80=AFAM ShanShanZhang
<shanshanzhang711@gmail.com> wrote:
>
> meson_mx_mmc_irq() is the primary handler of a threaded IRQ, so it runs
> in hardirq context.  It reads the IRQ status and command state, reads
> the command response if a command has completed, and acks the pending
> interrupts through the MMIO regmap.
>
> On PREEMPT_RT the default regmap spinlock_t is sleeping, so those
> register accesses can sleep in hardirq context.  Set .use_raw_spinlock
> in the regmap config; the MMIO bus uses fast I/O, which makes regmap
> select the raw_spinlock implementation.  The critical sections only
> perform short register accesses.
>
> host->irq_lock serializes the command register sequences between
> meson_mx_mmc_start_cmd(), meson_mx_mmc_irq() and the timeout callback.
> Since the hardirq path also takes it, convert the lock to a
> raw_spinlock_t and use the raw lock variants.  Behavior on non-RT
> builds is unchanged.
>
> Fixes: 59472e8c2943 ("mmc: meson-mx-sdio: Switch to regmap for register a=
ccess")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
Only two days before you've been working on the meson-mx-sdhc driver: [0]
You took Sebastian's comment for the meson-mx-sdhc driver and
incorporated it into v2 of your patch.
Did you consider using the same approach for this patch as well? Why
did you decide against it / why can't the same approach be applied
here?


[0] https://lore.kernel.org/all/20261209161130.Qz2Vnt0p@linutronix.de/
