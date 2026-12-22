Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950618;
	b=Ew2J0T6ZuSbEURvr+X/oZdCcfDtLz3cwOG+Cq2XNV3yJ4Tv0nOBhJ3ZmsgyoKjErQBob
	 Vq96v0F4NE9R2MrX0CCiPZbY+rFZrydlBif08x8dCFglNjJKqd6b9uIy4kCEnrdWZRPBa
	 axGVJDvLzrXM9s9g0oF3v2eV4vWD8Y9pOGbAMEocIOWFoRmskvXTDKLqolxStFTTHrgg8
	 OUnH5+hHdFqOfZU1B2aoKeGP2EwUahMSRoAayt0UA4JDLC+w47pgtkdHNQbH+ISAkPODP
	 TRCUCVqHUeKRQP7SH/m99xyDO8qhdKKUawFKWgRasjPKk29pb4UJ1b2pdZsdOOCFXkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950618;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Ud6dlEPEEzEeH/MIhBqlbF01KEDR/zAZklISJlp1JYA=;
	b=4TOBUEeTMq88fLac+fDAiJYA10BZWWGubeflhNfFcl+4aP3Ahv14KSGqkoVX703q98Ym
	 U9hwR3gFblZBJM1NIlNk6H8KcSL0/CYXwJ1CtVHHDkJLS3dLUlL4eB4SC4p4sPC2kTB3x
	 kKyQGZdlimb9T2CVxe43DP1LIE1lHUe7o2bdKOc0F7jF5ofBBb4vlBtgrdMN0E4tsjDZn
	 nUVUjt0GMKjlaySp7QtgYcYl1LPD3zudryTfLwYoLdsv5ms4WaGsZ8+qbeLKz55GXEjjv
	 xi9+LPlR5U7QuujTdezHGH2B+kqNJjw/3Ri1Z9zQgrizTrv7+aVimKkiUvYdQ6YvPtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=tp6EvCnd;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=D9F0uycT;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D00B60A263A
	for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 14:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D00B60A263A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=tp6EvCnd;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=D9F0uycT
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950606; bh=Ud6dlEPEEzEeH/MIhBqlbF0
	1KEDR/zAZklISJlp1JYA=; b=tp6EvCndv7PoLS7XEnbooQINzE9jBBuZl2bq71e+MUtRXcATQl
	L1Eun6zkQZY4Am95zme0asSH3klrV5Hi+ABQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950606; bh=Ud6dlEPEEzEeH/MIhBqlbF0
	1KEDR/zAZklISJlp1JYA=; b=D9F0uycTIOcKLCNwFFkgf/gSlFV3WtbVawLyDVcHBxEDo30jXf
	aCcwQllQZ3F/jzuuQLE83d8n9qlCViQg1Eq7NLQoRBnJ1rWy92/9L2xr/u0n56HmPX1gn3hspQ+
	vtcmyMGy3J4GVWnya5LQ36mehXBN6v/90C/442NJpF+Xl5AS5Of2Ydx4h9AHEcguPtiw9JE1jgI
	S0sYohEETICv6cafbbkL2XPRdfRJmY20ZyY+mU4HfjJRFxHWQRGqslDRb8hObA4HEh7G+2i5ixh
	J5wVVw+TqK1YrJR2ZJdck4ptjPSwbS++h/nNSctb7DugsdKkxj/OGjEV0f8dOAp08pw==;
Message-Instance: m=1; h=sha256:fmvUFrPkWmJYpbdC/iYvqN156OoUuk1UcCHCdm32
	JXg=:lP5lw0A3ZYatk9LVzFodaPYeFWnFrarDYT2oaEvyhr4=;
DKIM2-Signature: i=1; m=1; t=1797950606; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PHJvc3RlZHRAZ29vZG1pcy5vcmc+,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,
	PGFncm9zc0BrZXJuZWwub3JnPg==,PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNscmt3bGxt
	c0BrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0QGtlcm5lbC5v
	cmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lv
	QGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVsLm9yZz4=,PHJv
	YmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5lbC5vcmc+,PGJpZ2Vhc3lAbGludXRyb25peC5k
	ZT4=,PGxpbnV4LXJ0LWRldmVsQGxpc3RzLmxpbnV4LmRldj4=,PGFuZHJldytuZXRkZXZAbHVu
	bi5jaD4=,PHNldG90YXVAbWFpbmxpbmluZy5vcmc+,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRl
	dmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,
	PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtl
	cm5lbC5vcmc+,PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:
	ed25519-sha256:B9dLEaZjev4bETPHweXlWV+RQvF94dpbndv+b5Alo14lTpqTAOOvDMEaswD2
	ipx13D8rTlvTR/1/4MVmZ1/4CQ==|v2-mldsa44-20261206:mldsa44:Z6ZTHquR/eyICauZ
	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|v2-rsa-20261206:rsa-sha256:
	jw7KVcPcMnYfQEvnIFH1UlWOpbs9acO6Nk1BtgVrYutL0Huz7tRzfv0kT83Eze7T4/csjt+y
	w6Qi0gmYkmPQDVF1FyNr80JYY7F1c7Le49qHT22KU7HQXDnKYOTwcESqv7yzm2I+zUUVyn6X
	G8aJxI8g0WXI5Zw8MEvwjlHN9005o6WhpyEDp63cLbDkNPERl8WUil42DiOaWyVET9v6DR1j
	+NADTWH9XoEPRL1QYdmpSQsKBWHS1MQG09SStz3IoHzBt/x3wXV/zxCqBjYAminZNAgJVEee
	z3819gvUEvvzG0qCA1wX5e1Cy1W4d9EE/8oCOl2LmXeu2lFJKwKz5g==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Tue, 22 Dec 2026 17:43:21 +0300
Subject: [PATCH v4 07/16] net: ipa: add support for using BAM as a DMA
 transport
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
Message-Id: <20261222-qcom-ipa2-support-v4-7-ac7b6601260d@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797950597; l=45845;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=lP5lw0A3ZYatk9LVzFodaPYeFWnFrarDYT2oaEvyhr4=;
 b=DtoGBnw1jHtfQ67vHoTEXoTZal5orQ5ajPLQB7lApQLSuW5+rhMTJrBA3dn84FO92ClU09SaJ
 SUAlDuZBTUrCzl/gYczW5jnnrT71m3uEIsgd74SPmNpycc6xn2oZUoh
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

BAM is used on IPA v2.x.  Since BAM already has a nice dmaengine
driver, the IPA driver only makes calls to the dmaengine API.  Also
add BAM transaction support to IPA's transaction abstraction layer.

Each IPA channel maps to a BAM pipe operating in system mode, with the
descriptor FIFO in memory owned by the AP.  Several v2.x integration
details need handling that GSI does not:

- The IPA BAM does not raise its completion interrupt on all SoCs, so
  completed descriptors are retired by a 2 ms polling workqueue calling
  the bam_dma_poll() interface added to the BAM DMA driver.
- Immediate commands are each a complete BAM transfer, so the command
  channel is issued per command rather than in batches.  A command
  transaction is accounted for, and marked pending, before any of its
  descriptors is issued, so a completion can never be observed before
  the transaction counters cover it.
- RX byte counts come from the DMA residue: the BAM reports how much of
  each buffer it did not receive, which is subtracted from the expected
  total.  On a DMA error the residue is undefined and the transaction
  is cancelled, so the endpoint layer drops the buffer.

