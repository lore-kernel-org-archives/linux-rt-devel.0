Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950640;
	b=SJj37WFRq16Fho+469peOEKEP5aA1I6QE48ihP7k9ccb74LmmT7Q61AaUAn+MQD5EqXn
	 ovRvld7bp7+czEg9fTytnYk0kLkV20GY1ol6yseRy7cr5LZi/fBhPPRo6AlkLYHewNrjr
	 z6qTKuRYAc8FfMP6Xj+nYjITEEYPbdUUTYNecWSOoyj7FvuurppBAtB4FzYD4H3EJ4RdY
	 oCn/pUhaufgjWK/K3gGwT1HsuvMtAdLGTMa6r46si1SxaeV89P1mDxRqeEvGWpp53J17R
	 ZGA9O4WEt5Do3hHsghNoQvIOsh2RxX8Ked9v2eWz0eaSqk0FVdVjJyF5ymIOmBPPy1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950640;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=oIdfSWkkgKvYPeP9jsxsbT95Bw6+o8rs0/s8Giiqckk=;
	b=puMCuGE8XDN83TZKIfmesYfDzP1PhjRM71XNwDLEH6/ssvCmhEWy/PWkUC1mKjFgJBKN
	 Qhnf/NXJAc4MuKCdvevXp4UEWbGxVCZM2UCjN3stS+KrgTHcIqD/GAdCiwCwE7Vj1JUcE
	 EHewNUcp2bMfsqw96UG+aPeWnsW0PdiOkbFp6+83n+ix2Ol+MEZ/GpC5qU9u3wjWPgAvn
	 9olAO/3HOesl8GEqgI1QLDeI7wZ+ac6/ARM1IaVDqE+l1keXBKXTZPcTiApt28MUMnxOA
	 3cA35wJjtcUliyiLftdXvhgCLB0yoFXudb5BgE9Iy64DB8qKPrKjh2QZ8xgiP6IfYNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=DI4iveXP;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=BZHQU9je;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A97CF606A696
	for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 14:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A97CF606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=DI4iveXP;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=BZHQU9je
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Date:Subject:From; t=1797950598; bh=oIdfSWkkgKvYPeP9jsxsbT9
	5Bw6+o8rs0/s8Giiqckk=; b=DI4iveXPYrsUWCRdYQ89EeCSHeT/Qg3Ju3TQvIA66w3gH2USbw
	ol2KsYDOJ36b57flAw4Z6sHfTTwKnf49ogDw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Date:Subject:From; t=1797950598; bh=oIdfSWkkgKvYPeP9jsxsbT9
	5Bw6+o8rs0/s8Giiqckk=; b=BZHQU9jeoGryEYp6HrjJiSJ/PygOO4MAVliDRs5B752FxY440p
	revjdD1garNWZOJ2E/FNtNuZu2NQWS5zi6ClJ5zupHSbtYBlpLOyeiGhi4Gjss+98wzJX0ianMo
	WXyVj1cck5ZIHmImop42PaLWDljMzDjVku85X6JLYmKPbLNPYA39Hmb0gF/PxmTDlVTZRt4AtVk
	fW1MulWumdh0BmhYO4CdQV2MHl9f9CsENrgaCiKYUEWqYp40S7C+q0644vaPgfsdsIz1kaRNBXH
	NCJ07B0TrRZ14qMV28fN23COBzDCiqHWufH6GH42YXF0RlsOyS4ZQ8RgmogWFk/m+hg==;
Message-Instance: m=1; h=sha256:N8wgI7XOe/qUPl+jqr0Y0/vvd02bQi28ldVIwRs7
	hoY=:Fn8SnN6O+WhyU97BKIm0PRYxD3LGuR7vdxzFwGX/dYk=;
DKIM2-Signature: i=1; m=1; t=1797950598; d=mainlining.org; mf=PHNldG90YXVA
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
	bC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:Yq0vdd6n9NRDacfipqrpApYHfZUL
	8VEXdv5rT628TDEzDb2V4w9WHY+2NuadNWED7xLB3ablaURSVi+ADnGbAg==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAABAYJTE=|v2-rsa-20261206:rsa-sha256:OJgR9u5qgLqfYdnApgSpF6tWi3Mp
	cRaQfebdROI95gFNLKpyoiKZ514cqwdokvzXKPZ26C47FxWPvFKGhpqaPZgSLpWBhezzhDfp
	Bwr2r0e2/7w9BHmj43b34T0YSCLN5VdQwbJCPwKHC5iVQsc047h1XjRhIGWQ65WtK8LS4aZz
	Ftvp7pXWGbm8/r7Iox5jAjG3HUJCT+H48QM73xeBndbUl2da3YGB1PgM8Dxb+IH9F/i+OOQl
	V6mrZsO1wN0Ypwino7dXUo4EY0jrJpG1YlFRXHkdTDJXGRkrTZEydsWjA8pRbHukcCAU02ik
	1baA8spD0wPMwdnO0nsRTXXnkw==;
