Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189278;
	b=qB1gApk68IA8sLIFTqWRnzbwDchvYJeHHo9nrAs5mz2fiMVPlJLNW8sWE9Ipuokegxc/
	 cm6UNBNZnp+3qtvaG1+Sub0m8eWiAJudZqFN+g+1WH49QTb8o09a2f9QnDJ2ZT3QyAqD6
	 3mP6i5O7N+tgG2CZ/ETog+fbD4IWdmLgsmsl+22Qj6XmwxKRKZwKAUACtiO6oo+02HdC2
	 VUo2g5ox5dwpoxgvulORhOJ8C6cnWn+vVLwd8Q9FnpBocTzyCu1mpoQxFCooAXmxNK0pa
	 FSvY8/tn28CcAHBRoHa8EJpI4jXZHg2eyu3j58Jm5AcFP6wLfVpeRbfJcjMx6cGbJOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189278;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Gt48GZiAZAwPt6zDzQP97l103UfBY5/tWaNN4/Vyrmk=;
	b=U4b3DzMRb1GLG30yw7OR8xV47estrCx0Q3wi/5y4nnle+BUHc2YH81RhRT1Pv17JsMi2
	 CUMR+VIlqm7r0vZTPNS+BjcpHH2yRCz7ZHcUXN/d2fMh98VHePZhXXnJAlvmtfpQWmkR4
	 31B5uWBGCdTE0JneCIL6i/O+jmCQ+edgDYiFpJ3w8BXwhUUBYWnUwR9/NP+BZvPhgTufq
	 GPKtVR5ADoT2OODUsxxfICRWubTRfAQ+vfpWYLnYntn+GhyFXQeg7LcTTzaYHk70B3Aiy
	 GVWk7vzSAOg9FcNdlnsGvMcyewvjYocjg2dFHi8zbtbq9EPCxIt0LkNcHv6lM6v7hQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=QxARsLk8;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=P7VhRbmM;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA66660A2634
	for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 19:14:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA66660A2634
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=QxARsLk8;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=P7VhRbmM
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Date:Subject:From; t=1797189254; bh=Gt48GZiAZAwPt6zDzQP97l1
	03UfBY5/tWaNN4/Vyrmk=; b=QxARsLk8eablumBvUQCP8K4zPMlhK3W7MpHxTFtNVvJNxHrn1i
	QJQsheCEbgfiq0OopiGIhIDTJy9KkDF+0aCQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Date:Subject:From; t=1797189254; bh=Gt48GZiAZAwPt6zDzQP97l1
	03UfBY5/tWaNN4/Vyrmk=; b=P7VhRbmMjfnKChmpB8LQciRuVQA6FpJ6zqd4DrRg1G7Lpdg8u/
	lqHsAHUvjWh4h8mQnpTQxpSJOiOM3pY0mW/UcLyaSfujGBU0mUj81XADDPHpNjEpUHmbxdkiRuG
	mZNL1Gdz7ghFi9mnF2Jr1gWZezzNkYvqyKEWpCDdIlm8ILv58H+1l2CDqDVUecVnl29ctBhAgPa
	dg8ugS/U+UHpGdezRPbO0EOMKtP4Dd470ofEiDTX1LnPmmXSrJ9/QIpVgHJoiCmmetc+COyuvb9
	FiVKSyy1KFfaiRNgBDBVrghAi4eyPuTQkohfhXNHGDEFdfYmn950wiiGlF3E4spodTg==;
Message-Instance: m=1; h=sha256:30HWtSFZlyZ/65jKUc1gu0nCILcOF2Fuu4DFgJfY
	xlI=:Tdoeiq3feyJZRTKmqucrc1laZ0XYucmBwSvVqo11dwg=;
