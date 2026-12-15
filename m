Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797326224;
	b=Hzo0Zbp+OQi4jVOH/1LZFIYjiXnfIzGI1/S7dhe6XoYNhSdllGI9xKvLNeknelcCYTDG
	 qO0P0IW6EZk8KzyB52QViuJ+cfLAIcjL0zxGy5EnimeJCIpwXuwwF1pFXtS0e0el603bj
	 fC6yjLFlI7FMbpakPYpC3Xs85BrORiPt+xiLCw5/vWM42/Dn1kn3kDz9z16DS0v5GRegQ
	 7x35jNpZcgsmCpxtCi+RPUyLkrAbT9wJzzKfpvIM4BKic1etBWKQ4tMKgsJXbgJP1cHiJ
	 h61SfAjYpKeuDbpdQlWyefZp+0NzEDwGYbymcJoLbuxMIUjcS2CeocJK7Ls/saa2HNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326224;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=6hr446joEFBlPq6q4UFiN6kmlbtXlt7jzYzXMNkEwjY=;
	b=v0CqLDl91s5CVvYEou9lFZdVUR7RUz+bj2+QYpYytB3oWdlXl/sigFStpo0lUxsRLrPy
	 KdHlgr3iBJ8ogyMCYlSf7FX4hx+CpRVNxLP/e2XYSPSN7cPWDkF8Iqp+AwK2T2OGARMOc
	 yeISXHChXnyJ+RFDqLZNRKSm0e481Dal6JnWarsl5RWLVYiQuu2wKa4g/Aj46/Bznl7gW
	 9o9sifFS7kSK/BKWTgAgJxuhY/AaxdkkpOnF1u3+uJ6kiyKPIjLD5Z4NwBJsMlDZxSXCD
	 2hOp9vGYqOGuz7gmfWjmU7MdXsJjk6h7vhEb6ls2swRZVfinfsjGThDQZT624LMPv4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FK+0+NfE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.46
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010046.outbound.protection.outlook.com [52.101.61.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23674606A6A6
	for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 09:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23674606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FK+0+NfE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D4BrZPM+hvIJ6IgEFbklaoVC8ywuIHs6h6OpuFVanQIwFER7CCt5kYy6b3VzmVQOJUOtyLUPfXjAshT6kwFGQwCRoszyIgglubBvleUDGX5hxkYxWajWGhFl+joxt5LCfDDRjPC+/D1NDzF5KT7KoBEJD3bg4DR6YaXSrd9sob63CO0QeKCq/WParOaXney9ow3f1hSzHwLP3kg4LOVaI84k0PhhpWGySNYoQ3wvwYghqIXoZFf+f4FYYbMR0jlx68FVOinDnjY/pJbgNZ/RWlVYf9bvfYwDpYadbaxXVwE5V3bLCXwfYBe/xnMAjh0Q9+8NnWJFQZYcefzrNWLphA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6hr446joEFBlPq6q4UFiN6kmlbtXlt7jzYzXMNkEwjY=;
 b=Zdl/Lq+XIIUtQJsriMvnY/hZefpmim3dOvJmlIUfqJBbyJcFtf9GWrZX/UyKulgeSwOy7N8h+TSoo2CclP9wW9BXT2I9T54JxXkl2SdHXooPxgc88Ds5R1ZOMsi4s6Y7SS3qY7AL+p4lgOH6zcqjtVd96BEyuVpaojVPeM1db6XbPW4e1IbMzjchkT/TDTMfvH7JxC0kUDfbKCjh9nVf8qGD+/RSyjHCOMirisCLCvAurKr45ZsjjYD/jA8qEX8RWoFzE8mynU66IJcP88CxAxBv5+MioN3wIYLeMMUOV2tYLTPaIw40F1tiKFVo55KJjsC7IvY7zydLDVV2FBYjSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6hr446joEFBlPq6q4UFiN6kmlbtXlt7jzYzXMNkEwjY=;
 b=FK+0+NfEDldxu9F1+dB5qFoTjql4TsSaKVlH7hQPzrqzgdN2ZGqkfSQKWzC4viU+ITK4+wuguFLjJoEl7wba2CssbpBF7Q/AJPhbZl4p6Ji3o2tCKvkvGnSG7jp0EbVBj6CWk31xRltFeinqjxrA+biV/Dtn/Wuju23JPzOU5/A=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS4PR12MB740486.namprd12.prod.outlook.com (2603:10b6:8:4be::21)
 by BY5PR12MB4324.namprd12.prod.outlook.com (2603:10b6:a03:209::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 09:16:57 +0000
Received: from DS4PR12MB740486.namprd12.prod.outlook.com
 ([fe80::7c61:8be6:5f57:543]) by DS4PR12MB740486.namprd12.prod.outlook.com
 ([fe80::7c61:8be6:5f57:543%2]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 09:16:56 +0000
Message-ID: <07804812-02c7-4ca5-9e16-a3119c5d1848@amd.com>
Date: Tue, 15 Dec 2026 14:46:45 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v4 6/8] net: xilinx: tsn: add the endpoint RX
 data path
To: netdev-bot+sashiko@kernel.org, srinivas.neeli@amd.com
Cc: nagadheeraj.rottela@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, richardcochran@gmail.com, michal.simek@amd.com,
 bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org,
 edumazet@kernel.org, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rt-devel@lists.linux.dev, git@amd.com, neelisrinivas18@gmail.com
References: <20261113-patches_v2_external-v4-6-56bb26f042a4@amd.com>
 <179492128674.3136.6421836248333363912@kernel.org>
Content-Language: en-US
From: "Neeli, Srinivas" <srneeli@amd.com>
In-Reply-To: <179492128674.3136.6421836248333363912@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0004.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:174::6) To DS4PR12MB740486.namprd12.prod.outlook.com
 (2603:10b6:8:4be::21)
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
X-MS-TrafficTypeDiagnostic: DS4PR12MB740486:EE_|BY5PR12MB4324:EE_
X-MS-Office365-Filtering-Correlation-Id: 949967e6-e05e-4231-85c3-08df5a8c2a98
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|4143699003|5023799004|11063799006|261009223027099003|261021121427099003|261021123027099003|3023799007|261102123227099003|22082099003|18002099003|56012099006|261026140227099003|261022105027099003|261022113327099003|261026121527099003|261028144727099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	o+y4/21akPm+mgPeiFYoqs26rfelXq0dqPHLqX9Ib+g5Hu5//cMjV70pz2eFDDlN3poo6MRldBB1LmN26t3INMGWHUBskVe1KUfB16Ct6WIfhZBFbtLgoh/RU6zvrfYkAnAFrH+x6KDznTDPTTOFTc1NCB+AFPdG7hjcnXd6foj02gAHoccettv7kp5+MBcikjhz+dHkjfBxhCa5bjTiKxRQtXmzeZg5mGKhKQx4m9XDtj9fWEeEz8efh43SS1H4eNmma6tzubr/O74Qz9lF/BMdEfLkBcLOd5cZxEASysg4D7Snl6MfIHRW1/jOauXtzg9n5FYaDeoOOuJkoc8Y/buUGx4H5KMqb7AXDOeZrJnshl3OU+jCOuuEoPpCj7B/2bv7VtOxcxXiweb5eKSIVXTO/w4xSso5vq2zBL8foMYSqxB4veYrPo+WUNk8Y3i6jGVcn3R3cUrSFl/gz2IPyPqd9iSZO6FPFaVjdOeokSfACHCJoeXnrOH1kL1Q3lUYT1DuSsDvClkCVrYP3+jvXsjompNS6X5B6i/6ALRdUM+rQzk+iQzu6w8BiRzlhCNDluKhyTgMQUJzRGRU4cvJOgmi/MEyQ0+dQdDJBdg8pw/BCXV/BSI5bOX5Qr5OA2l+HCCZkrecj4k1e7Acr/dssI3kL+XhglX4U6B3vSS32o8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR12MB740486.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(4143699003)(5023799004)(11063799006)(261009223027099003)(261021121427099003)(261021123027099003)(3023799007)(261102123227099003)(22082099003)(18002099003)(56012099006)(261026140227099003)(261022105027099003)(261022113327099003)(261026121527099003)(261028144727099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cnNUUnlGZjBBOUh5dFEza2J1SHU3aDJpTStEMEtUMjU2bjBSbS9ETldoK1JF?=
 =?utf-8?B?S1R3ZUREWlJVcHpsV1NiVm9XVkszbHNSU3JhcVFZRlBwdFE3bXppUzdVN1o1?=
 =?utf-8?B?VmNHdG42c0dUUXBoYzdJbDZnS2t6ZUFNSlJSV1Z5RG5kRGtTUFZzcDNZSzhN?=
 =?utf-8?B?dVFZd29BVGpGaHBibWVYUzI2U2FRZVcxMnBKaWh0K096S2c3QXhibm5pRTJl?=
 =?utf-8?B?NndHWFFIUkRPVVRjTVY2bXkvYjVYdFR4RzZjR0VpaWplOERpb2NQOUdtMTA5?=
 =?utf-8?B?VzV1RGtSNFcwSTZ0UlpaVmV4L3I3YWFDa2ovWHJIWE1kWFkwSk5UeEo2ZHh5?=
 =?utf-8?B?d29Ka3ltQUdTSkQ1VDJxb05KZjQ3WHVWQ0FoNGdUalIrcWVoL3BaVHd4ZHZW?=
 =?utf-8?B?UU00dlJCOVhzRW9sdmtVQm05ZHJjYnhPQVAyZzhBcCtpb0RrbUpwdEtucVVB?=
 =?utf-8?B?RjBERWxKSlN5ZFk4ZXNRMC83enRlTTNYTnI0ck1FWW00dkgxa1Y4MUF4bkF3?=
 =?utf-8?B?eHBpYS9VUnJuRkxncG9NZ1Z3ZDlSVFNKSFlielBSNkp2djRIQ3pBQ296SHBZ?=
 =?utf-8?B?SWtGeHN5SGZNM2xzRmJ2OTk3dVN5dFVhQ0Z5VVZ2VHZEaVk5WGNCeHpPRG1Y?=
 =?utf-8?B?cVo3MjVDSGJXVnk3OTlzbVZRNmN3WFRDdExWaldMdTZTTHY5dzJVRXAxRzZ2?=
 =?utf-8?B?VlZNT3kycmhmVFhiL3ZFTXJSK0MwWXl2K2I4K2QvOWkyM3BXSkQ0Y2Q5T2RS?=
 =?utf-8?B?VVRncXByREpJOFhkaUJ2WWw3b0tucFRPVmxnU2pnc1o4bVRoZzRxZ0VxcHp1?=
 =?utf-8?B?TXpydVVyL0VsUy9pZjZPVlJROFJqVjgwVHV0MEgvTDlMcFYyVC9zYndmUjFk?=
 =?utf-8?B?MFUzNk9Dd0ZrMUV2TDJFNjB5NTg5cjB0UUtTTXl2d1ZEcERGa0c5blU4TWxX?=
 =?utf-8?B?R2hNZFE1TkdLWGdSR0ljRE4vZnM4S0VXSFdKakZPaHRYL2U4b2hvbWxiV0tz?=
 =?utf-8?B?ZWRRT2Fxb1BoS2E3dFZNLzVNMVV5R25TYkhTanpxa2ZublhTcHhxZ1FsaVZv?=
 =?utf-8?B?VW5WU0Z6MFRNWFJ4L3FwanQ3K0x5ekcwUFcwRTlYby9ialRYM1dQa1EwWFlE?=
 =?utf-8?B?N3pqeXF4em54OUFTU0VPOTQrRVhIVXcxZGdlQVh0TVRjdnZ5Yzd6cC9aM0xG?=
 =?utf-8?B?OHBmT3pQQzBWMTNzUFpIakRPdjRvV1NuUTc1OHJ4MU9mRW4zNi83WnI3S2g0?=
 =?utf-8?B?Q1N0RU5sSTg1dnRBcUpvTkp2WjlXamFMaGhOejhxY0xIQk9jSy9LSGUrbEtB?=
 =?utf-8?B?eFcvNWVNWmsyZlJlVTdZT0JFOWZMTW10Zllvd0c2ZkF3c1pVTHVmMzQvNldK?=
 =?utf-8?B?Q3VZbWVONVdiK0FVMzFrZUthSStzdWRyTEJqRmwxUzZrb1lySU5LVFR1OXVL?=
 =?utf-8?B?VTVCOW9lNUZ3bzYzYzlrQm1ablVuWk85K1BJUStiMEJhdmpUL0o5OWZZa0xI?=
 =?utf-8?B?Nkw2RjZkb3ZNa3BUcHN5RGUxRnVhZDFCckp3NWEraUxmWjBIckVWdUFDSml6?=
 =?utf-8?B?Q2E4bFhrTUVQUFdlN3ViYUF2VDJXV2Z2eVBVa1k0R2JCZGk1ZUJlL0JnbTYw?=
 =?utf-8?B?QUJyQlNKUTlsZkpUK096OTlXUmpwMzVOVUR5YXdKRXlvMFZWbHNMZExRQXBa?=
 =?utf-8?B?ejd0NFB2cWRrWGhobytRcHZ3T2RsNzU5b2x1QVg3c2VZdzNEWmtxcG5WRkJT?=
 =?utf-8?B?WmtsTWMzQVNHNXFWNzM0UmJMeG1CN0sxMmI3T1VlTXBtaHJzbitEejF3WlF6?=
 =?utf-8?B?VXN2dWozdzh1ME5mMUV5djJuZHFLazJGYmphb2JpaUc0OUpIT0NSdkxHWGNG?=
 =?utf-8?B?VzNwaC96S0ZWZGFnaXFVMG00Uk5LSVpKeEpkWEtEU0dEUk0zelA1bElZSTdP?=
 =?utf-8?B?MGNTbDhPNCsrem5kYk9EVS9obEJVWG8xMitKeVIwdUpqaUYyR1VwZFd1UVFU?=
 =?utf-8?B?RDV3OWVva3FpNmNvM2dyd0JjOU1QenZqQWxNa21aUS9meXdiNG5ITjRTTjBO?=
 =?utf-8?B?QzNNRnNmNHF4cENEUGJ3b3pwTWRzQ3BlY2o3Ylg4dkRnbjNtTjJOUms2Z0ZM?=
 =?utf-8?B?OXpYbytXa2JCWmEzdHVqZS9UdWJLQjA3WE1PcXVLYXE4cGtjVjkwZW1VTHh4?=
 =?utf-8?B?WnpSRWFIUHJvbWMycmxmQklSRDMwL1laZzZOSVZIZ0ZCWnJod0ZNUTdrYWwr?=
 =?utf-8?B?UHc4UUNQeXQxNk8wd2UreDU4bXg5RHVUQnhGR3dLQmNzNHpDYXhNTHVzZU1Y?=
 =?utf-8?Q?doxgp7hPPqa8wEd4kq?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 949967e6-e05e-4231-85c3-08df5a8c2a98
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB740486.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:16:56.7399
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /U3xk9qf9RfiTHtPwp2WJ3EVpjpPBaHvZLKQCDrq6Gg/CCI/rti+bl3YiIexM2T0
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4324

Hi bot,

On 11/17/2026 6:44 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
>
> Critical: 0 · High: 0 · Medium: 2 · Low: 2
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [Medium] In drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c,
>    ep_dma_rx_cb() gets the MCDMA S2MM metadata block (metadata[0] = S2MM…
> - [Medium] net: xilinx: tsn: RX stall from MCDMA IRQ coalescing in
>    ep_rx_refill()
> - [Low] The RX path needs the dmaengine provider to support
>    DESC_METADATA_ENGINE, and nothing checks for it.
> - [Low] The commit message says that refilling from the completion
>    callback "keeps the ring full without a separate refill worker".
>
> --
>
> net: xilinx: tsn: add the endpoint RX data path
>
> This commit adds the RX data path for the Xilinx TSN endpoint driver. RX
> buffers are posted to every MCDMA RX channel on open and reaped from the
> dmaengine completion callback, which passes MAC1/MAC2 frames up the stack
> with __netif_rx() and refills the ring. A per-channel lock and a closing
> flag keep the refill from racing with teardown.
>
>> Refill each slot from the completion callback unless the interface is
>> closing, which keeps the ring full without a separate refill worker.
> [Severity: Low]
> Is this description accurate? The patch also adds rx_refill_timer.
> ep_rx_refill() arms it with mod_timer() when a refill leaves the ring
> empty. ep_rx_refill_timer() then submits descriptors from timer softirq
> context.
>
> The commit body never introduces the timer or says when it is armed. The
> teardown paragraph mentions "the timer" as if it had already been
> described.
>
> The timer is only explained in the v2 changelog below the '---', which is
> dropped when the patch is applied. Could the commit message describe the
> timer-based retry after an allocation failure?
>
>> diff --git a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
>> index 52d2da04a5d88..f179062c7d148 100644
>> --- a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
>> +++ b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
> [ ... ]
>
>> @@ -113,6 +136,181 @@ ep_get_desc(struct xlnx_tsn_ep_dma_chan *xchan, int idx)
> [ ... ]
>
>> +static void ep_dma_rx_cb(void *data, const struct dmaengine_result *result)
>> +{
> [ ... ]
>
>> +	/* MCDMA metadata: [0] = status, [1] = sideband (TID/TDEST/TUSER), [2..] = app */
>> +	tuser = metadata[1] & TSN_TUSER_MASK;
>> +	rx_len = ep->max_frm_size - result->residue;
> [Severity: Medium]
> Should metadata[0] be checked here too? The comment says it holds the S2MM
> BD status. Only the sideband word in metadata[1] is read, so the
> RXSOF/RXEOF bits are never checked.
>
> ep_rx_submit_desc() posts each RX slot as a single buffer of
> ep->max_frm_size (TSN_MAX_VLAN_FRAME_SIZE, 1522) bytes:
>
>      sg_dma_len(skbuf_dma->sgl) = ep->max_frm_size;
>
> If a frame longer than that reaches the S2MM channel, the MCDMA continues
> it into the next BD. That BD completes as a separate dmaengine descriptor.
>
> On the provider side, xilinx_dma_complete_descriptor() only tests the
> Cmplt bit and copies the channel-wide chan->err into desc->err. So
> result->result is DMA_TRANS_NOERROR for both parts. That gives two cases:
>
>    - The head BD has residue 0, so rx_len is 1522. It passes the length
>      check and goes up the stack truncated.
>    - The tail BD starts mid-payload. If rx_len >= ETH_HLEN and its sideband
>      carries port_id 1 or 2, eth_type_trans() reads sender-controlled
>      payload bytes as the MAC header, and then __netif_rx() delivers it.
>
> Could a remote sender use this to inject an L2 frame built from the payload
> of an oversized outer frame? That frame would be credited to the port_id
> of a BD that is not the start of the packet.
>
> The driver has no ndo_change_mtu, and nothing in the tree sets the
> MAC/switch maximum frame size. So what stops a frame over 1522 bytes (QinQ,
> or an 802.1CB R-TAG plus VLAN) from reaching the DMA? This depends on
> hardware behaviour that can't be confirmed from the tree.
>
> The commit message also says:
>
>      Drop and count frames with bad descriptor status, an invalid length or
>      no metadata pointer.
>
> However, the only status check is result->result. That is the channel-level
> error, not the per-BD status word.
>
> The later patch "net: xilinx: tsn: deliver endpoint RX frames to DSA user
> ports" uses this same port_id to pick the DSA user port. So the issue is
> still there at the end of the series.
>
> [ ... ]
   Thanks. I agree that a frame longer than the RX buffer would continue
   into the next descriptor, and that the driver should drop both parts
   instead of delivering them as separate frames. The designs this driver
   supports are built with the MAC maximum frame size matching the MTU,
   so the hardware does not pass a frame larger than the RX buffer to the
   DMA, and this case does not occur as long as the two limits are kept
   the same. We will address the per-descriptor status handling, together
   with the MCDMA error reporting, in the separate MCDMA dmaengine series

Thanks
Neeli Srinivas

pw-bot: cr
>
>> @@ -306,9 +524,19 @@ static int ep_init_dmaengine(struct xlnx_tsn_ep *ep)
>>   		rx_allocated++;
>>   	}
>>   
>> +	for (i = 0; i < ep->num_rx_queues; i++) {
>> +		if (!ep_rx_refill(ep->rx_chans[i], false)) {
>> +			dev_err(ep->dev, "RX channel %d: no descriptors armed\n",
>> +				i);
>> +			ret = -ENOMEM;
>> +			goto err_free_chans;
>> +		}
>> +	}
>> +
>>   	return 0;
> [Severity: Low]
> Should ep_init_dmaengine() check that the RX channels support
> DESC_METADATA_ENGINE before arming them?
>
> xilinx_dma_probe() only sets DESC_METADATA_ENGINE when the DMA node has the
> optional xlnx,axistream-connected property:
>
>      if (xdev->has_axistream_connected)
>          xdev->common.desc_metadata_modes = DESC_METADATA_ENGINE;
>
> Without that property, desc_check_and_set_metadata_mode() returns
> -ENOTSUPP. Then dmaengine_desc_get_metadata_ptr() in ep_dma_rx_cb() fails
> for every descriptor, so every frame is dropped and counted in rx_errors.
>
> ep_rx_refill() still returns true in this case, so ndo_open() succeeds.
> The only sign of the problem is a rate-limited "Failed to get RX metadata
> pointer" warning.
>
> Would it be worth adding a dmaengine_is_metadata_mode_supported() check at
> open or probe time? The new xlnx,tsn-endpoint-ethernet-mac.yaml binding
> also doesn't say that the MCDMA node needs this property.
>
> [ ... ]
>
>> @@ -113,6 +136,181 @@ ep_get_desc(struct xlnx_tsn_ep_dma_chan *xchan, int idx)
>>   	return xchan->skb_ring[idx];
>>   }
>>   
>> +static void ep_dma_rx_cb(void *data, const struct dmaengine_result *result);
>> +
>> +static int ep_rx_submit_desc(struct xlnx_tsn_ep_dma_chan *xchan)
>> +{
>> +	struct dma_async_tx_descriptor *dma_rx_desc;
>> +	struct skbuf_dma_descriptor *skbuf_dma;
>> +	struct xlnx_tsn_ep *ep = xchan->ep;
>> +	struct sk_buff *skb;
>> +	dma_cookie_t cookie;
>> +	dma_addr_t addr;
>> +
>> +	skbuf_dma = ep_get_desc(xchan, xchan->ring_head & (xchan->ring_size - 1));
>> +	if (!skbuf_dma)
>> +		return -ENOSPC;
>> +
>> +	skb = dev_alloc_skb(ep->max_frm_size);
>> +	if (!skb)
>> +		return -ENOMEM;
>> +
>> +	sg_init_table(skbuf_dma->sgl, 1);
>> +	addr = dma_map_single(xchan->dma_dev, skb->data, ep->max_frm_size,
>> +			      DMA_FROM_DEVICE);
>> +	if (unlikely(dma_mapping_error(xchan->dma_dev, addr))) {
>> +		if (net_ratelimit())
>> +			dev_warn(ep->dev, "DMA mapping error on RX submit\n");
>> +
>> +		goto err_free_skb;
>> +	}
>> +	sg_dma_address(skbuf_dma->sgl) = addr;
>> +	sg_dma_len(skbuf_dma->sgl) = ep->max_frm_size;
>> +	dma_rx_desc = dmaengine_prep_slave_sg(xchan->chan, skbuf_dma->sgl,
>> +					      1, DMA_DEV_TO_MEM,
>> +					      DMA_PREP_INTERRUPT);
>> +	if (!dma_rx_desc)
>> +		goto err_unmap_skb;
>> +
>> +	skbuf_dma->dma_address = sg_dma_address(skbuf_dma->sgl);
>> +	skbuf_dma->desc = dma_rx_desc;
>> +	dma_rx_desc->callback_param = xchan;
>> +	dma_rx_desc->callback_result = ep_dma_rx_cb;
>> +
>> +	skbuf_dma->skb = skb;
>> +	cookie = dmaengine_submit(dma_rx_desc);
>> +	if (dma_submit_error(cookie)) {
>> +		skbuf_dma->skb = NULL;
>> +		goto err_unmap_skb;
>> +	}
>> +	xchan->ring_head++;
>> +
>> +	return 0;
>> +
>> +err_unmap_skb:
>> +	dma_unmap_single(xchan->dma_dev, addr, ep->max_frm_size, DMA_FROM_DEVICE);
>> +err_free_skb:
>> +	dev_kfree_skb(skb);
>> +	return -ENOMEM;
>> +}
>> +
>> +static bool ep_rx_refill(struct xlnx_tsn_ep_dma_chan *xchan, bool arm_timer)
>> +{
>> +	int avail, i;
>> +
>> +	scoped_guard(spinlock_bh, &xchan->rx_lock) {
>> +		if (READ_ONCE(xchan->ep->closing))
>> +			return false;
>> +
>> +		avail = CIRC_SPACE(xchan->ring_head, READ_ONCE(xchan->ring_tail),
>> +				   xchan->ring_size);
>> +		for (i = 0; i < avail; i++) {
>> +			if (ep_rx_submit_desc(xchan))
>> +				break;
>> +		}
>> +		dma_async_issue_pending(xchan->chan);
>> +
>> +		if (i > 0 || xchan->ring_head != READ_ONCE(xchan->ring_tail))
>> +			return true;
>> +
>> +		if (arm_timer)
>> +			mod_timer(&xchan->rx_refill_timer,
>> +				  jiffies + EP_RX_REFILL_RETRY);
>> +	}
>> +
>> +	return false;
>> +}
>> +
>> +static void ep_rx_refill_timer(struct timer_list *t)
>> +{
>> +	struct xlnx_tsn_ep_dma_chan *xchan = timer_container_of(xchan, t,
>> +							       rx_refill_timer);
>> +
>> +	ep_rx_refill(xchan, true);
>> +}
>> +
>> +static void ep_dma_rx_cb(void *data, const struct dmaengine_result *result)
>> +{
>> +	struct xlnx_tsn_ep_dma_chan *xchan = data;
>> +	struct skbuf_dma_descriptor *skbuf_dma;
>> +	size_t meta_len, meta_max_len, rx_len;
>> +	struct xlnx_tsn_ep *ep = xchan->ep;
>> +	struct net_device *ndev = ep->ndev;
>> +	struct sk_buff *skb;
>> +	u32 port_id, tuser;
>> +	u32 *metadata;
>> +
>> +	skbuf_dma = ep_get_desc(xchan, xchan->ring_tail & (xchan->ring_size - 1));
>> +	WRITE_ONCE(xchan->ring_tail, xchan->ring_tail + 1);
>> +	skb = skbuf_dma->skb;
>> +	skbuf_dma->skb = NULL;
>> +
>> +	dma_unmap_single(xchan->dma_dev, skbuf_dma->dma_address,
>> +			 ep->max_frm_size, DMA_FROM_DEVICE);
>> +
>> +	if (result->result != DMA_TRANS_NOERROR) {
>> +		if (net_ratelimit())
>> +			dev_warn(ep->dev, "RX DMA transfer error %d\n",
>> +				 result->result);
>> +
>> +		dev_kfree_skb_any(skb);
>> +		DEV_STATS_INC(ndev, rx_dropped);
>> +		DEV_STATS_INC(ndev, rx_errors);
>> +		goto submit_new;
>> +	}
>> +
>> +	metadata = dmaengine_desc_get_metadata_ptr(skbuf_dma->desc,
>> +						   &meta_len,
>> +						   &meta_max_len);
>> +	if (IS_ERR_OR_NULL(metadata)) {
>> +		if (net_ratelimit())
>> +			dev_warn(ep->dev, "Failed to get RX metadata pointer\n");
>> +
>> +		dev_kfree_skb_any(skb);
>> +		DEV_STATS_INC(ndev, rx_dropped);
>> +		DEV_STATS_INC(ndev, rx_errors);
>> +		goto submit_new;
>> +	}
>> +
>> +	/* MCDMA metadata: [0] = status, [1] = sideband (TID/TDEST/TUSER), [2..] = app */
>> +	tuser = metadata[1] & TSN_TUSER_MASK;
>> +	rx_len = ep->max_frm_size - result->residue;
>> +
>> +	if (rx_len > ep->max_frm_size || rx_len < ETH_HLEN) {
>> +		if (net_ratelimit())
>> +			dev_warn(ep->dev, "Invalid RX length %zu (max=%u, min=%u)\n",
>> +				 rx_len, ep->max_frm_size, ETH_HLEN);
>> +
>> +		dev_kfree_skb_any(skb);
>> +		DEV_STATS_INC(ndev, rx_dropped);
>> +		DEV_STATS_INC(ndev, rx_errors);
>> +		goto submit_new;
>> +	}
>> +
>> +	port_id = FIELD_GET(TSN_TUSER_PORT_ID_MASK, tuser);
>> +	if (port_id != TSN_TUSER_PORT_MAC1 && port_id != TSN_TUSER_PORT_MAC2) {
>> +		dev_dbg_ratelimited(ep->dev,
>> +				    "RX dropping unexpected TUSER port_id=%u\n",
>> +				    port_id);
>> +
>> +		dev_kfree_skb_any(skb);
>> +		DEV_STATS_INC(ndev, rx_dropped);
>> +		goto submit_new;
>> +	}
>> +
>> +	skb_put(skb, rx_len);
>> +	skb->dev = ndev;
>> +	skb->protocol = eth_type_trans(skb, ndev);
>> +	skb_checksum_none_assert(skb);
>> +	__netif_rx(skb);
>> +
>> +	DEV_STATS_INC(ndev, rx_packets);
>> +	DEV_STATS_ADD(ndev, rx_bytes, rx_len);
>> +
>> +submit_new:
>> +	ep_rx_refill(xchan, true);
>> +}
>> +
>>   static netdev_tx_t ep_start_xmit(struct sk_buff *skb, struct net_device *ndev)
>>   {
>>   	dev_kfree_skb_any(skb);
> [Severity: Medium]
> Can this leave received frames stranded when RX traffic is sparse?
>
> ep_rx_refill() queues up to avail descriptors with ep_rx_submit_desc()
> and then calls dma_async_issue_pending() once for the whole batch. On
> the provider side, xilinx_mcdma_start_transfer() sets the channel IRQ
> coalescing threshold in XILINX_MCDMA_CHAN_CR_OFFSET(chan->tdest) to
> chan->desc_pendingcount whenever that count is at most
> XILINX_MCDMA_COALESCE_MAX (24).
>
> A refill that queues between 2 and 24 descriptors therefore sets the
> threshold to that batch size. That happens when several RX
> completions are reaped before the next refill runs. It also happens
> when dev_alloc_skb() or dmaengine_prep_slave_sg() fails partway
> through a batch and a later refill tops up the rest.
>
> Batches larger than 24 skip the reprogramming. The initial fill of a
> 128-entry ring is one example. In that case a threshold left over
> from an earlier small batch stays in the control register.
>
> With a threshold of N > 1, the MCDMA only raises the IOC interrupt
> after N frames have completed. xilinx_mcdma_irq_handler() only logs
> XILINX_MCDMA_IRQ_DELAY_MASK and does not call
> xilinx_dma_complete_descriptor(). No delay timeout appears to be
> programmed either.
>
> If fewer than N frames arrive, they sit in the RX buffers and
> ep_dma_rx_cb() does not run for them until enough further traffic
> arrives.
>
> The refill timer does not cover this case. ep_rx_refill() returns
> true because descriptors are still outstanding, so rx_refill_timer is
> never armed.
>
> Much of the traffic on a TSN endpoint is low rate: ARP, PTP and other
> control frames. That can mean unbounded RX latency or a queue that
> looks stalled.
>
> Should ep_rx_refill() issue pending after each submitted descriptor?
> Or does the fix belong in xilinx_dma, for example by completing
> descriptors on the delay interrupt or programming the coalesce delay
> timer? This depends on how the MCDMA coalescing behaves, so could you
> confirm what the hardware does here?
>

