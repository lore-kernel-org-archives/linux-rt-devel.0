Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950646;
	b=NbzyxwwjZZKyhnJXlf2dLoHhlDSGeia67raprgVhM+rA/HXIzt+KzXbbxEDYVYiBg1Ov
	 pl9enrLgA7jqpS0f/hv7kTEnSrOGN4Bv2BoVRpb5Srp7ppMIo99I1H/gFQGJvg1xQ8UKr
	 q8g9dQNyJN5pycVbtBzIiGJcOmCTjO2SvG1k271Ztr5y3V2lVPjkZ3CpLsgpuvE0E9GSD
	 dFpM0dJ0eu/kVOqT84aFoyEz4ujdEG4788jc6MTKEUMtSe1Zt7eJ0y7pB089huFyinvhZ
	 UCvnHFSOP/QJ1nXzKmdlfCWVGdbKqA27yXv/bNBP8PPklWBktFMmfxdjL00Ey2F5lww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950646;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Bbho524dZFrvlCXVPulzlWNMfbTKq7wSElqIe1KLjDU=;
	b=jNNUoeCJ3DWziyONXSyTRwCqUM/QcUc0x6AtCWW9cimD6dIA500vAHITe9mK0bum7hiY
	 jjVfwDo2ZGBO36amg78HokR1KbZ/ooVlfrJJrnSDKOJQuTMhxW0rc9kqSl1EGRL4BqBIJ
	 1dZg7ZUiBPuJsY7Wg79hx47asDyVtpB3kcuUBGMhImuIEzAL8Ykdl/w/jqsgMxst0fZvb
	 ZSX4AlzwgDiBKLk9bUkqSftSKs4I1LIYsrsidhlThv/A53cItFn88q/C+omzX/rTxAjiF
	 LiKkr/ngynxEHCqSQu9Wf68SUEsShOzcLtUaDsLjHhzE34dJO4MAPKTyOyWUTwY5+DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=Y9g7N4Pd;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=A4O5Pml4;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F7F6606ABAE
	for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 14:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F7F6606ABAE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=Y9g7N4Pd;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=A4O5Pml4
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950615; bh=Bbho524dZFrvlCXVPulzlWN
	MfbTKq7wSElqIe1KLjDU=; b=Y9g7N4PdLVKwnmVNpvazkXcv0aDnx3A9XrkHxP4nxEN8GmgfgK
	p/DaD/D0oE1S+EhzLD93rhICsYMaPex8KqDA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950615; bh=Bbho524dZFrvlCXVPulzlWN
	MfbTKq7wSElqIe1KLjDU=; b=A4O5Pml4uPse1yzYpNtmoWPmxN+gbqAiFrgStBndjiJ9f763wy
	nLV8w2kK/b4f93eYPZ7/t4tbQY7dX1tXWIe/WtJ1z9tS66l6Vvxj8EJMsVfzAJPqJDCB680cYF1
	VE5BJn5Yjn7HcbqeGKckjC8Khdlv1Y19A0y2UzBKAlUTgL0HQIjH78CNjYXcLYJPA9UJA/r2J4b
	r60kZo8gI+NnMOFp1QLr1/a4kB4S6JKVnyV/MPBySPVChBZbsBwHRVaI4oa1VVGYKl+ZLHMe3Ey
	Y/BK5qgfI8T0OQ6KsiaoGX2Hk/IBreD56u0eGV9aYPGOebRNSxBSFmgYpnpSMBqFImg==;
Message-Instance: m=1; h=sha256:E5Xolg6IUMdRYvf2XqWF57uzHnwyYega08aLAfXl
	qS8=:sjTqj+KCGtGE+/CHwqwDAgTuu2RWzBFCA6+dvTYGma8=;