DKIM2-Signature: i=1; m=1; t=1797189254; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PHZsYWRpbWlyLmx5cGFrQGdtYWlsLmNvbT4=,PHJvc3RlZHRAZ29vZG1p
	cy5vcmc+,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,PGFuZGVy
	c3NvbkBrZXJuZWwub3JnPg==,PGNscmt3bGxtc0BrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtl
	cm5lbC5vcmc+,PGVkdW1hemV0QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5r
	LkxpQGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVs
	Lm9yZz4=,PGt1YmFAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5l
	bC5vcmc+,PGJpZ2Vhc3lAbGludXRyb25peC5kZT4=,PGxpbnV4LXJ0LWRldmVsQGxpc3RzLmxp
	bnV4LmRldj4=,PGFuZHJldytuZXRkZXZAbHVubi5jaD4=,PHNldG90YXVAbWFpbmxpbmluZy5v
	cmc+,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,
	PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwu
	b3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2Z2VyLmtlcm5l
	bC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:W2QnRemmgT0B2C1MdpyKwL4DgsLu
	CLXJhr/odSd21tDiOfxcOVCgnCvKOEqhsffEwwoH9vRgz0/dXBZckEcjCw==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAABAcLjk=|v2-rsa-20261206:rsa-sha256:FD7S3E6j+/HQwG0nwi5l8WxzhR+Q
	p5mh2UrgJzdBqLP5E1mLPS1ljIeRGZkV5Xl2XeFEagxFb5JtBZqOCFbY89ERBCCsI12pWB5m
	lbdsqzscAA93K2mREttAIcHL3CX3/OijkfEa9Goz8iJOkguRJjlVzYWrjAMEWjXDzE9mM9BF
	DqSTSGeysBwxeFbP23t7ZgmuaALadwax+G2xBcFgn0a/fcpbKSBUEp//ffWbSZofdMJ5FGC0
	wKb6DxKkgsxwMQK0UQQk9lBTyZKbG3YHGAE3Y3WVp2CYMJqKN3r2a6dy2LkGo8Jxi+NsznyJ
	aCyZ0w0zyxuxZqyKDIbijgAb4A==;
From: Nickolay Goppen <setotau@mainlining.org>
Subject: [PATCH v3 00/16] net: ipa: ipa2 support
Date: Sun, 13 Dec 2026 22:14:11 +0300
Message-Id: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32QzU7DMBCEX6XymUXxmthxTrwH4uCfdWuEk9ROo
 qKq747TVqISiONIM9/s7JkVypEK63dnlmmNJY5DFeJpx9zBDHuC6Ktm2KDk2Cg4ujFBnAxCWaZ
 pzDN4pTsSpIXqiNXclCnE05X59n7TZbEf5OYNdHdkOi61bL7Zfrr63b2J35qsSeDTcoJjMhPIT
 umgwkvXhtCvnD1eeU9y3j4mDcSUyEczE7RKcSGcUg6pX8WWtqYQVHeKc81rSxa5Q268UXWs1Gj
 RSx1c23nneeuNlaTZtuoQyzzmr+vj6iXbiH9+tHJowHauEV4FqT2+JhOHzzjEYf885v0VueIDh
 vO/MFgxKNEEIywq635hLpfLN5KonfHUAQAA
X-Change-ID: 20261207-qcom-ipa2-support-d798e3e9378e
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
 linux-rt-devel@lists.linux.dev, Sireesh Kodali <sireeshkodali1@gmail.com>, 
 Vladimir Lypak <vladimir.lypak@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189253; l=7680;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=Tdoeiq3feyJZRTKmqucrc1laZ0XYucmBwSvVqo11dwg=;
 b=iJ0Zvlks0DtuA1Uf/dX4l0/pR6eosMgigJf+d4bAarc27+HWwLmRzRkTMkZZLiVNel+I6Pqir
 k90F3DOJnVUDJB20IwJv6aOXUh6IPQzOofFoE4rYfHXwZhxJgcD1l/f
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

