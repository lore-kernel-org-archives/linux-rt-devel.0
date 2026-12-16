Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797444222;
	b=bNtqdSCZQaMBZ4cWcBch7Im54QYqhD9ggOU0S/+Xg/gFZLhfFSux2fuT/I2rXf/CG1T+
	 Uf9Xy8XZd6mnvxelm43iwRnezN+zsqDQi1UtIlGCtQwCzO0jE4xiVSQ2Ln7uTGueOWpuI
	 PKMebUlU5t4EnCsEJKIrB9pOF7n7GVKzCFHRbaMlMheAC4a6GjQlpQgsGsaEPfb74RStb
	 4OJJjqTCmeMQ2BsQdB74Nyfxk8kdtHeuq7JnbbNBtgG10x5/a5jndgoSdP4IN+kglEtFg
	 iFat7cVH6vapUqxGN2IOeYdWpFz4898G6HatJ5oDAXYRHD8usicbdxsulKwXL82LcDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444222;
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
	bh=sAiS3bWe1ktsI7a4OFQGMxNIykAUXatCQWTejKvagjw=;
	b=mQH84PBOceYmB4h5DmMzqWyz51fIpUdb45CkYrEBDbAqk4ImYma11c8FLd94FiITUrZr
	 uwovKN+7mctBb/KkST1fc2/hS+44qi04VwYXeXuFZfEjHxZ7bzc99drBw/Z4ckdPVa1Lg
	 6oLd+bReqxk3my0HrOMH0NPbW27MZTkfZLzR8nLvUPbEIzcl0XHmQb4A/KLfcujlYHiM8
	 cY1SA3CpZDKUzexXgXwMO24bD7FkkChCSwBvWGnQYvMthpb6WW8X3w2qHhxIgaEZ71qqi
	 yJwZ1kk/bsF3gBiB2OmtyYhOiMLGJsi0EGU/8AXziH69wLgigQRa0GQ0MFIpwQ38rtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GLYzAo4Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.35
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013035.outbound.protection.outlook.com [40.93.196.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBED606A6AC
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 18:03:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEBED606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GLYzAo4Z
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KqWNdtZbMVnXus0r8oQmXWoKaUhEZ6OfMLOAgTYloJhDv88wDwUbCjgKbZghIHEcwDP2xNfiJrhnotGW3hHrmVBDtQ6+s43BozP+MdTpPIj9eRaf0sE3DDaSx527qPYdmMwbYAybSwak1FrMtTOp6401nhEt7tFP+oGBjcbSe08Fu7UJ6ukPoKLLcc37Z59oYtdqsKpEPC8bVmD2OPML8VZQ5d3M2OXxq7bfGZDHMnkbtZ27xKZQuORKBvGwDfgqopx7lkeA90V6nB7vX7rCuKFmkCdlEjP2UJjmT6whgQ3BFu0QQKVEMyv8XNwAJ4r9qStW9qOe7j2OTeZtADiUzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sAiS3bWe1ktsI7a4OFQGMxNIykAUXatCQWTejKvagjw=;
 b=iqmFMTUTE9NIr0TIqmqOZAJZA9iyAg+Yk/oiuDFjymd6LPMvWrWEs93Kuzw8LvItzapkNML28/4FqWjjEqg7kbsAbHTeN6LkOqubxjQhpVzOepbqyOgcynm3RpV6f9uws2dII0gTIJDmMwTxRoh762OpdUofDdKgd6A0uuJb6ON1/BEdFVpVSLDRBV/6oVObmYnmmsFbG1ZVpxP+dJXponpmFxPtzTvX/rlqywFv5DnWd6OALw3aJFzuQ3toRciJckkqmYkArSed9yK8MJy99SO/aXvBF+Lw/vLtQ+cshZgrHXOrN8l/P8snnm1kYEdfNo2qnzLJ7qPNTRCGcuagGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lunn.ch smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sAiS3bWe1ktsI7a4OFQGMxNIykAUXatCQWTejKvagjw=;
 b=GLYzAo4ZZ1j9GDUBxsEo0VHg+OhV8OvE8oVNC156rTRufVoPwrxxAZKf5n4XuDhqTlFA5MUxSWYz+NtGi2TCKddti5SEYiGhBNsyQHFgz9Z7iooeBgU65UtNTieREB3vjAVFMFGkE3kPhWOLCGKyDMhd1iodpeypfgkmKzJupGk=
Received: from BY3PR05CA0047.namprd05.prod.outlook.com (2603:10b6:a03:39b::22)
 by DS0PR12MB8456.namprd12.prod.outlook.com (2603:10b6:8:161::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 18:03:27 +0000
Received: from CY4PEPF000392D9.namprd03.prod.outlook.com
 (2603:10b6:a03:39b:cafe::6d) by BY3PR05CA0047.outlook.office365.com
 (2603:10b6:a03:39b::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Wed, 16
 Dec 2026 18:03:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CY4PEPF000392D9.mail.protection.outlook.com (10.167.247.119) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 18:03:27 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 12:02:35 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Wed, 16 Dec
 2026 10:02:31 -0800
Received: from xhdsneeli40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 12:02:26 -0600
From: Srinivas Neeli <srinivas.neeli@amd.com>
Date: Wed, 16 Dec 2026 23:31:05 +0530
Subject: [PATCH net-next v5 8/8] net: xilinx: tsn: deliver endpoint RX
 frames to DSA user ports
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
Message-ID: <20261216-patches_v2_external-v5-8-94be9c41fec7@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY4PEPF000392D9:EE_|DS0PR12MB8456:EE_
X-MS-Office365-Filtering-Correlation-Id: 3a6ba43f-7dc8-4669-5e72-08df5b9ee27b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|56012099006|11063799006|3023799007|261009223027099003|921020|18002099003|22082099003|261022075727099003|261102123227099003|261021121427099003|261026140227099003|261028144727099003|261026121527099003|261021123027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	EcHA5UOnQFfhBHYW5yp+ULfi9Bc5K/cKH4GLSCa4e7wbJt18EQ8x1JTLQRdgjBEPKaWYRfWoOiASxyjxtWqkRquDgZYhsyPE0D632q3cm+GcKWgM8LmwVSDSaCniV7sybL3eopgQrGMEd+1s+LASLdPjQiEkhc0EhDruaI6QEH1KKdtwkSSSueJdKAPUXJHYUS/bWB1paPQlgEgx94YtRvjwW88AtS/XVemi5QhQh7U0ok8SFmzB+y9mMyzDkFW1Shlxkm13QXqJVeLRRjPTmoZQWGHRAATKXxpZUCZojAowUaB9YTx4sIKYiD6vJyErfLSKOJqHA0y8qcLGuBSgbQBnWJ/nmfq6Jo6HPMtOtWQyBjYXB6b+d/H1wVWeX72rhRkpve6LLL01bfrxz6gA46cYav8OyNUjmLKfd+uqbswKFZvMkcFKeWWpuEuQX0JhBOy/VGnsgGv3YeNw3/k6qf8cZQcJwB2V5P7rYxUkQZMEwJ2Cv64Eyfhp1Ef8LGLtIjndU628XPFA1bcMr6GksdUaXo2Ijb8t/lKvjYIdJPUjv/gBVvzRteSjxiIvYnDrSgg9/ZIjDITXsOqH5rV4Jo1OPO8hz2l8cG4yOg5B5oqgh9Q4eWXPtEXv7ZmJWVUepzvZ7Nq4Wx/5Fa7Q0F1KcjWaRpzh0eW7Xa3OGNHRmN90nIzVhapPglkgy0Doxpgw7ry8eFgkkxeNRya3O6CsjI48vfvl1xOIEs5H5W15c8x9khGdM5DSky4FKJriXqny
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(56012099006)(11063799006)(3023799007)(261009223027099003)(921020)(18002099003)(22082099003)(261022075727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021123027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	BKDwAdWnbNPMwaeMkQPXewKRgRDADyp3+2K+NTS/ziJyMvf8h8jBXyqtqBeAUqIiThX3kNf8EhS146dYjyyQciBE0f2VVe/4HIZzwce+BQ/BI+3fNQHnBw/DyXgNzZRzWtxCqv6+p3Zn4Q+YKzZfrlOMDtmoykhKHOn+zz2pHJna5XyXzf8eJd23ZphSwSWsn0rLqcp74vBKJgNr5lcrM+R9D0dBDbzkDFsRMfrv0kn6inML3HLV2FRpYNQurdt4Va5tLVwLhnuFUshuhxi7cqYt4UBU7s1Bp7O6JgfM6HKmeOIYLIIzbGoOdf3As+9k021HDqui1Cpi1qV+0c70R9di/pMtOE8dqy03HTLMPGLVmSboIHIin5zdZMRVgj0s+PkYqkyKcycaeSpq5Z14rZlOK1ljKed60J76CbMWZIoWkfc+2cWMbW9kiTR+akXE
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:03:27.1947
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a6ba43f-7dc8-4669-5e72-08df5b9ee27b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY4PEPF000392D9.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8456

From: Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>

The endpoint MAC is the DSA conduit for the three-port TSN switch. DSA
selects an RX frame's user port from the port metadata on the skb, so a
frame from either MAC needs that metadata to reach its swpN netdev.

Allocate a METADATA_HW_PORT_MUX entry per MAC port at probe and attach it
to each RX frame by its TUSER port_id (1 for MAC1, 2 for MAC2), guarded by
netdev_uses_dsa() so it runs only while a switch is bound as the conduit.

The RX callback runs in softirq and hands the frame to __netif_rx(), which
queues it on the backlog, so the attached dst must be a counted reference
(dst_hold() + skb_dst_set()) to survive the handoff.

Signed-off-by: Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>
Co-developed-by: Srinivas Neeli <srinivas.neeli@amd.com>
Signed-off-by: Srinivas Neeli <srinivas.neeli@amd.com>
---
 drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c | 55 ++++++++++++++++++++++++-
 1 file changed, 54 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
index 65d52fce1ff2..ce326460d866 100644
--- a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
+++ b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
@@ -28,6 +28,8 @@
 #include <linux/timer.h>
 #include <linux/types.h>
 
+#include <net/dsa.h>
+#include <net/dst_metadata.h>
 #include <net/netdev_queues.h>
 
 #include "xilinx_tsn.h"
@@ -58,6 +60,9 @@
 #define TSN_TUSER_PORT_MAC1		0x1
 #define TSN_TUSER_PORT_MAC2		0x2
 
+/* Sized to index port_md[] by TUSER port_id (1 or 2, slot 0 unused) */
+#define XLNX_TSN_EP_PORT_MD_SLOTS	(TSN_TUSER_PORT_MAC2 + 1)
+
 /**
  * struct skbuf_dma_descriptor - skb container for each in-flight DMA descriptor
  * @sgl: scatter-gather list backing the DMA mapping
@@ -118,6 +123,8 @@ struct xlnx_tsn_ep_dma_chan {
  * @closing: set in ndo_stop so ndo_start_xmit drops new frames, the RX
  *	completion callback stops re-arming and the TX completion callback
  *	stops waking a stopped queue
+ * @port_md: per-TUSER-port METADATA_HW_PORT_MUX entries attached on RX,
+ *	indexed by port_id (1 for MAC1, 2 for MAC2)
  */
 struct xlnx_tsn_ep {
 	struct net_device *ndev;
@@ -134,6 +141,8 @@ struct xlnx_tsn_ep {
 	struct xlnx_tsn_ep_dma_chan **rx_chans;
 
 	bool closing;
+
+	struct metadata_dst *port_md[XLNX_TSN_EP_PORT_MD_SLOTS];
 };
 
 static inline struct skbuf_dma_descriptor *
@@ -305,6 +314,10 @@ static void ep_dma_rx_cb(void *data, const struct dmaengine_result *result)
 	}
 
 	skb_put(skb, rx_len);
+	if (netdev_uses_dsa(ndev)) {
+		dst_hold(&ep->port_md[port_id]->dst);
+		skb_dst_set(skb, &ep->port_md[port_id]->dst);
+	}
 	skb->dev = ndev;
 	skb->protocol = eth_type_trans(skb, ndev);
 	skb_checksum_none_assert(skb);
@@ -913,6 +926,37 @@ static int ep_count_dma_channels(struct device *dev, u32 *out_tx, u32 *out_rx,
 	return 0;
 }
 
+static void ep_free_port_md(struct xlnx_tsn_ep *ep)
+{
+	int i;
+
+	for (i = 0; i < XLNX_TSN_EP_PORT_MD_SLOTS; i++) {
+		if (ep->port_md[i]) {
+			dst_release(&ep->port_md[i]->dst);
+			ep->port_md[i] = NULL;
+		}
+	}
+}
+
+static int ep_alloc_port_md(struct xlnx_tsn_ep *ep)
+{
+	int i;
+
+	for (i = TSN_TUSER_PORT_MAC1; i <= TSN_TUSER_PORT_MAC2; i++) {
+		struct metadata_dst *md;
+
+		md = metadata_dst_alloc(0, METADATA_HW_PORT_MUX, GFP_KERNEL);
+		if (!md) {
+			ep_free_port_md(ep);
+			return -ENOMEM;
+		}
+		md->u.port_info.port_id = i;
+		ep->port_md[i] = md;
+	}
+
+	return 0;
+}
+
 static int xlnx_tsn_ep_probe(struct platform_device *pdev)
 {
 	u32 num_tx_dma_channels, num_rx_dma_channels, num_prio;
@@ -1002,16 +1046,24 @@ static int xlnx_tsn_ep_probe(struct platform_device *pdev)
 			 ndev->dev_addr);
 	}
 
+	ret = ep_alloc_port_md(ep);
+	if (ret) {
+		dev_err_probe(dev, ret, "failed to allocate per-port metadata\n");
+		goto err_release_chans;
+	}
+
 	platform_set_drvdata(pdev, ep);
 
 	ret = register_netdev(ndev);
 	if (ret) {
 		dev_err_probe(dev, ret, "failed to register net device\n");
-		goto err_release_chans;
+		goto err_free_md;
 	}
 
 	return 0;
 
+err_free_md:
+	ep_free_port_md(ep);
 err_release_chans:
 	ep_release_dma_chans(ep);
 err_free_ndev:
@@ -1027,6 +1079,7 @@ static void xlnx_tsn_ep_remove(struct platform_device *pdev)
 		return;
 
 	unregister_netdev(ep->ndev);
+	ep_free_port_md(ep);
 	ep_release_dma_chans(ep);
 	free_netdev(ep->ndev);
 }

-- 
2.43.0

