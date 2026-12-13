Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189282;
	b=MpCPVGsxNAr4kcmgmXnQOergF/+OrN6LSo3gJqBHI+6hcuC3RSbGxB5rV8fofNFYo6Cl
	 59UOqZJxrJ1OvHOluwqPJizGltQlldaElAPlYwvS4GSbIr9Za7T5bn0vRONI519pBggHw
	 XhBUL3uCb5lMyzDwPPjg6TCMx2McWklmVqsv8fcSdBinoxjmdtvTdaLpiNLEBoJ69aB+X
	 3iZeHXRimhN/MW4L7JlbPv4KnfKjPoVzFyTUIuZWg9wbnhspQHf4wTdL6/JOMvUG9kwBW
	 YMJrnMUdk1bOPnsHqmQgYQqrrU9OqzMF9kk7XiP7ZnTfpUv9ONnSTDvXvDp7SzFxh7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189282;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qLDfgbhBl8BIj6qNMGRg42MBfkfgQ1H0rTciZzQ+Pmw=;
	b=fsZW2QkgIABQQCxDCxXQG8uNpOs4TekxXpaIrC9/8xe3HNm4C+V+EZBQqMmQXnZjB1H+
	 W8p9seMrU5yg1pMvLvoJfWU9frSH1R/IbS+85HDQ2+BQKfaeCmMu+dB0uZzbW/Tt+neJe
	 2+i2TD7g5hv30tR4J1R8l19iUMwX5+3l1okXln3lolsVj46tRzIwWiCQWzRBx/jdo4b8i
	 1rVV4nRzAQIdqvDLavsD+BkVcTqUplb0dzyKeeCC+VxHaJg9KXOF1zubgqUYC4egg4bhK
	 ErW3f+cJEsx6ZTTpskHsIfIBTwHmyK46xiBt8Xwvuyd+ASCj/u2K4uEycFd+2vst20Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=6hrkxwJd;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=XwlBFqHN;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A25AD60A3810
	for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 19:14:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A25AD60A3810
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=6hrkxwJd;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=XwlBFqHN
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797189277; bh=qLDfgbhBl8BIj6qNMGRg42M
	BfkfgQ1H0rTciZzQ+Pmw=; b=6hrkxwJdiy+jm9F0JBE7gbzMayDR4rUJs3NpX8RuCMlEodwy1/
	Hrwf6uDW8ir66I+PRBw3fe2lKaIH1enFGxDg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797189277; bh=qLDfgbhBl8BIj6qNMGRg42M
	BfkfgQ1H0rTciZzQ+Pmw=; b=XwlBFqHNbG5PJh7EsxWH/iLDNAVfRnwcAZNcDsiwdm1Yzr9iLt
	cuekWfI8quMpueLMF9useSNAOC7qQPKNPPaTpTJuYTWfRK8Ow9u5lF+8U1ghjaLRq30mw+HXpcj
	N4ceOW19fJ3IbNhsn432udqrzE+M3HXCVswuAQG5gNrfAOSD1w/7zDdO/EDTgLfCM6szeL8ECEh
	ko+namMlOigVH6hxpS2InkZyLSW09R7cAhocNLvFmwnrqs8bCv+mPk1wVEybnrac7AnM1mksPI4
	seQXp4x356FHgs4AYmGK9LhUVX/DLnH4BmV+j7T0i9LZeU12NfxaBw9Ht1rqYyy7ing==;
Message-Instance: m=1; h=sha256:FTsWcvELGaKi0wR81z94fjJko8UTzM2JALuXrNkB
	tCo=:sA0ZGfdEd7DQboH9uIeGeeSrnT7+EcPDr6zy3HkS0aY=;
DKIM2-Signature: i=1; m=1; t=1797189277; d=mainlining.org; mf=PHNldG90YXVA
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
	ed25519-sha256:4B3GFqXkj6/36JH7HMY1GEZuKmJdNwJt1L6amN7eynwL08vuzUfCKMOb37kL
	wxDgyuqijJk6yxww4orwYYYiCQ==|v2-mldsa44-20261206:mldsa44:x6SIz7dih2GrN8Dk
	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|v2-rsa-20261206:rsa-sha256:
	sbogTT5M6oFG7RMQKSL/qks63VqXKl7ll1sPC92C1wz5DZ1jdRqRNVfVJOB7mHQsx8n78AWB
	2VRYzFqTq2nxxGXKo3fmDZYpjWQCZZi4xu2x+8+xmkN2/kvaSqxK4vTEdW2uwp0Aaw2JKXUA
	hpyKryaa15GZ0CTuk2AzQNpMASBy8xF+qdBwtTag1T4FAvKajH6QNCqnyXhm35Qsze2aZTnp
	QLT2AI5BgfxVvb0hRq8Q/RgT7mBgv7C9sCyNUUy5qUtgg3kl/bPcOm3wIxK7Zgacn4c3TN7N
	EnK5dnWZ74DTmwQmImjlbJHYKd/srUzq0A6Z84d9SkWbjXKznGbr6A==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Sun, 13 Dec 2026 22:14:27 +0300
Subject: [PATCH v3 16/16] arm64: dts: qcom: sdm630: add IPA node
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
Message-Id: <20261213-qcom-ipa2-support-v3-16-1f3397d83fa1@mainlining.org>
References: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
In-Reply-To: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189253; l=3810;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=sA0ZGfdEd7DQboH9uIeGeeSrnT7+EcPDr6zy3HkS0aY=;
 b=kfyfG+em+TkrNpfZQh4JyR687OcTLRCr5RT5IZAG1XuHQ9FOeJEfm6ILCKwu6NHrD9RAnw3Mz
 R6P944Ogd5ODoHtDv7ro/22uRswPdAfrIpI20ENh+3JVQlenxFUQqen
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
 arch/arm64/boot/dts/qcom/sdm630.dtsi | 61 ++++++++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/qcom/sdm630.dtsi
index 327a8049f707..d60f24c0be2d 100644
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
@@ -2324,6 +2333,58 @@ mmss_smmu: iommu@cd00000 {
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
+			 * SMMU context as the IPA core.
+			 */
+			iommus = <&anoc2_smmu 0x19c0>;
+
+			status = "disabled";
+		};
+
 		lpi_tlmm: pinctrl@15070000 {
 			compatible = "qcom,sdm660-lpass-lpi-pinctrl";
 			reg = <0x15070000 0x20000>;

-- 
2.56.1