This series adds support for ipa2 to the existing ipa driver
It's a modernized version of this series: 
https://lore.kernel.org/netdev/09719f6e-a886-68b8-3fb9-cc0a92db41af@ieee.org/T/

Basic description:
IPA v2.x is the older version of the IPA hardware found on Qualcomm
SoCs. The biggest differences between v2.x and later versions are:
- 32 bit hardware (the IPA microcontroler is 32 bit)
- BAM (as opposed to GSI as a DMA transport)
- Changes to the QMI init sequence (described in the commit message)

The fact that IPA v2.x are 32 bit only affects us directly in the table
init code. However, its impact is felt in other parts of the code, as it
changes the size of fields of various structs (e.g. in the commands that
can be sent).

BAM support is already present in the mainline kernel, however it lacks
two things:
- Support for DMA metadata, to pass the size of the transaction from the
  hardware to the dma client
- Support for immediate commands, which are needed to pass commands from
  the driver to the microcontroller

Separate patch series have been created to deal with these (linked in 
deps).

This patch series adds support for BAM as a transport by refactoring the
current GSI code to create an abstract uniform API on top. This API
allows the rest of the driver to handle DMA without worrying about the
IPA version.

Testing:
This series was tested on the sdm660-xiaomi-clover-plus 
(not in mainline yet).
Pings are working, and web pages can be fetched using browser.

Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
Changes in v3:
- Addressed more issues reported by Sashiko.
- Dropped WAN DL filter rules install as modem installs it by itself.
- Link to v2: https://patch.msgid.link/20261211-qcom-ipa2-support-v2-0-262afa3b27bc@mainlining.org

Changes in v2:
- Addressed numerous issues reported by Sashiko.
- Switched ipa-bam configuration to runtime API (Konrad)
- Added missing commit messages
- Link to v1: https://patch.msgid.link/20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org

To: Alex Elder <elder@kernel.org>
To: Andrew Lunn <andrew+netdev@lunn.ch>
To: "David S. Miller" <davem@davemloft.net>
To: Eric Dumazet <edumazet@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
To: Paolo Abeni <pabeni@redhat.com>
To: Vinod Koul <vkoul@kernel.org>
To: Frank Li <Frank.Li@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Clark Williams <clrkwllms@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: dmaengine@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-rt-devel@lists.linux.dev

