Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798127966;
	b=p6mnWFkAxWxaQpW49xfvrUcvgC/v+Odhars+2eKXRSMHM06+U++l72NpKS68O1R1g3NO
	 lPPj8MaaxCC02efQOD15b80B3SPGBa1PT35mZfkk53kkuMpWt3sZ6e/Qmwaazlkdw8ay5
	 OX1TaYt3HXvBekYFhwk1YCEF15PX4yWoePxTef3wUoZP5CF8pTVGIs2qgarwanBo2h8yu
	 YPzPRf9atrlBcuw/SU/iX5KEQYvicOKnlJ6BA7++5PTDg5Nwmtvxi4mS2Bk3guH/CnxtL
	 eanX0zkM0cs/VH34e5uh1FbFErpBZF1RsWLmDdj+BYIcKhwt29JvTzSFOGklrzL7bQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798127966;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=dBWRtg3OdVDrB4IsclASA4oSlV+8uSMCOePoB1s9lGc=;
	b=rA3gvENKqWzUFN+4rP5UTumPGrRAed1Pd3jjA00rbvoOgr7e2Fe1wKhL/XkAEBCakiQt
	 95UtBV2la86lhkN6FtZHmfQX5R8CkeJsrXjeY86KN6y4eJkrDyMzesc18vVaxE3dPxd8Z
	 zMzorz4mKYhZbGiGb22K8cHWCdsjT0oLxNkZ/+C5XOyrCeySe51OCAsVPIilVCLbFpoc9
	 drsOcJS9U06TM38Y5Yyb3NNxC9d9ei7Ys3T5Xin8PM7tNqCW92ZEX99+Lgqjgp69ZOi7N
	 iTz3ij2Wi2+OMgpgz4dCY1OFOOmmTKy36E1/Iw00KBieVqmNy/U5UIKGtbzC4hEL1gQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uO4KT+gq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.55
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010055.outbound.protection.outlook.com [52.101.46.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A371606A320
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 15:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A371606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uO4KT+gq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dJIQbTaUIWVfpFra8E6xAu/Dsc4LCzUmlF/lCg+6Vm1IZ2tlxCbCuBbuUGE7Eh7iTWxH21ff4x0gYVG3Qa6dXM5Cy7NoVBab2YsJblOe5gZopUUyToOcZSmaPMTAmiXy8SmsfN6IKhkpHA7Mj0XMpvSRGgrHaWFLeClkFGfwxHZaMacyk59M/hxu/Xw50aoxEp5OdwZYbr4bV/BNnRo0GH6DlLMD/mtRLLawErOEcnMYroLV+5hMvr80/tSDDhPVqvv+lMK8C++AcOVT9Cl4fyL9mYciLJas5DRc9W/cHBHwJVWScPnWvf0lYkzHABhPdCYsQuiFMQ5s/IcY8rTgaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dBWRtg3OdVDrB4IsclASA4oSlV+8uSMCOePoB1s9lGc=;
 b=QyfjjZRfWcMTWuZ/q7x0mHb4bQZPsHEcFz15HQAU8XO4mFT86mukj+Uv+lua4vFynyJfqfunFkcYtDt7uuAvuqaL4xKnZStSTZI+C/rOBg+ieuwQ1AOxqWhjJ1w7/HdLlrc2XJ0M4NV3r+7dN5vZwPHIZzwPZJzaNxDAPWdYzbsporpxpQvJIAcQCMRPqkeBBwWN7yqDVnIwyAoZFAnOw/3ho7YwjyCdSJt2jTMBYzWkH2aVi6yBU+X40iio4B7815B/cxLirSUq2ympBJcbZ60IQyi+9h7wJFn/KRLKfnonydT3BZ4m7yIuZ36AXRIGtx4NKCgHkpbpjQ3o70UVAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dBWRtg3OdVDrB4IsclASA4oSlV+8uSMCOePoB1s9lGc=;
 b=uO4KT+gq+cvYbRBLns5r5J8DOsskTzrPbKKCaYH7u3Wo942X0tyetJW8S1qozfd6CzCv2KBoXNZOt9eqOSU2yuNeHqJ0mw3pdWFaQ57LQfqC/PCrRp/WKxr2DWnDGEXdp082j6O61+eL/4dq3030Om7DrZ5isroQ5Rf5RdT/79HLgJDwO9YGvrejpYh2Oho7b12TnHyzKQRay5FvwJkTjIkpehD81+JsGe/Wq+Wh3RohEp8AtbvfcvOvbXV2Xy+BfTOPFsToKmrN0Jtuly0z7WpM2/iIb8hxbJRkxckj2g2SJJF4GNYdwF089yMAl+AOK4lM0VyuWcbHPoPnrWUVZA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by LY0PR12MB120611.namprd12.prod.outlook.com (2603:10b6:408:3b9::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 15:59:22 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 15:59:21 +0000
Date: Thu, 24 Dec 2026 17:59:11 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	willemb@google.com, horms@kernel.org, andrew+netdev@lunn.ch,
	david.lebrun@uclouvain.be, alex.aring@gmail.com,
	andrea.mayer@uniroma2.it, rostedt@goodmis.org,
	bigeasy@linutronix.de, clrkwllms@kernel.org,
	linux-rt-devel@lists.linux.dev, sdf.kernel@gmail.com,
	kuniyu@google.com, wang.zhan@smartx.com, mkarsten@uwaterloo.ca
Subject: Re: [PATCH net v6] ipv6: bound routing header recursion
Message-ID: <20261224155911.GA2637966@shredder>
References: <20261217-ipv6-rthdr-bound-v6-1-e5e891496975@certik.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-ipv6-rthdr-bound-v6-1-e5e891496975@certik.com>
X-ClientProxiedBy: TL2P290CA0004.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::13) To LV8PR12MB9407.namprd12.prod.outlook.com
 (2603:10b6:408:1f9::13)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|LY0PR12MB120611:EE_
X-MS-Office365-Filtering-Correlation-Id: f7b85faf-1f18-45fe-c15d-08df61d6dfed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|261223233116899003|18002099003|22082099003|10067099003|261021123027099003|261009223027099003|261021121427099003|261102123227099003|261021135927099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	8/gtkbgMnYlni6o58pKmKS/EWTYNBB7Eg0bCSevzHT2KV3eqWSOcWK4G0KT4Ro7tPKO5G97UOhOjwmSXOB4937K8b4fR5sHMokTFmJKAmOsjYDR1Q+nVYXY4O+NvSbGyw/uLZxHlhG0dXM0FkNOpkKwAkWoHpekrnQF6jP22RmTpawLgfTw2yfvbAIpRmPw3K3VIG5TTuBJDpZEhQmBi2JAPKE3LrR2zJxNx5hJFlIxte+12/vEeFvSKjF8d1EZq+w7CiUVnxNORX/Bg1M+RiTWaaDbsm17iPNh02kaMRh9/gYXVU5df1T4lA2ED869+qr93Wx8nL1T9PrBcCKum3ADXC5djsvvHG8LcPYQcWk1cGGqQCeWLpq8znQ3ezvC3quLNmSTY7TX/oyH2IhRgrwR8Qh/wVzNGAHNNCKbOU0ob06QAlwUmOXJy8eTqjtumfi7dZcW67cI0To8pG5BrRHccRqqM6XmsLqmyS3ch8d4MACsphgFpB34akWSz5P7tDZ2K00FT9rI2uF66Irg1sayFrrJeSqzbLkgrGUm1XfzOclq8uhshabS1VsCFsbIE9Q40NpnuzzmrfGmF0vCqxNUu3/iyvSHUfysvmB1S+tmu9YqayP96MXS+M+1mibmRnoigmyrn/OM5C9yARCNRgY1HWStejCcMtMgC3Uo2QNM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261009223027099003)(261021121427099003)(261102123227099003)(261021135927099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?WsTtdAjr483sDaS2RRJLAuiK45RkBx8Xy25TqdGdoF7CbW+FUlqnG6brGaJD?=
 =?us-ascii?Q?YBLN1KZnBBZidDwcXbMOvZAChrfbSjHoFQcUKTwT37KfH/12OZLbnCK0g8Ub?=
 =?us-ascii?Q?81igf40lphct3o24vJWaiE7R8mH9iGWfHFXJvhdvKz80/xMcr5WStzHLyixa?=
 =?us-ascii?Q?s8IWeau8JOycFvwsDc6D1iKyULb0S+x8NQvXGRUnZj2kznd7afsHC5yKs7Xj?=
 =?us-ascii?Q?gXJl0o2VTeyBhtg4TwpoIN9yyU9NWfeHzXAbggec1cgKLjgz4IBOBEvumg9G?=
 =?us-ascii?Q?5BmyQcRGdUnPnbOkADl3v80bWHGg6VokWjD416C+ydXOoM5JNfw6D3tiFhy+?=
 =?us-ascii?Q?EFdYJMG9l7yi1wZlZLdT77NOGf1uOtPxNjYO7HYwAJcqYgw+SIMnREe7lri8?=
 =?us-ascii?Q?IPwqnVrQOOZDhgfU2ljo7MWersYIMUdYHjx3oJ7BHcb2etz+vOhq5XrBYGrv?=
 =?us-ascii?Q?V3sZW3Ex4Che76XymuMpc4bd84nk1WLNBm+6bkJHIspp+47q+YHFqkSuoUHv?=
 =?us-ascii?Q?p1NQLEciYsvT9+2WLm5E7v6z06v/eghXbILnvc8a/QmU2LOyRb2IhCGirCJW?=
 =?us-ascii?Q?lawMgG44Tbd/XL3eohXeSG2egaJ157MbV+JX1vn+jpureMPIresO+hhmCsT8?=
 =?us-ascii?Q?rdAL9dVa+xdO8XtZK+R3FVKusIh3mkh82dxpyA2OqufpIaFWvw0gLklltqSr?=
 =?us-ascii?Q?PJtlcTHnu7XoRAd72Om9N2qoG6UCPUivSw0d70Nt44hWF5Vl8biQwjoOB+Hm?=
 =?us-ascii?Q?p9/KdBsO+rPIbtYSkibfpPHdxmjeAJEymYxnkX3vEZtGyA742SmP767d4jg9?=
 =?us-ascii?Q?lpfHPUqIuXGXMueCkGNXOjR5GL41BfdZVawyp0ONrEHKFsIoPWGe/xmkILF/?=
 =?us-ascii?Q?HvwrvPER1jlUwp7H46l87QYfODWHcUKALOhXUW6yumHYWiRLSjth78LZJwHN?=
 =?us-ascii?Q?9c3vAAfNSyZXqFgkzcVBRevhbPJNCxrzJwWbboT0VEbaETHWs+KrDSht8/fu?=
 =?us-ascii?Q?veImvzN9/grBB/50+Hnt23coOBldoviEHGCl88Yy0I2IUWnOeg5DnpxcJTGH?=
 =?us-ascii?Q?D5FBgGqiDkYpoXpayRQs49w4W8cNdHNGZfwZCHAZeDQW4BShVx8jYfUxX9lk?=
 =?us-ascii?Q?ewsgtEaHROPQaECjBTZ9u4Z7TeKTwsFz7DN8k/K84Q/Pu5dUYC7hY4yzxITP?=
 =?us-ascii?Q?k/bgfUPC0CHvDO3lZe5LNWMCGqX88FnGcBJd4+WcLXQaaRJrnvyrqBI+N8jb?=
 =?us-ascii?Q?e4vgjD28xJqdaz6+aiNRxpLENSJW9RccpQzwwuUnwPp1ZRmSdcnRQXZ+lTLK?=
 =?us-ascii?Q?m66DQX8gTt1TtYGq5eFT79IlIqs2zxpbf+Wqj++PN7g9MVnxMxWdEAJpDqU4?=
 =?us-ascii?Q?WK4OfAHJZ8uLVULWcXELgtm8XU/akCPjLXhZT15esOfdXl8wB3+zbaU7UJ0y?=
 =?us-ascii?Q?mZc4BhCVG4wjFX+NlfbbA+Ea0VXDY9DG81Htct/xW8629IQz2m35URfEk+jm?=
 =?us-ascii?Q?aRxxtPGeyHTXMsPR/2php3yYN3ocutlh5n4Eyl1K0lRjVG48Qgg7pSWViWUs?=
 =?us-ascii?Q?g8pUrdA8j6UlMThCIhvQd8TOtEIMcZQe74p+AOMgCv0kQqXmnm/As7GgQL+n?=
 =?us-ascii?Q?D5OoheYoFnsWrnncwcG4KhsXEgEqsFtcHQsTAD3lIG2Bq1aDJxQ5dwKDeDOz?=
 =?us-ascii?Q?taUY7fNvLiTttCRWmrg6gJMCVVViHJHyCy86SNVP/D0rC8F0+qze8Ww5te2+?=
 =?us-ascii?Q?s5fXaLbWPQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f7b85faf-1f18-45fe-c15d-08df61d6dfed
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 15:59:21.8791
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nr8SI3y+2jZuhXvBYbkpgNtYC+reEAoPdc9F64892E8ETPOKFqjmrBBL1Ta03F+eaSQPVw9sMG6Jj0fj88WQkg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB120611

On Thu, Dec 17, 2026 at 05:54:11AM +0000, Dickson Wu via B4 Relay wrote:
>  include/linux/netdevice.h      | 36 ++++++++++++++++++++++++++++++++--
>  include/linux/netdevice_xmit.h |  1 +
>  include/net/dropreason-core.h  |  5 ++---
>  include/net/ip6_tunnel.h       | 13 +++++++++---
>  net/core/dev.c                 |  8 ++++++--
>  net/ipv4/ip_tunnel_core.c      | 13 +++++++++---
>  net/ipv6/exthdrs.c             | 18 +++++++++++++++--
>  7 files changed, 79 insertions(+), 15 deletions(-)

This seems like overkill. Version 4 [1] was:

 1 file changed, 16 insertions(+), 2 deletions(-)

And we reached this size only to please some LLM.

lwtunnel_input() already uses dev_xmit_recursion_{inc,dec}(), so it
should be fine to use it here as well.

The comment from Sashiko [2] about using the transmit budget is
technically correct, but legitimate traffic doesn't reach this limit.

The other two comments don't require changes either: the side effects of
raising the recursion level already exist with lwtunnel_input(), and the
drop reason is already used for more than virtual device loops.

Please resend v4 as v7, with a shorter commit message: describe the
problem, then the solution, and keep the testing details below the
"---".

Thanks

[1] https://lore.kernel.org/all/20261211-ipv6-rthdr-bound-v4-1-fe0e0d233aff@certik.com/
[2] https://lore.kernel.org/all/179735520752.3136.7988930761694782830@kernel.org/

pw-bot: cr
