Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037071;
	b=lRjyp7aMiqyfU1CloyV8odQLft6w9ZJAMNwM/RvKdiEy0bbN9Ql6Ptfmq4Jc7j69dnD8
	 jo/33v3kwH2uuYJQoJK2Yb5Occvqs9HRiSwUsxQzk8wxcIwCNX1tr9XCx0k2jvPdJwAHB
	 FWH8/xwdPIHQ60L2JPNa6ZC4CvMsdpmbclCPcLE0xKuT/igKa+PQE6pzuiL91l0hx5IG5
	 tuAb0neJCuYs40R5ohr9y1XA3p/wwqDUhyHN6BHJVCXClG6u9t/Hf7j+PzJAlCVXaSIBh
	 PThXxRyTEBOyPVeBh+9YZcxbzc3ECSNJgViEV9u0J+oZg/5WrQPSbSiGBiO1gCaq6AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037071;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Oc6R9ehhCcqaXf/jvEwXsK4a+ROk5u/YehX1JUpkam0=;
	b=jBW72jVaSKET9p/GtRFtopkh9qC3qT+N49mnouwMv+b526hxdXq15BBkU5+fobxJbWqX
	 OxjgzwGmfRjipj6/FWnKyRZRmklSnXKhFwkYjEK+G9jfNZVcxf+iHZTkTSxEA0pBdG6sQ
	 aC3CsWMD058yCoXa9drnMFxEQCORDENeP+nadBnIdm98aeXm29gxISHetWBUBQI5aCX/f
	 nGq8BAmlnjpJE/D3mbiROOZ29n4TpsHZWtsv+FbNYGiYnZwX43DW3DSP9fLEwofmrRt24
	 /NpcM57ACh5vBuAud3N9YW+YV4BtmMOI27aaFJn/aAAVtnzsxLts11ORvfiT7aQzRsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8r4iUEA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88CE8606A6B4;
	Wed, 23 Dec 2026 14:44:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8r4iUEA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE2C61F000D9;
	Wed, 23 Dec 2026 14:44:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798037071;
	bh=Oc6R9ehhCcqaXf/jvEwXsK4a+ROk5u/YehX1JUpkam0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b8r4iUEAzMzACvf3UbwECvlDlSQ4uoWoaptMCoPnoTNdB+EpZiWgyJlCsl1aEFgjK
	 UNX3bwBkKRU4LARqtqZnkwBLiZNwNCOUvpgPUbpQbS/f8PbUsYO0C4ciKcubhAgtkQ
	 FURLvDhGNcEqsDhRqWErOB7isbNbROnCpx5UgdpY4qd5W3AXF+4bBLKEmTsVSjO3cz
	 gonpsOdkNuPglQBNm1OwY0wk/RDEo0FodilAh24Qqot+e9Gf/q65IG1z0tRWgsYw6+
	 oQTDpDxpX/VeGOtPc8eBEsZ8SDS8vo1HrUarQ4YgFov+TPR5U0O8iElVvXImiFxt7I
	 1wfrQ2TAHcpQw==
Message-ID: <sashiko-outbox-286309@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 14/16] dt-bindings: net: qcom,ipa: add support for
 MSM8953, MSM8996 and SDM630
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261222-qcom-ipa2-support-v4-14-ac7b6601260d@mainlining.org>
References: <20261222-qcom-ipa2-support-v4-0-ac7b6601260d@mainlining.org>
 <20261222-qcom-ipa2-support-v4-14-ac7b6601260d@mainlining.org>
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
Date: Wed, 23 Dec 2026 14:44:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: net: qcom,ipa-v2.yaml omits mandatory *-names from
  required
- [Low] dt-bindings: net: qcom,ipa-v2.yaml dmas lacks fixed 4-entry
  items list
--

commit 8291ac618b53ab696f5ff229c7b14b26e2059f6d
Author: Nickolay Goppen <setotau@mainlining.org>

dt-bindings: net: qcom,ipa: add support for MSM8953, MSM8996 and SDM630

This patch adds a Device Tree binding schema for Qualcomm IPA v2.x on
MSM8953, MSM8996 and SDM630, which use BAM DMA channels instead of GSI.

> diff --git a/Documentation/devicetree/bindings/net/qcom,ipa-v2.yaml b/Doc=
umentation/devicetree/bindings/net/qcom,ipa-v2.yaml
> new file mode 100644
> index 0000000000000..4d1d65ec3f8aa
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/qcom,ipa-v2.yaml

[ ... ]

> +  dmas:
> +    description: |
> +      BAM DMA channels used by the IPA.  The channel numbers correspond =
to
> +      the IPA channel IDs.
> +    maxItems: 4
> +
> +  dma-names:
> +    items:
> +      - const: ap_lan_rx
> +      - const: cmd_tx
> +      - const: ap_modem_tx
> +      - const: ap_modem_rx

[Severity: Low]
Should dmas use a fixed 4-entry items list with per-entry descriptions
instead of maxItems: 4?

With only maxItems: 4, a node with fewer than four dmas entries passes
schema validation even though dma-names requires all four entries and
bam_channel_init_one() requests all four channels via dma_request_chan().
Using an items list documents each channel and enforces an exact count of
four matching dma-names.

[ ... ]

> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - interrupts
> +  - interconnects
> +  - dmas
> +  - dma-names

[Severity: Low]
Does required also need reg-names, clock-names, interrupt-names, and
interconnect-names?

The driver looks up all four strictly by name during probe via
platform_get_resource_byname() in ipa_reg_init() and ipa_mem_init(),
clk_get() in ipa_power_init(), platform_get_irq_byname() in
ipa_interrupt_init(), and of_icc_bulk_get() in ipa_interconnect_init().

Without them in required, DTS nodes omitting any of these *-names
properties pass dtbs_check even though ipa_probe() fails unconditionally.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-qcom-ipa2-=
support-v4-0-ac7b6601260d@mainlining.org?part=3D14