DKIM2-Signature: i=1; m=1; t=1797950615; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PHJvc3RlZHRAZ29vZG1pcy5vcmc+,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,
	PGFncm9zc0BrZXJuZWwub3JnPg==,PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNscmt3bGxt
	c0BrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0QGtlcm5lbC5v
	cmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lv
	QGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVsLm9yZz4=,PHJv
	YmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5lbC5vcmc+,PGJpZ2Vhc3lAbGludXRyb25peC5k
	ZT4=,PGxpbnV4LXJ0LWRldmVsQGxpc3RzLmxpbnV4LmRldj4=,PGFuZHJldytuZXRkZXZAbHVu
	bi5jaD4=,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3Jn
	Pg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdlci5rZXJu
	ZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2Z2VyLmtl
	cm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:poPnge1YKOPcZiAjsRoxKY10
	OFiYkUKJEfmMgWkzOwrPLxaWW6891tS+K8cS7aoLyoPNOdnnh5+4JkEK4KK/Cw==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAABckMTw=|v2-rsa-20261206:rsa-sha256:K+QmLtyPIdxze48FuimSj95vu9Bq
	6SI9qGYVndVHcdwDrc+tK7Mj1o5x0BUffL+CdWda0orIuHqaLqYeRzSPOHUVvNe3yy+VewQR
	4EKWhFOqThLrMRf5bhouM6Uo5alR1mct8U/HxSH7GibKYdi9bodxXt5uZ7+dHCx9HtoQWlTU
	NWINdmPg2DIeuy3A/CXFynBJr59hHjCa2JGRagK/0ZbbqpkHhpza+vNB/k+FqHsXEXcY3R1/
	NqS2jOD8ACZ5CAQCE3Jtub+t6jhYZqluAGyPUFHxuKiFj/dzO3bswtLdbAZ2oc46ptxU1J4T
	Lr8TQMEWj0QTwsJIQUGLvfSM0g==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Tue, 22 Dec 2026 17:43:28 +0300
Subject: [PATCH v4 14/16] dt-bindings: net: qcom,ipa: add support for
 MSM8953, MSM8996 and SDM630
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
Message-Id: <20261222-qcom-ipa2-support-v4-14-ac7b6601260d@mainlining.org>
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
 linux-rt-devel@lists.linux.dev, Sireesh Kodali <sireeshkodali1@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797950597; l=7665;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=sjTqj+KCGtGE+/CHwqwDAgTuu2RWzBFCA6+dvTYGma8=;
 b=mFJ8vcOSDG0W+Q0psxL5LLzA7QiaoPxtF0Pue+JwAmeZXiZYuCC3gj980SKqibJJxiEuB4R7C
 0llpE4Z/t/0Aw7U575ItKVh1Lgb0Stapo2gXTAubUP+9UsynRU78ylU
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

IPA v2.x (qcom,msm8953-ipa and qcom,sdm630-ipa are v2.6L,
qcom,msm8996-ipa is v2.5) differs from the GSI-based revisions: there
is no GSI, no SMP2P, and no GSI firmware to load.  The AP talks to the
BAM DMA controller (a separate qcom,bam-dma node) through
dmas/dma-names channels, and the IPA node has a single "ipa" interrupt
(the BAM DMA interrupt belongs to the bam-dma node).

Add a separate binding file for the v2.x revisions; the GSI-based
qcom,ipa.yaml needs no changes: its compatible enum does not include
the v2.x values, so the two schemas do not overlap, and the
GSI-based nodes keep all of their existing constraints.  The new file
describes:

- reg/reg-names: two regions, the IPA registers and the IPA shared
  memory; there is no GSI register region.

- clocks/clock-names: the "core" clock.

- interrupts/interrupt-names: a single "ipa" interrupt.

- dmas/dma-names: required; the driver requests the BAM channels by
  name.  The GSI-based revisions use GSI instead, and qcom,ipa.yaml
  does not define dmas, so they cannot use it.

- iommus: optional at the top level; IPA v2.x can run without an IOMMU
  (SMEM is then accessed by physical address).  SDM630 (qcom,sdm630-ipa)
  connects the IPA to two SMMU context banks instead of one, so require
  exactly two iommus entries for it, and at most one for
  qcom,msm8953-ipa and qcom,msm8996-ipa.

- interconnects/interconnect-names: as in qcom,ipa.yaml.

- memory-region: optional; IPA v2.x has no GSI firmware, and the region
  reserves IOVA space for the IPA system table window (a reserved-memory
  node with an iommu-addresses property that keeps the DMA allocator
  away from it), rather than holding firmware.

- dma-coherent: the standard property; IPA v2.x on hardware-coherent
  SoCs uses it to make the IOMMU mappings cacheable.

additionalProperties: false keeps the properties that only the
GSI-based revisions use (qcom,qmp, qcom,smem-states,
qcom,smem-state-names, qcom,gsi-loader, modem-init, firmware-name,
sram) off v2.x nodes, which have no GSI firmware to load and no SMP2P.

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 .../devicetree/bindings/net/qcom,ipa-v2.yaml       | 182 +++++++++++++++++++++
 1 file changed, 182 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/qcom,ipa-v2.yaml b/Documentation/devicetree/bindings/net/qcom,ipa-v2.yaml
