Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275716;
	b=yCzq8pPB7xWwEQfvk3+QZItpdqxhvOlLuRIICQvWoNy3JCfLjxNToqVi+dp1zqdLXY0X
	 Pi/FmDa3hY4q9+acF88aax2Xr/mnO5gjLUWkBBU8wGAkhQrkCEL1rpcB2lUgd1yQ0egIv
	 bDpG3UHAMcDPSioOZmsieGiw1qti+yE1z3AVvPkbFRa6nHp6nKFsnoTNcoMXF5LeFJfuP
	 mkDuXh9DQJVKJUEla3spQueDHloiJhpXKP+/pc0rwSvp5Kd2AGyDIfpQVXEvOtooY3GT8
	 tMxUpogTLCWlYn83B2gxrf/7CrlzOcRyQYii8jia3dW4bsewYM7cTh47L+3pyBLs5Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JG+ivJATUn3sLRuNT7OIKWDgSua6080f28iyltSaU10=;
	b=S/q3nXXIa/wrdmvE9H8ZK1bNB6lLjHxmTqspFn8IIzZAd709rH9bfTBBxLm4+Pu8/qzH
	 keLoQLyDzfyuWEeN4wP1Fg8JcraeWIXei2PNE8+ZaFRirUu7Iz6OmxCI4ef6/EsAlvbCe
	 on/T9491R8QAf0uL4sEGxHIynP+w/255C9nxfTkjXW+7tnbzH/RXVgbPPCljnRN3xLtlm
	 OgDIYUr/2G7xMJkNnsyvuH9ugUUyOwtb0gVw95m5EhX5p/7Q/AMQsmLWJ05PwfXHMPkaZ
	 4wXj1WDX1AZR0bu8hG28dj1os2T+bfLTpuydNAj9ilKAtN03vC+ZXz4PgJGFgQjB+cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jsgcs1EM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A49A606A6A2;
	Mon, 14 Dec 2026 19:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jsgcs1EM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A81441F01565;
	Mon, 14 Dec 2026 19:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797275716;
	bh=JG+ivJATUn3sLRuNT7OIKWDgSua6080f28iyltSaU10=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jsgcs1EMT9stecPjSQKWHX94EUddyERTXMPu/L7cTeUDae50I1kFRrzIyTkWuTYPF
	 QPrSp8eB6UL70/LnrAt4f+eZMYjU3afDit0Z7qjNuN2OHda/A/uXyyj4j4b2CTaeCJ
	 8KMZafN5w6MR2AxOzylQdmR+dbjTV44rQe81NFmxtq0cbLPz8PWT6UWFlVQSyqRO8F
	 g7bdtM05hLzKzbhqWjrOIg8cjLMenbCPlYLgOrkNDbjru3LoKjag6a2RrQ4dSFQN7Z
	 h4aHGYZxtJrHzSUttoVnc+OBlA72k36jE23lBhCo9HZ3zBmUVZmQ8gqrugRjbzmyFw
	 f4WUs39o6Ne4A==
Message-ID: <sashiko-outbox-269347@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 16/16] arm64: dts: qcom: sdm630: add IPA node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261213-qcom-ipa2-support-v3-16-1f3397d83fa1@mainlining.org>
References: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
 <20261213-qcom-ipa2-support-v3-16-1f3397d83fa1@mainlining.org>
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
Date: Mon, 14 Dec 2026 19:15:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: sdm630: inverted node order and shared SMMU
  SID fragility
- [Medium] arm64: dts: qcom: sdm630: missing dma-coherent on ipa_bam
  sharing SID 0x19c0
--

commit 4b673ec2ba2afcaa9403e474b86ad0f4eb5b4559
Author: Nickolay Goppen <setotau@mainlining.org>

arm64: dts: qcom: sdm630: add IPA node

This commit adds the IPA v2.6L node, its BAM DMA controller node, and a
reserved-memory IOVA window node to the SDM630 device tree.

> diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/q=
com/sdm630.dtsi
> index 327a8049f7072..d60f24c0be2d5 100644
> --- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi
> @@ -518,6 +518,15 @@ mdata_mem: mpss-metadata {
>  			size =3D <0x0 0x4000>;
>  			no-map;
>  		};
> +
> +		/*
> +		 * IPA v2.x system table window: IOVA-space reservation
> +		 * (IOMMU_RESV_RESERVED, no reg) so the DMA allocator
> +		 * cannot hand out an overlapping IOVA.
> +		 */
> +		ipa_sys_window: ipa-system-window {
> +			iommu-addresses =3D <&ipa 0xfd900000 0x100000>;
> +		};
>  	};

[ ... ]

> @@ -2324,6 +2333,58 @@ mmss_smmu: iommu@cd00000 {
>  			status =3D "disabled";
>  		};
> =20
> +		/* address is 14780000 (downstream) + 40000 (ipa base) */
> +		ipa: ipa@147c0000 {

[ ... ]

> +			iommus =3D <&anoc2_smmu 0x19c0>, <&anoc2_smmu 0x19c2>;
> +
> +			memory-region =3D <&ipa_sys_window>;
> +
> +			dma-coherent;
> +
> +			status =3D "disabled";
> +		};
> +
> +		ipa_bam: dma-controller@14784000 {
> +			compatible =3D "qcom,bam-v1.7.0";
> +			reg =3D <0x14784000 0x27000>;

[Severity: Medium]
Does placing ipa@147c0000 ahead of dma-controller@14784000 hide a
probe-order dependency on shared stream ID 0x19c0?

These nodes are out of ascending unit-address order.  If they are sorted or
enabled via a runtime DT overlay so ipa_bam registers with anoc2_smmu
before ipa, arm_smmu_device_group() overwrites its local group pointer with
NULL on ipa's ungrouped second stream ID 0x19c2.

That splits stream ID 0x19c0 across two IOMMU groups and domains and
reprograms S2CR[0x19c0] to ipa's context bank, causing SMMU translation
faults or cross-domain DMA corruption for ipa_bam's descriptor FIFO
fetches.

Even in a single group with ipa_bam first, iommu_dma_init_domain() returns
early once iovad->start_pfn is set and skips iova_reserve_iommu_regions()
for ipa, leaving ipa_sys_window unreserved since it only lists &ipa.

Removing ipa while ipa_bam stays registered also causes
iommu_deinit_device() to attach release_domain to ipa, reprogramming shared
S2CR[0x19c0] to fault out from under ipa_bam.

[ ... ]

> +			/*
> +			 * The IPA BAM fetches its descriptor FIFO through the same
> +			 * SMMU context as the IPA core.
> +			 */
> +			iommus =3D <&anoc2_smmu 0x19c0>;
> +
> +			status =3D "disabled";
> +		};

[Severity: Medium]
Should ipa_bam also declare dma-coherent?

ipa declares dma-coherent on stream ID 0x19c0 and qcom,bam-dma.yaml
supports it, but ipa_bam omits it.  Because dev_is_dma_coherent() is false,
bam_alloc_chan()'s dma_alloc_wc() call uses uncached pgprot_writecombine
mappings for the descriptor FIFO and omits IOMMU_CACHE in the SMMU.

This degrades the IPA data path with uncached FIFO reads in
bam_update_rx_result() on every RX packet completion and uncached writes in
bam_start_dma() on every submission.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-qcom-ipa2-=
support-v3-0-1f3397d83fa1@mainlining.org?part=3D16
