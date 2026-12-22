Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950647;
	b=EUu1+Qi2Yibbv9X1CRbS6cPjH1b00l+9hUWZEY5E8+KbfnwkQbn/h38JuizZru4ZzgQM
	 yff+YCZ6gPxix+FMUCC54QJ2DfI/MxEXs6ujI2RL0bUekeIktu8b3cf+5BBINfBGU9L5G
	 CV+DTaoeZw1pfJCdSQykhY/wowGzw2W68pnx6tGJXbx7yOMscjp2ce6GjHo6a4lmbGaSd
	 Y7joAxY8misE2AM/A5Kl4ccKbEiTkEfuWKnQCgM8KVF8tC8uwY02VLFqnvScjOaDYCGRs
	 IGC1qNty/vAMEL/0z7Y03afjMU+uwpbcsiOA5RKItluOznwNeNhm6CkpVVK/XLDZ2WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950647;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=m82MCdv38P8DkTYT0UXPwXx5EdQMSLmBBTfSxDgkW9s=;
	b=Sk7hYV/0yGqQqClUvI8uR1ntI+O3KtJE712zwxPQUDuXUWW0E4yQZzdgu3j0h7nLa/r6
	 bROjHp3KUdJOuH3mql8QwMVQ2KWEgHSjxrnroEOPjHTvzD+ERN6XTTlBO2p+lowdLQW1d
	 YQDfDbRiNaVfnXTQbC0T6gfxmui+XcbxtPneuPOBbFSmYNP6C7Uh/JceUPfxwAjdN+pdU
	 Iz9HjlF7qFkdS1/fXVCaU2gOJaFHVhAIZHRQf9Na/Ayk1eJBUxU1+uOMBWWgGg2dbO5lJ
	 bZ4jtxZRBw6mS2DqPii6F8UQ5Uzbc7GqahdmL7pG8kA2l8KetBY7JK9bIkOUed7PhnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=o0iMhRYg;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b="AybPB/rw";
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 849A660A381E
	for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 14:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 849A660A381E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=o0iMhRYg;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=AybPB/rw
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950617; bh=m82MCdv38P8DkTYT0UXPwXx
	5EdQMSLmBBTfSxDgkW9s=; b=o0iMhRYgjJQHMFWckuedevwNLSdZOQ0bbxujdHOY3m1RW3NS4x
	8IRolVZTJ8NufIuuLImzp6gCD/1HQKXgTjCQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950617; bh=m82MCdv38P8DkTYT0UXPwXx
	5EdQMSLmBBTfSxDgkW9s=; b=AybPB/rwPoLTXv2PvdMZF4S33X0pNlO0kul5FV2JwPNf44Twe8
	7gNhgWQgM693O1QIa6vxDPURGBTT1TqzGQrMSxV/euxkQ2JYRe3Hk4vRuAfC2V7cOTVvVhZALpO
	DSZuXKE6FRSksLp2Pp1jESt5ZTy9DNUc5KFo3R1tm+Npu00ngF3ONiyaeg0H2/JiU3aNrR+LFp4
	sBdZOJzG7eoUku7E5jz7P/NoLxNy38Eqxcem+jisVunkKbOaAoUfEX++oHbh681rN05s2rL99zI
	VnO4Meaal/0FOh0hCTF7gv58BmaJ9OW5RNZ7Q7j5UDRqCGVsrtxv+Whr+TTrSeP0hFA==;
Message-Instance: m=1; h=sha256:gGhsXjQDxWoAacBi4g16xzhIRG/2IMBzKB+8/6I9
	Ldc=:UX8y8WzGkNqoS+PZYiJ543unF9doiESl7pWNqiOxOeg=;
DKIM2-Signature: i=1; m=1; t=1797950617; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHJvc3RlZHRAZ29vZG1p
	cy5vcmc+,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,PGFuZGVy
	c3NvbkBrZXJuZWwub3JnPg==,PGNscmt3bGxtc0BrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtl
	cm5lbC5vcmc+,PGVkdW1hemV0QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5r
	LkxpQGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVs
	Lm9yZz4=,PGt1YmFAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5l
	bC5vcmc+,PGJpZ2Vhc3lAbGludXRyb25peC5kZT4=,PGxpbnV4LXJ0LWRldmVsQGxpc3RzLmxp
	bnV4LmRldj4=,PGFuZHJldytuZXRkZXZAbHVubi5jaD4=,PHBhYmVuaUByZWRoYXQuY29tPg==,
	PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5v
	cmc+,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2Vy
	Lmtlcm5lbC5vcmc+,PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:
	ed25519-sha256:wcMb+qzypEJy/D1DAXG+aVeegOk1alloWUtzVmPBPE9iG15u6p+AS/jVH4zS
	Hly7Zo2F0pMCrYWOYrJaKkPHDw==|v2-mldsa44-20261206:mldsa44:FL/EGnMfHPK20NaI
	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|v2-rsa-20261206:rsa-sha256:
	sEsGstPOzTyekYvY8Xxsm1fE1niXOciYcKSuWrQJiK9GMqNuPgdlWEl/qaRX2eG75mKDnVXG
	37dChpTN/R6W9mc6/UabaaFuu/DRkV9B875FJ8SNybdk48zdYWONOw2YsP65bwCehbepyKE0
	99kboirCLf2cYAmRNO06ODZr9MIds5HaxhRJHAyVcZlRy6NXevhB7wxI9mMtaXPrbMKJ08QT
	I6i0PO6AtP2gRnsvz+PJWkER1FcV99eqLYJ2kN5xsnIX1eoYHzrl8jtIoYF05ZbXWp/jRVkA
	FBKg9mHVGzwwv4ivqJYq4NQJMHhntf3Tr4x8Z8JCBBB4c53xfSyRoA==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Tue, 22 Dec 2026 17:43:30 +0300
