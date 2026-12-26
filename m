Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798303201;
	b=CxwLvK5Adk4HieHV4GOTgv6zI7Ev0aJU9FdkOgszGT1Po+AoWNAE2Du75Fl6zjorybuM
	 77NNkNOVdQJkGTmYZDT68EayXiysi4opUjBfG4Ezr3X9mOyAo3/Wd2pbZKA7M2/sOTW0x
	 B6qWoDmbsIrOKlMujh+59ohob60wzcggnKPZpkRs/RcFHznxKQDERxYBZoaOW5UoRsYr9
	 hIotthW/OL5Saq30EPpSg2F/2JT3kcI82Ko1LWLp/y0QpxSfssmTz4M62RFbxhUduZcFE
	 Jkpte20cS12MTXNrGhRXFqQt+suVhGhkyx5gg2FSXx6oAgJ7h6xL/+QNkZS81FD3/KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798303201;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4I5YzWG8PWIhsabzq7ASRtYXpYC5tC2X2WrNdADYnjE=;
	b=fC8MAAEhEv6reUMD6YQiZpXBBp6ROFtBekg87QEEVWMEL/pRS5ZZQmXOPxJX9jHBHKLf
	 7ogKXc18RvDhvO5pnE/s2pnfXpMKOlggnTsQCtLeTnkyIZBxM2iuBJ9qtsSk4fzZt9LsJ
	 MjQrQnJ1Q8b34g+Ww7PAn4iZteFynhlJd8oocB5ptSDFCEHE1bWdsV+T5vH6Ev1Ah1i/b
	 HlH0IeWr1//sUD2gXDhixiDBUVhE3FpulQ89hHBjwEfbhooGPqSLMrV8Lfz2uCdBYgT0W
	 ZUTCgtegqP1um3LctJukaI/9nt+VNtd5S/m1ET5ZNF8q57t5OhsVYb3x+AzX5Fb/3fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brD40IbC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09E6A606A31A;
	Sat, 26 Dec 2026 16:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brD40IbC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3FB61F000D9;
	Sat, 26 Dec 2026 16:40:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798303200;
	bh=4I5YzWG8PWIhsabzq7ASRtYXpYC5tC2X2WrNdADYnjE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=brD40IbCl7QtJpjFKWaW1MKHz3Td/AemfyjWHYojdTHcwvHNnRwS1tGyV9i/dxnWF
	 9yuhbJC/Bqj9G8EWU1Tdx+N7CXGVga5nxI6/KRcVaYcEpDG/U6eGfuZBLWFYbx0vBm
	 MsApZuJuLk7pKy5cb3m12XJbKiKLZWQTxlBueAKfRLLBdx7kK2DZ0ftKZVo3dPEItf
	 /juZd7pZlhEhC4q6OBuTYv8BISO9qf/skP+SQmOQqtIE9xK/mheF1L9wsBuvaC2S+4
	 Re93LFtSgQ4cG3y9tqaFVYhUyFt5xSXlXp4IeLF5apDqst8R2BPx5O3ieJrxXUS6dV
	 RPU3Fa0PbqF2Q==
Message-ID: <sashiko-outbox-289095@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] MIPS: Cobalt: Use level IRQ handling for directly
 connected devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Florian Fainelli" <f.fainelli@gmail.com>
Cc: =?utf-8?b?b3BlbiBsaXN0OlJlYWwtdGltZSBMaW51eCAoUFJFRU1QVF9SVCk6S2V5?=
 =?utf-8?b?d29yZDpQUkVFTVBUX1JU?= <linux-rt-devel@lists.linux.dev>, linux-kernel@vger.kernel.org
In-Reply-To: <20261226162747.2673267-1-f.fainelli@gmail.com>
References: <20261226162747.2673267-1-f.fainelli@gmail.com>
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
Date: Sat, 26 Dec 2026 16:39:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mips: cobalt handle_level_irq() races with non-atomic
  CP0_STATUS RMWs
--

commit ab66eb5d4216f00e9ba667312cffae0556556d7f
Author: Florian Fainelli <f.fainelli@gmail.com>

MIPS: Cobalt: Use level IRQ handling for directly connected devices

This commit switches the Cobalt CPU interrupt controller handlers for
ETH0_IRQ, ETH1_IRQ, and SERIAL_IRQ from handle_percpu_irq() to
handle_level_irq() so level-triggered lines stay masked across threaded
handlers.

> diff --git a/arch/mips/cobalt/irq.c b/arch/mips/cobalt/irq.c
> index ead5ae41378dc..d1aae343f2da7 100644
> --- a/arch/mips/cobalt/irq.c
> +++ b/arch/mips/cobalt/irq.c
> @@ -48,6 +48,15 @@ asmlinkage void plat_irq_dispatch(void)
>  void __init arch_init_irq(void)
>  {
>  	mips_cpu_irq_init();
> +
> +	/*
> +	 * IP3 through IP5 are wired directly to level-triggered devices.
> +	 * Keep them masked until a threaded handler has cleared the source.
> +	 */
> +	irq_set_handler(ETH0_IRQ, handle_level_irq);
> +	irq_set_handler(ETH1_IRQ, handle_level_irq);
> +	irq_set_handler(SERIAL_IRQ, handle_level_irq);

[Severity: Medium]
Can leaving IP3 through IP5 masked in CP0_STATUS across eret race with
non-atomic CP0_STATUS updates on Cobalt?

mask_mips_irq() stores per-IRQ mask state directly in CP0_STATUS.ST0_IM.
Because Cobalt uses RM52xx without CONFIG_CPU_HAS_DIEI,
arch_local_irq_save(), arch_local_irq_disable(), and the assembly
local_irq_disable macro read-modify-write CP0_STATUS with ST0_IE set.

own_fpu() and lose_fpu() have the same window because they only disable
preemption across change_c0_status() and clear_c0_status().

arch_local_irq_save()
  mfc0 flags, CP0_STATUS     (ST0_IE=3D1, IP3=3D1)
  <hardirq: IP3>
    handle_level_irq()
      mask_mips_irq()        (clears IP3, sets IRQD_IRQ_MASKED)
      ...
      eret                   (keeps IP3=3D0 in CP0_STATUS, restores flags)
  ori/xori flags, 0x1f
  mtc0 flags, CP0_STATUS     <-- overwrites IP3 back to 1

Once interrupts are re-enabled (or immediately in own_fpu()/lose_fpu()),
the still-asserted level line re-fires before the threaded handler clears
the device.  This breaks the IRQF_ONESHOT masking contract, double-counts
the interrupt, and re-runs primary handlers on the line.

In the reverse direction on non-PREEMPT_RT kernels, a softirq or timer
calling enable_irq() on IP3 through IP5 inside the same mfc0/mtc0 window
can have its ST0_IM bit overwritten back to 0 while IRQD_IRQ_MASKED is
clear, permanently stranding that interrupt line masked.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226162747.2673=
267-1-f.fainelli@gmail.com?part=3D1
