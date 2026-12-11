Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957680;
	b=h+Lx43FpFiOlkOAI2AiGZKYZzWRsv/Df4wxW6ArALrZnqu+yJE2NZhbz44oDFk3sgc+0
	 e0au7SDLEUeQkH2/BY3g+GvxqiQA48HGIfM6vOKUpY6t3zxrwJWaH1aWz2Gw6VtN1Qj1l
	 f4VPu5JuaCY1VSn8B/lSxLQkQ0VTADfXuSt0Hk3Jh4LdAVbwyAiIbYbL383pFTtaq6ySB
	 ZHrkhDb8h4IEn5oNIRzQdWt0q2S7vsIlDwuevvdudvzBR5J4ycQfOkPCobOxntzDn2Fky
	 Me3XHFp6FTpV2OfNbbhfZbXOnQ+2oBCd8ngIRXJJJbKSwFWDcfMJzO0O6T2BLmatTmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957680;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j5+cNqKZDi3+0szvZEcxICmloIDZPHIKlBGal5XS3bQ=;
	b=Xgvf5W/Ri8fU+etIsRHd1fF0J+o3OKoWmIL9CmveQicUej8SqUgVGIrKRUVaVOnl68Ye
	 OG5qG/UsBHXJDqz0m355R1graKauvYXTUll9Wu9lt3Jy8WFq9nsRCac97MH/WRaHArvcI
	 2jjUFyDcJ9pVOlkwRvwA1s9iFZDlzwECkAuUG0qdqV/xbZa1YpOz8v0aV08w6VVLU8Y5z
	 pH5r731ro7dXvmD4XWum3Knv/BO45sJuO3ka0no0NQsUrBBoXMURjCZ33Yd02hYO1dpI5
	 EGq+UR+1tyrbeeO+9UnRl4YS+Tb1LdcXpM1kI9wYqkmK9HSAmWxRM+ivCVQyROjdHHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dyqgpglA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 918CF606A31A;
	Fri, 11 Dec 2026 02:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dyqgpglA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1350D1F0092B;
	Fri, 11 Dec 2026 02:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796957680;
	bh=j5+cNqKZDi3+0szvZEcxICmloIDZPHIKlBGal5XS3bQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dyqgpglA0f2ci+7vVEZQkZwsu1vMN7AArsZz8q+xVn1bs4SN7zXWTLGnHtqSbfP9/
	 1DapXCXrIs7Nvpsybj57Q5d+akjuOxmhKYzNIlU8r2L+m6To353wX7qju94JgpaMZe
	 ncbzJDwGqQ1/kYgpIlbV1ZuC/JxEXCBELBgPnYSeB2oiabKD9g77L0gqATiFXmCvWx
	 JNf/rjdXAmfBRJecXdX0InZI2Wug3tNjV5AHNG08ETPWhNk7/cdcFDSjp7N4dp77FY
	 Tf+UTKLiPdWaISTB1aXKB8DcNVruOdbI89bJTjqEK9/xZxsTtKlUvHOmNhCvNlJ8yU
	 c2cGPFZduMhyQ==
Message-ID: <sashiko-outbox-262402@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] pinctrl: ingenic: Use raw spinlock for regmap
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: linux-gpio@vger.kernel.org, linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261211024602.514080-1-shanshanzhang711@gmail.com>
References: <20261210100914.417267-1-shanshanzhang711@gmail.com>
 <20261211024602.514080-1-shanshanzhang711@gmail.com>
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
Date: Fri, 11 Dec 2026 02:54:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pinctrl: ingenic: Cc stable v4.20+ tag predates regmap
  use_raw_spinlock
--

commit 28683c68f1d54596a387184c8bf162fdb7090627
Author: ShanShanZhang <shanshanzhang711@gmail.com>

> pinctrl: ingenic: Use raw spinlock for regmap
>
> The Ingenic GPIO irqchip callbacks run in atomic context: irq_mask(),
> irq_unmask(), irq_enable(), irq_disable(), irq_ack() and irq_set_type()
> are invoked by genirq with the raw interrupt descriptor lock held, and
> the chained parent handler enters the same raw context before calling
> the GPIO domain.
>
> These callbacks reach the MMIO regmap through ingenic_gpio_set_bit()
> and ingenic_gpio_read_reg().  On PREEMPT_RT, the default regmap
> spinlock_t is sleeping, so regmap_write(), regmap_update_bits() and
> regmap_read() can sleep in this raw atomic context.
>
> Because the MMIO bus uses fast I/O, setting .use_raw_spinlock makes
> regmap use a raw spinlock.  The protected sections only perform short
> MMIO accesses; behavior on non-RT builds is unchanged.
>
> Fixes: e72394e2ea19 ("pinctrl: ingenic: Merge GPIO functionality")
> Cc: <stable@vger.kernel.org> # v4.20+
> Reviewed-by: Paul Cercueil <paul@crapouillou.net>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

[Severity: Low]
Should the stable tag be # v5.15+ instead of # v4.20+?

struct regmap_config gained use_raw_spinlock in v5.15 via 67021f25d952
("regmap: teach regmap to use raw spinlocks if requested in the config").
Cherry-picking this patch onto older stable trees like v5.10.y will fail
to build unless that commit is also listed as a prerequisite.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211024602.5140=
80-1-shanshanzhang711@gmail.com?part=3D1
