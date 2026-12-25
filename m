Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798192530;
	b=Bc+uVcu7Sz5ldldUvG2EDl8Q+7cXNbOW46OrNP1YdtyeXZ3uDEDYIx4Rax6u9jPffynf
	 rxSOPs7zJTCXKagqHtkIY1aahw4R4xBNo1Lrx+Dc8lJ4dbiuFIbDGSzuGZ2nXIxf0OcWs
	 yLszQJ386sE7P2l8UBX1/FY/vlJgtBzoQzsgLLzVapnrm0hrkFEbvuHbX6zf0z4EtAqjh
	 S9XGr0aS4GV5HZoWkm1hWFcvGH8nH8mQ1WY5aLnwrz4AmdsB7ebEpZnaZec7wkllH6+Pl
	 h6hTeT/TVRUjeB715Tel8OZlFeOdTEE/2JxufVA+1OqrJ6Fvj29clKo6QMoDZO4fqgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192530;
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
	bh=Q5F6yI2/egThYGG07ET1O+RdZC/jHd3iZeeEKHSCvwQ=;
	b=VD6RSuZI00VZQvvUfA8/9oyI7tejVlD0lhIq0cij5Y5jqks6tR4HXyilwe5w8Ta2zSZF
	 fEdFQdhEyFcTcnbae5388+/AYQMVAnGJalT5EzMqJQgMj9+rXjg9E8rB1Yg4ZqZ857Fww
	 mBPqsEu5dAEpFkbTuF8m2ApnLdtteWAMk8RXwjCKev+Or1kpUsgg3QJfOZAXaOW7K/oXQ
	 gSgTjIJLZUGHcQOAgk/uyk+6eLGBftqVTp/fyqsmXhlvSlTbOmLUwtgH2AwHABmV7qzZt
	 La4/d6SR6rAVLOijhENDSQB20qU7bWCo308kRQfPMUJSYJ2Oaxl4O4BFgXv244ADVXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=N8EAhL6R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.70
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013070.outbound.protection.outlook.com [40.107.201.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F1F606A320
	for <linux-rt-devel@lists.linux.dev>; Fri, 25 Dec 2026 09:55:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7F1F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=N8EAhL6R
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fdgTUgWRoxLkTx+vrli3H3VD5myTBwMZLhM6D3Yj1HMwaTfvni38LkYEOMDJAgNJPA97GC7pQWxejMLCFlu+hgaIS61hSH1heNgqdtHbCL41PEeryfMFOzUa5uQoXOxqRKpHeTqwfQP4VlaaIpxk7t7AxGsuzx5uBMzR6gQTS5Q4IQ5QOAjsFPWlSg5kQZS7Cg48uPgGmbO5rf3yZgsPZSeqaBUj0Tyd54Cg+YoNqs0O35k3bIVvNxlZp2i0rpi9HM+wlvvU66qVzO2M2gPy2kP5EgEzwWarHkRs7jJPmtQYY4GGtfOgd/ClAXuww1VTb5Y9nG/mt48j8iCeEJ7sug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q5F6yI2/egThYGG07ET1O+RdZC/jHd3iZeeEKHSCvwQ=;
 b=ecO2iLeLYbn6CdkKP6rHGmNGunRS045qEKfaDUWsrouEcCpvOIp+mnjWbpPLa1qlKelwK9MSMAJEh2aMapVDqZ9wvA7w8yFfW2E3o5um9edWvrM2m/PAfW1A+BAhIt6rRZSmQuYviwrs1/QVI97bEqpAO4rrWVmQWUbmjZFo2ii5UvsM9N9305pV40s9yPQxkUD4bUMyUBm7u5PeWRD+Fk8TsQ2VejaVyisHdyLtA9i/ELYDaGyuQX47ry4h8lXXhIZ0xSyI4Rs1qSRWTcleEnW58appKeV9F4Fksi9MJZDvYm4vEWQTlilXmVOZcY7L5ynjy5yeMEAU7Q3wS98bxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q5F6yI2/egThYGG07ET1O+RdZC/jHd3iZeeEKHSCvwQ=;
 b=N8EAhL6RcRILqLmo3g/zryqeVHyv9dO81vfMv/EW5O0DF4D4im29zZWaUSpbjrhdgn+Vj2NNl6dqUQHnfhpiMMYhe73Uqybn6KLCC7Scybe8PBOwiKrfcxJbdDhBtLnQrl3eZzx+SkXKPk+rjfjjgO8FEbjkt0N9lSjbW7wWxe4hWzrgr9zLa9yPMZhKrJh9gGZvX+0Br3obogOH0kAYGcquZ1eyTrfJ8TjaIX3Ai2qHCXxTb2ynBHkBCZ3W4tV8ph3nTVZY+fRQgI/EZzbwBH047vnLUGckKEVGfsBGRB3xfyPqVvtIUJrQTWEwrVzCc+DYzV5MTXcOn5MsxCqm2Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by LV2PR12MB5992.namprd12.prod.outlook.com (2603:10b6:408:14e::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Fri, 25 Dec
 2026 09:55:25 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.012; Fri, 25 Dec 2026
 09:55:25 +0000
Date: Fri, 25 Dec 2026 11:55:17 +0200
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
Subject: Re: [PATCH net v7] ipv6: bound routing header recursion
Message-ID: <20261225095517.GA2850619@shredder>
References: <20261224-ipv6-rthdr-bound-v7-v7-1-c79b075e5a85@certik.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224-ipv6-rthdr-bound-v7-v7-1-c79b075e5a85@certik.com>
X-ClientProxiedBy: TL2P290CA0018.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::17) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|LV2PR12MB5992:EE_
X-MS-Office365-Filtering-Correlation-Id: f912b039-bc8a-4550-03d6-08df626d32b4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|23010399003|376014|366016|261223233116899003|22082099003|18002099003|10067099003|261028144727099003|261026121527099003|261021121427099003|261026140227099003|261022105027099003|261102123227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	4sNxy8iw8cxubWBHISmaO1nZDNUBctMzlNJMtfy2M4rFrbshBZOkwL0ey2JRDeDZ2f5ot3dRgmYZfdB9B4fOuQM/sPoimAyt0Xo1L2eEwu3QMTVOEQxO2RCyK76wYfYF7Y0QXnBGVNRwCnjLjJs0fgGt23F/59xRy+aE+pEhdU6gA9oOMdS8NrtJWT23OvCjrOpBHdJd9n/1yc9DEMCtpeYvV0B+JGTQCNjOIhTFKSEyxCJ5kf/i4A6Wn30So6S8lcZI2TCTwpj45srJrkuydIa8JJAX1xljwW27u6zv0+2Bq8X8oVGSLXeiCW/IralbwmLJS591IMsm1qGuD+GdlzPLY6T7KQCH8VbSMxR6zO8+5Vz6o2UQe8gKFLXipw79f3cikf7WZzSrRgefQ303hlV5w5bdcHSCGRqOFh2L0kUt/aeRqry8l195BkYRkonBbH1BuZBqPZUsDtBajz0a6jeTEIiIJZAZf35uAtTYMLR+YBHVI+p2HKMhAbIDpVThJcWmOuVcsVe+F0/zSx3avENNw6B0CvUB80WSdweDVD1TzoOt38EwK6Wyhoe9JBJxqNI1pbRwKE3oc9jucX6SES6GWkzH/5HsyjwCOYar8KoBHwugUoMvJxcupePOox8IhDNcePP7qFQa1saaAaaOrdAUat9g1DqUxwer3PfvKXo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(23010399003)(376014)(366016)(261223233116899003)(22082099003)(18002099003)(10067099003)(261028144727099003)(261026121527099003)(261021121427099003)(261026140227099003)(261022105027099003)(261102123227099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1lzyynck85NB0a9YLi1J2lPcGAGKXUmjHCfgrBYzCXtxGUBydz6ZLfKxPWLt?=
 =?us-ascii?Q?M2Hie6pWZd1l0Wx/YDtBSpa0eJtoIPsVhz7NjfIlJ8LJPiCAI6zKlFNNVo9x?=
 =?us-ascii?Q?fynjqbtzGgNOklz6tvpE309mtBCfnFQqhsD+/Kgn/U3pUZ8JGE/yn+TbZPWM?=
 =?us-ascii?Q?5azpNnVAzDhVdxInpRfIwerKOBr+jvZYPOKxo1HaVUys5AQrQt8Mqeb1twKb?=
 =?us-ascii?Q?bTXwalarRLd3jPqdRZByF7nEeqQMHTUpbG/Wl+QPcBIRZcwV8JHgv6v4+tHN?=
 =?us-ascii?Q?20jLpLP3iOQhI4DOdXYMzfvwnz6hdWOj682aP1ADmGSkL6cY9yJJ0rUFeeL1?=
 =?us-ascii?Q?+/F1I0n1bHu7v8DHsF/T9r5ZdYzM1IVgM8Xml+C6qX3GU1IiPWi5t50tPWRw?=
 =?us-ascii?Q?K8ig5pDj1l41NqxN4FWUOeAextVTDh/7G0rmWCavZUO2ZYMCELEYEotszOXs?=
 =?us-ascii?Q?Y0r0gi+cd5rLYSpMyA648scmjcsolvJ5CbPM9ny3XcbG6/Mjy1jkp7W1Ybb6?=
 =?us-ascii?Q?2XfeVczvGW7LjMniCj8hH6S4NI/l0q6p9W6kxnLs6+3f8lfBvflKB/9NBBvF?=
 =?us-ascii?Q?6qRKC0OZXSWwD7aTdy/Y1VCrF7e0icycU/2IYUw4fFTCSsDTzXzGJR7k/UEO?=
 =?us-ascii?Q?MEAipZTIhnd3BtHU+mIu0HB9KgpKxfKQo97D3n0ZsVlm9omNDBYnV/r7mI54?=
 =?us-ascii?Q?IGeOZzRz2R75nw53MlRevrIr+slkCOL24qRemycSm9x1QvwTVUx1RYJQKOpo?=
 =?us-ascii?Q?/yyTFihK5WVUmaENsRZg1nkkp/DJPfAMi9QxayaurXVzAdLqrW2RPNWrBkIX?=
 =?us-ascii?Q?BKvVZIsOiDY0bt7GaIObGvHwCZXUAldKnOdw7BzoHsJneNKohGnXS0aeykiO?=
 =?us-ascii?Q?dgAsrhSjlza6jaTdrB2/v3VMu1nKE3iUB9ELpyh6ZquTarxQWk5/g6Cem4Y3?=
 =?us-ascii?Q?J1w0gYAUsuzxPLWzzCGkkcqEyK1rEMuDGNsqpo4rETNcpM8NQXvqu3zQtbjh?=
 =?us-ascii?Q?LxG5nw8N0cfIQYVdPpH1iMTnR98Ju4eiS3SuV4UtqyKVqSRaH5TcKVXFGRjP?=
 =?us-ascii?Q?WlmrYIqKLQ/ahqWyLKhiiETuvAV2z0OxoQZw55mDvQwEOk3fd5ZZp6rmHAfO?=
 =?us-ascii?Q?KJTnPGwuSmYRZ/FyBARmfkYJqF9SaSvxDwjxDT8Qc4qbEHxRWVpp4aoFBBnj?=
 =?us-ascii?Q?omg7q4xEiwJBDHgvzWGWQ01tjVDk/gDASdhBtKLZo7XEJ8+nATg8Z0zRJ2Hu?=
 =?us-ascii?Q?D4RsY4fBh6dMSTYD23BG9PUH4GquXpkOBuj1TcWPADgemYyj/S+UUKP+7NO6?=
 =?us-ascii?Q?g3WTsDpluN2Fe1F4z75qnuaqurciIVIFjF6bbB86AzEtgH9PP6usYmoLZ2nt?=
 =?us-ascii?Q?rpWeQ40i874Ey5Hez7uD4CFpqofqaKda1SjFGavTNR+FiIxaQZBy+PQCY/ma?=
 =?us-ascii?Q?b9o4dHgq+Shbj2oRsDpMOvbcgwYc/MTz1B7XT5dUyAbnfWLq/Pal9QROTiMI?=
 =?us-ascii?Q?K6tVeQx/uxlr2jPVZfzUhDJLlgpBo9u1V7qduAUXDe1HdDemvTUDLXnCd9AY?=
 =?us-ascii?Q?mRhhiUriUzP3ZrRFV33JVemg/xK6vHPFWqRhpo3rcdYv9daSCNyHCXN+B4IJ?=
 =?us-ascii?Q?Cmd6EQ12R+IRLPUi61yA489uWItsaowvfIg42qd8CB4Ii1X7G6IAIskCtNdh?=
 =?us-ascii?Q?82ySV8Pt9z9pXVkjY/NaZQjgdQNlgKYlkNN4lpfh0PtHQjRc9QjR5l2ebkY0?=
 =?us-ascii?Q?wtdpjmqyLw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f912b039-bc8a-4550-03d6-08df626d32b4
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 09:55:25.4288
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KUZJEJtgKOcwDz4QJ0hGFDdMgQlESv1DzLnXCrrSeMozFAdx1f/YfwH4NruXGLSYRKXpWT79acCj4KF4iBPLJA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5992

On Thu, Dec 24, 2026 at 09:28:27PM +0000, Dickson Wu via B4 Relay wrote:
> From: Dickson Wu <dickson.wu@certik.com>
> 
> The SRH and RPL receivers call dst_input() after looking up each next
> segment. A non-loopback local route can re-enter ip6_input() without
> consuming Hop Limit, so a long routing header can exhaust the kernel
> stack.
> 
> Bound these non-loopback handoffs with dev_xmit_recursion(), as
> lwtunnel_input() already does. At the limit, count an input discard and
> drop the packet with RECURSION_LIMIT.
> 
> This bug was found and fixed with AI coding tools (OpenAI Codex agents,
> with review by Claude).
> 
> Fixes: 1ababeba4a21 ("ipv6: implement dataplane support for rthdr type 4 (Segment Routing Header)")
> Fixes: 8610c7c6e3bd ("net: ipv6: add support for rpl sr exthdr")
> Signed-off-by: Dickson Wu <dickson.wu@certik.com>

Reviewed-by: Ido Schimmel <idosch@nvidia.com>