From: Nickolay Goppen <setotau@mainlining.org>
Subject: [PATCH v4 00/16] net: ipa: ipa2 support
Date: Tue, 22 Dec 2026 17:43:14 +0300
Message-Id: <20261222-qcom-ipa2-support-v4-0-ac7b6601260d@mainlining.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32QzWrDMBCEXyXoXBVrFevHp75H6UE/q0Slsh3JN
 ikh7145CdTQ0OPAzDc7eyEFc8RCut2FZFxiiUNfxf5lR9zR9Aek0VdNoAHBoJH05IZE42iAlnk
 chzxRL7VCjppLhaTmxowhnm/M94+7LrP9RDetoIcj42muZdPd9tvV7R5N7N5kTaI+zWd6SmakQ
 kkdZNirNoRuYWR75SPJWLtNGhpTQh/NhLSVknHupHSA3cLXtDUFaXWnONW8tmiBOWDGG1nHCg0
 WvNDBtco7z1pvrEBN1lXHWKYhf98eVy9ZR/zzo4XRhlrlGu5lENrDWzKx/4p97A+vQz7ckAtsM
 Iw9w0DFgAATDLcgrXuK4VsMf4bhFcMC51p6xYNhfzDX6/UH4K6QPRsCAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797950597; l=8077;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=Fn8SnN6O+WhyU97BKIm0PRYxD3LGuR7vdxzFwGX/dYk=;
 b=T3dqTvh44/nLdDlwax51DLJGYOrAVmV+9mleYvrKYFEt2FE9hkm1H4bYTqoIe4I+iRU5exCKG
 OXmW+aifgNDA3ckbgEvktZROcGEUPosCLWGh67Lu6io+aqgOGCGItNt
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
Changes in v4:
- Fixed gsi transaction quiesce (Sashiko)
- Fixed linking IPA=y+BAM=m (Sashiko)
- Named configuration bits for BAM in IPA mode (Sashiko)
- Fixed filter installing and teardown paths (Sashiko)
- Link to v3: https://patch.msgid.link/20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org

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
 .../devicetree/bindings/net/qcom,ipa-v2.yaml       |  182 +++
 arch/arm64/boot/dts/qcom/sdm630.dtsi               |   66 ++
 drivers/dma/qcom/bam_dma.c                         |  365 ++++--
 drivers/net/ipa/Makefile                           |    8 +-
 drivers/net/ipa/bam.c                              | 1032 +++++++++++++++++
 drivers/net/ipa/data/ipa_data-v2.5.c               |  253 +++++
 drivers/net/ipa/data/ipa_data-v2.6L.c              |  252 +++++
 drivers/net/ipa/gsi.c                              |  397 ++++---
 drivers/net/ipa/gsi_reg.c                          |   12 +-
 drivers/net/ipa/gsi_reg.h                          |    8 +-
 drivers/net/ipa/ipa.h                              |   93 +-
 drivers/net/ipa/ipa_cmd.c                          |  253 +++--
 drivers/net/ipa/ipa_cmd.h                          |   31 +-
 drivers/net/ipa/ipa_data.h                         |    4 +
 drivers/net/ipa/{gsi.h => ipa_dma.h}               |  202 +++-
 .../net/ipa/{gsi_private.h => ipa_dma_private.h}   |   70 +-
 drivers/net/ipa/ipa_endpoint.c                     |  352 ++++--
 drivers/net/ipa/ipa_endpoint.h                     |   12 +-
 drivers/net/ipa/ipa_gsi.c                          |   18 +-
 drivers/net/ipa/ipa_gsi.h                          |   12 +-
 drivers/net/ipa/ipa_interrupt.c                    |   47 +-
 drivers/net/ipa/ipa_interrupt.h                    |   11 +
 drivers/net/ipa/ipa_main.c                         |  135 ++-
 drivers/net/ipa/ipa_mem.c                          |  286 ++++-
 drivers/net/ipa/ipa_mem.h                          |   18 +-
 drivers/net/ipa/ipa_modem.c                        |   33 +-
 drivers/net/ipa/ipa_modem.h                        |    2 +-
 drivers/net/ipa/ipa_power.c                        |   17 +-
 drivers/net/ipa/ipa_qmi.c                          |  587 +++++++++-
 drivers/net/ipa/ipa_qmi.h                          |   29 +
 drivers/net/ipa/ipa_qmi_msg.c                      |  561 ++++++++++
 drivers/net/ipa/ipa_qmi_msg.h                      |  152 ++-
 drivers/net/ipa/ipa_reg.c                          |   58 +-
 drivers/net/ipa/ipa_reg.h                          |    4 +
 drivers/net/ipa/ipa_resource.c                     |    4 +
 drivers/net/ipa/ipa_smp2p.c                        |   58 +-
 drivers/net/ipa/ipa_sysfs.c                        |   28 +-
 drivers/net/ipa/ipa_table.c                        | 1181 ++++++++++++++++++--
 drivers/net/ipa/ipa_table.h                        |   24 +
 drivers/net/ipa/{gsi_trans.c => ipa_trans.c}       |  236 ++--
 drivers/net/ipa/{gsi_trans.h => ipa_trans.h}       |  103 +-
 drivers/net/ipa/ipa_uc.c                           |  205 +++-
 drivers/net/ipa/ipa_version.h                      |   15 +
 drivers/net/ipa/reg/ipa_reg-v2.5.c                 |  229 ++++
 drivers/net/ipa/reg/ipa_reg-v2.6L.c                |  232 ++++
 include/linux/dma/qcom_bam_dma.h                   |   89 ++
 47 files changed, 7004 insertions(+), 973 deletions(-)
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

