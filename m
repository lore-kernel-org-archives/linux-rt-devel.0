Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797444231;
	b=tH2PllOzZx7Lw3GBoequAO/5+XbWoEu/i2oeKe7yigcQdnfo3J1bZYzUC+jyPgIdrO7y
	 p9vZyhQKmdlEvMEhw0xeMyfeqUtf0n/BJIdR2IW4JxjrhcgKWTTf4UwlqZggDSlYjvfpe
	 rdM42f7q16XhBhkw+9a4KFsMU/EnHY+dN5YrHkYdL4dDf7g37qoBbrPcfxkI/5XIJyv6o
	 Tm7u8KeZDnyk9yvDV8ex0HoFTgqulXVFwn9I5NuZZgb7krKiP5a8w6A8fErnSUAfQZNCk
	 pR2xIrM3NwDWmGtJfxxBo2zxcrpqrOGRTzTOnUdYOHPWuPn5o77KwCCkyUQX6JqYx1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444231;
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
	bh=vqsAnMce550Loy6gtP+a6Kf8QEMupsG5Ss238wrqPdo=;
	b=tssSCjVx/yAV3i+wZGzmcphYvDLtKGVULBumbh2K+9OrUcjEqeoZ13uRmG9354+eelIu
	 4KebYLcmIKG407/nh4LwaS0iZeUWVqtEGSV9bNSFekyL7X1goUYRX5oEDw7ykAHV2hiyr
	 qJ7JdZ2KtAU73VJB5qt81TU5vWKF36rZ58B4aRrUWzNivoo17GeHu3u6h0esNRFRVcB0E
	 hT50SDvvNIC2yGx09NnUcccvNAqbV3neGX4pEC6s8z0Op2r40q4h5UrtiHE84zYE43OAl
	 BNk8O7qUUar13bIobI+Z+l9gGmQZZ04Fo0noKZ1gBfYtBcg2ajiwltsEm36iX14/grw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JZdZA45y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.20
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010020.outbound.protection.outlook.com [52.101.201.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 759BA606A6A6
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 18:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 759BA606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JZdZA45y
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dj/dX2ppvsF6ZEtcVolMEFlE3otRqGWVq3heJ6aOzcGUsF+1+iZIeuhocu0E2u7bBVSeRHlgz7dyOKfXiAKWDCponJJ9+10iarSOD6zu7/9aRCEXD7ds9xFo+8Rp+2HDx0fWHk5+XD05U1VtlJ1A2NcX0GCtHT7VtR7XQhTTzVjJ6rfnV3sH3pKwNgjz9rwNL9UVtlz7TOBg0wLb5uWEm1Naw9+N1XJWUa7kBjUxjZetNQoObjdrqv4T6MVku9kBwTCuhjVlhrjZ7Yn/EmPaEI6jr6vp/dFaIbLhxY9QU7ejiinYeOxyvV/Fc3HubglZB+Gcx9ciseTe4XtS157uFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vqsAnMce550Loy6gtP+a6Kf8QEMupsG5Ss238wrqPdo=;
 b=HujH5V7U+rO6N+HKbmzL5CQvclwWNsEinu9UgBJ0vzBoTOEKY5vTbyh3MpeuHQDD51RT0Vmpnmo0vkADyTYzoilwqaIMM86PWCz3OjRFtiBhq5Cem3F0ZXBSxKFObvuPdttqK6qL6nArwHcioqPIXp/Da5yeq/ThR3SQ2OMwlicfi/GNhwyih+31s0XzLfNzJ+LAvYEBngNifmko+cOVzWlU/N/6Q5Ht8fvaodWlIoDyYte0luJ9KvD/tNJbSVxoJoaY6pnCWQssH0wpWq4Z3tiZYKvhhkqLkTbE0tORpfY2uHttapf+8QoPoeMsnx/x3pBQLNMh5YFbeS06LvsA5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lunn.ch smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vqsAnMce550Loy6gtP+a6Kf8QEMupsG5Ss238wrqPdo=;
 b=JZdZA45y9yh5J3hRbrhmU92nJo/Bz4LecfQuK2UYldSS3b1eXd1bEsFcvvdCV5Ef2GPRPY1bE4m0ffJmnRyW9rAQiVX4S8pXSKfpeXUV6ynO4qUlu9RfTSJx3GV65jmmZUWfBZqG807mknaH2dJC3f0Cg9KISlxP5SLcIvCoyRA=
Received: from DS7PR03CA0200.namprd03.prod.outlook.com (2603:10b6:5:3b6::25)
 by DS0PR12MB7533.namprd12.prod.outlook.com (2603:10b6:8:132::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 18:03:28 +0000
Received: from CY4PEPF000392DD.namprd03.prod.outlook.com
 (2603:10b6:5:3b6:cafe::3d) by DS7PR03CA0200.outlook.office365.com
 (2603:10b6:5:3b6::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 18:03:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CY4PEPF000392DD.mail.protection.outlook.com (10.167.247.123) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 18:03:27 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 12:02:35 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Wed, 16 Dec
 2026 10:01:45 -0800
Received: from xhdsneeli40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 12:01:40 -0600
From: Srinivas Neeli <srinivas.neeli@amd.com>
Date: Wed, 16 Dec 2026 23:31:00 +0530
Subject: [PATCH net-next v5 3/8] net: xilinx: tsn: add endpoint MAC driver
 skeleton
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
Message-ID: <20261216-patches_v2_external-v5-3-94be9c41fec7@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY4PEPF000392DD:EE_|DS0PR12MB7533:EE_
X-MS-Office365-Filtering-Correlation-Id: 70f23549-c99d-4f0e-bcb5-08df5b9ee26f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|376014|23010399003|1800799024|7416014|22082099003|18002099003|921020|10067099003|261022075727099003|261102123227099003|261021123027099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003|261028144727099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	Gt7eDEyf7HzjeS3VgMOIRDAyYaEhvz2OF0oilsu/hRMXae8QMzLgo/OzpTh6qXfzSmmnB2ROPBtxiF1zWShxGqbw5pAxcAQY0OCo8Y4ryqo2ilue5hPDe7IMUN8wICXB5JlU9+YEsCDufsFoKDMH2mmnJexl+96Woq2eoid89EyqgUh26untDXxN7Ei0MgQqBsh3dgqX+D4brRtmjoolzTwBooBFCnOy99eRQjEZLf7+A9eEsIWk2ezOg0uMWcRcvCLR9N9YESDXN9znlcm26kBuUjoffbMQr/1cZceR4AI/2zJrVgSzTtADZbyeDunSMIWEY9PC3ciYwWfnoiaT3jnDarftEWP58DttuyGtmy4Dch0yK2+dxtfRRfzJd8MpbSiupW5/83vdxpq/5Rhwy+peQm+2/ToO2pxRhlA5iVe8lw5c6j6oj/x8hSwvzSgHiCi4Kmc/pYuPUmEwfeVE1YdQnS8uqBKBE85eCr5NTQUiFnirhDghVSHsdWBe8W6nacasWL0lnaJotXQoTv0qoZm/EELXaKgmzIyjduA/90O1rGBqVPxnE6OG79aSXteyTeA5ktSiYlo4j2GEJ0rhMK2qMILbfXfxj2TkjJ+16qw5OMWyZBUiR7G+Bof81MQvpqyDY6eRMTTbbVoPVPDMmp8VeUoRBq+04tvXymD9cWwtU0WqrmYSY2InMD77zsAWnsfLyN6jDgm6nGfa+AH3vvBmTctzUdjS/KVKXhXnksFrU1yj2q60XD8UuLQGXOjo
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(376014)(23010399003)(1800799024)(7416014)(22082099003)(18002099003)(921020)(10067099003)(261022075727099003)(261102123227099003)(261021123027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003)(261028144727099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9h5E7Ay9QqExArOvdaGNo+YBil3n3jTPPbdSVdMZO12m2gabH7BaRoi+JD1oUlhz7VK06ctdJHW7mBIL7bMpoJ1oVqDssciStZa9kbS80loyEE9qUX4USboJsFBiLR8i+87XKD8mc79WzhDk921uKDRog4W0f/WW6BUI62lDUPXyYbysTA5I9dTdl3iJ7hWJOYafqqNVOfqJj9jE9xZ2KHzTGOekHwJaBYE/kqVBVTguLwm/HcwIQxI1lKMPtPYfCRjRl8/J0ePYrRhahlZ29EgRNb6zcNrEFR9xsmuC9o+53kMbH6ItQ/r8/jzIS6fNB3FDv5FUJ4ofNpwq5diltJvnt0Yb6sjh520M6SwSoecSROe1DZ9Lvpue9tvmREDyyfuIQagiK4PmSGSNbPDpVh+clbAzcqVZHqw34HlcwT8DIKNEUJ5c49FNFmwDwYOM
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:03:27.0949
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 70f23549-c99d-4f0e-bcb5-08df5b9ee26f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY4PEPF000392DD.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7533

The TSN Endpoint MAC owns the IP's host-side MCDMA data path and is the
netdev physically wired to the CPU. The DSA switch needs this netdev to
exist as its conduit.

Add a platform driver (compatible "xlnx,tsn-ep-mac") for the endpoint.
Register the netdev with the standard eth%d name, set its MAC address, and
provide minimal netdev and ethtool ops. ndo_open starts the queues and
ndo_start_xmit drops frames.

Co-developed-by: Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>
Signed-off-by: Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>
Signed-off-by: Srinivas Neeli <srinivas.neeli@amd.com>

---
Changes in v4:
- Use alloc_etherdev() so the standard eth%d name is registered with
  NET_NAME_ENUM.

Changes in v3:
- Register the netdev with the standard eth%d name (NET_NAME_UNKNOWN) instead
  of a custom "ep%d".

Changes in v2:
- Name the netdev ep%d with NET_NAME_ENUM instead of a fixed "ep", so a second
  IP instance does not clash on register_netdev(). The %d enumeration is what
  NET_NAME_ENUM describes, and it matches the eth%d naming in net/dsa/user.c.
- Drop the mapped but unused register window (ep->regs and its ioremap).
  It was intended for QBV support, which is not part of this series, so the
  endpoint driver does not use it. The mapping will be re-added when QBV
  support lands.
- Use dev_kfree_skb_any() on the drop path, not dev_kfree_skb().
- Drop the mod_devicetable.h include, platform_device.h already pulls it in.
---
 drivers/net/ethernet/xilinx/tsn/Makefile          |   2 +-
 drivers/net/ethernet/xilinx/tsn/xilinx_tsn.h      |  15 +++
 drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c   | 143 ++++++++++++++++++++++
 drivers/net/ethernet/xilinx/tsn/xilinx_tsn_main.c |   3 +
 4 files changed, 162 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/xilinx/tsn/Makefile b/drivers/net/ethernet/xilinx/tsn/Makefile
index 6f99226f3dc8..5886828b386f 100644
--- a/drivers/net/ethernet/xilinx/tsn/Makefile
+++ b/drivers/net/ethernet/xilinx/tsn/Makefile
@@ -1,2 +1,2 @@
 obj-$(CONFIG_XILINX_TSN) += xilinx_tsn.o
-xilinx_tsn-y := xilinx_tsn_main.o
+xilinx_tsn-y := xilinx_tsn_main.o xilinx_tsn_ep.o
diff --git a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn.h b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn.h
new file mode 100644
index 000000000000..b0757e22d1fd
--- /dev/null
+++ b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn.h
@@ -0,0 +1,15 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * AMD/Xilinx TSN Endpoint Ethernet MAC driver, shared definitions.
+ *
+ * Copyright (C) 2026 Advanced Micro Devices, Inc.
+ */
+
+#ifndef _XILINX_TSN_H
+#define _XILINX_TSN_H
+
+#include <linux/platform_device.h>
+
+extern struct platform_driver xlnx_tsn_ep_driver;
+
+#endif /* _XILINX_TSN_H */
diff --git a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
new file mode 100644
index 000000000000..b6458bb0ba0f
--- /dev/null
+++ b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
@@ -0,0 +1,143 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * AMD/Xilinx TSN Endpoint MAC driver.
+ *
+ * Copyright (C) 2026 Advanced Micro Devices, Inc.
+ */
+
+#include <linux/etherdevice.h>
+#include <linux/ethtool.h>
+#include <linux/if_ether.h>
+#include <linux/kernel.h>
+#include <linux/module.h>
+#include <linux/netdevice.h>
+#include <linux/of.h>
+#include <linux/of_net.h>
+#include <linux/platform_device.h>
+#include <linux/string.h>
+#include <linux/types.h>
+
+#include "xilinx_tsn.h"
+
+#define DRIVER_NAME			"xilinx_tsn_ep"
+
+/**
+ * struct xlnx_tsn_ep - EP MAC private data, embedded in net_device priv area
+ * @ndev: the conduit netdev
+ * @dev: backing device
+ */
+struct xlnx_tsn_ep {
+	struct net_device *ndev;
+	struct device *dev;
+};
+
+static netdev_tx_t ep_start_xmit(struct sk_buff *skb, struct net_device *ndev)
+{
+	dev_kfree_skb_any(skb);
+	DEV_STATS_INC(ndev, tx_dropped);
+	return NETDEV_TX_OK;
+}
+
+static int ep_open(struct net_device *ndev)
+{
+	netif_tx_start_all_queues(ndev);
+
+	return 0;
+}
+
+static int ep_stop(struct net_device *ndev)
+{
+	netif_tx_disable(ndev);
+
+	return 0;
+}
+
+static void ep_get_drvinfo(struct net_device *ndev, struct ethtool_drvinfo *ed)
+{
+	strscpy(ed->driver, DRIVER_NAME, sizeof(ed->driver));
+}
+
+static const struct net_device_ops ep_netdev_ops = {
+	.ndo_open		= ep_open,
+	.ndo_stop		= ep_stop,
+	.ndo_start_xmit		= ep_start_xmit,
+	.ndo_validate_addr	= eth_validate_addr,
+	.ndo_set_mac_address	= eth_mac_addr,
+};
+
+static const struct ethtool_ops ep_ethtool_ops = {
+	.get_drvinfo	= ep_get_drvinfo,
+};
+
+static int xlnx_tsn_ep_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct net_device *ndev;
+	struct xlnx_tsn_ep *ep;
+	u8 mac_addr[ETH_ALEN];
+	int ret;
+
+	ndev = alloc_etherdev(sizeof(*ep));
+	if (!ndev)
+		return -ENOMEM;
+
+	SET_NETDEV_DEV(ndev, dev);
+	ndev->netdev_ops = &ep_netdev_ops;
+	ndev->ethtool_ops = &ep_ethtool_ops;
+	ndev->features = NETIF_F_SG;
+
+	ep = netdev_priv(ndev);
+	ep->ndev = ndev;
+	ep->dev = dev;
+
+	ret = of_get_mac_address(dev->of_node, mac_addr);
+	if (ret == -EPROBE_DEFER) {
+		goto err_free_ndev;
+	} else if (!ret && is_valid_ether_addr(mac_addr)) {
+		eth_hw_addr_set(ndev, mac_addr);
+	} else {
+		eth_hw_addr_random(ndev);
+		dev_info(dev, "no valid MAC in DT, using random address %pM\n",
+			 ndev->dev_addr);
+	}
+
+	platform_set_drvdata(pdev, ep);
+
+	ret = register_netdev(ndev);
+	if (ret) {
+		dev_err_probe(dev, ret, "failed to register net device\n");
+		goto err_free_ndev;
+	}
+
+	return 0;
+
+err_free_ndev:
+	free_netdev(ndev);
+	return ret;
+}
+
+static void xlnx_tsn_ep_remove(struct platform_device *pdev)
+{
+	struct xlnx_tsn_ep *ep = platform_get_drvdata(pdev);
+
+	if (!ep)
+		return;
+
+	unregister_netdev(ep->ndev);
+	free_netdev(ep->ndev);
+}
+
+static const struct of_device_id xlnx_tsn_ep_of_match[] = {
+	{ .compatible = "xlnx,tsn-ep-mac" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, xlnx_tsn_ep_of_match);
+
+struct platform_driver xlnx_tsn_ep_driver = {
+	.probe	= xlnx_tsn_ep_probe,
+	.remove	= xlnx_tsn_ep_remove,
+	.driver	= {
+		.name		= DRIVER_NAME,
+		.of_match_table	= xlnx_tsn_ep_of_match,
+	},
+};
diff --git a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_main.c b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_main.c
index 433287088175..da11bf7d0f3a 100644
--- a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_main.c
+++ b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_main.c
@@ -15,6 +15,8 @@
 #include <linux/slab.h>
 #include <linux/types.h>
 
+#include "xilinx_tsn.h"
+
 #define TSN_NUM_CLOCKS		6
 
 /**
@@ -71,6 +73,7 @@ static struct platform_driver tsn_driver = {
 
 static struct platform_driver * const tsn_drivers[] = {
 	&tsn_driver,
+	&xlnx_tsn_ep_driver,
 };
 
 static int __init xlnx_tsn_init(void)

-- 
2.43.0

