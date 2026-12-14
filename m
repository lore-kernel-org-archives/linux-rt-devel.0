Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275714;
	b=GMsZ/wgfa4pk3qxvxWfgs9liukr8z4TkMdUoxwPbJO70ZEXhkJtmQhx4yE+s++oi8InG
	 mq+rizM4qAocpyiMV9zDRado+8Z+pG9DtM1/Q/2lyxnUWF5EWovzIAeyFmA3pxeILWx4c
	 2mJn0UfQuuj0vP8chSND9BaTNB498dMhUGkszu1Lbjg3mzrFuFn2FYZLytWKO0Rfo/6B9
	 rIDBzraUZNMfVdJPnwvAFjcxSAViBdpPePuNkWYqpjyxa6rtkbZaFwR0QHAuBcGA0Fzv4
	 SzSjmGtA4noqCJY5ttp+1TV5hc5kzXZrbZ4c8fTQUUre8iQhEInqvuHDM6J+lisKdkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275714;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A5bx4xM/1fB/sBCYwA/B/LYulpE0JHES2cv0BdAFF6Q=;
	b=i5UENfric1tkX0/vZneZHftlEclOz6llpNmLeeUe8tyuZ+bRmqGMtwGjaKGTFPTLkLWX
	 MfvG7K6HyiYfCMHaF5c9t492X+6rm5DD1BhjMWd8DLwm28sbqCrEE/o5pzOHyhysPJcmD
	 P62dAJF9G3ivdWV9qa084kqSjOqtfO2Zq50lpw7JcuYvcU12WoRaL1199q53un0cQLkwI
	 MtBFF7vdIYUJG9p/61cEn4N4BOGxTxsLL3oLzyP3zTu61ez9GLw+0mvwL2Bn5EcTa6+4i
	 HBx6iK7OPio6Pk00Y/bODZLa+lxsK1q/xX6D+Bu9x3h93C5OhdKfHkxVaw3A6Dr7y0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CP/yUp3k";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84445606A33D;
	Mon, 14 Dec 2026 19:15:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CP/yUp3k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEE531F01807;
	Mon, 14 Dec 2026 19:15:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797275714;
	bh=A5bx4xM/1fB/sBCYwA/B/LYulpE0JHES2cv0BdAFF6Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CP/yUp3kDYWeTmoINj41NKiivgyyatBdGh6f17OeuQMq2vnX4fJytmbn+Jn4xY8q7
	 EHuQL2FXcwjTpqro7YSO/TnatgDDGXLnp4jQpxr4aa6mAg3wYdvKO0w8HQBjeerAz1
	 uxu3HFNqvzpiyD+jtv+dYuO/Le2Eew2tYRGN+huz6rD1lCNlz0rGxrXHv5o8T7lJrn
	 SyFw+p6Whi12lUm8imH9z7xO0sc2GEkh8p2Gw4nqrT+yADI4u+o9sZc8soTbugJqX5
	 O+T8M4lGxtg2kerT37ZJsYMWXO2tYFYZA7GmwPOqMI/JZxCrE0ndX46Mx+wsudYZip
	 qSOw/RM49E0Nw==
Message-ID: <sashiko-outbox-269345@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 14/16] dt-bindings: net: qcom,ipa: add support for
 MSM8953, MSM8996 and SDM630
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261213-qcom-ipa2-support-v3-14-1f3397d83fa1@mainlining.org>
References: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
 <20261213-qcom-ipa2-support-v3-14-1f3397d83fa1@mainlining.org>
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
Date: Mon, 14 Dec 2026 19:15:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: net: qcom,ipa: split IPA v2.x instead of nested
  conditionals
- [Low] dt-bindings: net: qcom,ipa: v2.x iommus rules omit msm8996 and
  required
--

commit 775d4e8ea2055bb0528d45b5b6bf8245691fa58c
Author: Nickolay Goppen <setotau@mainlining.org>

dt-bindings: net: qcom,ipa: add support for MSM8953, MSM8996 and SDM630