BAM transactions use NAPI just like GSI transactions: the DMA
completion callbacks run in the BAM DMA driver's tasklet and schedule
NAPI, which retires transactions in order and hands them to the
endpoint layer.  A transaction is retired only once its completion
callbacks have run - the DMA engine marks descriptors complete before
its tasklet runs the callbacks, and the callbacks finalize the RX byte
count - so the endpoint layer never sees a transaction whose data is
not yet final.

Channel stop drains in-flight transactions and then pauses the DMA
channel, mirroring the GSI transport's stop: posted RX descriptors
survive the pause, so an interface down/up cycle leaks no transaction,
DMA mapping, or TRE credit, and an idle RX channel is not stalled
waiting for buffers that no traffic will ever complete.  Channel reset
instead terminates the channel and cancels its pending transactions;
cancellation now only marks transactions, and each transport's update
path retires them in order, so the channel counters have a single
writer.  A commit failure is cleaned up (terminate, then cancel) from
the polling workqueue, because that may sleep and a commit can fail in
softirq.  ipa_trans_commit_wait() reports -ECANCELED when the
transaction it waited for was cancelled rather than completed by
hardware.

The IPA-specific BAM instance configuration (workaround bits and fixed
thresholds, RX interrupt descriptors) is applied by the driver through
the bam_dma_set_config() runtime API added to the BAM DMA driver.

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/net/ipa/Makefile       |    2 +-
 drivers/net/ipa/bam.c          | 1032 ++++++++++++++++++++++++++++++++++++++++
 drivers/net/ipa/gsi.c          |   23 +
 drivers/net/ipa/ipa_data.h     |    2 +
 drivers/net/ipa/ipa_dma.h      |    5 +
 drivers/net/ipa/ipa_endpoint.c |   13 +
 drivers/net/ipa/ipa_trans.c    |   36 +-
 drivers/net/ipa/ipa_trans.h    |    9 +-
 8 files changed, 1111 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ipa/Makefile b/drivers/net/ipa/Makefile
index 6ab1f5bd942a..babf4aef8dee 100644
--- a/drivers/net/ipa/Makefile
+++ b/drivers/net/ipa/Makefile
@@ -14,7 +14,7 @@ obj-$(CONFIG_QCOM_IPA)	+=	ipa.o
 ipa-y			:=	ipa_main.o ipa_power.o ipa_reg.o ipa_mem.o \
 				ipa_table.o ipa_interrupt.o gsi.o gsi_reg.o \
 				ipa_trans.o ipa_gsi.o ipa_smp2p.o ipa_uc.o \
-				ipa_endpoint.o ipa_cmd.o ipa_modem.o \
+				ipa_endpoint.o ipa_cmd.o ipa_modem.o bam.o \
 				ipa_resource.o ipa_qmi.o ipa_qmi_msg.o \
 				ipa_sysfs.o
 
