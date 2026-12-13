Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189283;
	b=32SMPV76avcpz+vgsTr6DbuhGUgdp/uYYHoJVu5L55BilP9kt0/rz0EJJZecjT1cF2de
	 xVuHApJTYY4un5c9FDJ45ef92isUvAJRL8C78gYvkPyc9QCvEu7RIJzYJYmhFYNSvbk7P
	 07sggEQ4oNJqXygCzhjbTz5c6Zc1owoAaQN0K7p+qjszHclkVmSB8c0ZMFv5qikkfV1L4
	 seqfY+EJ9geLq6Sp1DenXp+A0bxgy49J4g34dCdqxHjfR5oCSGnyajfDGrmHuVK7aOUk3
	 QLm8Ie7aPIvsNj7fpxPNp4+FClmmUQggT9uXtWAoNEmwstde65WKmWt5Y8ZJvKr+odg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189283;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=nrAPjjGk1PLZkY0696SbiC5WFZdGj1AAODK/YWOjeVk=;
	b=kpsmqNpoSWYk8QrCfVnNQK43x6GytX4OZ7flXiUHIOF1TI8h2h92P0dEryFvtRZ+IKao
	 GH+HWGIVwqEwkcnYiF7EiYzYvlt1Rp9SfCgNIMy613YdE67nCroGvNWfYNoH5GVlaVmY+
	 PnvEEhRaBp31JtnrcgLkyZqoct+z2Dcu0y172AaJ9y7NKx2eM+pMjJ3MEy+HFO9I58Xoi
	 x7wjM8r7T4dswYFKXl/igKZpwUnNLW1i9yurlppsj7PALAKgHbrFmeuFYsWmAGmOikBIX
	 CpStr8JTdqtUgMUl5XG6u2MwCEeE5gadvfyu5SWcxviujMQFnFZkqwk3jyMydfmZ7ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b="LksNWPV/";
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=oByNHJsF;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5270F606A33C
	for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 19:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5270F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=LksNWPV/;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=oByNHJsF
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797189275; bh=nrAPjjGk1PLZkY0696SbiC5
	WFZdGj1AAODK/YWOjeVk=; b=LksNWPV/xOZ8oPGPOi3Lw2sjty8sLq2JZGe+TVnPYKI2jQlCSA
	CD0BkyzoHKrruZ7aq9GbvQTxbvtZ+kgqn2Dg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797189275; bh=nrAPjjGk1PLZkY0696SbiC5
	WFZdGj1AAODK/YWOjeVk=; b=oByNHJsFOFbjSbWoayDbxQ9S5nzw8UrQJUoGHgH8UrtDsHAo2N
	+Wo2Hvx+nJTziqYFgXF6KXFJeKe4eCucQ5kM1/sFFLQv4fLKUUFd1cjC221zIpduqX/Bozj44iQ
	MTfbRRnAIhTXOFMQR8MFC3Htb51wccBqMTb1Njnepks7nEaWyj7X7xhCcmdr8UUATsc1q81jAGR
	haxx/D7DcoYZESSjW6bbYp9fp54msqSw2HLibtBF6z76z1VYCxztMMY6oZHrteuruQvIIhu5lkq
	5v6pZfiZSnSkRbHzxBAIcUQTR2rj/e6G87xUMW2wAlzZqY4848O2TX3fAzLmOlcIOwQ==;
Message-Instance: m=1; h=sha256:1biG0Wet75F82rTyjD3K1uJuILRJgAj9OyX9jw9+
	6tM=:5F0Pf9tA/51h+jNkjWaefnjvSOvzdfGbiDu3k7UB/jY=;
DKIM2-Signature: i=1; m=1; t=1797189275; d=mainlining.org; mf=PHNldG90YXVA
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
	cm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:pD57NJd+h7VRRwwD9luYKxSb
	Wz3ojoJD3tOuXYY2ys2XLkKQuH9J7aQCCBwqbF0zrT0Tx1xiWNvgnr2qguFWBw==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAABQgLzs=|v2-rsa-20261206:rsa-sha256:D/rifmInv67kVltE3RDCwY1uJdRH
	rrEq3bwmw/RCWcWkyVrECgkT34roVSmP5bJr2QlHzpGio5bcBJ/rQGNfpdfGhuqb3QfUXGsN
	7/OJCexYamjPVT47GkukDNR3u/Lw4Qu9JYCv6AhE4O76RKH7E/YEvGtj9bv8dxlW+9KJKv/D
	Gr4bUvPMQKHnscrCDq7UdxphkwfclvWByWG3o3nRkt61Nha5YRdSajBskX0EUZ/9y41QPH3i
	sR3Zts8EXjc0wriX+1Ta8TaR6vP4KjZhBP9OunA0tBMyNh1Ur3rBEjloYvpwmSQxHbWM3d1h
	f8bKmrDoLUCr9bKD+3cBG0Q/vg==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Sun, 13 Dec 2026 22:14:25 +0300