This commit adds MSM8953, MSM8996, and SDM630 compatibles for BAM-based
IPA v2.x to the Qualcomm IPA DT binding schema, along with conditional
constraints separating them from GSI-based revisions.

> diff --git a/Documentation/devicetree/bindings/net/qcom,ipa.yaml b/Docume=
ntation/devicetree/bindings/net/qcom,ipa.yaml
> index 38e3830512feb..916eec27ec38e 100644
> --- a/Documentation/devicetree/bindings/net/qcom,ipa.yaml
> +++ b/Documentation/devicetree/bindings/net/qcom,ipa.yaml

[ ... ]

> @@ -191,43 +218,114 @@ properties:
> =20
>  required:
>    - compatible
> -  - iommus
>    - reg
>    - clocks
>    - interrupts
>    - interconnects
> -  - qcom,smem-states
> =20
>  allOf:
> -  # If qcom,gsi-loader is present, modem-init must not be present
> +  # IPA v2.x has no GSI and no SMP2P interrupts; the AP uses BAM DMA
> +  # channels (a separate qcom,bam-dma node) instead of GSI
>    - if:
> -      required:
> -        - qcom,gsi-loader
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - qcom,msm8953-ipa
> +              - qcom,msm8996-ipa
> +              - qcom,sdm630-ipa
>      then:
>        properties:
> +        reg:
> +          maxItems: 2
> +        reg-names:
> +          maxItems: 2
> +        interrupts:
> +          maxItems: 1
> +        interrupt-names:
> +          items:
> +            - const: ipa
> +        qcom,smem-states: false
> +        qcom,smem-state-names: false
> +        qcom,gsi-loader: false
>          modem-init: false
> -
> -      # If qcom,gsi-loader is "self", the AP loads GSI firmware, and
> -      # memory-region must be specified
> -      if:
> -        properties:
> -          qcom,gsi-loader:
> -            contains:
> -              const: self
> -      then:
> -        required:
> -          - memory-region
> +        # memory-region is deliberately not disallowed: IPA v2.x uses
> +        # it for IOVA-space reservations (a reserved-memory node with
> +        # an iommu-addresses property), not for GSI firmware.
> +        firmware-name: false
> +      required:
> +        - dmas
> +        - dma-names

[Severity: Low]
Should IPA v2.x be split into a separate binding schema instead of adding
deeply nested conditionals to qcom,ipa.yaml?

Almost every property differs between BAM-based IPA v2.x and GSI-based
revisions (reg, interrupts, dmas, qcom,smem-states, qcom,gsi-loader,
firmware-name, iommus), leading to three levels of nested allOf rules and
overloading memory-region for both GSI firmware and IOVA reservations.

The top-level description and diagram also still unconditionally describe
GSI and SMP2P, which contradicts the new IPA v2.x compatibles.

> +      allOf:
> +        # SDM630 connects the IPA to two SMMU context banks; the other
> +        # v2.x revisions use a single one
> +        - if:
> +            properties:
> +              compatible:
> +                contains:
> +                  enum:
> +                    - qcom,sdm630-ipa
> +          then:
> +            properties:
> +              iommus:
> +                minItems: 2
> +                maxItems: 2
> +        - if:
> +            properties:
> +              compatible:
> +                contains:
> +                  enum:
> +                    - qcom,msm8953-ipa
> +          then:
> +            properties:
> +              iommus:
> +                maxItems: 1

[Severity: Low]
Does this nested allOf omit qcom,msm8996-ipa from the iommus maxItems: 1
constraint?

The comment says non-SDM630 v2.x revisions use a single SMMU context bank,
but qcom,msm8996-ipa falls through to the top-level maxItems: 2 and
validates with two iommus entries.  Replacing the second if with an else
branch (or adding qcom,msm8996-ipa to the enum) would enforce the limit.

In addition, the commit message states that qcom,sdm630-ipa requires two
iommus entries, but iommus is no longer in top-level required and is not
required in the qcom,sdm630-ipa branch, so a node without iommus still
passes validation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-qcom-ipa2-=
support-v3-0-1f3397d83fa1@mainlining.org?part=3D14
