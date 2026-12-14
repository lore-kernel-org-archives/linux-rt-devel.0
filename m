Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275713;
	b=xsua5D8+P9Mz+92cOugWTKcL1zs9//+lPI1Ii45KMeJNf1LejXlMJQjRgtmjtd1CWl4u
	 PzMLREaZA2O4n+yqJb6gyFL2vTxcWrq8Q2z0MXVLl7pJsM3pKQYQhDMQgqOroiBoQFLGy
	 4AL5Z7vOfSYx5w00PoFsW7CYXJPSOjLC4FzakggKXDQj+qYJ7JLnNA4kyFwp3eWg4nHvY
	 aDXweIe4m35hB+01vBJ2RdHorT6DzT2QwKvrLx/A3uGCkL6JNPefu5urtLav2rLzcyeco
	 lqpfC1IDKFIm09IwCmjIuXSrNLnNlmWTREY7tW/CI4cpLQn8U61/c+MIqSCljDfd3dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275713;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CSNyWkX+1MxvH1yDecd+gHKjCsYll27RtfXWQHbq154=;
	b=w4QSJbqmpr+MbUomUUoJwGd5cKmkzwPY8nebrTQ6XjuSXEgA+rwkm9G8ve0CTLWDUf/n
	 L+8zlktRCJj/rxEQJBPXdQfgTqSR1PFqZIWlucROPJq2paaYXQi9v8DXqlEor+wTzP45t
	 m4B4P+mampCq1Tjv0eJMhGENqO4xzDEMcL/vGgyhcmqxfEaNniNAno3CW8WY3x6tmxkFD
	 dWUCXf1J7wujYn5PyZcUqVXrF/3EGcZPgbrXi1vTIm4vKAH3WSufHhTlNNdnmUASneKb2
	 ShOSeWFJl5rLVMH0YAbJ/ldFWWRCGSMimWF7S2LrbKCYrdc8eQp4ZnLASWzzencuXpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h9NDg/xn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ECB2606A6BB;
	Mon, 14 Dec 2026 19:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9NDg/xn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CB651F01572;
	Mon, 14 Dec 2026 19:15:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797275713;
	bh=CSNyWkX+1MxvH1yDecd+gHKjCsYll27RtfXWQHbq154=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h9NDg/xnrsYNni1QxAqSaSGO9izOw/tASQc3swvV5j898KaWAejvsrOZhgLHIjZ/P
	 2h7rTtYB0UT3BZDmrGcGIxkgB0N4iK0E0+ToswinRThJ7fWtWXmx34qnom1HcfMqNO
	 cAoFdXFlB1A+/O3acjUzbjXntKFWduP9+T6Q3BhvmTr90+1Y3vgQJiDnplIAhmofbd
	 vPTZMEWJBQl4KN5h+PMRabJgS6o9NM+oxZOB2V/pkTU7gHE9+cSMLFBVlzS6E/LdZ4
	 vMihJg0Jk/B4bBBknT8W0TxbwZl2xWDDaesEgw6oEt6SOTUjhG874B9XhQuQnqKV6q
	 WlbbQ9u17lorg==
Message-ID: <sashiko-outbox-269344@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 13/16] net: ipa: add IPA v2.6L initialization
 sequence support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261213-qcom-ipa2-support-v3-13-1f3397d83fa1@mainlining.org>
References: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
 <20261213-qcom-ipa2-support-v3-13-1f3397d83fa1@mainlining.org>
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
Date: Mon, 14 Dec 2026 19:15:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: ipa: vmlinux link failure when QCOM_IPA=3Dy and
  QCOM_BAM_DMA=3Dm
- [Medium] net: ipa: pm_runtime_active() on panic writes unclocked MMIO
  during suspend
--

commit 7aa2d942364c14ae7e6ca028ffe095597bb3286b
Author: Nickolay Goppen <setotau@mainlining.org>

net: ipa: add IPA v2.6L initialization sequence support

This commit adds the IPA v2.x initialization paths for hardware
configuration, BAM DMA setup, skipping GSI firmware loading and resource
group configuration, and registering the microcontroller panic notifier
without SMP2P.

> diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
> index 51487ae6210d0..a29c416d901fc 100644
> --- a/drivers/net/ipa/ipa_main.c
> +++ b/drivers/net/ipa/ipa_main.c

[ ... ]

> @@ -864,8 +894,12 @@ static int ipa_probe(struct platform_device *pdev)
>  	if (ret)
>  		goto err_mem_exit;
> =20
> -	ret =3D gsi_init(&ipa->dma_subsys, pdev, ipa->version, data->endpoint_c=
ount,
> -		       data->endpoint_data);
> +	if (IPA_HAS_GSI(ipa->version))
> +		ret =3D gsi_init(&ipa->dma_subsys, pdev, ipa->version,
> +			       data->endpoint_count, data->endpoint_data);
> +	else
> +		ret =3D bam_init(&ipa->dma_subsys, pdev, ipa->version,
> +			       data->endpoint_count, data->endpoint_data);
>  	if (ret)
>  		goto err_mem_exit;

[Severity: Medium]
Does calling bam_init() here break linking vmlinux when CONFIG_QCOM_IPA=3Dy
and CONFIG_QCOM_BAM_DMA=3Dm?

bam.o is linked unconditionally into ipa-y and calls bam_dma_set_config()
and bam_dma_poll(), whose declarations in qcom_bam_dma.h are guarded by
IS_ENABLED(CONFIG_QCOM_BAM_DMA).  Because QCOM_IPA lacks a dependency on
QCOM_BAM_DMA || QCOM_BAM_DMA=3Dn, a built-in IPA driver fails to link.

Adding "depends on QCOM_BAM_DMA || QCOM_BAM_DMA=3Dn" to QCOM_IPA (and
switching qcom_bam_dma.h to IS_REACHABLE(CONFIG_QCOM_BAM_DMA)) would
prevent this link failure.

[ ... ]

> diff --git a/drivers/net/ipa/ipa_smp2p.c b/drivers/net/ipa/ipa_smp2p.c
> index 331c00ad02c05..b0625baf983a8 100644
> --- a/drivers/net/ipa/ipa_smp2p.c
> +++ b/drivers/net/ipa/ipa_smp2p.c
> @@ -122,6 +122,22 @@ static int ipa_smp2p_panic_notifier(struct notifier_=
block *nb,
> =20
>  	smp2p =3D container_of(nb, struct ipa_smp2p, panic_notifier);
> =20
> +	/* SMP2P is not used on IPA v2.x; just tell the microcontroller
> +	 * to save state, and only if the device is runtime-active (a
> +	 * panic must not wake it up).  The check must be lockless: this
> +	 * runs on the panic path with interrupts disabled, and taking
> +	 * dev->power.lock (as pm_runtime_get_if_active() does) could
> +	 * hang if a stopped CPU holds it, or violate atomic context
> +	 * rules on PREEMPT_RT.  No reference is needed: no other CPU
> +	 * runs to suspend the device in the meantime.
> +	 */
> +	if (smp2p->ipa->version <=3D IPA_VERSION_2_6L) {
> +		if (pm_runtime_active(smp2p->ipa->dev))
> +			ipa_uc_panic_notifier(smp2p->ipa);
> +
> +		return NOTIFY_DONE;
> +	}
> +
>  	ipa_smp2p_notify(smp2p);

[Severity: Medium]
Can pm_runtime_active() return true here while IPA clocks and
interconnects are off during system suspend?

pm_runtime_active() evaluates to true whenever dev->power.disable_depth is
non-zero.  During system suspend, ipa_suspend() calls
pm_runtime_force_suspend(), which disables runtime PM and powers down the
IPA clocks and interconnects while ipa->uc_loaded remains true.

If a panic happens before ipa_resume() re-enables runtime PM,
ipa_uc_panic_notifier() -> send_uc_command() will write to unclocked IPA
SRAM and IPA_IRQ_UC MMIO, risking a bus hang or SError before the panic
handler can finish.

Checking pm_runtime_enabled(dev) && pm_runtime_active(dev) stays lockless
while matching pm_runtime_get_if_active(dev) > 0 semantics.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-qcom-ipa2-=
support-v3-0-1f3397d83fa1@mainlining.org?part=3D13
