Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797444228;
	b=p4SbbSgDYsHFFrKbqeG1F9jswfAmi4zAEEVpfO5mX3Bct5ziPQtfXoAUcRZq7KCLmR7j
	 I6bltDotcnDJDsjPzJUiT75OPQM2lmzs55DukMJTSlmLlQEu2LTlCaDUhoUzevtdEvzXM
	 21z0npprkeYyukFomFdD37VzPE8TFv7UJ4S/+Oe0OTjsMyeuzifSz9ECjRNUiX4SpdWfM
	 cokj1p5twh/hlYpQcArRt2Q0mQ0JYj1T8d/xnd0tVHRSYuKQqy/8ylRhXCVKAHQEuN/of
	 RukAZZkXOjtSMPMjl7QxCx7FJItvSfrYLh8evRjlSA167InJUDmdyUd05Z/GYXCUa+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444228;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=xL4BJBIgGuv5dwsektahmuW3nyHerjOrAJQwHXK6rs0=;
	b=AaF8cDNvnPBMulqFvCTh9tuwOZonxPQDFlGAL7+9XRNSSWIu3qsDGO++g6uHXyon0AhT
	 GNRghhzQ/uGDHqTxMbvCnZfZJQSiaHV+wSsCJMXlmb6dv4r+N2KaG9WOOUUXz+QDjIwh0
	 qlfeE01M+coS1W5C2w3GZlgoRXXI0IjMU9Rgd4CaMAgVFiXk58ia4eqT+FzB08qK8jzwm
	 5jEeQm9qgPYpwjC3z2VjTkNmG4K6qmlvvztPE6MUmzx7S7lzTN5wYrrLUK2d4nBAgA7aq
	 f9oaGKbp1YRBtlqnGHV+byUyr0yCTOsWBFTspSEo8HB1NtNAGsXZ/hUTtBzuS4AzLTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5JcMZzKN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.18
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011018.outbound.protection.outlook.com [40.93.194.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4893E60A262F
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 18:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4893E60A262F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5JcMZzKN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z220vpkTfAgZhMzXHihosg1a/ub8Vp7dOF6YhVHjHFEe1S0OCK7+J7NGA6XT8yUJcijlwasEnyeIgk/gMkuULBfEkqn5zRUEtUTjV+H/aR8Xtx262cVOJbOvMuqsEQzJL/bzeQrdyHcfaxPGCgbFDusnxzPbaCc+zTkLad+QoVRGWHr0V+PHKRhaJpLAZJL9wGEcQKXs5vc2Z0lxOS92brIm5LCYXGrWGK3SpGZRqNxHaOHlimfh4E9ou897BalwjrT2//HwwWkuJnxPZw2oPO9FlnsDvZfLmonPFbpSmWfjCk/EOjlObT8EeSJwZIy9hzqvbDYDy/lNsx+7D1tz2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xL4BJBIgGuv5dwsektahmuW3nyHerjOrAJQwHXK6rs0=;
 b=JEaXlGYmBs9S4LA2a4qR/Q+pebl/5JsBbfMZZ1KIH5XEUXSMR/LqbK2YKccy2XjkZsl2sIi1Wt0poVZQ6/bHJxElTs4gw/b45ppiNi5oWjK4ffZG9xrehBqlRPCA2h9FD6KiUp+FKpYuZ8cxLuTwz2MsiqqHq4RvmJeX98wXcpqMu41bFQYS36wn8fJB3uEGExMFGo/g4jTpOuBMGeWrRdPEmXG7r1tdz6nnhVCradh8nr0ZEzr9fX2W86dcpsHvqHjRuXTekABJ7SbZETXtCT+vgl9REwlwNcItVt8t+qOze2+8ruSVJzNaepwpSVooqHssK8JxKzKIZwCVSVWAtQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lunn.ch smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xL4BJBIgGuv5dwsektahmuW3nyHerjOrAJQwHXK6rs0=;
 b=5JcMZzKNsd6blnt7rL29d4GW7HyM8zM/p4kuPyltUftiyV7FZYHH7J9VPXQCxQbeZp82S2OJjf0QOyG9c4/Ayvqb9o/eFnEvKeH5swS6PZneDqLRuiqWrRgd6iGgNkTG/u8ny1Iq9krF3wm8T0Ie/cMVWA9ERGLLbkAS7KuPYAw=
Received: from PH8P223CA0020.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:2db::31)
 by MW6PR12MB8957.namprd12.prod.outlook.com (2603:10b6:303:23a::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Wed, 16 Dec
 2026 18:03:34 +0000
Received: from PH3PEPF00059618.namprd05.prod.outlook.com
 (2603:10b6:510:2db:cafe::64) by PH8P223CA0020.outlook.office365.com
 (2603:10b6:510:2db::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 18:03:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH3PEPF00059618.mail.protection.outlook.com (10.167.243.22) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 18:03:32 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 12:02:38 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Wed, 16 Dec
 2026 10:02:26 -0800
Received: from xhdsneeli40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 12:02:21 -0600
From: Srinivas Neeli <srinivas.neeli@amd.com>
Date: Wed, 16 Dec 2026 23:31:04 +0530
Subject: [PATCH net-next v5 7/8] net: xilinx: tsn: add the endpoint TX data
 path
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
Message-ID: <20261216-patches_v2_external-v5-7-94be9c41fec7@amd.com>
References: <20261216-patches_v2_external-v5-0-94be9c41fec7@amd.com>
In-Reply-To: <20261216-patches_v2_external-v5-0-94be9c41fec7@amd.com>
To: Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Richard Cochran <richardcochran@gmail.com>, "Michal
 Simek" <michal.simek@amd.com>, Sebastian Andrzej Siewior
	<bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, Eric Dumazet <edumazet@kernel.org>, "Eric
 Dumazet" <edumazet@kernel.org>
CC: <netdev@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-rt-devel@lists.linux.dev>, Srinivas Neeli <srinivas.neeli@amd.com>,
	<git@amd.com>, <neelisrinivas18@gmail.com>
X-Mailer: b4 0.16.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH3PEPF00059618:EE_|MW6PR12MB8957:EE_
X-MS-Office365-Filtering-Correlation-Id: 3d61a697-2e79-4949-a77a-08df5b9ee604
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|7416014|11063799006|56012099006|261009223027099003|921020|22082099003|18002099003|261026140227099003|261022105027099003|261021121427099003|261028144727099003|261026121527099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Mhyf7sWKRYCwPeUEExkJoHiDcvFHLRySe3b2UmdwyPS1GSE9zkdQ+/q9znFRWi3dEn/loKGnHIRGAqBbxYa+jyHL3f/uqgnQMMgGxIoMjfh+td1kbeoJmbZ5lCTrgK2zJbrhFp020rN+aktV1hsqpgZsPz7WmSsXGaUGlbBBcnsHsp3eD4iSV45YpO22T6Q2oK/x4d9ycGZeNTFuFcajnGxeYR8hgQj8OmdS3wVfD6o6250bAwf3UK40LkGDYyvdgWynQTnVL44mHTzM2eOgBp0G5GhYyO/mHUrUGn9Qeuydex9ByP4GrLOcUdZ6sqs6JIvAY4qS7f90H+MJtSP+BLZ4dliP6HuvE4Q0vnq11cKJc++PaJEBlnJ9pj9EYr+bxd4Qw2WviC9PHK8q0yYuphNqOEDvGo7QfzqVx8CjcxaOkPhWIfdVh7UlQppe3LLBYKeRgg9iXTxVvNaj6fEM94i5RyTf0LrQM7AsmUkjV+mvG9ZrlS04XshT+InAb6sGQ7oaVl4SOu+1vW9VFO34MZyxy6eJdlpVuzrx5x9a5tkW+fXyZJDI271duI0AlwAsEoGqp9f2j/miHv8/gpxeSDAp5c9+aw14DJ04X+2UqlDKPD5+jI6C/b9ItCPuqbgSbIyjlJ4fOQ8qFZpNURp/ltQfnEgYCY8tw+M9V9WPV7qGTsvmVJ05zu1WED0XNXq7pTsO3w6EcaMmozttzqQBb2sIoEA6aIyDJL641CHAtE978tDVGrvhVOJDUTmLCwhV
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(7416014)(11063799006)(56012099006)(261009223027099003)(921020)(22082099003)(18002099003)(261026140227099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261021123027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9SVWHubLYjCo4niFA2Wd1VtcJpIae8w285/Ivo1QYxiu4dZ7J5oefojrIiXr32me6Lg7gQqMCx2QYhwEmZf6m/FJn+YojZvX4YMnM+dGqMD+Qr9Xwtkj/Z7OYcEc3xahkeEcQp6wk3HazAlgHtnp5TKeD+OFfk4giQDqXP4AfOFk2wOiZifBs+5pPCZJiM+zzj6NCm1nvh0sudJDMyywgipf3Uh3HozoDScIgPJ3nKXiH+ZxRjudHJLbnHw680nGSPxutLdHGe80tXxsCK8VOfiIKcq+av+RCwQRmqPSbCg1fNaktWiL4X9kQFKw1vAb7nx4vWWN4Foxb2FBtBspUVEwY0kChnz/bto7HBMKfjUo1SIJfxVUL5dsN4jm9K+cvX8qiDwHUbCfNkWtwUk5LAvlZiyR+Nm8ggML/hCTW1NH9V5zc9w6kxj4wrU9jEGV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:03:32.9211
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d61a697-2e79-4949-a77a-08df5b9ee604
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH3PEPF00059618.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8957

Add the transmit path so the endpoint can send frames.

Select the TX channel by indexing tx_chans[] with the frame's logical
queue. ep_init_dmaengine() fills that array in logical-queue order, so the
index maps to the channel that queue's descriptors were set up on. The
driver consults tx_dma_chan_map[] only to reject a queue with no mapping.
Map the frame and submit it to that channel. Stop the queue when the ring
runs out of space, and wake it from the completion callback once a slot
opens.

Co-developed-by: Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>
Signed-off-by: Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>
Signed-off-by: Srinivas Neeli <srinivas.neeli@amd.com>

---
Changes in v5:
- Drop new frames in ep_start_xmit() once closing is set, and call
  netif_tx_disable() before terminating the TX channels in ndo_stop(). A
  sender that bypasses the qdisc could otherwise submit to a channel while
  it was being terminated. Stop all queues again after the terminate, as a
  completion that ran before it may have woken one.
- Take tx_lock with spin_lock_irqsave() in ep_start_xmit() and in the TX
  completion callback. netconsole calls ndo_start_xmit with interrupts
  disabled, where spin_unlock_bh() must not be used.

Changes in v4:
- Call skb_tx_timestamp() before dmaengine_submit(). The provider can
  start a pending descriptor from the IRQ of an earlier transfer, so the
  completion callback could free the skb before the timestamp was taken.
- Add .get_ts_info with ethtool_op_get_ts_info() so ethtool reports the
  software TX timestamps the driver now generates.
- Terminate the TX channels in ndo_stop() before netif_tx_disable(). A
  completion that read the closing flag as false then finishes before the
  queues are stopped and can no longer wake one while the channels are
  freed.
- Extend the @closing kernel-doc to the TX completion callback, which
  tests it before waking a stopped queue.

Changes in v3:
- Free a DMA-error TX frame with dev_kfree_skb_any() and a completed one
  with dev_consume_skb_any(), so dropped frames are not reported as
  delivered.
- Add skb_tx_timestamp() at the hardware handoff for software TX
  timestamps.
- Skip the queue wake in the completion callback while closing. Use
  __netif_txq_completed_wake() with the closing flag, and set ep->closing
  before netif_tx_disable().
- Reword the body to state that tx_chans[] is indexed by logical queue, and
  drop the description of a runtime channel lookup that no longer exists.

Changes in v2:
- Take the scatterlist entry count from skb_to_sgvec() instead of assuming
  nr_frags + 1, so dma_map_sg() cannot walk past the end of the list.
- Check dmaengine_submit() with dma_submit_error() before advancing the ring
  head and charging BQL, and drop the frame if the submit fails.
- Publish the ring head with WRITE_ONCE(), paired with the READ_ONCE() on the
  completion side.
- Take the ring size from the channel instead of the compile-time constant.
- Use dmaengine_prep_slave_sg() instead of calling the ops member directly.
- Move tx_lock into the per-channel struct, mirroring rx_lock, so independent
  TX queues do not serialise on one device-wide lock.
- Narrow the tx_lock kernel-doc to what it actually protects.
- Mark the ring_tail store in the completion callback with WRITE_ONCE() to
  match the READ_ONCE() readers.
- Use the spinlock_bh guard class in the completion callback so it matches the
  spin_lock_bh() in the xmit path.
- Index tx_chans directly by logical queue in ep_start_xmit() and drop the
  phys_chan/dma_dev locals, so the transmit path no longer re-derives the
  channel through tx_dma_chan_map.
---
 drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c | 169 +++++++++++++++++++++++-
 1 file changed, 166 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
index 7993bd597b91..65d52fce1ff2 100644
--- a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
+++ b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
@@ -28,6 +28,8 @@
 #include <linux/timer.h>
 #include <linux/types.h>
 
+#include <net/netdev_queues.h>
+
 #include "xilinx_tsn.h"
 
 #define DRIVER_NAME			"xilinx_tsn_ep"
@@ -82,6 +84,7 @@ struct skbuf_dma_descriptor {
  * @ring_tail: consumer index
  * @ring_size: number of slots in @skb_ring
  * @rx_lock: serialises @ring_head between the RX callback and the refill timer
+ * @tx_lock: serialises @ring_head and @ring_tail between xmit and TX completion
  * @rx_refill_timer: retries RX refill after an allocation failure
  * @is_tx: true for TX channels, false for RX
  */
@@ -94,6 +97,7 @@ struct xlnx_tsn_ep_dma_chan {
 	u32 ring_tail;
 	u32 ring_size;
 	spinlock_t rx_lock;	/* serialises @ring_head */
+	spinlock_t tx_lock;	/* serialises @ring_head and @ring_tail */
 	struct timer_list rx_refill_timer;
 	bool is_tx;
 };
@@ -111,7 +115,9 @@ struct xlnx_tsn_ep_dma_chan {
  * @rx_dma: dmaengine RX channels, held from probe until remove
  * @tx_chans: array of TX channels (size @num_tx_queues)
  * @rx_chans: array of RX channels (size @num_rx_queues)
- * @closing: set in ndo_stop so the RX completion callback stops re-arming
+ * @closing: set in ndo_stop so ndo_start_xmit drops new frames, the RX
+ *	completion callback stops re-arming and the TX completion callback
+ *	stops waking a stopped queue
  */
 struct xlnx_tsn_ep {
 	struct net_device *ndev;
@@ -311,8 +317,155 @@ static void ep_dma_rx_cb(void *data, const struct dmaengine_result *result)
 	ep_rx_refill(xchan, true);
 }
 
+static void ep_dma_tx_cb(void *data, const struct dmaengine_result *result)
+{
+	struct xlnx_tsn_ep_dma_chan *xchan = data;
+	struct skbuf_dma_descriptor *skbuf_dma;
+	struct netdev_queue *txq;
+	struct net_device *ndev;
+	struct scatterlist *sgl;
+	struct sk_buff *skb;
+	int sg_len;
+	int len;
+
+	scoped_guard(spinlock_irqsave, &xchan->tx_lock) {
+		skbuf_dma = ep_get_desc(xchan,
+					xchan->ring_tail & (xchan->ring_size - 1));
+		if (!skbuf_dma || !skbuf_dma->skb)
+			return;
+
+		skb = skbuf_dma->skb;
+		sgl = skbuf_dma->sgl;
+		sg_len = skbuf_dma->sg_len;
+
+		dma_unmap_sg(xchan->dma_dev, sgl, sg_len, DMA_TO_DEVICE);
+
+		skbuf_dma->skb = NULL;
+		WRITE_ONCE(xchan->ring_tail, xchan->ring_tail + 1);
+	}
+
+	ndev = skb->dev;
+	txq = netdev_get_tx_queue(ndev, skb_get_queue_mapping(skb));
+	len = skb->len;
+
+	if (unlikely(result->result != DMA_TRANS_NOERROR)) {
+		DEV_STATS_INC(ndev, tx_errors);
+		dev_kfree_skb_any(skb);
+	} else {
+		DEV_STATS_INC(ndev, tx_packets);
+		DEV_STATS_ADD(ndev, tx_bytes, len);
+		dev_consume_skb_any(skb);
+	}
+
+	__netif_txq_completed_wake(txq, 1, len,
+				   CIRC_SPACE(READ_ONCE(xchan->ring_head),
+					      READ_ONCE(xchan->ring_tail),
+					      xchan->ring_size), 2,
+				   READ_ONCE(xchan->ep->closing));
+}
+
 static netdev_tx_t ep_start_xmit(struct sk_buff *skb, struct net_device *ndev)
 {
+	struct dma_async_tx_descriptor *dma_tx_desc;
+	struct xlnx_tsn_ep *ep = netdev_priv(ndev);
+	struct skbuf_dma_descriptor *skbuf_dma;
+	int queue = skb_get_queue_mapping(skb);
+	struct xlnx_tsn_ep_dma_chan *xchan;
+	struct netdev_queue *txq;
+	int sg_len, nents, ret;
+	dma_cookie_t cookie;
+	unsigned long flags;
+
+	if (unlikely(READ_ONCE(ep->closing)))
+		goto err_drop_skb;
+
+	if (unlikely(queue >= ep->num_tx_queues)) {
+		if (net_ratelimit())
+			netdev_warn(ndev, "Invalid TX queue %d (max %u)\n",
+				    queue, ep->num_tx_queues);
+		goto err_drop_skb;
+	}
+
+	if (ep->tx_dma_chan_map[queue] == TSN_DMA_CH_INVALID) {
+		if (net_ratelimit())
+			netdev_warn(ndev, "Logical TX queue %d has invalid DMA mapping\n",
+				    queue);
+		goto err_drop_skb;
+	}
+
+	xchan = ep->tx_chans[queue];
+
+	sg_len = skb_shinfo(skb)->nr_frags + 1;
+	txq = netdev_get_tx_queue(ndev, queue);
+
+	spin_lock_irqsave(&xchan->tx_lock, flags);
+	if (CIRC_SPACE(xchan->ring_head, READ_ONCE(xchan->ring_tail),
+		       xchan->ring_size) <= 1) {
+		netif_txq_try_stop(txq,
+				   CIRC_SPACE(xchan->ring_head,
+					      READ_ONCE(xchan->ring_tail),
+					      xchan->ring_size),
+				   2);
+		spin_unlock_irqrestore(&xchan->tx_lock, flags);
+		if (net_ratelimit())
+			netdev_warn(ndev, "TSN TX ring full\n");
+
+		return NETDEV_TX_BUSY;
+	}
+
+	skbuf_dma = ep_get_desc(xchan, xchan->ring_head & (xchan->ring_size - 1));
+	if (!skbuf_dma) {
+		spin_unlock_irqrestore(&xchan->tx_lock, flags);
+		goto err_drop_skb;
+	}
+	spin_unlock_irqrestore(&xchan->tx_lock, flags);
+
+	sg_init_table(skbuf_dma->sgl, sg_len);
+	ret = skb_to_sgvec(skb, skbuf_dma->sgl, 0, skb->len);
+	if (ret < 0)
+		goto err_drop_skb;
+	sg_len = ret;
+
+	nents = dma_map_sg(xchan->dma_dev, skbuf_dma->sgl, sg_len, DMA_TO_DEVICE);
+	if (!nents)
+		goto err_drop_skb;
+
+	dma_tx_desc = dmaengine_prep_slave_sg(xchan->chan, skbuf_dma->sgl,
+					      nents, DMA_MEM_TO_DEV,
+					      DMA_PREP_INTERRUPT);
+	if (!dma_tx_desc)
+		goto err_unmap_sg;
+
+	skbuf_dma->skb = skb;
+	skbuf_dma->sg_len = sg_len;
+	dma_tx_desc->callback_param = xchan;
+	dma_tx_desc->callback_result = ep_dma_tx_cb;
+
+	skb_tx_timestamp(skb);
+
+	spin_lock_irqsave(&xchan->tx_lock, flags);
+	cookie = dmaengine_submit(dma_tx_desc);
+	if (dma_submit_error(cookie)) {
+		spin_unlock_irqrestore(&xchan->tx_lock, flags);
+		skbuf_dma->skb = NULL;
+		goto err_unmap_sg;
+	}
+	WRITE_ONCE(xchan->ring_head, xchan->ring_head + 1);
+	netdev_tx_sent_queue(txq, skb->len);
+	netif_txq_maybe_stop(txq,
+			     CIRC_SPACE(xchan->ring_head,
+					READ_ONCE(xchan->ring_tail),
+					xchan->ring_size),
+			     2, 2);
+	spin_unlock_irqrestore(&xchan->tx_lock, flags);
+
+	dma_async_issue_pending(xchan->chan);
+
+	return NETDEV_TX_OK;
+
+err_unmap_sg:
+	dma_unmap_sg(xchan->dma_dev, skbuf_dma->sgl, sg_len, DMA_TO_DEVICE);
+err_drop_skb:
 	dev_kfree_skb_any(skb);
 	DEV_STATS_INC(ndev, tx_dropped);
 	return NETDEV_TX_OK;
@@ -343,10 +496,17 @@ static int ep_open(struct net_device *ndev)
 static int ep_stop(struct net_device *ndev)
 {
 	struct xlnx_tsn_ep *ep = netdev_priv(ndev);
+	unsigned int i;
 
-	netif_tx_disable(ndev);
 	WRITE_ONCE(ep->closing, true);
+	netif_tx_disable(ndev);
+	for (i = 0; i < ep->num_tx_queues; i++)
+		dmaengine_terminate_sync(ep->tx_chans[i]->chan);
+
+	netif_tx_stop_all_queues(ndev);
 	ep_exit_dmaengine(ep);
+	for (i = 0; i < ndev->num_tx_queues; i++)
+		netdev_tx_reset_subqueue(ndev, i);
 
 	return 0;
 }
@@ -366,6 +526,7 @@ static const struct net_device_ops ep_netdev_ops = {
 
 static const struct ethtool_ops ep_ethtool_ops = {
 	.get_drvinfo	= ep_get_drvinfo,
+	.get_ts_info	= ethtool_op_get_ts_info,
 };
 
 static struct xlnx_tsn_ep_dma_chan *
@@ -402,7 +563,9 @@ ep_alloc_dma_chan(struct xlnx_tsn_ep *ep, struct dma_chan *dma_chan,
 	chan->ep = ep;
 	chan->ring_size = ring_size;
 	chan->dma_dev = dmaengine_get_dma_device(chan->chan);
-	if (!is_tx) {
+	if (is_tx) {
+		spin_lock_init(&chan->tx_lock);
+	} else {
 		spin_lock_init(&chan->rx_lock);
 		timer_setup(&chan->rx_refill_timer, ep_rx_refill_timer, 0);
 	}

-- 
2.43.0