diff --git a/drivers/net/ipa/bam.c b/drivers/net/ipa/bam.c
new file mode 100644
index 000000000000..3a875b55a534
--- /dev/null
+++ b/drivers/net/ipa/bam.c
@@ -0,0 +1,1032 @@
+// SPDX-License-Identifier: GPL-2.0
+
+/* Copyright (c) 2020, The Linux Foundation. All rights reserved.
+ * Copyright (C) 2019-2024 Linaro Ltd.
+ */
+
+#include <linux/dma-mapping.h>
+#include <linux/dma/qcom_bam_dma.h>
+#include <linux/dmaengine.h>
+#include <linux/mutex.h>
+#include <linux/netdevice.h>
+#include <linux/platform_device.h>
+#include <linux/refcount.h>
+#include <linux/types.h>
+
+#include "ipa.h"
+#include "ipa_cmd.h"
+#include "ipa_data.h"
+#include "ipa_dma.h"
+
+/* The IPA BAM does not raise its completion interrupt on all SoCs, so
+ * retire completed descriptors by polling instead.
+ */
+#define BAM_POLL_MS	2
+
+#include "ipa_dma_private.h"
+#include "ipa_endpoint.h"
+#include "ipa_gsi.h"
+#include "ipa_trans.h"
+
+/* IPA v2.x uses BAM rather than GSI as its DMA transport; each channel
+ * is one BAM pipe in system mode, with the descriptor FIFO in memory
+ * owned by the AP.
+ */
+
+/* BAM_CNFG_BITS value for IPA v2.x: every bit set except BAM_FULL_PIPE
+ * (bit 11), matching the vendor configuration for this hardware.
+ */
+#define IPA_BAM_CNFG_BITS	0xfffff7ff
+
+/* IPA-specific BAM configuration (workaround bits, thresholds, RX
+ * interrupt descriptors), applied via bam_dma_set_config().
+ */
+static const struct bam_dma_config ipa_bam_config = {
+	.ctrl_clr = BAM_DMA_CTRL_LOCAL_CLK_GATING |
+		    BAM_DMA_CTRL_CACHE_MISS_ERR_RESP |
+		    BAM_DMA_CTRL_MESS_ONLY_CANCEL_WB,
+	.cnfg_bits = IPA_BAM_CNFG_BITS,
+	.desc_threshold = 0x10,
+	.event_threshold = 0x10,
+	.rx_int_desc = true,
+};
+
+/* Retire transactions whose DMA completion callbacks have run */
+static void bam_channel_update(struct ipa_channel *channel)
+{
+	struct ipa_trans_info *trans_info = &channel->trans_info;
+	struct ipa_trans *trans;
+	u16 trans_id;
+
+	/* Nothing to do if there are no pending transactions.  Acquire
+	 * pairs with the release store in ipa_trans_move_pending().
+	 */
+	if (trans_info->pending_id ==
+	    smp_load_acquire(&trans_info->committed_id))
+		return;
+
+	trans_id = trans_info->pending_id % channel->tre_count;
+	trans = &trans_info->trans[trans_id];
+
+	/* Retire in order, and only once the DMA completion callbacks
+	 * have run (they finalize the RX residue and cancellation
+	 * status; the engine marks a descriptor complete before the
+	 * tasklet runs the callbacks).  Cancelled transactions are
+	 * retired without waiting: no callbacks will run for them.
+	 */
+	if (!smp_load_acquire(&trans->dma_done) &&
+	    !smp_load_acquire(&trans->cancelled)) /* pairs with release stores */
+		return;
+
+	/* For TX channels report what this completion represents up the
+	 * network stack before marking the transaction complete.  (For RX
+	 * channels the received byte count has already been recorded in
+	 * trans->len by the DMA completion callbacks.)  Skip transactions
+	 * never accounted at commit (trans_count == 0): a commit that failed
+	 * partway leaves the slot zeroed, and reporting it would underflow
+	 * the cumulative byte counts.
+	 */
+	if (channel->toward_ipa && trans->trans_count)
+		gsi_trans_tx_completed(trans);
+
+	ipa_trans_move_complete(trans);
+}
+
+static struct ipa_trans *bam_channel_poll_one(struct ipa_channel *channel)
+{
+	struct ipa_trans *trans;
+
+	/* Get the first completed transaction */
+	trans = ipa_channel_trans_complete(channel);
+	if (trans)
+		ipa_trans_move_polled(trans);
+
+	return trans;
+}
+
+static int bam_channel_poll(struct napi_struct *napi, int budget)
+{
+	struct ipa_channel *channel;
+	int count;
+
+	channel = container_of(napi, struct ipa_channel, napi);
+	for (count = 0; count < budget; count++) {
+		struct ipa_trans *trans;
+
+		trans = bam_channel_poll_one(channel);
+		if (!trans)
+			break;
+		ipa_trans_complete(trans);
+	}
+
+	if (count < budget)
+		napi_complete(napi);
+
+	return count;
+}
+
+/* Get and configure the BAM DMA channel */
+static int bam_channel_init_one(struct ipa_dma *bam,
+				const struct ipa_gsi_endpoint_data *data,
+				bool command)
+{
+	struct dma_slave_config bam_config = { };
+	u32 channel_id = data->channel_id;
+	struct ipa_channel *channel = &bam->channel[channel_id];
+	u32 tre_max;
+	int ret;
+
+	channel->dma_subsys = bam;
+	channel->dma_chan = dma_request_chan(bam->dev, data->channel_name);
+	if (IS_ERR(channel->dma_chan)) {
+		ret = PTR_ERR(channel->dma_chan);
+		dev_err(bam->dev, "failed to request BAM channel %s: %d\n",
+			data->channel_name, ret);
+		goto err_clear_bam;
+	}
+	channel->toward_ipa = data->toward_ipa;
+	channel->command = command;
+	channel->trans_tre_max = data->channel.tlv_count;
+	channel->tre_count = data->channel.tre_count;
+
+	ret = ipa_channel_trans_init(bam, channel_id);
+	if (ret)
+		goto err_dma_chan_free;
+
+	if (data->toward_ipa) {
+		bam_config.direction = DMA_MEM_TO_DEV;
+		bam_config.dst_maxburst = channel->trans_tre_max;
+	} else {
+		bam_config.direction = DMA_DEV_TO_MEM;
+		bam_config.src_maxburst = channel->trans_tre_max;
+	}
+
+	ret = dmaengine_slave_config(channel->dma_chan, &bam_config);
+	if (ret) {
+		dev_err(bam->dev, "error %d configuring BAM channel %s\n",
+			ret, data->channel_name);
+		goto err_trans_exit;
+	}
+
+	if (command) {
+		tre_max = ipa_channel_tre_max(bam, channel_id);
+
+		ret = ipa_cmd_pool_init(channel, tre_max);
+		if (ret)
+			goto err_trans_exit;
+	}
+
+	return 0;
+
+err_trans_exit:
+	ipa_channel_trans_exit(channel);
+err_dma_chan_free:
+	dma_release_channel(channel->dma_chan);
+err_clear_bam:
+	channel->dma_chan = NULL;
+	channel->dma_subsys = NULL;	/* Mark it not (fully) initialized */
+
+	return ret;
+}
+
+/* Inverse of bam_channel_init_one() */
+static void bam_channel_exit_one(struct ipa_channel *channel)
+{
+	if (!channel->dma_subsys)
+		return;
+
+	/* Terminate and release before freeing the pools: termination
+	 * drains queued descriptors and - through device_synchronize -
+	 * waits for completion callbacks, so nothing can touch the
+	 * pools afterwards.
+	 */
+	dmaengine_terminate_sync(channel->dma_chan);
+	dma_release_channel(channel->dma_chan);
+	channel->dma_chan = NULL;
+
+	if (channel->command)
+		ipa_cmd_pool_exit(channel);
+
+	ipa_channel_trans_exit(channel);
+	channel->dma_subsys = NULL;
+}
+
+/* Get channels from BAM_DMA */
+static int bam_channel_init(struct ipa_dma *bam, u32 count,
+			    const struct ipa_gsi_endpoint_data *data)
+{
+	int ret = 0;
+	u32 i;
+
+	for (i = 0; i < count; ++i) {
+		bool command = i == IPA_ENDPOINT_AP_COMMAND_TX;
+
+		if (ipa_gsi_endpoint_data_empty(&data[i]) ||
+		    data[i].ee_id == GSI_EE_MODEM)
+			continue;
+
+		ret = bam_channel_init_one(bam, &data[i], command);
+		if (ret)
+			goto err_unwind;
+	}
+
+	return ret;
+
+err_unwind:
+	while (i--) {
+		if (ipa_gsi_endpoint_data_empty(&data[i]) ||
+		    data[i].ee_id == GSI_EE_MODEM)
+			continue;
+
+		bam_channel_exit_one(&bam->channel[data[i].channel_id]);
+	}
+
+	return ret;
+}
+
+/* Inverse of bam_channel_init() */
+static void bam_channel_exit(struct ipa_dma *bam)
+{
+	u32 channel_id = BAM_CHANNEL_COUNT_MAX - 1;
+
+	do
+		bam_channel_exit_one(&bam->channel[channel_id]);
+	while (channel_id--);
+}
+
+/* Inverse of bam_init() */
+static void bam_exit(struct ipa_dma *bam)
+{
+	mutex_destroy(&bam->mutex);
+	bam_channel_exit(bam);
+	free_netdev(bam->dummy_dev);
+}
+
+/* Setup function for a single channel */
+static void bam_channel_setup_one(struct ipa_dma *bam, u32 channel_id)
+{
+	struct ipa_channel *channel = &bam->channel[channel_id];
+
+	if (!channel->dma_subsys)
+		return;		/* Ignore uninitialized channels */
+
+	if (channel->toward_ipa)
+		netif_napi_add_tx(bam->dummy_dev, &channel->napi,
+				  bam_channel_poll);
+	else
+		netif_napi_add(bam->dummy_dev, &channel->napi,
+			       bam_channel_poll);
+}
+
+static void bam_channel_teardown_one(struct ipa_dma *bam, u32 channel_id)
+{
+	struct ipa_channel *channel = &bam->channel[channel_id];
+	struct ipa_trans *trans;
+
+	if (!channel->dma_subsys)
+		return;		/* Ignore uninitialized channels */
+
+	/* Only disable NAPI if it is currently enabled.  In this kernel
+	 * napi_disable() waits for the SCHED/NPSVC state bits to clear,
+	 * which only napi_enable() (or a completing poll) does; calling it
+	 * on a NAPI that was never enabled (fresh, SCHED/NPSVC still set by
+	 * netif_napi_add()) or is already disabled would spin forever and
+	 * hang ipa_remove() at shutdown.  Channels normally reach teardown
+	 * already stopped (bam_channel_stop() cleared napi_enabled) or never
+	 * started, so the disable is skipped; the drain loop below is still
+	 * safe because a NAPI that is not enabled cannot be running.
+	 */
+	if (channel->napi_enabled) {
+		napi_disable(&channel->napi);
+		channel->napi_enabled = false;
+	}
+
+	/* Retire anything left over (e.g. transactions cancelled by a reset)
+	 * before the pool goes away.  NAPI is disabled, so the normal retire
+	 * path will not run again, and ipa_channel_trans_exit() frees the
+	 * pool without draining individual transactions - their pages and
+	 * DMA mappings would leak.  Replenish is already disabled by this
+	 * point, so the RX completion path will not repost buffers here.
+	 */
+	while ((trans = bam_channel_poll_one(channel)))
+		ipa_trans_complete(trans);
+
+	netif_napi_del(&channel->napi);
+}
+
+/* Setup function for channels */
+static int bam_channel_setup(struct ipa_dma *bam)
+{
+	u32 channel_id = 0;
+
+	mutex_lock(&bam->mutex);
+
+	do
+		bam_channel_setup_one(bam, channel_id);
+	while (++channel_id < BAM_CHANNEL_COUNT_MAX);
+
+	mutex_unlock(&bam->mutex);
+
+	return 0;
+}
+
+/* Inverse of bam_channel_setup() */
+static void bam_channel_teardown(struct ipa_dma *bam)
+{
+	u32 channel_id;
+
+	mutex_lock(&bam->mutex);
+
+	channel_id = BAM_CHANNEL_COUNT_MAX;
+	while (channel_id--)
+		bam_channel_teardown_one(bam, channel_id);
+
+	mutex_unlock(&bam->mutex);
+}
+
+static void bam_channel_trans_cancel(struct ipa_dma *bam,
+				     struct ipa_channel *channel);
+
+static void bam_poll_work(struct work_struct *work)
+{
+	struct ipa_dma *bam = container_of(to_delayed_work(work),
+					   struct ipa_dma, poll_work);
+	u32 channel_id;
+
+	for (channel_id = 0; channel_id < bam->channel_count; channel_id++) {
+		struct ipa_channel *channel = &bam->channel[channel_id];
+
+		if (!channel->dma_chan)
+			continue;
+
+		/* A commit failed on this channel (flagged from
+		 * softirq): terminate and retire in-flight transactions
+		 * as cancelled.  Must run in process context -
+		 * terminating may sleep, and the cancel takes the
+		 * mutex.
+		 */
+		if (channel->err_pending) {
+			/* Best-effort: the pipe may still be active in
+			 * the IPA engine, and bam_dma_terminate_all()'s
+			 * contract asks callers to quiesce it first (a
+			 * pipe reset under an active engine risks a
+			 * fatal BAM error or corruption).  Quiescing IPA
+			 * from here would mean tearing down the channel
+			 * and netdev; the descriptors are orphaned by
+			 * the failed commit anyway, so reclaiming them
+			 * is the lesser risk.
+			 */
+			dmaengine_terminate_sync(channel->dma_chan);
+			bam_channel_trans_cancel(bam, channel);
+			/* Clear only once cleanup is done: the commit path
+			 * bails while this is set, so it must stay set until
+			 * the orphaned descriptors are terminated and the
+			 * transactions cancelled.
+			 */
+			smp_store_release(&channel->err_pending, false);
+		}
+
+		bam_dma_poll(channel->dma_chan);
+	}
+
+	/* Re-arm under the mutex: suspend/teardown set poll_disabled
+	 * under the mutex before cancelling, so a racing arming cannot
+	 * survive the cancel.
+	 */
+	mutex_lock(&bam->mutex);
+	if (!bam->poll_disabled)
+		schedule_delayed_work(&bam->poll_work,
+				      msecs_to_jiffies(BAM_POLL_MS));
+	mutex_unlock(&bam->mutex);
+}
+
+static int bam_setup(struct ipa_dma *bam)
+{
+	int ret = bam_channel_setup(bam);
+
+	if (ret)
+		return ret;
+
+	schedule_delayed_work(&bam->poll_work, msecs_to_jiffies(BAM_POLL_MS));
+
+	return 0;
+}
+
+static void bam_teardown(struct ipa_dma *bam)
+{
+	mutex_lock(&bam->mutex);
+	bam->poll_disabled = true;
+	mutex_unlock(&bam->mutex);
+
+	cancel_delayed_work_sync(&bam->poll_work);
+	bam_channel_teardown(bam);
+}
+
+static u32 bam_channel_tre_max(struct ipa_dma *bam, u32 channel_id)
+{
+	struct ipa_channel *channel = &bam->channel[channel_id];
+
+	/* Hardware limit is channel->tre_count - 1 */
+	return channel->tre_count - (channel->trans_tre_max - 1);
+}
+
+static int bam_channel_start(struct ipa_dma *bam, u32 channel_id)
+{
+	struct ipa_channel *channel = &bam->channel[channel_id];
+	int ret;
+
+	/* Enable NAPI before resuming: completions retire through it, and
+	 * bam_channel_stop() disables it again on the way down.
+	 */
+	napi_enable(&channel->napi);
+	channel->napi_enabled = true;
+
+	/* Channel stop pauses the DMA channel; restart it here.
+	 * Resuming a channel that is not paused is harmless.
+	 */
+	ret = dmaengine_resume(channel->dma_chan);
+	if (ret) {
+		napi_disable(&channel->napi);
+		channel->napi_enabled = false;
+		return ret;
+	}
+
+	/* The channel is usable again: admit new commits. */
+	smp_store_release(&channel->stopping, false);
+
+	return 0;
+}
+
+/* Wait for transaction activity on a channel to complete.  The wait is
+ * bounded; the caller terminates the channel if the modem is gone.
+ * Return -ETIMEDOUT if the wait expires: the suspend path must fail
+ * rather than let the caller power down with DMA still in flight; the
+ * stop path only warns (it pauses the channel regardless, and the
+ * cleanup retires whatever is left).
+ */
+static int bam_channel_trans_quiesce(struct ipa_channel *channel)
+{
+	struct ipa_trans_info *trans_info = &channel->trans_info;
+	struct ipa_trans *trans;
+	u16 trans_id;
+	int ret = 0;
+
+	/* TX and command channels retire in order: waiting for the last
+	 * un-retired transaction covers everything before it (all
+	 * issued by this point).  RX channels are different: posted
+	 * buffers complete only when the peer sends data, so an idle RX
+	 * channel must wait only for completed-but-unretired
+	 * transactions.
+	 */
+	if (channel->toward_ipa) {
+		/* Acquire pairs with the release store in
+		 * ipa_channel_trans_alloc().
+		 */
+		u32 free_id = smp_load_acquire(&trans_info->free_id);
+
+		if (trans_info->pending_id != free_id) {
+			/* The last allocated/committed/pending transaction
+			 * precedes the first free one.
+			 */
+			trans_id = free_id - 1;
+		} else if (trans_info->polled_id != trans_info->pending_id) {
+			/* Nothing pending: still wait for anything completed but
+			 * not yet retired, as gsi_channel_trans_last() does.
+			 */
+			trans_id = trans_info->pending_id - 1;
+		} else {
+			return 0;
+		}
+	} else if (trans_info->polled_id != trans_info->pending_id) {
+		trans_id = trans_info->pending_id - 1;
+	} else {
+		return 0;
+	}
+
+	trans = &trans_info->trans[trans_id % channel->tre_count];
+
+	/* Take a reference for the caller's wait, unless the transaction
+	 * was concurrently retired and released (a timed-out
+	 * commit_wait() can leave one in flight); inc_not_zero avoids
+	 * resurrecting it and double-freeing its TREs.
+	 */
+	if (!refcount_inc_not_zero(&trans->refcount))
+		return 0;
+
+	if (!wait_for_completion_timeout(&trans->completion,
+					 msecs_to_jiffies(1000))) {
+		dev_warn(channel->dma_subsys->dev,
+			 "channel %u transaction %u not completed\n",
+			 trans->channel_id, trans_id);
+		ret = -ETIMEDOUT;
+	}
+
+	ipa_trans_free(trans);
+
+	return ret;
+}
+
+/* Retire all of a channel's transactions as cancelled.  Batching-
+ * committed transactions were never issued; mark them pending so
+ * cancel_pending() covers them too.  No completion callbacks will run
+ * for any of them (descriptors terminated or never issued).
+ */
+static void bam_channel_trans_cancel(struct ipa_dma *bam,
+				     struct ipa_channel *channel)
+{
+	struct ipa_trans_info *trans_info = &channel->trans_info;
+
+	if (trans_info->committed_id != trans_info->free_id) {
+		struct ipa_trans *trans;
+
+		trans = &trans_info->trans[(trans_info->free_id - 1) %
+					   channel->tre_count];
+		/* A batched transaction was never reported queued; account for
+		 * it so retiring it does not report completions the network
+		 * stack never saw queued (BQL underflow).
+		 */
+		if (channel->toward_ipa)
+			gsi_trans_tx_queued(trans);
+
+		ipa_trans_move_pending(trans);
+	}
+
+	mutex_lock(&bam->mutex);
+	ipa_channel_trans_cancel_pending(channel);
+	mutex_unlock(&bam->mutex);
+}
+
+/* Issue transactions committed for batching (not yet in hardware) so a
+ * following quiesce can wait for them.  The cancel path mirrors this
+ * but retires the transaction instead of issuing it.
+ */
+static void bam_channel_flush_batched(struct ipa_channel *channel)
+{
+	struct ipa_trans_info *trans_info = &channel->trans_info;
+	struct ipa_trans *trans;
+
+	if (trans_info->committed_id == trans_info->free_id)
+		return;
+
+	trans = &trans_info->trans[(trans_info->free_id - 1) %
+				   channel->tre_count];
+
+	if (channel->toward_ipa)
+		gsi_trans_tx_queued(trans);
+
+	ipa_trans_move_pending(trans);
+	dma_async_issue_pending(channel->dma_chan);
+}
+
+static int bam_channel_stop(struct ipa_dma *bam, u32 channel_id)
+{
+	struct ipa_channel *channel = &bam->channel[channel_id];
+	int ret;
+
+	/* Block new commits before touching the counters: a racing commit
+	 * would otherwise advance committed_id concurrently with the flush
+	 * below (a non-atomic update).  Cleared by bam_channel_start().
+	 */
+	smp_store_release(&channel->stopping, true);
+
+	bam_channel_flush_batched(channel);
+
+	/* Drain, then pause.  Pausing (rather than terminating) keeps
+	 * posted RX descriptors alive across an interface down/up
+	 * cycle - no transaction, DMA mapping, or TRE credit leaks -
+	 * and bam_channel_start() resumes the pipe.
+	 */
+	bam_channel_trans_quiesce(channel);
+
+	ret = dmaengine_pause(channel->dma_chan);
+
+	/* Stop NAPI before returning: the caller may clear endpoint->netdev
+	 * and free the netdev right afterwards, and a NAPI run racing that
+	 * would touch the freed netdev in ipa_endpoint_skb_build().  GSI
+	 * disables NAPI in its stop as well.  Only disable it if it is
+	 * actually enabled: on this kernel napi_disable() spins forever on a
+	 * NAPI that is not enabled (see bam_channel_teardown_one()).
+	 */
+	if (channel->napi_enabled) {
+		napi_disable(&channel->napi);
+		channel->napi_enabled = false;
+	}
+
+	return ret;
+}
+
+static void bam_channel_reset(struct ipa_dma *bam, u32 channel_id, bool doorbell)
+{
+	struct ipa_channel *channel = &bam->channel[channel_id];
+
+	dmaengine_terminate_sync(channel->dma_chan);
+	bam_channel_trans_cancel(bam, channel);
+}
+
+static int bam_channel_suspend(struct ipa_dma *bam, u32 channel_id)
+{
+	struct ipa_channel *channel = &bam->channel[channel_id];
+	int ret;
+
+	/* Block new commits before touching the counters, exactly as
+	 * bam_channel_stop() does: a racing commit would otherwise
+	 * advance committed_id concurrently with the flush below (a
+	 * non-atomic update).  Cleared by bam_channel_resume().
+	 */
+	smp_store_release(&channel->suspending, true);
+
+	/* Issue transactions committed for batching (not yet in hardware)
+	 * so the quiesce below can wait for them, exactly as
+	 * bam_channel_stop() does.
+	 */
+	bam_channel_flush_batched(channel);
+
+	/* Drain, pause, then wait for NAPI: after ipa_power_disable()
+	 * turns the IPA clocks off, no code may write to the IPA or BAM
+	 * registers or hand packets to the endpoint layer.  A quiesce
+	 * timeout means DMA may still be in flight: fail the suspend so
+	 * the caller undoes the partial suspend and keeps the device
+	 * powered instead of gating the clocks.
+	 */
+	ret = bam_channel_trans_quiesce(channel);
+	if (ret)
+		return ret;
+
+	ret = dmaengine_pause(channel->dma_chan);
+
+	/* Wait for NAPI to finish before the clocks go away.  Only synchronize
+	 * a NAPI that is actually enabled: on this kernel napi_synchronize()
+	 * spins forever on a NAPI that was never enabled or is already
+	 * disabled (it waits for SCHED to clear, which only a completing poll
+	 * does).  This endpoint is enabled here, so NAPI is enabled and the
+	 * synchronize is real; the guard is a backstop against the endless
+	 * -boot hazard class.
+	 */
+	if (channel->napi_enabled)
+		napi_synchronize(&channel->napi);
+
+	return ret;
+}
+
+static int bam_channel_resume(struct ipa_dma *bam, u32 channel_id)
+{
+	struct ipa_channel *channel = &bam->channel[channel_id];
+
+	/* The channel is usable again: admit new commits (pairs with the
+	 * gate bam_channel_suspend() sets).  A channel that was stopped
+	 * rather than suspended still has stopping set, so its commits
+	 * stay gated until bam_channel_start().
+	 */
+	smp_store_release(&channel->suspending, false);
+
+	return dmaengine_resume(channel->dma_chan);
+}
+
+static void bam_suspend(struct ipa_dma *bam)
+{
+	u32 channel_id;
+
+	/* Stop polling: the clock and power are going away; retiring
+	 * descriptors after the clocks are off would hand transactions
+	 * to the endpoint layer.
+	 */
+	mutex_lock(&bam->mutex);
+	bam->poll_disabled = true;
+	mutex_unlock(&bam->mutex);
+
+	cancel_delayed_work_sync(&bam->poll_work);
+
+	/* Wait for any NAPI the final poll scheduled to finish before the
+	 * clocks go away; a NAPI run after ipa_power_disable() would touch
+	 * unclocked registers and hand packets to the endpoint layer.
+	 */
+	for (channel_id = 0; channel_id < bam->channel_count; channel_id++) {
+		struct ipa_channel *channel = &bam->channel[channel_id];
+
+		if (channel->dma_subsys && channel->napi_enabled)
+			napi_synchronize(&channel->napi);
+	}
+}
+
+static void bam_resume(struct ipa_dma *bam)
+{
+	mutex_lock(&bam->mutex);
+	bam->poll_disabled = false;
+	mutex_unlock(&bam->mutex);
+
+	schedule_delayed_work(&bam->poll_work, msecs_to_jiffies(BAM_POLL_MS));
+}
+
+static void bam_trans_callback(void *arg)
+{
+	struct ipa_trans *trans = arg;
+	struct ipa_channel *channel =
+		&trans->dma_subsys->channel[trans->channel_id];
+
+	/* The transaction's DMA data is final; let NAPI retire it
+	 * (see bam_channel_update()).
+	 */
+	smp_store_release(&trans->dma_done, true);
+	napi_schedule(&channel->napi);
+}
+
+/* RX: subtract the DMA residue (bytes not received) from trans->len;
+ * on failure the residue is undefined, so mark cancelled and let the
+ * endpoint layer drop the uninitialized buffer.
+ */
+static void bam_rx_result_callback(void *arg,
+				   const struct dmaengine_result *result)
+{
+	struct ipa_trans *trans = arg;
+
+	if (result->result == DMA_TRANS_NOERROR)
+		trans->len -= result->residue;
+	else
+		trans->cancelled = true;
+}
+
+/* RX, last descriptor: account for the residue and mark the DMA data
+ * final (intermediate descriptors complete first, so trans->len is
+ * final here); let NAPI retire it.
+ */
+static void bam_rx_last_result_callback(void *arg,
+					const struct dmaengine_result *result)
+{
+	struct ipa_trans *trans = arg;
+	struct ipa_channel *channel =
+		&trans->dma_subsys->channel[trans->channel_id];
+
+	/* Hold a reference across the stores below.  NAPI can retire and
+	 * free this transaction as soon as cancelled is set and recycle the
+	 * slot, so the dma_done store could otherwise land in a freshly
+	 * allocated transaction.  inc_not_zero: the transaction may already
+	 * be gone (cancelled and retired without a callback running).
+	 */
+	if (!refcount_inc_not_zero(&trans->refcount))
+		return;
+
+	bam_rx_result_callback(arg, result);
+	/* Pair with the acquire loads in bam_channel_update() */
+	smp_store_release(&trans->dma_done, true);
+	napi_schedule(&channel->napi);
+
+	ipa_trans_free(trans);
+}
+
+static void bam_trans_commit(struct ipa_trans *trans, bool ring_db)
+{
+	struct ipa_channel *channel =
+		&trans->dma_subsys->channel[trans->channel_id];
+	enum ipa_cmd_opcode opcode = IPA_CMD_NONE;
+	enum dma_transfer_direction direction;
+	struct scatterlist *sg;
+	u32 byte_count = 0;
+	u8 *cmd_opcode;
+	u32 i;
+
+	if (channel->toward_ipa)
+		direction = DMA_MEM_TO_DEV;
+	else
+		direction = DMA_DEV_TO_MEM;
+
+	/* Do not queue more descriptors while the channel is being stopped
+	 * or suspended, or after a commit failed and cleanup is pending:
+	 * they would be issued alongside the orphaned/cancelled ones, or
+	 * race the stop's counter updates.  The caller's transaction never
+	 * reaches hardware, so mark it cancelled: whichever cleanup runs
+	 * (the stop/suspend flush or the cancel path) then retires it
+	 * without waiting for a completion that will never come, and no
+	 * quiesce is stalled on it.  Nothing was accounted, so retiring it
+	 * reports nothing to the network stack; retirement frees its
+	 * mapping, TREs and skb.
+	 */
+	if (smp_load_acquire(&channel->stopping) ||
+	    smp_load_acquire(&channel->suspending) ||
+	    smp_load_acquire(&channel->err_pending)) {
+		smp_store_release(&trans->cancelled, true);
+		return;
+	}
+
+	/* A command channel's transaction supplies a command opcode in the
+	 * transfer length field, and requires the immediate command flag.
+	 */
+	cmd_opcode = channel->command ? &trans->cmd_opcode[0] : NULL;
+
+	/* Command channels are issued one command at a time below, so a
+	 * transaction can complete before the loop submits its last
+	 * descriptor.  Account for it and mark it pending first, so a
+	 * completion is never observed before the counters cover it.
+	 */
+	if (channel->command) {
+		struct scatterlist *s;
+		u32 cmd_byte_count = 0;
+
+		for_each_sg(trans->sgl, s, trans->used_count, i)
+			cmd_byte_count += sg_dma_len(s);
+
+		trans->len = cmd_byte_count;
+		if (channel->toward_ipa) {
+			gsi_trans_tx_committed(trans);
+			gsi_trans_tx_queued(trans);
+		}
+
+		ipa_trans_move_pending(trans);
+	}
+
+	/* RX: publish the full buffer length before submitting any
+	 * descriptor.  Each completion callback subtracts the DMA residue
+	 * from trans->len, so it must not observe len == 0 (which would
+	 * underflow) nor have the length overwritten by a store racing a
+	 * fast completion.
+	 */
+	if (direction == DMA_DEV_TO_MEM) {
+		struct scatterlist *s;
+		u32 rx_len = 0;
+
+		for_each_sg(trans->sgl, s, trans->used_count, i)
+			rx_len += sg_dma_len(s);
+
+		trans->len = rx_len;
+	}
+
+	for_each_sg(trans->sgl, sg, trans->used_count, i) {
+		bool last_tre = i == trans->used_count - 1;
+		dma_addr_t addr = sg_dma_address(sg);
+		u32 len = sg_dma_len(sg);
+		unsigned long dma_flags = 0;
+		struct dma_async_tx_descriptor *desc;
+
+		if (upper_32_bits(addr))
+			dev_err_ratelimited(trans->dma_subsys->dev,
+					    "BAM address 0x%llx exceeds 32 bits (channel %u)\n",
+					    (u64)addr, trans->channel_id);
+
+		byte_count += len;
+		if (cmd_opcode)
+			opcode = *cmd_opcode++;
+
+		if (opcode != IPA_CMD_NONE) {
+			len = opcode;
+			dma_flags |= BAM_DMA_PREP_IMM_CMD;
+		}
+
+		/* Immediate commands are each a complete BAM transfer (never
+		 * batched), so mark every command descriptor end-of-transfer;
+		 * only the last one carries the callback.
+		 */
+		if (last_tre || channel->command)
+			dma_flags |= DMA_PREP_INTERRUPT;
+
+		desc = dmaengine_prep_slave_single(channel->dma_chan, addr, len,
+						   direction, dma_flags);
+		if (!desc) {
+			dev_err_ratelimited(trans->dma_subsys->dev,
+					    "BAM prep failed: channel %u, %u bytes, flags 0x%lx\n",
+					    trans->channel_id, len, dma_flags);
+			goto err;
+		}
+
+		if (direction == DMA_DEV_TO_MEM) {
+			/* RX: the result callbacks account for the residue */
+			desc->callback_result = last_tre ?
+				bam_rx_last_result_callback :
+				bam_rx_result_callback;
+			desc->callback_param = trans;
+		} else if (last_tre) {
+			desc->callback = bam_trans_callback;
+			desc->callback_param = trans;
+		}
+
+		desc->cookie = dmaengine_submit(desc);
+		if (dma_submit_error(desc->cookie)) {
+			dev_err_ratelimited(trans->dma_subsys->dev,
+					    "BAM submit failed: channel %u, error %d\n",
+					    trans->channel_id, desc->cookie);
+			goto err;
+		}
+
+		if (last_tre)
+			trans->cookie = desc->cookie;
+
+		/* Ring the command channel for every immediate command. */
+		if (channel->command)
+			dma_async_issue_pending(channel->dma_chan);
+	}
+
+	/* TX: trans->len is the bytes submitted; account for it (BQL).
+	 * RX: trans->len was set to the full buffer before submitting and
+	 * the completion callbacks subtract the DMA residue, so it ends up
+	 * as the bytes received - leave it alone here.  Command channels
+	 * were accounted for above.
+	 */
+	if (!channel->command && channel->toward_ipa) {
+		trans->len = byte_count;
+		gsi_trans_tx_committed(trans);
+	}
+
+	/* Mark pending and issue the queued descriptors.  Like the GSI
+	 * transport, batching-committed transactions are issued with the
+	 * batch's last transaction or when TRE credits run out.
+	 */
+	if (!channel->command &&
+	    (ring_db || !atomic_read(&channel->trans_info.tre_avail))) {
+		if (channel->toward_ipa)
+			gsi_trans_tx_queued(trans);
+
+		ipa_trans_move_pending(trans);
+		dma_async_issue_pending(channel->dma_chan);
+	}
+
+	return;
+
+err:
+	/* Descriptors submitted before the failure are orphaned.
+	 * Cleanup (terminate + retire as cancelled) may sleep and takes
+	 * the mutex, and a commit can fail in softirq, so flag the
+	 * channel and let the polling work clean up; the transaction
+	 * stays pending until then.  Do not arm the work if suspend or
+	 * teardown already disabled it: it has been (or is being) cancelled,
+	 * and arming it now could run it after the channels are gone.
+	 */
+	smp_store_release(&channel->err_pending, true);
+	if (!READ_ONCE(channel->dma_subsys->poll_disabled))
+		schedule_delayed_work(&channel->dma_subsys->poll_work, 0);
+}
+
+/* BAM transport operations */
+static const struct ipa_dma_ops bam_dma_ops = {
+	.setup			= bam_setup,
+	.teardown		= bam_teardown,
+	.exit			= bam_exit,
+	.suspend		= bam_suspend,
+	.resume			= bam_resume,
+	.channel_tre_max	= bam_channel_tre_max,
+	.channel_start		= bam_channel_start,
+	.channel_stop		= bam_channel_stop,
+	.channel_reset		= bam_channel_reset,
+	.channel_suspend	= bam_channel_suspend,
+	.channel_resume	= bam_channel_resume,
+	.channel_update		= bam_channel_update,
+	.trans_commit		= bam_trans_commit,
+};
+
+/* Initialize the BAM DMA channels.
+ * Actual hardware initialization is handled by the BAM_DMA driver.
+ */
+int bam_init(struct ipa_dma *bam, struct platform_device *pdev,
+	     enum ipa_version version, u32 count,
+	     const struct ipa_gsi_endpoint_data *data)
+{
+	struct device *dev = &pdev->dev;
+	u32 i;
+	int ret;
+
+	bam->dev = dev;
+	bam->version = version;
+	bam->channel_count = BAM_CHANNEL_COUNT_MAX;
+
+	/* Assign the ops first: bam_channel_init() below dispatches
+	 * through them (via ipa_channel_trans_init()).
+	 */
+	bam->ops = &bam_dma_ops;
+
+	/* Dummy netdev for the channel NAPI contexts. */
+	bam->dummy_dev = alloc_netdev_dummy(0);
+	if (!bam->dummy_dev)
+		return -ENOMEM;
+
+	ret = bam_channel_init(bam, count, data);
+	if (ret)
+		goto err_free_netdev;
+
+	/* Hand the IPA-specific config to the BAM_DMA driver; any
+	 * channel's dma_device reaches the shared BAM instance.
+	 */
+	ret = -ENODEV;
+	for (i = 0; i < bam->channel_count; i++) {
+		struct dma_chan *dma_chan = bam->channel[i].dma_chan;
+
+		if (dma_chan) {
+			struct dma_device *dma_dev = dma_chan->device;
+
+			ret = bam_dma_set_config(dma_dev, &ipa_bam_config);
+			break;
+		}
+	}
+
+	if (ret) {
+		dev_err(dev, "failed to configure BAM: %d\n", ret);
+		bam_channel_exit(bam);
+		goto err_free_netdev;
+	}
+
+	mutex_init(&bam->mutex);
+	INIT_DELAYED_WORK(&bam->poll_work, bam_poll_work);
+
+	return 0;
+
+err_free_netdev:
+	free_netdev(bam->dummy_dev);
+
+	return ret;
+}
diff --git a/drivers/net/ipa/gsi.c b/drivers/net/ipa/gsi.c
index a17404674de7..cf4eb0e10f6c 100644
--- a/drivers/net/ipa/gsi.c
+++ b/drivers/net/ipa/gsi.c
@@ -1633,6 +1633,7 @@ void gsi_channel_doorbell(struct ipa_channel *channel)
 /* Consult hardware, move newly completed transactions to completed state */
 static void gsi_channel_update(struct ipa_channel *channel)
 {
+	struct ipa_trans_info *trans_info = &channel->trans_info;
 	u32 evt_ring_id = channel->evt_ring_id;
 	struct ipa_dma *gsi = channel->dma_subsys;
 	struct gsi_evt_ring *evt_ring;
@@ -1642,6 +1643,28 @@ static void gsi_channel_update(struct ipa_channel *channel)
 	u32 offset;
 	u32 index;
 
+	/* Retire cancelled transactions first: their hardware events
+	 * will never arrive (the channel was reset), so they cannot
+	 * wait for the event ring.  Transactions retire in order, one
+	 * per call; the NAPI poll loop drains the rest.  (Cancelled
+	 * transactions are marked by ipa_channel_trans_cancel_pending(),
+	 * which no longer advances the counters itself.)
+	 */
+	if (trans_info->pending_id !=
+	    smp_load_acquire(&trans_info->committed_id)) {
+		trans = &trans_info->trans[trans_info->pending_id %
+					   channel->tre_count];
+
+		/* Pair with the release stores in cancel_pending() */
+		if (smp_load_acquire(&trans->cancelled)) {
+			if (channel->toward_ipa)
+				gsi_trans_tx_completed(trans);
+
+			ipa_trans_move_complete(trans);
+			return;
+		}
+	}
+
 	evt_ring = &gsi->evt_ring[evt_ring_id];
 	ring = &evt_ring->ring;
 
diff --git a/drivers/net/ipa/ipa_data.h b/drivers/net/ipa/ipa_data.h
index 3eb9dc2ce339..dc744d46d31a 100644
--- a/drivers/net/ipa/ipa_data.h
+++ b/drivers/net/ipa/ipa_data.h
@@ -120,6 +120,7 @@ struct ipa_endpoint_data {
  * @channel_id:	GSI channel ID
  * @endpoint_id: IPA endpoint ID
  * @toward_ipa:	direction of data transfer
+ * @channel_name:	Name of the DMA channel, for BAM-based transports
  * @channel:	GSI channel configuration data (see above)
  * @endpoint:	IPA endpoint configuration data (see above)
  */
@@ -128,6 +129,7 @@ struct ipa_gsi_endpoint_data {
 	u8 channel_id;
 	u8 endpoint_id;
 	bool toward_ipa;
+	const char *channel_name;	/* used only for BAM DMA channels */
 
 	struct gsi_channel_data channel;
 	struct ipa_endpoint_data endpoint;
diff --git a/drivers/net/ipa/ipa_dma.h b/drivers/net/ipa/ipa_dma.h
index 9772dcaad38d..b0e257623b0a 100644
--- a/drivers/net/ipa/ipa_dma.h
+++ b/drivers/net/ipa/ipa_dma.h
@@ -102,6 +102,10 @@ struct ipa_channel {
 	struct ipa_dma *dma_subsys;
 	bool toward_ipa;
 	bool command;			/* AP command TX channel or not */
+	bool err_pending;		/* BAM: deferred descriptor cleanup */
+	bool stopping;			/* BAM: stop/reset in progress; gates commits */
+	bool suspending;		/* BAM: suspend drain in progress; gates commits */
+	bool napi_enabled;		/* BAM: napi enabled in channel_start; gates suspend sync */
 
 	u8 trans_tre_max;		/* max TREs in a transaction */
 	u16 tre_count;
@@ -183,6 +187,7 @@ struct ipa_dma {
 
 	/* BAM channels may not deliver their completion interrupt; poll */
 	struct delayed_work poll_work;
+	bool poll_disabled;	/* Stop polling (set while suspended) */
 };
 
 /**
diff --git a/drivers/net/ipa/ipa_endpoint.c b/drivers/net/ipa/ipa_endpoint.c
index 09cfe169c199..a57a5d1ac7b0 100644
--- a/drivers/net/ipa/ipa_endpoint.c
+++ b/drivers/net/ipa/ipa_endpoint.c
@@ -1854,6 +1854,12 @@ void ipa_endpoint_disable_one(struct ipa_endpoint *endpoint)
 
 	if (!endpoint->toward_ipa) {
 		ipa_endpoint_replenish_disable(endpoint);
+		/* Wait for a replenish already underway to finish before
+		 * stopping the channel: it commits (advancing the transaction
+		 * counters) and would otherwise race the stop's counter
+		 * updates.  Mirrors ipa_endpoint_teardown_one().
+		 */
+		cancel_delayed_work_sync(&endpoint->replenish_work);
 		ipa_interrupt_suspend_disable(ipa->interrupt, endpoint_id);
 	}
 
@@ -1875,6 +1881,13 @@ int ipa_endpoint_suspend_one(struct ipa_endpoint *endpoint)
 
 	if (!endpoint->toward_ipa) {
 		ipa_endpoint_replenish_disable(endpoint);
+		/* Wait for a replenish already underway to finish before
+		 * suspending the channel: it commits (advancing the
+		 * transaction counters) and would otherwise race the
+		 * suspend's counter updates.  Mirrors
+		 * ipa_endpoint_disable_one().
+		 */
+		cancel_delayed_work_sync(&endpoint->replenish_work);
 		(void)ipa_endpoint_program_suspend(endpoint, true);
 	}
 
diff --git a/drivers/net/ipa/ipa_trans.c b/drivers/net/ipa/ipa_trans.c
index 7be1eb3eb060..40bfc650a9ad 100644
--- a/drivers/net/ipa/ipa_trans.c
+++ b/drivers/net/ipa/ipa_trans.c
@@ -267,11 +267,18 @@ void ipa_trans_move_pending(struct ipa_trans *trans)
 	struct ipa_channel *channel = &trans->dma_subsys->channel[trans->channel_id];
 	struct ipa_trans_info *trans_info = &channel->trans_info;
 	u16 trans_index = trans - &trans_info->trans[0];
+	u16 committed_id;
 	u16 delta;
 
 	/* These committed transactions are now pending */
-	delta = trans_index - trans_info->committed_id + 1;
-	trans_info->committed_id += delta % channel->tre_count;
+	committed_id = trans_info->committed_id;
+	delta = trans_index - committed_id + 1;
+	/* Release: a consumer observing the advanced committed_id (via an
+	 * acquire load in its channel_update()) must also observe the
+	 * transaction slot's initialization done before this point.
+	 */
+	smp_store_release(&trans_info->committed_id,
+			  committed_id + (delta % channel->tre_count));
 }
 
 /* Move pending transactions to completed state */
@@ -632,6 +639,14 @@ int ipa_trans_commit_wait(struct ipa_trans *trans)
 		dev_err(dev, "transaction timeout (ch%u, %u TREs)\n",
 			trans->channel_id, trans->used_count);
 		ret = -ETIMEDOUT;
+	} else if (trans->cancelled) {
+		/* The transaction was cancelled - e.g. its descriptors
+		 * were terminated - rather than completed by hardware.
+		 * Report the failure so that callers do not proceed as
+		 * if the transaction reached the device.  (The completion
+		 * wait provides the ordering for reading the flag.)
+		 */
+		ret = -ECANCELED;
 	}
 
 out_trans_free:
@@ -668,18 +683,23 @@ void ipa_channel_trans_cancel_pending(struct ipa_channel *channel)
 	if (trans_id == trans_info->committed_id)
 		return;
 
-	/* Mark all pending transactions cancelled */
+	/* Mark all pending transactions cancelled.  They retire in
+	 * order through the transport's channel_update() operation,
+	 * which retires cancelled transactions without waiting for DMA
+	 * completion.  The counters must not be advanced here as well:
+	 * a concurrent update() would then compute deltas against a
+	 * pending_id that moved underneath it.
+	 */
 	do {
 		struct ipa_trans *trans;
 
 		trans = &trans_info->trans[trans_id % channel->tre_count];
-		trans->cancelled = true;
-	} while (++trans_id != trans_info->committed_id);
 
-	/* All pending transactions are now completed */
-	trans_info->pending_id = trans_info->committed_id;
+		/* Pair with the acquire loads in the update operations */
+		smp_store_release(&trans->cancelled, true);
+	} while (++trans_id != trans_info->committed_id);
 