Subject: [PATCH v4 16/16] arm64: dts: qcom: sdm630: add IPA node
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-qcom-ipa2-support-v4-16-ac7b6601260d@mainlining.org>
References: <20261222-qcom-ipa2-support-v4-0-ac7b6601260d@mainlining.org>
In-Reply-To: <20261222-qcom-ipa2-support-v4-0-ac7b6601260d@mainlining.org>
To: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, 
 devicetree@vger.kernel.org, Nickolay Goppen <setotau@mainlining.org>, 
 linux-rt-devel@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797950597; l=4038;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=UX8y8WzGkNqoS+PZYiJ543unF9doiESl7pWNqiOxOeg=;
 b=08zWE04PkV5t6hNOTQ5PsEvtqmzQAoofwDxE1kjdUn27DfmUtfO683QZ/RQJH0HPA9qqFTv+O
 /gVpcQs2hVWDUOvKrtqyqYfXQZBLK2eRjQBEfFi+iuBACy7MaIB/yWh
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

Describe the IPA v2.6L node on SDM630, including its register and
shared-memory regions, IPA interrupt, clocks, interconnects, and the
four AP BAM pipes, plus the IPA BAM DMA controller node.

The ipa_bam node shares the IPA core clock (RPM_SMD_IPA_CLK), as the
vendor DT does for the BAM within the IPA block.  Because bam_dma
holds the clock prepare across runtime suspend (clk_disable is a
no-op for SMD RPM clocks), the IPA clock stays voted while the BAM
driver is probed; this is a power tradeoff of the two-driver split
and does not affect IPA runtime-suspend correctness.

Both nodes default to status = "disabled", as other Qualcomm SoC dtsi
files do; boards that use IPA enable them.

The IPA node declares a memory-region pointing at a reserved-memory
node with an iommu-addresses property.  This reserves the IOVA range
of the IPA v2.x system table window (0xfd900000, 1 MiB) in the IOMMU
DMA allocator: the driver maps the window directly at that IOVA, and
without the reservation the allocator could hand out an overlapping
IOVA and the mapping would fail.

The node also declares dma-coherent: the IPA's DMA path is
hardware-coherent on this SoC (the vendor IPA driver performs no
cache maintenance), and the property makes the driver's direct window
mapping cacheable.

Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 arch/arm64/boot/dts/qcom/sdm630.dtsi | 66 ++++++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/qcom/sdm630.dtsi
index 327a8049f707..2d399674f26b 100644
--- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi
@@ -518,6 +518,15 @@ mdata_mem: mpss-metadata {
 			size = <0x0 0x4000>;
 			no-map;
 		};
+
+		/*
+		 * IPA v2.x system table window: IOVA-space reservation
+		 * (IOMMU_RESV_RESERVED, no reg) so the DMA allocator
+		 * cannot hand out an overlapping IOVA.
+		 */
+		ipa_sys_window: ipa-system-window {
+			iommu-addresses = <&ipa 0xfd900000 0x100000>;
+		};
 	};
 
 	smem: smem {
@@ -2324,6 +2333,63 @@ mmss_smmu: iommu@cd00000 {
 			status = "disabled";
 		};
 
+		/* address is 14780000 (downstream) + 40000 (ipa base) */
+		ipa: ipa@147c0000 {
+			compatible = "qcom,sdm630-ipa";	/* v2.6L */
+
+			reg = <0x147c0000 0x2000>,
+			      <0x147c5000 0x2000>;
+			reg-names = "ipa-reg", "ipa-shared";
+
+			interrupts = <GIC_SPI 333 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "ipa";
+
+			clocks = <&rpmcc RPM_SMD_IPA_CLK>;
+			clock-names = "core";
+
+			interconnects = <&a2noc MASTER_IPA &bimc SLAVE_EBI>,
+					<&a2noc MASTER_IPA &snoc SLAVE_IMEM>,
+					<&gnoc MASTER_APSS_PROC &snoc SLAVE_IPA>;
+			interconnect-names = "memory", "imem", "config";
+
+			/* Pipe numbers equal the IPA channel IDs
+			 * (see data/ipa_data-v2.6L.c).
+			 */
+			dmas = <&ipa_bam 2>, <&ipa_bam 3>, <&ipa_bam 4>, <&ipa_bam 5>;
+			dma-names = "ap_lan_rx", "cmd_tx", "ap_modem_tx", "ap_modem_rx";
+
+			iommus = <&anoc2_smmu 0x19c0>, <&anoc2_smmu 0x19c2>;
+
+			memory-region = <&ipa_sys_window>;
+
+			dma-coherent;
+
+			status = "disabled";
+		};
+
+		ipa_bam: dma-controller@14784000 {
+			compatible = "qcom,bam-v1.7.0";
+			reg = <0x14784000 0x27000>;
+			interrupts = <GIC_SPI 432 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&rpmcc RPM_SMD_IPA_CLK>;
+			clock-names = "bam_clk";
+			#dma-cells = <1>;
+			qcom,ee = <0>;
+
+			/*
+			 * The IPA BAM fetches its descriptor FIFO through the same
+			 * SMMU context as the IPA core.  Keep this node after the
+			 * IPA node: IOMMU probes follow DT order, and the IPA
+			 * driver's ungrouped second stream ID (0x19c2) would
+			 * otherwise split the shared 0x19c0 across two groups.
+			 */
+			iommus = <&anoc2_smmu 0x19c0>;
+
+			dma-coherent;
+
+			status = "disabled";
+		};
+
 		lpi_tlmm: pinctrl@15070000 {
 			compatible = "qcom,sdm660-lpass-lpi-pinctrl";
 			reg = <0x15070000 0x20000>;

-- 
2.98.0