---
Nickolay Goppen (16):
      net: ipa: add IPA v2.x version definitions
      net: ipa: refactor GSI code
      net: ipa: add IPA v2.x register definitions
      dmaengine: qcom: bam_dma: add a runtime configuration API
      dmaengine: qcom: bam_dma: add a polling API for completed descriptors
      dmaengine: qcom: bam_dma: implement device_synchronize
      net: ipa: add support for using BAM as a DMA transport
      net: ipa: add support for IPA v2.x commands and table init
      net: ipa: add support for IPA v2.x endpoints
      net: ipa: add support for IPA v2.x memory map
      net: ipa: add support for IPA v2.x in the driver's QMI interface
      net: ipa: add support for IPA v2 microcontroller
      net: ipa: add IPA v2.6L initialization sequence support
      dt-bindings: net: qcom,ipa: add support for MSM8953, MSM8996 and SDM630
      net: ipa: add hw config describing IPA v2.x hardware
      arm64: dts: qcom: sdm630: add IPA node

 .../ABI/testing/sysfs-devices-platform-soc-ipa     |   11 +-
 .../devicetree/bindings/net/qcom,ipa.yaml          |  152 ++-
 arch/arm64/boot/dts/qcom/sdm630.dtsi               |   61 +
 drivers/dma/qcom/bam_dma.c                         |  279 ++++-
 drivers/net/ipa/Makefile                           |    8 +-
 drivers/net/ipa/bam.c                              |  834 +++++++++++++
 drivers/net/ipa/data/ipa_data-v2.5.c               |  247 ++++
 drivers/net/ipa/data/ipa_data-v2.6L.c              |  246 ++++
 drivers/net/ipa/gsi.c                              |  375 +++---
 drivers/net/ipa/gsi_reg.c                          |   12 +-
 drivers/net/ipa/gsi_reg.h                          |    8 +-
 drivers/net/ipa/ipa.h                              |   98 +-
 drivers/net/ipa/ipa_cmd.c                          |  253 ++--
 drivers/net/ipa/ipa_cmd.h                          |   31 +-
 drivers/net/ipa/ipa_data.h                         |    4 +
 drivers/net/ipa/{gsi.h => ipa_dma.h}               |  199 +++-
 .../net/ipa/{gsi_private.h => ipa_dma_private.h}   |   70 +-
 drivers/net/ipa/ipa_endpoint.c                     |  302 ++++-
 drivers/net/ipa/ipa_endpoint.h                     |    8 +-
 drivers/net/ipa/ipa_gsi.c                          |   18 +-
 drivers/net/ipa/ipa_gsi.h                          |   12 +-
 drivers/net/ipa/ipa_interrupt.c                    |   47 +-
 drivers/net/ipa/ipa_interrupt.h                    |   11 +
 drivers/net/ipa/ipa_main.c                         |  122 +-
 drivers/net/ipa/ipa_mem.c                          |  281 ++++-
 drivers/net/ipa/ipa_mem.h                          |    7 +
 drivers/net/ipa/ipa_modem.c                        |   12 +-
 drivers/net/ipa/ipa_power.c                        |    4 +-
 drivers/net/ipa/ipa_qmi.c                          |  464 +++++++-
 drivers/net/ipa/ipa_qmi.h                          |   18 +
 drivers/net/ipa/ipa_qmi_msg.c                      |  561 +++++++++
 drivers/net/ipa/ipa_qmi_msg.h                      |  152 ++-
 drivers/net/ipa/ipa_reg.c                          |   57 +-
 drivers/net/ipa/ipa_reg.h                          |    3 +
 drivers/net/ipa/ipa_resource.c                     |    4 +
 drivers/net/ipa/ipa_smp2p.c                        |   54 +-
 drivers/net/ipa/ipa_sysfs.c                        |   28 +-
 drivers/net/ipa/ipa_table.c                        | 1226 +++++++++++++++++++-
 drivers/net/ipa/ipa_table.h                        |   21 +
 drivers/net/ipa/{gsi_trans.c => ipa_trans.c}       |  219 ++--
 drivers/net/ipa/{gsi_trans.h => ipa_trans.h}       |  103 +-
 drivers/net/ipa/ipa_uc.c                           |  199 +++-
 drivers/net/ipa/ipa_uc.h                           |   11 +
 drivers/net/ipa/ipa_version.h                      |   15 +
 drivers/net/ipa/reg/ipa_reg-v2.6L.c                |  232 ++++
 include/linux/dma/qcom_bam_dma.h                   |   45 +
 46 files changed, 6200 insertions(+), 924 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-qcom-ipa2-support-d798e3e9378e
prerequisite-change-id: 20261201-qcom-bam-dmux-qmap-6879f7f485ff:v1
prerequisite-patch-id: 71bdb8aa4d64bb86c63f2fe88794413dc18bd4fe
prerequisite-patch-id: 5c9324904715cf9f0229848b1eb04d78f1b9e8f0
prerequisite-patch-id: ee994a0a518d6ec629d3f643af49c15c946d142e
prerequisite-change-id: 20261115-qcom-bam-dma-immediate-577133c77c2e:v3
prerequisite-patch-id: 33929d9c5af2de3a7c15d2dd431525f963168b4e
prerequisite-patch-id: d14e7242c6ba1d837b46fb5d883b8a0f56910ff8
prerequisite-patch-id: 7f9837c7a121afd7eed55fe94869f0cc09b6a1fc

Best regards,
--  
Nickolay Goppen <setotau@mainlining.org>