new file mode 100644
index 000000000000..4d1d65ec3f8a
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/qcom,ipa-v2.yaml
@@ -0,0 +1,182 @@
+# SPDX-License-Identifier: GPL-2.0 OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/qcom,ipa-v2.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm IP Accelerator (IPA) v2.x
+
+maintainers:
+  - Alex Elder <elder@kernel.org>
+
+description: |
+  This binding describes the Qualcomm IP Accelerator (IPA) version 2.x,
+  as found in the MSM8953, MSM8996 and SDM630 SoCs.
+
+  IPA v2.x differs from the GSI-based revisions described by qcom,ipa.yaml:
+  it has no Generic Software Interface (GSI) and no SMP2P interrupts.  The
+  AP programs the hardware directly, using BAM DMA channels provided by a
+  separate qcom,bam-dma node and referenced through the dmas/dma-names
+  properties.  The IPA node has a single interrupt named "ipa"; the BAM DMA
+  controller has its own interrupt.
+
+  See also interconnect/interconnect.txt.  See iommu/iommu.txt and
+  iommu/arm,smmu.yaml for more information about IOMMU bindings.
+
+properties:
+  compatible:
+    enum:
+      - qcom,msm8953-ipa
+      - qcom,msm8996-ipa
+      - qcom,sdm630-ipa
+
+  reg:
+    items:
+      - description: IPA registers
+      - description: IPA shared memory
+
+  reg-names:
+    items:
+      - const: ipa-reg
+      - const: ipa-shared
+
+  clocks:
+    maxItems: 1
+
+  clock-names:
+    const: core
+
+  interrupts:
+    maxItems: 1
+    description: IPA interrupt (hardware IRQ)
+
+  interrupt-names:
+    items:
+      - const: ipa
+
+  dmas:
+    description: |
+      BAM DMA channels used by the IPA.  The channel numbers correspond to
+      the IPA channel IDs.
+    maxItems: 4
+
+  dma-names:
+    items:
+      - const: ap_lan_rx
+      - const: cmd_tx
+      - const: ap_modem_tx
+      - const: ap_modem_rx
+
+  iommus:
+    minItems: 1
+    maxItems: 2
+
+  dma-coherent: true
+
+  interconnects:
+    oneOf:
+      - items:
+          - description: Path leading to system memory
+          - description: Path between the AP and IPA config space
+      - items:
+          - description: Path leading to system memory
+          - description: Path leading to internal memory
+          - description: Path between the AP and IPA config space
+
+  interconnect-names:
+    oneOf:
+      - items:
+          - const: memory
+          - const: config
+      - items:
+          - const: memory
+          - const: imem
+          - const: config
+
+  memory-region:
+    maxItems: 1
+    description: |
+      If present, a phandle for a reserved-memory region carrying an
+      iommu-addresses property.  IPA v2.x has no GSI firmware; the region
+      reserves IOVA space for the IPA system table window so that the DMA
+      allocator stays away from it.
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+  - interconnects
+  - dmas
+  - dma-names
+
+allOf:
+  # SDM630 connects the IPA to two SMMU context banks.  The other v2.x
+  # revisions use at most one, and can run without an IOMMU (SMEM is then
+  # accessed by physical address), so iommus is only required for SDM630.
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sdm630-ipa
+    then:
+      properties:
+        iommus:
+          minItems: 2
+          maxItems: 2
+      required:
+        - iommus
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,msm8953-ipa
+              - qcom,msm8996-ipa
+    then:
+      properties:
+        iommus:
+          maxItems: 1
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/clock/qcom,rpmcc.h>
+    #include <dt-bindings/interconnect/qcom,sdm660.h>
+
+    ipa@147c0000 {
+        compatible = "qcom,sdm630-ipa";
+
+        reg = <0x147c0000 0x2000>,
+              <0x147c5000 0x2000>;
+        reg-names = "ipa-reg",
+                    "ipa-shared";
+
+        clocks = <&rpmcc RPM_SMD_IPA_CLK>;
+        clock-names = "core";
+
+        interrupts = <GIC_SPI 333 IRQ_TYPE_EDGE_RISING>;
+        interrupt-names = "ipa";
+
+        interconnects = <&a2noc MASTER_IPA &bimc SLAVE_EBI>,
+                        <&a2noc MASTER_IPA &snoc SLAVE_IMEM>,
+                        <&gnoc MASTER_APSS_PROC &snoc SLAVE_IPA>;
+        interconnect-names = "memory",
+                             "imem",
+                             "config";
+
+        dmas = <&ipa_bam 2>, <&ipa_bam 3>,
+               <&ipa_bam 4>, <&ipa_bam 5>;
+        dma-names = "ap_lan_rx",
+                    "cmd_tx",
+                    "ap_modem_tx",
+                    "ap_modem_rx";
+
+        iommus = <&anoc2_smmu 0x19c0>, <&anoc2_smmu 0x19c2>;
+
+        memory-region = <&ipa_sys_window>;
+
+        dma-coherent;
+    };

-- 
2.98.0