-	/* Schedule NAPI polling to complete the cancelled transactions */
+	/* Schedule NAPI polling to retire the cancelled transactions */
 	napi_schedule(&channel->napi);
 }
 
diff --git a/drivers/net/ipa/ipa_trans.h b/drivers/net/ipa/ipa_trans.h
index 96a6f12c8eae..4a63d042850c 100644
--- a/drivers/net/ipa/ipa_trans.h
+++ b/drivers/net/ipa/ipa_trans.h
@@ -32,6 +32,9 @@ struct ipa_trans_pool;
  * @dma_subsys: DMA subsystem pointer
  * @channel_id: Channel number transaction is associated with
  * @cancelled:	If set by the core code, transaction was cancelled
+ * @dma_done:	Set by the DMA transport once the transaction's
+ *		completion callbacks have run and its data is final
+ *		(BAM transport)
  * @rsvd_count:	Number of TREs reserved for this transaction
  * @used_count:	Number of TREs *used* (could be less than rsvd_count)
  * @len:	Number of bytes sent or received by the transaction
@@ -54,6 +57,7 @@ struct ipa_trans {
 	u8 channel_id;
 
 	bool cancelled;			/* true if transaction was cancelled */
+	bool dma_done;			/* transport callbacks have run */
 
 	u8 rsvd_count;			/* # TREs requested */
 	u8 used_count;			/* # entries used in sgl[] */
@@ -214,8 +218,9 @@ void ipa_trans_commit(struct ipa_trans *trans, bool ring_db);
  *			     to complete
  * @trans:	Transaction to commit
  *
- * Return:	0 if the transaction completed, or -ETIMEDOUT if it did
- *		not complete within the timeout window
+ * Return:	0 if the transaction completed, -ETIMEDOUT if it did not
+ *		complete within the timeout window, or -ECANCELED if the
+ *		transaction was cancelled rather than completed
  */
 int ipa_trans_commit_wait(struct ipa_trans *trans);
 

-- 
2.98.0