Subject: [PATCH v3 14/16] dt-bindings: net: qcom,ipa: add support for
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
Message-Id: <20261213-qcom-ipa2-support-v3-14-1f3397d83fa1@mainlining.org>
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
 linux-rt-devel@lists.linux.dev, Sireesh Kodali <sireeshkodali1@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189253; l=8938;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=5F0Pf9tA/51h+jNkjWaefnjvSOvzdfGbiDu3k7UB/jY=;
 b=FRMevUHWOTp2TDgDBmnhQX6mKlSZNtTAJhJIGysaDWT6XLkot06dZMQkH97TxVKdThbPGeOVC
 IaZGK1fsa6MDlFo+JGC06eM2TNJ1GdSseuaZxgKzvEOL80v6O8xu/K5
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

IPA v2.x (qcom,msm8953-ipa and qcom,sdm630-ipa are v2.6L,
qcom,msm8996-ipa is v2.5) differs from the GSI-based revisions: there
is no GSI, no SMP2P, and no GSI firmware to load.  The AP talks to the
BAM DMA controller (a separate qcom,bam-dma node) through
dmas/dma-names channels, and the IPA node has a single "ipa" interrupt
(the BAM DMA interrupt belongs to the bam-dma node).

Update the schema accordingly:

- reg/reg-names: v2.x has no GSI register region (maxItems: 2); the
  GSI-based revisions keep all three regions (minItems: 3).

- interrupts/interrupt-names: v2.x has a single "ipa" interrupt;
  the top-level minItems is relaxed to 1 so the v2.x branch can
  constrain the count, while the GSI-based revisions keep requiring
  all four interrupts.

- dmas/dma-names: define them and require them for v2.x (the driver
  requests the BAM channels by name); disallow them for the GSI-based
  revisions, which use GSI instead.

- qcom,smem-states/qcom,smem-state-names: v2.x uses plain IPA
  interrupts rather than SMP2P; disallow them for v2.x and require
  them for the GSI-based revisions.

- iommus: no longer required at the top level; IPA v2.x can run
  without an IOMMU (SMEM is then accessed by physical address), so
  require it only for the GSI-based revisions.  Add the
  qcom,sdm630-ipa compatible for SDM630, whose IPA connects to two
  SMMU context banks instead of one: require exactly two iommus
  entries for it, and at most one for qcom,msm8953-ipa.

- dma-coherent: declare the standard property; IPA v2.x on
  hardware-coherent SoCs uses it to make the IOMMU mappings cacheable.

- Scope the GSI firmware loader rules (qcom,gsi-loader, modem-init,
  memory-region) to the GSI-based revisions, and disallow
  qcom,gsi-loader, modem-init, and firmware-name on v2.x, which has
  no GSI firmware to load.  memory-region remains allowed on v2.x:
  it is used for IOVA-space reservations (a reserved-memory node
  with an iommu-addresses property that keeps the DMA allocator away
  from the IPA system table window), not for GSI firmware.

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 .../devicetree/bindings/net/qcom,ipa.yaml          | 152 +++++++++++++++++----
 1 file changed, 125 insertions(+), 27 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/qcom,ipa.yaml b/Documentation/devicetree/bindings/net/qcom,ipa.yaml
index 38e3830512fe..916eec27ec38 100644
--- a/Documentation/devicetree/bindings/net/qcom,ipa.yaml
+++ b/Documentation/devicetree/bindings/net/qcom,ipa.yaml
@@ -45,9 +45,12 @@ properties:
     oneOf:
       - enum:
           - qcom,milos-ipa
+          - qcom,msm8953-ipa
+          - qcom,msm8996-ipa
           - qcom,msm8998-ipa
           - qcom,sc7180-ipa
           - qcom,sc7280-ipa
+          - qcom,sdm630-ipa
           - qcom,sdm845-ipa
           - qcom,sdx55-ipa
           - qcom,sdx65-ipa
@@ -64,12 +67,14 @@ properties:
           - const: qcom,sm8550-ipa
 
   reg:
+    minItems: 2
     items:
       - description: IPA registers
       - description: IPA shared memory
-      - description: GSI registers
+      - description: GSI registers (not present on IPA v2.x)
 
   reg-names:
+    minItems: 2
     items:
       - const: ipa-reg
       - const: ipa-shared
@@ -79,6 +84,8 @@ properties:
     minItems: 1
     maxItems: 2
 
+  dma-coherent: true
+
   clocks:
     maxItems: 1
 
@@ -86,6 +93,7 @@ properties:
     const: core
 
   interrupts:
