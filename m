Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797444223;
	b=BBBhPCY2X8QsWqdNPEuihxWYyxCDndy/LzX3TzqKzERI48ZWmEfijHutn1VPM8bI04iM
	 A7zG9D2z13735rQVhd5B7Fwk4LJFX1EKKF4iifX8QBB3g8CA6ZraGp/0Ilkim9t9pY0t+
	 nC64CdXaSWPiWw0xHzpWMU7PW38qAGN46JdohC/tQr230fVQPtIW8QrQdZ8OQ2VL5uosO
	 wny6Bdo+FEU+/kbZj+u46nKrkmYO9+ON4eC6ekccIwxxKCH+t89eaontQtTlvjcB5VDrz
	 eEb+Y/xFkNmHvfpCiPNCE+18DW9729dN+/B2nWmKf+ymFfFBjxcS0KO8az5pJh2yRxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444223;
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
	bh=szXWUmWB4edrfPN26QnZKNz8V6XyOl6KYLj5+6stKyw=;
	b=BJ6cNvogCDKwQPcXaCCirPwEkkObN3Pp2/DpdFOMa9smIS/FgI1JqSgpKtX9VgkYEWj+
	 lGSZOD45xYLYmnfcCD4yJ6Ih4Nf8H9zfX/EoSwCqWrwMTGw7KFcMTPqmeLTE6OQgoAgYX
	 bApmySG/UNAeL90fbmgSgC+kHPBzvpHRTS8EsjtydPumaFabV6CaqtI8MgSKFw6U5LY3t
	 5kOthqvaWVds4xwx8JJe3q16KJhbJgxf1WEbQyNrRn/GsW5r7/xMFAEtKTVHyxMlKnSMC
	 jxk0+3ofeB3K69367jOufyBhnOkMN6V13busCo9uc/SXijKDmUqkz575bVhW+cmZEvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=X65Vdb9q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.16
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012016.outbound.protection.outlook.com [52.101.53.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 456F5606A68F
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 18:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 456F5606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=X65Vdb9q
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uE8VHD8kvVpCB9KD8scd6KExb/0tDYNc3AGQ7bIKmH3Q0Sni7XvMo8cxUZ5+k/sfiNgs16hhJyU5NYZS9fqPTCkBOsthxe93mbzrjxc0hHgzxo886l+fci3V0qH4scWQSuD4GeB5rQ6Rwt3QZyK1wV1uR3HiIYeBJB8Bc5i3HhAxN/SKw3A2/uK62r8m0k1fIwycf2QAKEqEDNJ28zisR4r+cP0cwZgvpfdRkbabuPyHhxqB6orcFFMSv0UMg3rquUoZHh5Mw9DdGY4vaFZCCIlCJso3l6caJbWWr1vkl8kAWgL6rleURD7aiNLOkgS7hWMzWyoYSXBT7f2u1mcMmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=szXWUmWB4edrfPN26QnZKNz8V6XyOl6KYLj5+6stKyw=;
 b=iVEnDXE+gakYIEQ2YkLLbSbx4oXkIuLtDcIuJqMBAF2BmIaDInXO9oTR9zbbHUGvJ3Uaa+Q+klfkKNgbm+tAo5+drePDuXe78YXuoVZ+5xbYyMyXNEzCzhVJ2NxF1ZChpFnc9sJunk3yX38FpDUky/0MVSLTGC7T02B4WuM2XWMMftLgOx9FH8BwVnLrzn6Kdo2b+yQ+9P+I8g7P099yGPS4NpImTnL7eYvRa8TDJkrziXGr7JnrN8F2Ue4wOYN11OgxoBMRAhCItnOYGG3WGg8ddmtBTDv+3n10AmNln2AkUAoZw/pqebm9nZSsxCp6Ufp1gx82sPe7hjK3lEQ9MQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lunn.ch smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=szXWUmWB4edrfPN26QnZKNz8V6XyOl6KYLj5+6stKyw=;
 b=X65Vdb9q0usXWR4nU2of32YKlgMCPAP0SHL3QlYoHzAb09DE4hSy5dK3/zEbon1bcsn+eV96NCPa129Fq9dfk1J2THlrTqLp+RLpAS8BL0WZ+HIIqrBJQ7ytawvtD1JelGnqOEoCG+ft0iN2wnbAJ33KoJgqC8YA5DASaFMm4go=
Received: from BY3PR05CA0059.namprd05.prod.outlook.com (2603:10b6:a03:39b::34)
 by IA3PR12MB460542.namprd12.prod.outlook.com (2603:10b6:208:709::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 16 Dec
 2026 18:03:27 +0000
Received: from CY4PEPF000392D9.namprd03.prod.outlook.com
 (2603:10b6:a03:39b:cafe::5e) by BY3PR05CA0059.outlook.office365.com
 (2603:10b6:a03:39b::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Wed, 16
 Dec 2026 18:03:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CY4PEPF000392D9.mail.protection.outlook.com (10.167.247.119) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 18:03:26 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 12:02:35 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Wed, 16 Dec
 2026 10:01:34 -0800
Received: from xhdsneeli40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 12:01:29 -0600
From: Srinivas Neeli <srinivas.neeli@amd.com>
Date: Wed, 16 Dec 2026 23:30:58 +0530
Subject: [PATCH net-next v5 1/8] dt-bindings: net: add Xilinx TSN Endpoint
 Ethernet MAC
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
Message-ID: <20261216-patches_v2_external-v5-1-94be9c41fec7@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY4PEPF000392D9:EE_|IA3PR12MB460542:EE_
X-MS-Office365-Filtering-Correlation-Id: 59c488c1-2af2-4032-250d-08df5b9ee1ee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|376014|36860700016|23010399003|7416014|18002099003|921020|22082099003|10067099003|261021123027099003|261022105027099003|261022075727099003|261021121427099003|261009223027099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	kJ6Ii5DvkL+Z/qYqtenJFI/C/8fH8VU1w/62HHFaGzm580Ul2W0Zzp1dNpdt4kvrEpBMh9rS3LCPKZ+BmsSQvoYMSMigICSl4FAvkuP7ws1iUfkDbwu2y7g9q8wldidVMYNvGDjLPG6F47WEp3wJMJKgGfbe+INzjFj4qv7mT/x2X8BUz85xOipo+JkrF8iBDoXz+5hL/X/BaXwidSdqiZpD/1+FUrrHByBgrWmnPYeh48n4nC9E8kOvabuL2jbgmQCkpbioIs7fLHlGR/+qZ2EsU+wNaneoyywbt+NOS/gT7YIgJ7eKSnQk524DA9xvibg4lK2Y6Rlt/brJpnqPhjSIn2gDDLh/82PhHBCptvToSP2vH/0g1WOYR5YnTzN0hNixVQf8KLke+P+kWzg7Cx5lPVGn7eVATWdj2swJNSA3PUkaY+b5YJjEeRoX/IpezZG+nXT5RKiuCWkz+26WYHWWdPf6SBAA2LhH/rVJXgMpoLt9eluotwFCg8V+wGugHBrIlwbPSps5zjWFl4UymSgt0YzRXo3E3WNIP+YSx5LfIuitrKa5Y/j+2x7/tnv569BEx2T/1xpdyviT3innhp5RHZzmC35G/ygSW5t3fIJBCwAhHma8KtdwsRUFqeilexNYBwiUH6E2qbnhxPmUTwkvf4a2pjAID6z6MsS9msV2DnlHd5lAqYh0gfbD2eUj
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(376014)(36860700016)(23010399003)(7416014)(18002099003)(921020)(22082099003)(10067099003)(261021123027099003)(261022105027099003)(261022075727099003)(261021121427099003)(261009223027099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	KAsrLtuW16pMVphi48Rh7nli0hRyiVf8NiJ2VILLEQfmnN6ACQWARfhLr94aeEAwrEG6iZN6XoRaA/ewp9RfnI1MZMewaYrTNU9+61JblyaQ9xf4lzO7p0OtgLhyFpgyLcXG4VB8SquTD/Is8NUBKXNPuC/qE/82RoJ2bIwIflUm0RdPERjglJGEdAyx8UBI2MUGkrvLsyJ8ur5pRjedWLquR5Q8VeodqbcmpGHrsHsY3RQ+Pe25jpyGdEF/6PjNxx+lNUX+I24o6Y0hkPAD2fEY6NB8YQ9kpv6WimIBprY0CTx/xHoonYMFunpeEeE4kretzJwG/LgqcLCZr06lfcOLeTgSQWUtxXTMe1Yj60hSzzSuFYsYHGZOmzlAhWOYuiqRnis196KtLI1ZKj4UeO6IyQSQHXMQaQLZhcG4lCeuWfZSOAz9/j8dmRIiSNYB
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:03:26.2720
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 59c488c1-2af2-4032-250d-08df5b9ee1ee
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY4PEPF000392D9.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB460542

Add a binding for the Xilinx TSN Endpoint Ethernet MAC IP. The
top-level node describes the IP wrapper, which owns the six shared
IP clocks and the xlnx,num-priorities parameter, and has two
children:

  - xlnx,tsn-ep-mac: the endpoint MAC, owning the host-side DMA
    channels (dmas / dma-names / tx-queues-config).

  - xlnx,tsn-switch: the three-port Ethernet switch covering the
    switch fabric and the two per-MAC register windows. The MDIO
    controller and PTP block of each MAC sit at fixed offsets inside
    that MAC's window. Each external ethernet-port node holds its
    MAC's interrupts and an mdio child for its MDIO bus, and references
    its PHY through phy-handle. The PTP timer interrupt is shared by
    the switch and stays on the switch node.

Co-developed-by: Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>
Signed-off-by: Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>
Signed-off-by: Srinivas Neeli <srinivas.neeli@amd.com>

---
Changes in v5:
- Move the MDIO bus and the PTP RX, PTP TX and MAC interrupts of each
  MAC into the matching ethernet-port node. Keep the PTP timer interrupt
  on the switch node. The MAC register windows stay on the switch node,
  as reg in a DSA port node is the port number.
- Reference dsa-port.yaml from each ethernet-port node so the added port
  properties are validated.

Changes in v4:
- Bound the queueN children from above as well as below. Each
  xlnx,num-priorities branch now narrows patternProperties to
  "^queue[0-N-1]$" and sets additionalProperties: false, so a device tree
  that describes more queues than the IP has priorities is rejected at
  dt_binding_check and the offending nodes are named. The driver keeps its
  own check, since a device tree is not required to have been validated.
- Clarify that each priority queue must use a distinct TX channel listed
  in dma-names. The driver rejects two queues mapped to the same channel.
- Add the optional xlnx,max-learning-entries switch property for the
  per-port MAX_LEARNING_ENTRIES IP parameter (256 to 1920, default 1920).

Changes in v3:
- Rename ports to ethernet-ports and port@0..2 to ethernet-port@0..2, the
  preferred names for a new binding.
- Require reg on the CPU ethernet-port@0. dsa_switch_parse_ports_of() reads reg
  from every port before classifying it, so a DT that omits reg on the CPU port
  passes dt_binding_check but fails switch registration.
- Pin reg to the unit address on the external ports. Replace the shared
  ^port@[1-2]$ subschema with literal ethernet-port@1 (reg const 1) and
  ethernet-port@2 (reg const 2), so the node name and reg value can no longer
  disagree and each MAC/MDIO binds to the intended port.
- Require queue0 in tx-queues-config. An empty node, or one without queue0,
  is now rejected at dt_binding_check. The logical queue index is dense from
  0, so queue0 is always present. The driver validates the full queue set.
- Add contains rules to dma-names so a TX-only or RX-only list no longer
  validates. At least one tx_chan and one rx_chan are required.
- Tie the queueN children to xlnx,num-priorities. tx-queues-config now
  requires queue0 and queue1, which hold for every allowed value, and for
  each value 3 to 8 the schema requires queue0 through queueN-1. A device
  tree with fewer queues than the IP has priorities is rejected at
  dt_binding_check.

Changes in v2:
- Describe only the Bridged Endpoint configuration. The IP has so far been
  simulated only as a bridged endpoint, so the binding and driver describe
  that configuration alone. Support for an Endpoint-only design will be added
  once that IP variant is simulated.
- Rename ep-mac@ to ethernet@ and mdio-mac1/mdio-mac2 to mdio-1/mdio-2, and
  anchor the node names (^ethernet@[0-9a-f]+$, ^switch@[0-9a-f]+$), per
  ethernet-controller.yaml and mdio.yaml.
- Cap TX at 8 and RX at 8 channels. The IP exposes 8 priorities, so it
  drives at most 8 TX and 8 RX MCDMA channels. dma-names lists both
  directions, so its combined maxItems is 16 (8 TX + 8 RX). V1 allowed up
  to 16 per direction, which the hardware cannot use.
- Set additionalProperties: false on tx-queues-config and its queue nodes.
- Drop reg from the wrapper node. It has no registers of its own, ranges
  already describes the child windows.
- Add minItems: 7 to the switch interrupts to match interrupt-names.
- Use a ^(ethernet-)?ports$ container with additionalProperties: false and its
  own #address-cells/#size-cells, and require either ports or ethernet-ports.
- Require ethernet on the CPU port@0.
- Add reg (enum [1, 2]) on the external port@[1-2] ports and require reg,
  phy-mode and phy-handle. MAC1 and MAC2 use gmii/rgmii/rgmii-id.
- Require port@0, port@1 and port@2. The IP is a fixed three-port bridged
  design (port@0 CPU, port@1 MAC1, port@2 MAC2), so a device tree missing
  any of them cannot describe working hardware.
- Add #address-cells and #size-cells (both const 1) on the wrapper node,
  which the child ethernet@/switch@ windows need now that reg is dropped,
  and set unevaluatedProperties: false on the endpoint node.
---
 .../net/xlnx,tsn-endpoint-ethernet-mac.yaml        | 557 +++++++++++++++++++++
 MAINTAINERS                                        |   7 +
 2 files changed, 564 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/xlnx,tsn-endpoint-ethernet-mac.yaml b/Documentation/devicetree/bindings/net/xlnx,tsn-endpoint-ethernet-mac.yaml
new file mode 100644
index 000000000000..a2f6ee5c351b
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/xlnx,tsn-endpoint-ethernet-mac.yaml
@@ -0,0 +1,557 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/xlnx,tsn-endpoint-ethernet-mac.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Xilinx TSN Endpoint Ethernet MAC
+
+description:
+  TSN Endpoint Ethernet MAC IP implements IEEE 802.1 Time-Sensitive
+  Networking (TSN) standards and provides low-latency network connectivity
+  in the Bridged Endpoint configuration. The IP integrates a three-port
+  switch, with two ports connected to the external network and one port
+  connected to an internal endpoint. It also supports GMII/RGMII interfaces
+  for connection to an external PHY, enabling full-duplex operation at
+  100 Mb/s and 1 Gb/s speeds.
+
+maintainers:
+  - Srinivas Neeli <srinivas.neeli@amd.com>
+  - Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>
+
+properties:
+  compatible:
+    const: xlnx,tsn-endpoint-ethernet-mac-3.0
+
+  clocks:
+    items:
+      - description: GTX clock for transmitter logic and RTC
+      - description: GTX 90-degree phase shifted clock for RGMII
+      - description: Host RX FIFO clock
+      - description: Host TX FIFO clock
+      - description: Reference clock for IDELAY control
+      - description: AXI-Lite register interface clock
+
+  clock-names:
+    items:
+      - const: gtx
+      - const: gtx90
+      - const: host_rxfifo
+      - const: host_txfifo
+      - const: ref
+      - const: s_axi
+
+  ranges: true
+
+  '#address-cells':
+    const: 1
+
+  '#size-cells':
+    const: 1
+
+  xlnx,num-priorities:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    minimum: 2
+    maximum: 8
+    description:
+      Number of traffic classes (priorities) configured in the IP.
+      This is an IP configuration parameter that determines the number of
+      priority queues available for QoS scheduling. Traffic classes map to
+      IEEE 802.1Q priority levels (0-7).
+
+patternProperties:
+  "^ethernet@[0-9a-f]+$":
+    type: object
+    $ref: /schemas/net/ethernet-controller.yaml#
+    unevaluatedProperties: false
+    description:
+      Endpoint MAC sub-node. Provides the host-side data path through the
+      DMA channels described by its dmas / dma-names.
+    properties:
+      compatible:
+        const: xlnx,tsn-ep-mac
+
+      reg:
+        maxItems: 1
+
+      dmas:
+        minItems: 2
+        maxItems: 16
+
+      dma-names:
+        minItems: 2
+        maxItems: 16
+        items:
+          pattern: "^(tx|rx)_chan[0-7]$"
+        allOf:
+          - contains:
+              pattern: "^tx_chan[0-7]$"
+          - contains:
+              pattern: "^rx_chan[0-7]$"
+        description: |
+          Names matching the entries in 'dmas', one per DMA channel and in
+          the same order. TX channel names use "tx_chan<N>" and RX channel
+          names use "rx_chan<N>", where N is 0..7. At least one TX and one RX
+          channel are required. Example: "tx_chan0", "tx_chan1", ...,
+          "rx_chan0", "rx_chan1", ....
+
+      tx-queues-config:
+        type: object
+        additionalProperties: false
+        description:
+          TX queue configuration node that maps IP priority queues to
+          DMA TX channels. The TSN IP supports multiple priority queues for
+          QoS scheduling. Each priority queue must be described exactly
+          once and map to a distinct TX channel listed in dma-names. Two
+          queues must not use the same TX channel. The mapping need not
+          follow the channel numbering. For example, queue0 with
+          xlnx,dma-channel-num set to 5 means priority queue 0 uses tx_chan5
+          for data transfer.
+
+        patternProperties:
+          "^queue[0-7]$":
+            type: object
+            additionalProperties: false
+
+            description:
+              Each subnode represents a priority queue. The
+              xlnx,dma-channel-num property specifies which DMA TX channel
+              (tx_chan0 to tx_chan7) is connected to this queue for
+              transmitting packets.
+            properties:
+              xlnx,dma-channel-num:
+                $ref: /schemas/types.yaml#/definitions/uint32
+                description:
+                  DMA channel that transmits this priority queue, given as
+                  the N of the tx_chanN entry in dma-names.
+                minimum: 0
+                maximum: 7
+
+            required:
+              - xlnx,dma-channel-num
+
+        required:
+          - queue0
+          - queue1
+
+    required:
+      - compatible
+      - reg
+      - dmas
+      - dma-names
+      - tx-queues-config
+
+  "^switch@[0-9a-f]+$":
+    type: object
+    $ref: /schemas/net/dsa/dsa.yaml#
+    unevaluatedProperties: false
+    description:
+      Three-port Ethernet switch sub-node. Contains the switch fabric
+      register window and the two per-MAC register windows. Each per-MAC
+      window houses an MDIO controller and a PTP register block at fixed
+      offsets.
+
+    properties:
+      compatible:
+        const: xlnx,tsn-switch
+
+      reg:
+        items:
+          - description: Switch fabric register window
+          - description: MAC1 register window (includes MDIO and PTP)
+          - description: MAC2 register window (includes MDIO and PTP)
+
+      reg-names:
+        items:
+          - const: switch
+          - const: mac1
+          - const: mac2
+
+      interrupts:
+        maxItems: 1
+
+      interrupt-names:
+        items:
+          - const: ptp_timer
+
+      xlnx,max-learning-entries:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        minimum: 256
+        maximum: 1920
+        default: 1920
+        description:
+          Maximum number of addresses the hardware address learning engine
+          can learn on each network port (MAC1 and MAC2). This is the
+          MAX_LEARNING_ENTRIES IP configuration parameter, and no register
+          reports it. The endpoint port does not take part in hardware
+          address learning.
+
+      ethernet-ports:
+        type: object
+        additionalProperties: false
+
+        properties:
+          '#address-cells':
+            const: 1
+
+          '#size-cells':
+            const: 0
+
+          ethernet-port@0:
+            type: object
+            $ref: /schemas/net/dsa/dsa-port.yaml#
+            unevaluatedProperties: false
+            description:
+              CPU port. Wired internally to the endpoint MAC sibling.
+
+            properties:
+              reg:
+                const: 0
+
+              phy-mode:
+                const: internal
+
+            required:
+              - reg
+              - ethernet
+
+          ethernet-port@1:
+            type: object
+            $ref: /schemas/net/dsa/dsa-port.yaml#
+            unevaluatedProperties: false
+            description:
+              External Ethernet port wired to MAC1.
+
+            properties:
+              reg:
+                const: 1
+
+              phy-mode:
+                enum:
+                  - gmii
+                  - rgmii
+                  - rgmii-id
+
+              interrupts:
+                items:
+                  - description: MAC1 PTP RX timestamp interrupt
+                  - description: MAC1 PTP TX timestamp interrupt
+                  - description: MAC1 interrupt
+
+              interrupt-names:
+                items:
+                  - const: ptp_rx
+                  - const: ptp_tx
+                  - const: mac
+
+              mdio:
+                $ref: /schemas/net/mdio.yaml#
+                description:
+                  MDIO bus controller of MAC1.
+                unevaluatedProperties: false
+
+            required:
+              - reg
+              - phy-mode
+              - phy-handle
+              - interrupts
+              - interrupt-names
+
+          ethernet-port@2:
+            type: object
+            $ref: /schemas/net/dsa/dsa-port.yaml#
+            unevaluatedProperties: false
+            description:
+              External Ethernet port wired to MAC2.
+
+            properties:
+              reg:
+                const: 2
+
+              phy-mode:
+                enum:
+                  - gmii
+                  - rgmii
+                  - rgmii-id
+
+              interrupts:
+                items:
+                  - description: MAC2 PTP RX timestamp interrupt
+                  - description: MAC2 PTP TX timestamp interrupt
+                  - description: MAC2 interrupt
+
+              interrupt-names:
+                items:
+                  - const: ptp_rx
+                  - const: ptp_tx
+                  - const: mac
+
+              mdio:
+                $ref: /schemas/net/mdio.yaml#
+                description:
+                  MDIO bus controller of MAC2.
+                unevaluatedProperties: false
+
+            required:
+              - reg
+              - phy-mode
+              - phy-handle
+              - interrupts
+              - interrupt-names
+
+        required:
+          - ethernet-port@0
+          - ethernet-port@1
+          - ethernet-port@2
+
+    required:
+      - compatible
+      - reg
+      - reg-names
+      - interrupts
+      - interrupt-names
+      - ethernet-ports
+
+additionalProperties: false
+
+required:
+  - compatible
+  - clocks
+  - clock-names
+  - xlnx,num-priorities
+  - ranges
+  - '#address-cells'
+  - '#size-cells'
+
+allOf:
+  - if:
+      properties:
+        xlnx,num-priorities:
+          const: 2
+    then:
+      patternProperties:
+        "^ethernet@[0-9a-f]+$":
+          properties:
+            tx-queues-config:
+              patternProperties:
+                "^queue[0-1]$": {}
+              additionalProperties: false
+
+  - if:
+      properties:
+        xlnx,num-priorities:
+          const: 3
+    then:
+      patternProperties:
+        "^ethernet@[0-9a-f]+$":
+          properties:
+            tx-queues-config:
+              required:
+                - queue0
+                - queue1
+                - queue2
+              patternProperties:
+                "^queue[0-2]$": {}
+              additionalProperties: false
+
+  - if:
+      properties:
+        xlnx,num-priorities:
+          const: 4
+    then:
+      patternProperties:
+        "^ethernet@[0-9a-f]+$":
+          properties:
+            tx-queues-config:
+              required:
+                - queue0
+                - queue1
+                - queue2
+                - queue3
+              patternProperties:
+                "^queue[0-3]$": {}
+              additionalProperties: false
+
+  - if:
+      properties:
+        xlnx,num-priorities:
+          const: 5
+    then:
+      patternProperties:
+        "^ethernet@[0-9a-f]+$":
+          properties:
+            tx-queues-config:
+              required:
+                - queue0
+                - queue1
+                - queue2
+                - queue3
+                - queue4
+              patternProperties:
+                "^queue[0-4]$": {}
+              additionalProperties: false
+
+  - if:
+      properties:
+        xlnx,num-priorities:
+          const: 6
+    then:
+      patternProperties:
+        "^ethernet@[0-9a-f]+$":
+          properties:
+            tx-queues-config:
+              required:
+                - queue0
+                - queue1
+                - queue2
+                - queue3
+                - queue4
+                - queue5
+              patternProperties:
+                "^queue[0-5]$": {}
+              additionalProperties: false
+
+  - if:
+      properties:
+        xlnx,num-priorities:
+          const: 7
+    then:
+      patternProperties:
+        "^ethernet@[0-9a-f]+$":
+          properties:
+            tx-queues-config:
+              required:
+                - queue0
+                - queue1
+                - queue2
+                - queue3
+                - queue4
+                - queue5
+                - queue6
+              patternProperties:
+                "^queue[0-6]$": {}
+              additionalProperties: false
+
+  - if:
+      properties:
+        xlnx,num-priorities:
+          const: 8
+    then:
+      patternProperties:
+        "^ethernet@[0-9a-f]+$":
+          properties:
+            tx-queues-config:
+              required:
+                - queue0
+                - queue1
+                - queue2
+                - queue3
+                - queue4
+                - queue5
+                - queue6
+                - queue7
+              patternProperties:
+                "^queue[0-7]$": {}
+              additionalProperties: false
+
+examples:
+  - |
+    tsn@80040000 {
+        compatible = "xlnx,tsn-endpoint-ethernet-mac-3.0";
+        clocks = <&misc_clk_2>, <&misc_clk_2>, <&misc_clk_1>, <&misc_clk_1>,
+                 <&misc_clk_3>, <&misc_clk_0>;
+        clock-names = "gtx", "gtx90", "host_rxfifo", "host_txfifo",
+                      "ref", "s_axi";
+        xlnx,num-priorities = <8>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+        ranges = <0x0 0x80040000 0x40000>;
+
+        ep_mac: ethernet@16000 {
+            compatible = "xlnx,tsn-ep-mac";
+            reg = <0x16000 0xa000>;
+            dmas = <&axi_mcdma_0 0>, <&axi_mcdma_0 1>, <&axi_mcdma_0 2>,
+                   <&axi_mcdma_0 3>, <&axi_mcdma_0 4>, <&axi_mcdma_0 5>,
+                   <&axi_mcdma_0 6>, <&axi_mcdma_0 7>, <&axi_mcdma_0 16>,
+                   <&axi_mcdma_0 17>, <&axi_mcdma_0 18>, <&axi_mcdma_0 19>,
+                   <&axi_mcdma_0 20>, <&axi_mcdma_0 21>, <&axi_mcdma_0 22>,
+                   <&axi_mcdma_0 23>;
+            dma-names = "tx_chan0", "tx_chan1", "tx_chan2", "tx_chan3",
+                        "tx_chan4", "tx_chan5", "tx_chan6", "tx_chan7",
+                        "rx_chan0", "rx_chan1", "rx_chan2", "rx_chan3",
+                        "rx_chan4", "rx_chan5", "rx_chan6", "rx_chan7";
+            tx-queues-config {
+                queue0 { xlnx,dma-channel-num = <0x7>; };
+                queue1 { xlnx,dma-channel-num = <0x6>; };
+                queue2 { xlnx,dma-channel-num = <0x5>; };
+                queue3 { xlnx,dma-channel-num = <0x4>; };
+                queue4 { xlnx,dma-channel-num = <0x3>; };
+                queue5 { xlnx,dma-channel-num = <0x2>; };
+                queue6 { xlnx,dma-channel-num = <0x1>; };
+                queue7 { xlnx,dma-channel-num = <0x0>; };
+            };
+        };
+
+        switch@38000 {
+            compatible = "xlnx,tsn-switch";
+            reg = <0x38000 0x8000>,
+                  <0x00000 0x14000>,
+                  <0x20000 0x14000>;
+            reg-names = "switch", "mac1", "mac2";
+
+            interrupt-parent = <&intc>;
+            interrupts = <6 2>;
+            interrupt-names = "ptp_timer";
+            xlnx,max-learning-entries = <1920>;
+
+            ethernet-ports {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                ethernet-port@0 {
+                    reg = <0>;
+                    ethernet = <&ep_mac>;
+                    phy-mode = "internal";
+
+                    fixed-link {
+                        speed = <1000>;
+                        full-duplex;
+                    };
+                };
+
+                ethernet-port@1 {
+                    reg = <1>;
+                    phy-handle = <&phy0>;
+                    phy-mode = "rgmii-id";
+                    interrupts = <0 2>, <2 2>, <4 2>;
+                    interrupt-names = "ptp_rx", "ptp_tx", "mac";
+
+                    mdio {
+                        #address-cells = <1>;
+                        #size-cells = <0>;
+
+                        phy0: ethernet-phy@0 {
+                            reg = <0>;
+                        };
+                    };
+                };
+
+                ethernet-port@2 {
+                    reg = <2>;
+                    phy-handle = <&phy1>;
+                    phy-mode = "rgmii-id";
+                    interrupts = <1 2>, <3 2>, <5 2>;
+                    interrupt-names = "ptp_rx", "ptp_tx", "mac";
+
+                    mdio {
+                        #address-cells = <1>;
+                        #size-cells = <0>;
+
+                        phy1: ethernet-phy@1 {
+                            reg = <1>;
+                        };
+                    };
+                };
+            };
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index fe23913b1e43..6e71049322df 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30742,6 +30742,13 @@ M:	Harsh Jain <h.jain@amd.com>
 S:	Maintained
 F:	drivers/char/hw_random/xilinx-trng.c
 
+XILINX TSN ENDPOINT ETHERNET MAC DRIVER
+M:	Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>
+M:	Srinivas Neeli <srinivas.neeli@amd.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/net/xlnx,tsn-endpoint-ethernet-mac.yaml
+
 XILINX UARTLITE SERIAL DRIVER
 M:	Peter Korsgaard <jacmet@sunsite.dk>
 L:	linux-serial@vger.kernel.org

-- 
2.43.0

