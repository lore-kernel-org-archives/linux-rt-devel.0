Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037073;
	b=yKWrL6QsekpNyafLxhjlGHm2sfMpLWUPKnBjAyRDwW3rDDv5eTo7yWckJAy00ef0JY6B
	 W/+nbbfM7WGNGoyCHXfr2DjgZEoQZoQ46uwzWR+0zEndQ5v5BIzpaDtTbOOuy60ECo8NU
	 WPydnIxJxMjrxjnO04p4SuUK0N2f8AzyMcOCmey9w23k3CUFiT2LAuUdRFXbPiyIGf71M
	 AEYlgsRqt90+miy2GTFFTlg+Afch65OC3FS0Oy2OqCQ7xYlooocmbr0ZyveLU/Tnu2Uvj
	 Udw4bJuySbmPVpGqUBuOqsTGaz6tqmZBoicyaC3nFnu9W5TuUa1sELgzC5iJPsrM/sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037073;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aTIQ53xsU2FHSMNU0bqSzuTB8Ck7f1ilMASMaziHZEo=;
	b=gmnLTAsEsV/CGjobfhQBreQNHBh4CHE17ZZGvlJ9xO3SM5S9tScw8Er/dgaivWZ9O521
	 3UE57RjP6rsoy/XAq43N49Omz07AjofC8Ban0gOIK2CY/PmCROhiIBYJKnmXSkUEA8boO
	 wd91pfXsTRvIMgyJTAnRfDU2Md7qv5ftzCpeL0gCdCHlNCcxFEKO7V4KWuUZ3XC8poK4d
	 JOeMMapLZAktGBVVAjau76s3rWt81dXvADlzn6TnPPfgQKn1p/kwrNJDpZ4FFVLXphf3i
	 UVpK4Ibmkp5FrfuyksuNtr8KBqA7Gj6H6Bk4aqkFYevid6X30zUyibjzYuNx82ORWww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9SR6Z1e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE7F606A68C;
	Wed, 23 Dec 2026 14:44:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9SR6Z1e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE9841F00AEA;
	Wed, 23 Dec 2026 14:44:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798037073;
	bh=aTIQ53xsU2FHSMNU0bqSzuTB8Ck7f1ilMASMaziHZEo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N9SR6Z1el7bJvVMecWCtU0Pbk29fRqN4isW8ZuAs92y7uA7ZvBQOs9DTachFU7kLy
	 cku3TS5sp9D202tPp0suXomnsbICUcAXR2HyJd0NV/Nykjve+dyVmqnt1aA5u0QEBp
	 tbRExkBQWcVBDsklMxlPyo32zE7RDmS3BVJ0kSHznt7l1KZRDTSpdkrfkJiMun3Mez
	 lHnkNK5RyoKffjzy3NeMbUFz5wtIXG3XWmGbnSyRCIb+0/pGjm4/xZN+atwizj2qSD
	 zjnXLb8hyi3ltdmAw3rJBAfh9Q8YYu9iwjIruwo4UCfF7Jya7IRholE7fsniKFVCjP
	 cXUy+4tex+oOA==
Message-ID: <sashiko-outbox-286311@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 16/16] arm64: dts: qcom: sdm630: add IPA node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261222-qcom-ipa2-support-v4-16-ac7b6601260d@mainlining.org>
References: <20261222-qcom-ipa2-support-v4-0-ac7b6601260d@mainlining.org>
 <20261222-qcom-ipa2-support-v4-16-ac7b6601260d@mainlining.org>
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
Date: Wed, 23 Dec 2026 14:44:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: sdm630: DT-order workaround hides shared
  SMMU SID bugs
--

commit 4af9bfd32668af1a9f7187eded8a4c06366fa6f4
Author: Nickolay Goppen <setotau@mainlining.org>

arm64: dts: qcom: sdm630: add IPA node

This patch adds the IPA v2.6L node, its BAM DMA controller node, and an
IOVA reserved-memory window for the IPA system table to sdm630.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/q=
com/sdm630.dtsi
> index 327a8049f7072..2d399674f26bc 100644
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
> =20
>  	smem: smem {
> @@ -2324,6 +2333,63 @@ mmss_smmu: iommu@cd00000 {
>  			status =3D "disabled";
>  		};
> =20
> +		/* address is 14780000 (downstream) + 40000 (ipa base) */
> +		ipa: ipa@147c0000 {
> +			compatible =3D "qcom,sdm630-ipa";	/* v2.6L */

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

[ ... ]

> +			/*
> +			 * The IPA BAM fetches its descriptor FIFO through the same
> +			 * SMMU context as the IPA core.  Keep this node after the
> +			 * IPA node: IOMMU probes follow DT order, and the IPA
> +			 * driver's ungrouped second stream ID (0x19c2) would
> +			 * otherwise split the shared 0x19c0 across two groups.
> +			 */
> +			iommus =3D <&anoc2_smmu 0x19c0>;

[Severity: Medium]
Should this rely on placing ipa@147c0000 before dma-controller@14784000
to work around arm_smmu_device_group()?

Besides violating ascending unit-address order without mentioning the
workaround in the commit message, the DT ordering breaks if ipa_bam
registers with anoc2_smmu before ipa (for example after ipa is removed
and re-added while ipa_bam stays registered, or via a DT overlay).

In that order, arm_smmu_device_group() assigns
group =3D smmu->s2crs[idx].group on each stream ID, so ungrouped 0x19c2
clears group to NULL after reading ipa_bam's group for 0x19c0.

ipa then gets a second group and domain and reprograms S2CR[0x19c0] to
its context bank while ipa_bam still maps descriptor FIFOs into the
first domain, causing SMMU faults or cross-domain DMA corruption.

Removing ipa after that split also leaves a use-after-free:
arm_smmu_free_sme() drops smmu->s2crs[idx].count from 2 to 1 without
clearing .group while __iommu_group_remove_device() frees ipa's group,
leaving a dangling pointer for later group lookups.

Separately, ipa_sys_window only references &ipa.  Because
iommu_dma_init_domain() skips iova_reserve_iommu_regions() once
iovad->start_pfn is set, ipa_bam initializing the shared domain first
leaves 0xfd900000 unreserved so DMA can collide with ipa_mem_init().

Fixing arm_smmu_device_group() not to clobber group with NULL and
reserving ipa_sys_window regardless of which device initializes the
domain would let the DT keep ascending unit-address order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-qcom-ipa2-=
support-v4-0-ac7b6601260d@mainlining.org?part=3D16
