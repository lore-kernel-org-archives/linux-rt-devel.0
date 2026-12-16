Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797444242;
	b=4qt0ekJf9PEQYqs/TSBuG4aB3x2HUB2u5dDCohTHz9B4rD2eiqViYKCt1s5UQXD3bcob
	 Jr7emTRuxvNYIFf4fn8R8UMiVF9sOo0acgf0gdd9oUDWd8cotXSC3pNOPbg+OGd9d4Hd3
	 sCWoMhMYnVTCA9TPLll4fxL+qOgc8fFz8eXzXNWtNlXony9BYNAvg8FQn8J1uUd2bUfsa
	 CY/O6tCrIPlUqiO+bpKyWHwc12+4nmAw54KyFsnBNhqM+eh2iavf141dClwREHBft0qEZ
	 q5MibLqP4FieFI4ZOjm90/zhfC2TaxrTsfhHyqVZ3NEFcmXFZNoEnOGxyoIOA9aMaRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444242;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 CC:X-Mailer:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=l2JU7pEv2YMhPz2RpB9S6SVEAaTOz4f5cOukCeMEFyY=;
	b=PzBBwgRiIO5Y7yTFuI0HCnklVA874Onvwn84ExSF7nVPrptWH6uRX9KpOXf6dMSgjwPI
	 STAlnmFssg6oN9cbajJseM9/BV6mOzrwjxF7WHaM1zMCPgsYm45F8p7k75LdEOiPe+wmq
	 zH0MZt1FcYlIxxRyrwg5hwQMkmXzPcxTMYpaSQ1TvORG2Iu5DhXqlkfjogO57uqORxI6N
	 5IyjP0Xp5lO8CIcRUhN9TP+xVMBMXJfoldYNTRDtWuijG+fkHI0KKDKcpkd7AeZTIV6l9
	 OwiSPxGv62+xt/5X54WaGco8Yav01Ua3nhuhSm/wUQHSZJv5aP/3aWNnyut5YhS2xsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qlPQxSyb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.43
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012043.outbound.protection.outlook.com [52.101.53.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E195960A2602
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 18:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E195960A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qlPQxSyb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y1jp/GKYB9UhpYDV6KntT4hP1D0tkKPINltTvaTOJKS8F4nhIUp2w3HnzeZl1wQUkChItApfvnSiY77dfzF/0Dqo172KOJRPmX8FjFfTV4DFaO3QqQ8T9iQvwK7OQKsrG+Mt+SnU8HsZjaaZlRhxvwMw/WhN8mKYzz8L7LZrqqgBgCnTIMi+QDGa4Zfan8lANnIbSTWNRg1b6v4kYFlABLXgloftawBWfNk1vjLiEb61BLZn1/YYfVCjPbcYh7co0b+kqBk7qwS2cpZiy+OsQJ9qfduKyu2SFXBTbhAmHWLV4aQR/m6mC8xOPIta26R7TPlrbu1cjFEnrB7QpwkE+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l2JU7pEv2YMhPz2RpB9S6SVEAaTOz4f5cOukCeMEFyY=;
 b=P2nnWi4gfN7wCfRPn5ZJD2O3mofzC+cVp2g412Qf/iGbO128s9KZtd+8t+ZGLgZUqfOV25g3KfEvzvIUJpIWFRMrAVUUybLQY8ndPOgNYyQbYJnjgN0xhvmnNNFcIEDXu0+lIg6QlCbFHf5+9YeXoyImSAHb2ocbSsA1kOSHJ5pagec+7tS0p07nCyshQI3xF/hJcb4H+Pt8Ow4D/3fqPY74EiZ9F76InZbzavKCxIejkV9zHSMkOihEedfisTrcsQ+eUwRORr51fCMjEwYYFfLjOOg7NIAz0NKruJzdlCK8mLvSGzhLFG96s/h8IpwsyArEPfEoOsAH5Ioyj0/yUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lunn.ch smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l2JU7pEv2YMhPz2RpB9S6SVEAaTOz4f5cOukCeMEFyY=;
 b=qlPQxSybKTW8EpULfSYhNJxX1zY6XJdcgFngKIw5/sb16roRNgbUBayET5FYI8eyvSa907WTBGXvOf8ThQyaTXA1+mmeFrYhKEveq0p0pVKwAbFU5sTYuLGhB77z7lmhO0oQIffiA2GPoYJzj9xSseJFBuglsnKOD/E6KaBqGgU=
Received: from BY3PR05CA0047.namprd05.prod.outlook.com (2603:10b6:a03:39b::22)
 by PH7PR12MB6719.namprd12.prod.outlook.com (2603:10b6:510:1b2::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 18:03:27 +0000
Received: from CY4PEPF000392D9.namprd03.prod.outlook.com
 (2603:10b6:a03:39b:cafe::3c) by BY3PR05CA0047.outlook.office365.com
 (2603:10b6:a03:39b::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Wed, 16
 Dec 2026 18:03:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CY4PEPF000392D9.mail.protection.outlook.com (10.167.247.119) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 18:03:24 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 12:02:34 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Wed, 16 Dec
 2026 10:01:16 -0800
Received: from xhdsneeli40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 12:01:10 -0600
From: Srinivas Neeli <srinivas.neeli@amd.com>
Subject: [PATCH net-next v5 0/8] Add Xilinx TSN Endpoint Ethernet MAC
 driver
Date: Wed, 16 Dec 2026 23:30:57 +0530
Message-ID: <20261216-patches_v2_external-v5-0-94be9c41fec7@amd.com>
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
X-B4-Tracking: v=1; b=H4sIANnRImsC/23O0W7DIAwF0F+peB4TYMKWPu0/qqoyxFmYVtIBR
 Z2q/PsonVZNyqPl6+N7ZYmip8S2myuLVHzyc6hD97RhbsLwTtwPdWZKKCNeQfITZjdROhR1oEu
 mGPCTg9FKUte9aBCsXp4ijf7S1B0LlHmoUba/b9LZfpDLN/Q3G+nrXB/n+8EtNvmU5/jdWhXVm
 FagF/1qgaK44IBaWLQ4jtq94XF4dvOxPS3wJ0ghzboAVSCAAXojHEr6L+iHICWsC7oKnbFWmVF
 ohfohLMvyA8RJl71pAQAA
X-Change-ID: 20260831-patches_v2_external-36421e557430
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
X-MS-TrafficTypeDiagnostic: CY4PEPF000392D9:EE_|PH7PR12MB6719:EE_
X-MS-Office365-Filtering-Correlation-Id: 3114c4a9-d1bc-42dd-0639-08df5b9ee0cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|7416014|5023799004|11063799006|56012099006|261009223027099003|6133799003|3023799007|921020|18002099003|261022105027099003|261022113327099003|261026140227099003|261022075727099003|261028144727099003|261102123227099003|261021135927099003|261021121427099003|261026121527099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+PCYnR7GqhlBqhT1UVA26jsRgRCfFL3WUtpqKMYErqu3/Hsw6cT8T8RLfstWGI7Q+B4+HYgRIeMIy8XXQIVltF84aUDdMddoE2TRpO9dMg3AfuzZa8+TKLQFe6cE4Rk96sGO2kQ9uKACto/qBiMZCT9H1OFxt5/odUvtJ+vAg7AquA4Tun6wRCK3dVx7yiLu49StO06Hw+ORPnMnB0VRYh+S9Tw5rkQW+0FMnbrMyAAXPAKHNCCi2wBvvVIuqnptUYyauHQ7HkO/b7dhzNWywkXnA9py0/fwL8VRTvQwHHjqmdYnkJIG/eDoszQeyJs0GT4YjWX6tkm5sPSOewSoXsjv3bAs3GI8ShRXD52KgPDZMDXfgCt6tFb6dEKgoyXHXZEvOhGBKzGKuExWQNX/IZ00jY+O4E45IT+JFTSiJINWqbG4ptPshMA1MVviNM6m0gRNa3YPQ7tcF6CuQbWtF3n4BkKLa1w1HK7Y+4oBw7+9k+iZljj7Dz/xGDk5Z88LBcVX1z8xYldgyucs1WwKR328EKt/HXIWzzFEA5VsCybKUyQ5VU6mjazVxmkMVemo9X6n6UTs+7fKQGhdjhi0TRBCIIAfpolzfyS2ZGdH+ct7mfZuIY956qCFFAohMXJjJWYJizZX/OQ7d6meiPA4RAm6z0t+mWXCYsk9Dq0rKoRDqVfKupWne6+VWMeZdIcsTldTv3NttvZHrFbct1RYAQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(7416014)(5023799004)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(921020)(18002099003)(261022105027099003)(261022113327099003)(261026140227099003)(261022075727099003)(261028144727099003)(261102123227099003)(261021135927099003)(261021121427099003)(261026121527099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	CbUQC2mQDgp2xWqZBLlS6HQdUgWtAXxG/bjiKFwuC9yWrknAsEi87vaN0zldtNl6spmnABULUA466zYjUeNZo+uKKZbPv0UnIVOLNlAdBo5H5Eg8713F+OGfK/0pT9mxK2wGdbqA3U7QdjMASRTN1r39k3P+MAVaLNe0UdEoKD5XKLARuGXWHI5bLsXsSU/EjiS450BAE1pCMHCORq6Q6myEp3SxDliHKSZoCYbcZhElyUVYrpp4DvukHXpFU8RbsGVo7t9sYJqsgEed3LK0xXkObAYXGvQV4ZIl3C7r5oxxDWJERcVNvmssmYMWVDRwwwnODfFUlun+oNCpfLI5Z5Ah1bQ2xaD31Huyb3SHDpBZqFo3byouqthobUhR9WpVKe/CC30Zff9FqmtzoXaO20hN6B0Z/Qa++V+nxaOp+L8Xdrnw3p4BaaG1HsxTfyWw
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:03:24.3761
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3114c4a9-d1bc-42dd-0639-08df5b9ee0cd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY4PEPF000392D9.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6719

Introduce a new network driver for the AMD LogiCORE 100M/1G TSN
Subsystem IP, also known as the TSN Endpoint Ethernet MAC IP, which
implements IEEE 802.1 Time-Sensitive Networking (TSN) features for
deterministic and low-latency Ethernet communication in real-time and
industrial automation use cases.

The v1 posting sent all 20 patches (wrapper, endpoint and the DSA switch)
as one series. Following the review feedback to split it, this series
sends only the wrapper and endpoint side (patches 1-8). The DSA switch
driver, tag protocol, MDIO, phylink, PTP and bridge offloads will follow
as a separate series once this base lands.

IP Core Overview:
The AMD LogiCORE 100M/1G TSN Subsystem IP solution (named as TSN Endpoint
Ethernet MAC IP in the IP catalog) implements IEEE 802.1 Time Sensitive
Networking (TSN) Standards and provides a low latency Bridged Endpoint or
Endpoint only solutions. The bridged endpoint solution consists of a 3-port
switch that connects to an endpoint including Linux software drivers. For
Bridged Endpoint (Switch Endpoint), two ports connects to the network and
one port connects to an internal Endpoint. It supports the use of
GMII/RGMII interfaces connecting to a physical-side interface (PHY) chip
with full duplex 100 Mb/s and 1 Gb/s operations.

Features:
- IP Customizable to generate TSN Endpoint or Bridged Endpoint solution
- Supports interface to network software stack
- Designed to comply with the following IEEE standards
    - 802.1AS  : Precision Time Protocol (PTP) synchronization
    - 802.1Qav : Credit-Based Shaper for traffic shaping
    - 802.1Qbv : Time-Aware Shaper for scheduled traffic
    - 802.1Qbu : Frame Preemption for ultra-low latency
    - 802.1CB  : Frame Replication and Elimination for redundancy
    - 802.1Qcc : Stream Reservation Protocol (SRP)
- IP is customizable to enable various TSN feature-sets
- Supports 2 to 8 priority queues for scheduled, reserved (IEEE 802.1 Qav
  Credit Based Shaper) and best effort traffic classes
- Provides feature rich Ethernet Switch that caters to various network
  needs
	* 3-port Switch (2-external, 1-internal)
	* Programmable cut-through and store-forward operations
	* 4-port Switch (2-external, 2-internal) extension through
          'Endpoint Extension' and 'Endpoint Packet Switching' features
- Solution validated on ZCU102 & ZC702 AMD Evaluation boards.

Sample hardware architecture diagram for Bridge End Point like below:

             +------------------+
             |      MCDMA       |
             +---------+--------+
                    Q0---Q7
                       |
          +------------------------------------------------------------ +
          |            |	 TSN sub system(Bridge End Point)	|
          |            |                                                |
          |     +------+----+  Port 0   +-----------------------+       |
          |     |  EndPoint |<--------->|       TSN Switch      |       |
          |     |    (EP)   |           +----+-------------+----+       |
          |     +-----------+                |             |            |
          |                                  |             |            |
          |                              Port 1         Port 2          |
          |                                  |             |            |
          |                            +-----------+  +-----------+     |
          |                            |  MAC-1    |  |  MAC-2    |     |
          |                            |  (ETH1)   |  |  (ETH2)   |     |
          |                            +-----+-----+  +-----+-----+     |
	  |			             |		    |           |
          |				     |              |           |
          +-------------------------------------------------------------+
                                             |              |
                                          RGMII           RGMII
                                             |              |
                                      +-----------+  +-----------+
                                      |  PHY1     |  |  PHY2     |
                                      | (Port 0)  |  | (Port 2)  |
                                      +-----------+  +-----------+

The endpoint is capable of Qbv scheduling and is connected to hardware
that implements time-triggered per-stream scheduling as specified in
IEEE 802.1Qcc-2018 Annex U.1.3.

Software Driver Overview:

This series adds the wrapper and endpoint side of the IP. The switch-facing
part is exposed through the Distributed Switch Architecture (DSA) framework
in a follow-up series, so that MAC1 and MAC2 show up to Linux as switch
ports with the endpoint acting as the CPU/conduit port. The endpoint frames
are already classified by source-port id and tagged with DSA port metadata
here, so the switch series can consume them without further endpoint
change.

Since the endpoint must be exposed to users for Qbv and time-triggered
per-stream schedule configuration, it requires a user-facing netdev,
which also aligns well with the DSA model. In addition, the hardware
lacks a destination-port selector and does not provide an independent
per-port forwarding mask. As a result, standalone port isolation is
achieved using a private VLAN that contains only the selected port and
the endpoint. The DSA framework enables reuse of the tag_8021q helpers to
manage these VLANs, insert the destination-port VLAN tag (which is
stripped by the hardware before egress on the wire), and seamlessly
handle transitions between standalone and bridged operation.

Wrapper driver:
- Binds the top-level IP node, acquires and enables the IP-block clocks.
- Spawns the endpoint (and, later, switch) blocks as child platform
  devices via devm_of_platform_populate() and carries no netdev or
  register access of its own.

Endpoint driver:
- Implements the conduit net_device that Linux DMA traffic flows through
  on its way to and from the switch fabric.
- Manages multi-queue TX and RX descriptor rings using the dmaengine
  framework for high-performance packet transfer.
- Classifies each received frame by the source-port id carried in the RX
  descriptor sideband metadata and attaches DSA port metadata so the DSA
  core can demux it to the right user port netdev.

Changes in v5:
- binding: move the MDIO bus and the PTP RX, PTP TX and MAC interrupts of
  each MAC into its ethernet-port node, keep the PTP timer interrupt on the
  switch node, and reference dsa-port.yaml from the port nodes. The MAC
  register windows stay on the switch node, as reg in a DSA port node is
  the port number.
- wrapper: use devm_clk_bulk_get_enable() for the IP clocks.
- endpoint RX: issue each RX descriptor as it is submitted, so the MCDMA
  IRQ coalescing threshold stays at 1 and received frames are not held
  until a batch completes.
- endpoint TX: drop new frames in ndo_start_xmit once closing is set, and
  call netif_tx_disable() before terminating the TX channels in ndo_stop,
  so a sender that bypasses the qdisc cannot submit to a channel while it
  is being terminated. Stop all queues again after the terminate.
- endpoint TX: take tx_lock with spin_lock_irqsave(), as netconsole calls
  ndo_start_xmit with interrupts disabled.
- Link to v4: https://patch.msgid.link/20261113-patches_v2_external-v4-0-56bb26f042a4@amd.com

Changes in v4:
- Rebase onto net-next, which now carries the AXI MCDMA dmaengine changes
  merged for v7.4-rc1. Commit 5b585cc87781 ("dmaengine: xilinx_dma: Move
  descriptors to done list based on completion bit") keeps RX buffers
  owned by the engine until their descriptor completes, and
  commit 5f677afc9567 ("dmaengine: xilinx_dma: Extend metadata handling
  for AXI DMA and MCDMA") provides the RX sideband metadata the endpoint
  reads. The series no longer has an external dependency.
- binding: bound the queueN children from above as well as below, so a
  device tree with more queues than xlnx,num-priorities is rejected, and
  state that each priority queue must use a distinct TX channel. Add the
  optional xlnx,max-learning-entries switch property.
- Kconfig: drop the reference to the companion DSA driver, which is not
  part of this series.
- endpoint MAC: use alloc_etherdev() so the eth%d name is registered with
  NET_NAME_ENUM.
- endpoint DMA parse: use alloc_etherdev_mqs() for the multi-queue
  netdev, and reject xlnx,num-priorities outside the 2..8 range the
  binding allows.
- endpoint MCDMA bring-up: describe @dma_address as a DMA address in the
  kernel-doc.
- endpoint RX: report the ring as armed when the refill submitted at least
  one descriptor, so ndo_open no longer fails when a buffer completes
  before the ring is tested.
- endpoint TX: call skb_tx_timestamp() before dmaengine_submit(), add
  .get_ts_info so ethtool reports software TX timestamps, and terminate
  the TX channels before netif_tx_disable() in ndo_stop so a completion
  cannot wake a queue while the channels are freed. Extend the @closing
  kernel-doc to the TX completion.
- Link to v3: https://patch.msgid.link/20261016-patches_v2_external-v3-0-e33d3960ca1e@amd.com

Changes in v3:
- cover letter: explain why the switch-facing part is implemented as DSA,
  what the endpoint netdev provides beyond being the conduit, and how RX
  demultiplexing and TX port selection map onto the hardware.
- binding: rename ports to ethernet-ports and port@0..2 to
  ethernet-port@0..2, the preferred names for a new binding. Require reg
  on the CPU ethernet-port@0 and pin reg to the unit address on the
  external ports (literal ethernet-port@1 reg=1 and ethernet-port@2 reg=2
  instead of a shared enum). Require queue0 in tx-queues-config, and add
  contains rules so dma-names must carry at least one tx_chan and one
  rx_chan.
- endpoint MAC: register the netdev with the standard eth%d name
  (NET_NAME_UNKNOWN) instead of a custom "ep%d".
- endpoint DMA parse: state the queueN to TX channel mapping in the commit
  body rather than only in the changelog. Rename the counting helper to
  ep_count_dma_channels() and the RX map to rx_dma_chan_map, keep the RX
  map in a probe local, and document the TSN_DMA_CH_INVALID sentinel in
  the tx_dma_chan_map kernel-doc.
- endpoint MCDMA bring-up: acquire every TX and RX channel at probe and
  hold them until remove, so ndo_open only builds the rings and no
  deferral can reach userspace. Reset the controller through the first
  held channel. Move the closing flag and the circ_buf.h and spinlock.h
  includes to the RX patch that first uses them, and drop the unused io.h
  include.
- endpoint RX: check the dmaengine_submit() cookie before advancing
  ring_head, and free the buffer if the submit fails. Use scoped_guard()
  rather than guard() for the rx_lock, per the netdev cleanup.h guidance.
  Introduce the closing flag here, alongside its first reader.
- endpoint TX: free a DMA-error frame with dev_kfree_skb_any() and a
  completed one with dev_consume_skb_any(). Add skb_tx_timestamp() at the
  hardware handoff. Skip the queue wake while closing, using
  __netif_txq_completed_wake() with the closing flag.
- endpoint RX to DSA: reword the commit message to describe the metadata
  this patch adds, and drop the claim that RX frames already reach the
  swpN netdevs.
- Link to v2: https://patch.msgid.link/20260909-patches_v2_external-v2-0-3a40babaff4c@amd.com
- This series has a dependency on the MCDMA patches, which are currently
  not present in net-next:
https://lore.kernel.org/all/20260818174151.1608971-1-srinivas.neeli@amd.com

Changes in v2:
- Split the original 20-patch series. This v2 carries only the wrapper and
  endpoint (patches 1-8). The DSA switch driver, tag protocol and offloads
  will be posted as a separate follow-up series.
- binding: describe only the Bridged Endpoint configuration, drop reg from
  the wrapper node (it has none of its own, ranges covers the child
  windows), rename ep-mac@ to ethernet@ and mdio-mac1/2 to mdio-1/2, cap
  the DMA channels at 8 (dma-names maxItems 16, tx_chan/rx_chan [0-7],
  dma-channel-num max 7), use a ports/ethernet-ports container and require
  port@0, port@1 and port@2, add reg (enum [1, 2]) and require reg,
  phy-mode and phy-handle on the external ports (gmii/rgmii/rgmii-id), and
  add minItems on the switch interrupts.
- Kconfig: depend on OF_ADDRESS instead of OF && HAS_IOMEM, point the help
  text at the companion DSA driver rather than a symbol that does not exist
  yet, and drop the mod_devicetable.h include (platform_device.h pulls it
  in).
- endpoint: name the netdev ep%d instead of a fixed "ep", drop the mapped
  but unused register window, use dev_kfree_skb_any() on the drop path, and
  drop the mod_devicetable.h include.
- endpoint DMA: check xlnx,dma-channel-num against the channels dma-names
  lists, require one queue per tx_chan and num-priorities equal to the TX
  channel count, cap TX/RX at 8, error out on an unknown dma-names entry,
  and drop the unreachable count guards.
- endpoint MCDMA bring-up: request a channel at probe time so -EPROBE_DEFER
  stays in the probe path and never reaches ndo_open, and request channels
  by their real dma-names index instead of a dense 0..N-1 sequence.
- endpoint RX: serialise the refill against teardown under a per-channel
  lock, recover a drained ring with a refill timer instead of stalling,
  fail ndo_open if a channel cannot arm any descriptor, take the ring size
  from the channel, shut the refill timer down with timer_shutdown_sync()
  at teardown, and return true from the refill helper when it arms a
  descriptor.
- endpoint TX: take the scatterlist count from skb_to_sgvec(), check
  dmaengine_submit() before advancing the ring and charging BQL, publish
  the ring head and tail with WRITE_ONCE(), move tx_lock into the
  per-channel struct so independent TX queues do not share one lock, use
  the spinlock_bh guard class in the completion callback, and use
  dmaengine_prep_slave_sg().
- endpoint RX to DSA: attach the port metadata only when the netdev is a
  DSA conduit, take a counted dst reference (dst_hold() + skb_dst_set()) so
  the dst survives the __netif_rx() backlog handoff without skb_dst_force()
  in softirq, and release it with dst_release() at teardown.

Previous versions:
v1 (full 20-patch series, now split):
https://lore.kernel.org/lkml/20260807104431.157230-1-nagadheeraj.rottela@amd.com/

Test information:
- Validated these changes on the net-next branch with the MCDMA metadata
  patches cherry-picked from linux-next, along with the series listed below
  https://lore.kernel.org/all/20260713072146.45269-1-srinivas.neeli@amd.com/
- The endpoint RX path depends on AXI MCDMA metadata support in the
  dmaengine driver. On plain net-next, xilinx_mcdma_prep_slave_sg() does
  not attach metadata_ops and desc_metadata_modes stays 0 for
  XDMA_TYPE_AXIMCDMA, so dmaengine_desc_get_metadata_ptr() returns
  -ENOTSUPP and ep_dma_rx_cb() would drop every received frame. The series
  therefore depends on the MCDMA metadata support that extends metadata_ops
  to XDMA_TYPE_AXIMCDMA and returns the descriptor status word (index 0 is
  status, index 1 is the sideband word carrying TID/TDEST/TUSER, index 2
  onward is the app words). That dmaengine work is a prerequisite for RX to
  function and the TSN patches touch no dmaengine code. It will be posted
  to the dmaengine tree and this series carries a Depends-on note plus a
  lore link once it is on-list.
- Performed ping, iperf3 and multi-queue TX/RX tests on the ZynqMP ZCU102
  platform, with the endpoint conduit up and both external MACs cabled to
  peer NICs. Also ran teardown and probe-defer stress under KASAN and
  lockdep with no use-after-free or locking splats.

Signed-off-by: Srinivas Neeli <srinivas.neeli@amd.com>
---
Nagadheeraj Rottela (1):
      net: xilinx: tsn: deliver endpoint RX frames to DSA user ports

Srinivas Neeli (7):
      dt-bindings: net: add Xilinx TSN Endpoint Ethernet MAC
      net: xilinx: tsn: add TSN endpoint wrapper driver
      net: xilinx: tsn: add endpoint MAC driver skeleton
      net: xilinx: tsn: parse endpoint DMA channel configuration
      net: xilinx: tsn: bring up the endpoint MCDMA channels
      net: xilinx: tsn: add the endpoint RX data path
      net: xilinx: tsn: add the endpoint TX data path

 .../net/xlnx,tsn-endpoint-ethernet-mac.yaml        |  557 ++++++++++
 MAINTAINERS                                        |    8 +
 drivers/net/ethernet/xilinx/Kconfig                |    1 +
 drivers/net/ethernet/xilinx/Makefile               |    1 +
 drivers/net/ethernet/xilinx/tsn/Kconfig            |   15 +
 drivers/net/ethernet/xilinx/tsn/Makefile           |    2 +
 drivers/net/ethernet/xilinx/tsn/xilinx_tsn.h       |   15 +
 drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c    | 1100 ++++++++++++++++++++
 drivers/net/ethernet/xilinx/tsn/xilinx_tsn_main.c  |   93 ++
 9 files changed, 1792 insertions(+)
---
base-commit: 6584acd42820478910a771efb28a355a707e9cb0
change-id: 20260831-patches_v2_external-36421e557430

Best regards,
--  
Srinivas Neeli <srinivas.neeli@amd.com>

