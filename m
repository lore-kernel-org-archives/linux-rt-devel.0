Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016245;
	b=TjVzAzUIFgexjbrLVDagZsclUT/P+YhMwCwR7Fwe3Nz68+GlaQO2ScxnHrFlCTgKngw+
	 LM1/owm5glDly4/Q5z00Qq0bRrLJWmmXAolpDk46AuSCQnTddb+ccpjFNNg2VIQ41zdkn
	 F+fdshq4qp6VEBoJ/TftvMrZYt5+h6lL9Euu6I0yDHzUMuKuwdnU6SMSeyoSmnweV4E4Z
	 Hr986Tz25zPwohY5RLy+ITU0eB7dAQZHTHo7aU58R0kSDWjjwuU9XMd97KdMWsF76Lby2
	 MC2juar0CgK0IooywbFlS9LquzHx7ZTjf3sRi3eZ26jfSUsyJbHui74Kiv+nUK/XcAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016245;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cEjEiLw34oHJq89UaYBFjENabqJDLtdL2eytzCU+C3k=;
	b=f4s88cgONqNiIWY60fA/tID/1Z0fSAtCCyixtuSPaNu6e74UenjJ74kxYdvUPmhAnUXa
	 PoUBWbY3Q8F+CtwDGKUzLCM2HgrM8LjegpWky29A5gmQyFZyBbZgCZ/bYzCpYSAEwTPgK
	 GfWBGFurxUrptNGgw8uMHRENuos6+tPrODTaiB3ivLGPIl917llGqjmt+c5nBXNv6ZW09
	 Y3mUBTxrRbQOSzwVET4Tf528HnlC8Rjb86TNBg7/kVV/noVWijnSPLoM3X/PMrYrpKnBL
	 R0t+kX0EqGu9bmigTDY3p+IOBZpoiqvoPeAcPeiaaVeMtY6GUV5FgYB9T3+iWacN+bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjgcE1Ha;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD58F606A31A;
	Wed, 23 Dec 2026 08:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjgcE1Ha
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22EBD1F000D9;
	Wed, 23 Dec 2026 08:57:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798016245;
	bh=cEjEiLw34oHJq89UaYBFjENabqJDLtdL2eytzCU+C3k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kjgcE1HaCE/uXxnG6l6mGRLdRVAUimITwmCwD9LZp/FWdQTgsEdQV4t1gSRXtgwbQ
	 PgQvJfEp9Yn5yO3VnszxcOmUjS6FUCBqhReYLHp3CAKodnYNftEv1ZNO7cmWjqSHbG
	 kkOsRUfESaok/yIFejHIbipg50XvGVSYChqtdhMZPCj8BuV4GOC2/ePjYaEGw43FwJ
	 n5iAqoKEw0OwVfNH6DrPKbxhwk+DCak3XbPXqL71xfH+EhzhbBSYCmIdZAuYa8p5ed
	 FSSwoNKcolagzqJcHgX2DpHnFpALzBQyQoGWNFBRQ3KKRzTySyQwm/2cH8aIzz/pRe
	 rusHOaB+xw2ig==
Date: Wed, 23 Dec 2026 09:57:22 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Nickolay Goppen <setotau@mainlining.org>
Cc: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Vinod Koul <vkoul@kernel.org>, 
	Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Andy Gross <agross@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, Sireesh Kodali <sireeshkodali1@gmail.com>
Subject: Re: [PATCH v4 14/16] dt-bindings: net: qcom,ipa: add support for
 MSM8953, MSM8996 and SDM630
Message-ID: <20261223-mottled-rugged-lobster-08add7@quoll>
References: <20261222-qcom-ipa2-support-v4-0-ac7b6601260d@mainlining.org>
 <20261222-qcom-ipa2-support-v4-14-ac7b6601260d@mainlining.org>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261222-qcom-ipa2-support-v4-14-ac7b6601260d@mainlining.org>

On Tue, Dec 22, 2026 at 05:43:28PM +0300, Nickolay Goppen wrote:
> IPA v2.x (qcom,msm8953-ipa and qcom,sdm630-ipa are v2.6L,
> qcom,msm8996-ipa is v2.5) differs from the GSI-based revisions: there
> is no GSI, no SMP2P, and no GSI firmware to load.  The AP talks to the
> BAM DMA controller (a separate qcom,bam-dma node) through
> dmas/dma-names channels, and the IPA node has a single "ipa" interrupt
> (the BAM DMA interrupt belongs to the bam-dma node).
> 
> Add a separate binding file for the v2.x revisions; the GSI-based
> qcom,ipa.yaml needs no changes: its compatible enum does not include
> the v2.x values, so the two schemas do not overlap, and the
> GSI-based nodes keep all of their existing constraints.  The new file
> describes:
> 
> - reg/reg-names: two regions, the IPA registers and the IPA shared
>   memory; there is no GSI register region.
> 
> - clocks/clock-names: the "core" clock.
> 
> - interrupts/interrupt-names: a single "ipa" interrupt.

All three above are pointless. Do not describe the code which you just
added. Your commit msgs should be short, precise, yet informative.

Prose from LLM is a strong no-go.

> 
> - dmas/dma-names: required; the driver requests the BAM channels by
>   name.  The GSI-based revisions use GSI instead, and qcom,ipa.yaml
>   does not define dmas, so they cannot use it.
> 
> - iommus: optional at the top level; IPA v2.x can run without an IOMMU
>   (SMEM is then accessed by physical address).  SDM630 (qcom,sdm630-ipa)
>   connects the IPA to two SMMU context banks instead of one, so require
>   exactly two iommus entries for it, and at most one for
>   qcom,msm8953-ipa and qcom,msm8996-ipa.
> 
> - interconnects/interconnect-names: as in qcom,ipa.yaml.
> 
> - memory-region: optional; IPA v2.x has no GSI firmware, and the region
>   reserves IOVA space for the IPA system table window (a reserved-memory
>   node with an iommu-addresses property that keeps the DMA allocator
>   away from it), rather than holding firmware.
> 
> - dma-coherent: the standard property; IPA v2.x on hardware-coherent
>   SoCs uses it to make the IOMMU mappings cacheable.
> 
> additionalProperties: false keeps the properties that only the
> GSI-based revisions use (qcom,qmp, qcom,smem-states,

Really, I am not going further. Please focus on efficient patches to
avoid maintainers wasting time on unnecesssary obvious parts.

Best regards,
Krzysztof