+    minItems: 1
     items:
       - description: IPA interrupt (hardware IRQ)
       - description: GSI interrupt (hardware IRQ)
@@ -93,12 +101,28 @@ properties:
       - description: Modem setup ready interrupt (smp2p interrupt)
 
   interrupt-names:
+    minItems: 1
     items:
       - const: ipa
       - const: gsi
       - const: ipa-clock-query
       - const: ipa-setup-ready
 
+  dmas:
+    description: |
+      BAM DMA channels used by the IPA on IPA v2.x; other IPA
+      revisions use GSI instead.
+    maxItems: 4
+
+  dma-names:
+    description: |
+      Names of the BAM DMA channels used by the IPA on IPA v2.x.
+    items:
+      - const: ap_lan_rx
+      - const: cmd_tx
+      - const: ap_modem_tx
+      - const: ap_modem_rx
+
   interconnects:
     oneOf:
       - items:
@@ -173,6 +197,9 @@ properties:
       If present, a phandle for a reserved memory area that holds
       the firmware passed to Trust Zone for authentication.  Required
       when the AP (not the modem) performs early initialization.
+      IPA v2.x has no GSI firmware; the phandle instead refers to a
+      reserved-memory region with an iommu-addresses property, which
+      reserves IOVA space for the IPA system table window.
 
   firmware-name:
     maxItems: 1
@@ -191,43 +218,114 @@ properties:
 
 required:
   - compatible
-  - iommus
   - reg
   - clocks
   - interrupts
   - interconnects
-  - qcom,smem-states
 
 allOf:
-  # If qcom,gsi-loader is present, modem-init must not be present
+  # IPA v2.x has no GSI and no SMP2P interrupts; the AP uses BAM DMA
+  # channels (a separate qcom,bam-dma node) instead of GSI
   - if:
-      required:
-        - qcom,gsi-loader
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,msm8953-ipa
+              - qcom,msm8996-ipa
+              - qcom,sdm630-ipa
     then:
       properties:
+        reg:
+          maxItems: 2
+        reg-names:
+          maxItems: 2
+        interrupts:
+          maxItems: 1
+        interrupt-names:
+          items:
+            - const: ipa
+        qcom,smem-states: false
+        qcom,smem-state-names: false
+        qcom,gsi-loader: false
         modem-init: false
-
-      # If qcom,gsi-loader is "self", the AP loads GSI firmware, and
-      # memory-region must be specified
-      if:
-        properties:
-          qcom,gsi-loader:
-            contains:
-              const: self
-      then:
-        required:
-          - memory-region
+        # memory-region is deliberately not disallowed: IPA v2.x uses
+        # it for IOVA-space reservations (a reserved-memory node with
+        # an iommu-addresses property), not for GSI firmware.
+        firmware-name: false
+      required:
+        - dmas
+        - dma-names
+      allOf:
+        # SDM630 connects the IPA to two SMMU context banks; the other
+        # v2.x revisions use a single one
+        - if:
+            properties:
+              compatible:
+                contains:
+                  enum:
+                    - qcom,sdm630-ipa
+          then:
+            properties:
+              iommus:
+                minItems: 2
+                maxItems: 2
+        - if:
+            properties:
+              compatible:
+                contains:
+                  enum:
+                    - qcom,msm8953-ipa
+          then:
+            properties:
+              iommus:
+                maxItems: 1
     else:
-      # If qcom,gsi-loader is not present, we use deprecated behavior.
-      # If modem-init is not present, the AP loads GSI firmware, and
-      # memory-region must be specified.
-      if:
-        not:
-          required:
-            - modem-init
-      then:
-        required:
-          - memory-region
+      required:
+        - iommus
+        - qcom,smem-states
+      properties:
+        reg:
+          minItems: 3
+        reg-names:
+          minItems: 3
+        interrupts:
+          minItems: 4
+        interrupt-names:
+          minItems: 4
+        dmas: false
+        dma-names: false
+
+      allOf:
+        # If qcom,gsi-loader is present, modem-init must not be present
+        - if:
+            required:
+              - qcom,gsi-loader
+          then:
+            properties:
+              modem-init: false
+
+            # If qcom,gsi-loader is "self", the AP loads GSI firmware, and
+            # memory-region must be specified
+            if:
+              properties:
+                qcom,gsi-loader:
+                  contains:
+                    const: self
+            then:
+              required:
+                - memory-region
+          else:
+            # If qcom,gsi-loader is not present, we use deprecated behavior.
+            # If modem-init is not present, the AP loads GSI firmware, and
+            # memory-region must be specified.
+            if:
+              not:
+                required:
+                  - modem-init
+            then:
+              required:
+                - memory-region
 
 additionalProperties: false
 

-- 
2.56.1

