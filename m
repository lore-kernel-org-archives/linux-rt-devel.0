Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797327620;
	b=J0U5l+FmGwf7GBNYGiD2hMrZD6xLd0N0uPS2IiNhlNc0SF3REXmBKZjTQJUG270tLAcY
	 ZNxW5Ax/a+K9K32iNSVl1B/e3RMlZxPmsjyvg75UrHMpDODIOrsC96k56ccZrbfewsXlo
	 G+FeNszu7dSgzXVOBn1R4G9nQpBci363U8b8fbULqzjqZrWoce5JVQIrBrq5W7Jczg5xa
	 lWfP+f3c+DSv70E0ZD5qrt+26q1dGn3J1i1hzo0U8OTVb8k9fX18KZrgp2fZRK+zE2jAX
	 9KrSejInUrs3thxVJJA/RthsMvC3CgwmgGpymYK39bXUFXaXVbqJKNQ6Dyw227oXCbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327620;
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
	bh=t+pXX75RfPoqHCOgDebB9Q8v3ftGQB+L7ZVkchNr5fo=;
	b=ycshS7Usm5EJ3rmmBI2x5ewYeB4jKb5QCF5Fo16bV0HPtMrjqAaHqvf4Aea8LvRrcqFI
	 XgicWbs+RDNewRN4NMvICbGqs+CTPTnVs5aa9eOBgWQuifwypo6GqfHXFYJMk0PWFzDOj
	 HWGUdm2CTpqH1aRJ7ffsY8JnwfO473K0hnpLbvJPjOxeDom/1m2nJVEXcWBrJmajlqRjK
	 VHYZyEdx6+mgpakHpC+cSJT3Je/0t1dxrZClPVZHclxdVvqYQwZpukLUld/FICDCIdG8p
	 EfVMxOsU5+hBQcuO31Qo2NiByiVZqJBVPgKICzWjBBXZkIFgH6n6S3fi2XhymtQe+0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NcUTzQhD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.36
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013036.outbound.protection.outlook.com [40.93.196.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F166606A31F
	for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 09:40:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F166606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NcUTzQhD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ysCljEVsDF6Dd6Igp2Z5c/e577SlWtLyVsVpPd15+H9nHZkZB53S92J/Dxk0vcURCsIMAB9qBZ+BjzQPzp6gMaUOHRH4zMrQWlXao67UnzkBT/PGs1zn5UUrdRTow2xrTmrFH+CEDtquAB1rZwakljEc2waysbTbvDaNWkr9TkPRKj5RKbZfxbJRgskfxKsyh4UynQS6Ur/kPfk7BcgEASzSjE9TzmR6uwya91gQ5ZTQECm/hfzqdnjv1U37/2jBOwRcqNTpurHRAy9Lrd+C31Mn7R1/QqBKDXdxbgpm4uQrvgypjpFigG73A0DRVmm6kvc/ZoySjtrldusIyMEJcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t+pXX75RfPoqHCOgDebB9Q8v3ftGQB+L7ZVkchNr5fo=;
 b=QoBh6Unrv6pEGyzkOxylJXJibjsxU8QDeUR1vlOje+urvnnYgZmWqIvOhGyyEi70srqFAhfbSixUo9oUd7URK4nDFL2x/D+ZjHmW5hYOcWnhLzfySMEo+ouReAKoQp56vleQo8fw2Y0BX7W7OrLZAKb/v35/hOM5NtUqRp30roYRJhYMMf79QQH/jlSAQy4O/gB7BYhSDD5Vf8OqSnpSAwazFoF8TapzXiarriKRbK/wbOevOTyWcREhifORyvrBmvXbn6Ws+/GI6Zhhm/iDmlzyORkthpuuT5WXQUhMYY4VCfmIQwbzyQZVLZ8IuOMmFbGhpmmT1VoiX1biPqwZag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t+pXX75RfPoqHCOgDebB9Q8v3ftGQB+L7ZVkchNr5fo=;
 b=NcUTzQhD+qvufz04oA025L38nqDzCrS+RA8J7uoSQwfNLalAPV8d9RjGKZkYQylQSiSDlF6hkTZtyRjpGImz6jNIdz5zOkd/9a0tXqtAWuoI3WzIUqw4Mjrlu4tU7pX39QZQmMfSIQE28rSbuoXBibH8VWgC0TnC5QAZUIwkf2s=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS4PR12MB740486.namprd12.prod.outlook.com (2603:10b6:8:4be::21)
 by CH4PR12MB840224.namprd12.prod.outlook.com (2603:10b6:610:51a::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 09:40:11 +0000
Received: from DS4PR12MB740486.namprd12.prod.outlook.com
 ([fe80::7c61:8be6:5f57:543]) by DS4PR12MB740486.namprd12.prod.outlook.com
 ([fe80::7c61:8be6:5f57:543%2]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 09:40:10 +0000
Message-ID: <0703e3e2-e20f-4eb4-83cd-70fc2cd7e7a7@amd.com>
Date: Tue, 15 Dec 2026 15:10:00 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v4 7/8] net: xilinx: tsn: add the endpoint TX
 data path
To: netdev-bot+sashiko@kernel.org, srinivas.neeli@amd.com
Cc: nagadheeraj.rottela@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, richardcochran@gmail.com, michal.simek@amd.com,
 bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org,
 edumazet@kernel.org, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rt-devel@lists.linux.dev, git@amd.com, neelisrinivas18@gmail.com
References: <20261113-patches_v2_external-v4-7-56bb26f042a4@amd.com>
 <179492128844.3136.901676801121295751@kernel.org>
Content-Language: en-US
From: "Neeli, Srinivas" <srneeli@amd.com>
In-Reply-To: <179492128844.3136.901676801121295751@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0104.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1d1::13) To DS4PR12MB740486.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PR12MB740486:EE_|CH4PR12MB840224:EE_
X-MS-Office365-Filtering-Correlation-Id: 8239c90e-8c78-4390-e1d1-08df5a8f6990
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|5023799004|56012099006|11063799006|4143699003|261009223027099003|3023799007|13003099007|18002099003|22082099003|261022075727099003|261022105027099003|261026121527099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	9ueTW5aRNhAw7bcY99qGZECplnnoNhSFu++D+yk8NvifomGJmbB+Y0ji9u4TTc+iydgwflsZ3WxyBUrBtG8FehNBt/EdHnjZ68FT7Z0fwRLheAOfq75iy2fqAPXEd9cLXVqdIUMG/c/kUT8F2TN/ULGK+8oZ47XcyjMsPNz13L01D86fs1W4rfbYyDPzOD6gcHJsK05eSQwzoX/b+A2L/MTiftG8KkHL0JuBtoA1FU6kFnk5dMVMMH21ezTStu8iElE9ePeRsQkdFKwydGpVEn6d2vZOniqNf+2kn9w9yNtM8ydJRciTOTvhYkRlHgi5RCm66CTgSKlY5rDqIYWblBeHffZFbVWDwrLOpLuy/PxoYOAR/obiiO71SWZX4BqITPp5aK13vQEbEtreCv3KCkVgLBHdRGu58H4zobdeIVwlQdYChv9lFC27AguutnYL8dnzpxYam3mKzK477qeAE3cVzJJbpk7cBbxTualSVReZautkrlU45FJyfGhw4S6Cz/E1BKprsVxdCXd0cis4k78tvchFz9f/mF2b2pUUkgDkDN3x/kvCvvO8xAVtApY10/nBOTjE5T6j66DWQKzA4EF6aymTa1Adk0GSOUR5/xd62Evk1Ea2sAOXwKIUMSvT
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR12MB740486.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(5023799004)(56012099006)(11063799006)(4143699003)(261009223027099003)(3023799007)(13003099007)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261026121527099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MTIreFJHNjFMcGw5OGZDUUxKRjRRV1B3eHRUNjlBVm9uV3h2NWJKKy85SXBT?=
 =?utf-8?B?MFJOUE13NzZDRGFKTHFOanAvL3JmSWhGelFVQUVOVUpDRjFBblNrT2RhTzJ1?=
 =?utf-8?B?SWlTSGNvYmdHaGovcGJWOUt3blRCbkVRRGQ1Y0taK3h4a0JpK0pwL0JFNFNL?=
 =?utf-8?B?SnJHcndBM3h4dEYwczVnRWorVDJsTGVlcHNScmdiMmsvdFAzUkRsdS9DMXRj?=
 =?utf-8?B?dVRBRWNqa1hNK2JsQlE0YjVBZGNoNEdUUmtEZzVxYXpPSEFPNitIUm95RExw?=
 =?utf-8?B?VkI1ZGdwWnNRdUhGOEpKU1RMTHlTV2VvNTl3RGMzY0ZXQlEydlVwZkN3c2xK?=
 =?utf-8?B?WmJvNkIyOW5LQ0NOSTZ5TExJcnlIZlM4MFllWjNvaVBKRUtMUWZOcnBabzFi?=
 =?utf-8?B?b3BnamMvZjUxZ040M3pWRk5Lcy85Y1pOTUQweGgvVlN0VlFoSXF1U2gzcnp3?=
 =?utf-8?B?bTh5MzJrYjJncUd4UTlmSHhTYlRXcnUxd3BiMTNFZW5CaFhabDJhMXc0cWFZ?=
 =?utf-8?B?ZnBUTVJFTS9Nd00yalNmOHo3VTJuTE02VDRhMzhZeER5bm5IT2RFSXlVRy8r?=
 =?utf-8?B?ZHpJanpVdUlHUFIvSGg1QlFYaG5FWUpQNlpYbkxtRUw2VTlyNEFPZ3JJT2hQ?=
 =?utf-8?B?Z1JwLzM5d29KdDk1aVFLc0NILzFyRXRMQXRHRmxXcVAwa05SZWt6ZVVpS05B?=
 =?utf-8?B?Mis4WkZmRGhGZGhuS01iekRPdkw1Qlh2K2tEd0RObWY0bUU4QXVDbEpPUk4z?=
 =?utf-8?B?SDY4MGRqREJXSkRBQVNqS1BqVDlTaTJzQnVvOXRaejBIZU15NWVKaHZ5MlEr?=
 =?utf-8?B?WFNlV1k0VlMyeWVndGtjOTBwMTRsbU9JZ0x1c0RHK2pvQ0ZVNHYzMFdXVUdJ?=
 =?utf-8?B?dVJadHJ6ZGd6bzl1KzltRlJ4L3VMKzZxTCtPNkFURW1lbXRPM1FzVHB2cVMr?=
 =?utf-8?B?MEU4b1VSazloa3YrWmNvMjdoNW5oTmxBYWZ3bzMrOG9FMUQzdFRnb3I1ZVZJ?=
 =?utf-8?B?VERyYURJSW1uTGNUcVROdXpCbElIWjJyZ1l0RGVjcURQYU1tcTBreXM4bGU4?=
 =?utf-8?B?dTYyMTFyd3hBTFBDN3F1YlltWXFQRUZkbFhYS0ltdE1vcDdzTEpaU1pCNjhG?=
 =?utf-8?B?U2RlcVpXYmdWeU9tSW80R2Z1ZXJFdUVnZ25ZdlhqVmVDbE11cjZqWmExaWl0?=
 =?utf-8?B?c3EwekNjc0VqVUpUbzBhWG13TWRXWklBNWRJdWN5UlRXUm5KdkFQQ1VldlNm?=
 =?utf-8?B?Mkg0bmRaUkxyQThOZlpIZ2hpa1NKbEVuT0NDM0pISnFYeHNwK1p5NExDOU5o?=
 =?utf-8?B?YmNZcUd1SndaekxSTVBOaW9HTUI1aFNWMFhjc2pMbDdUZ0o3TnJpMEdyazZz?=
 =?utf-8?B?OC84QW1Ld2lLVnVwWlM5QmpiOGNIanRCaWlGR1Zyd2J0L21zQUYrWjhYSFR0?=
 =?utf-8?B?cjY1cnFEcWNrWjN5Y3E1YUpXamszcEdjbGdkTjdvSlZTNHNIMkVyTnJWeW5E?=
 =?utf-8?B?ZnFGMk1RaXBZZ0xFU3Q5U0ppZ2V3LzU3ZTRiZDhFM09qdC90NHdxN3JJY2Rn?=
 =?utf-8?B?TDY4aFYwcDlTcFQ3V21qSEtXM0ROTDFhZCtlNGM2Y1p6bHFMN3BGay9jRFdZ?=
 =?utf-8?B?WTFDZFV6SGxSY29ldEdpSGRxL3VlOXpzN0NIVDRHcEFRQlBLb1pLUXdBaXpz?=
 =?utf-8?B?SHdPVzIxcEhpUG5QVWNEcmZTUkNXNjVqOXRuamRzSnFkSDVMajBJNEFGdHE4?=
 =?utf-8?B?QlVlRHdSa0c0UXNMdDF5SEgxRTFCREsycEJ3YnM1MGw3MDlXcjlxWlppc3Ba?=
 =?utf-8?B?U0ZWYm12TW12eFJXQ21KZWxPY3ZIUkoyZFRSTHZiZW16RHRkaVM0TmdhZUs4?=
 =?utf-8?B?dWVvbkpmOUpEVGVpQW55ajRZQzZOQWV1M05uMmRFbis2VFFVZmNiQ1BkSTB0?=
 =?utf-8?B?bkJQeGpqLzRiWXlvQ3NrelNHZThFSzVYSkQrMG1oSnhyN3ExTG5ZZi9pdmdY?=
 =?utf-8?B?SEYxWlM4elNTbzBmcHFlSWZ3dTJQa3hVRDBPSGlQbm9yWWh2VUk1aU42RTNo?=
 =?utf-8?B?VWhHY1JaRGc0S0dneU9qdi9SUENJTldpZWVHMzA2RjIyTWRRNllDM1JVdEpo?=
 =?utf-8?B?a3JKSFZUb2JYR0xCZDJZUEVDb1lXOExJK0NEaytic1BmWFJtWU9Wd3AvRnJE?=
 =?utf-8?B?K0JaQnNxYjBXT09PT1EyanVTM0ZxMVhMRWg0bGJKU29oN3gyQ1hUeDlrUDZl?=
 =?utf-8?B?SmlzL1RmSjN4aVNKUFBnSnFjVHBVSE1PR2h2UXlXek9sc1lNd0ZTekgrcTBR?=
 =?utf-8?Q?QibtGggh7rWUohdBnr?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8239c90e-8c78-4390-e1d1-08df5a8f6990
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB740486.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:40:10.8680
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VDSHpurCJaeSbNXBKe4dq1QupuOfom8ZCQTTHxT6+WA8gi6mvnD+ZFgI46F088gB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR12MB840224

Hi,

On 11/17/2026 6:44 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issue(s) to consider.
>
> Critical: 0 · High: 1 · Medium: 3 · Low: 2
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [High] ep_start_xmit() takes and releases xchan->tx_lock with
>    spin_lock_bh()/spin_unlock_bh() at lines 396/404/413/416 and…
> - [Medium] The TX path assumes every submitted MCDMA descriptor comes
>    back through exactly one in-order completion callback, with a per-…
> - [Medium] ep_stop() sets ep->closing and calls
>    dmaengine_terminate_sync() on every TX channel (line 498) before…
> - [Medium] net: xilinx: tsn: ep_start_xmit() TX flow control ignores DMA
>    segment limit
> - [Low] The commit body covers only TX channel selection, map/submit and
>    queue stop/wake.
> - [Low] Several hot-path checks in ep_start_xmit() can never fire, and
>    the commit message ('The driver consults tx_dma_chan_map[] only to…
>
> --
>
> net: xilinx: tsn: add the endpoint TX data path
>
> This commit adds the transmit path for the Xilinx TSN endpoint driver.
> Frames are mapped into a scatterlist and submitted to the MCDMA TX channel
> for their logical queue, and BQL drives queue stop/wake from the
> completion callback. It also adds software TX timestamping and reorders
> ep_stop() so the TX channels are terminated before the queues are
> disabled.
>
>> Add the transmit path so the endpoint can send frames.
>>
>> Select the TX channel by indexing tx_chans[] with the frame's logical
>> queue. ep_init_dmaengine() fills that array in logical-queue order, so the
>> index maps to the channel that queue's descriptors were set up on. The
>> driver consults tx_dma_chan_map[] only to reject a queue with no mapping.
>> Map the frame and submit it to that channel. Stop the queue when the ring
>> runs out of space, and wake it from the completion callback once a slot
>> opens.
> [Severity: Low]
> This isn't a bug, but the commit message only covers channel selection,
> map/submit and queue stop/wake. Should it also mention these other changes
> in the patch?
>
>    - software TX timestamping through skb_tx_timestamp(), plus the new
>      .get_ts_info = ethtool_op_get_ts_info, which changes ethtool -T output
>    - BQL accounting through netdev_tx_sent_queue(),
>      __netif_txq_completed_wake() and netdev_tx_reset_subqueue()
>    - the reordered ep_stop(), where dmaengine_terminate_sync() now runs on
>      each TX channel before netif_tx_disable()
>
> The reasons for the ep_stop() ordering and for the timestamping are only
> in the v3/v4 changelog below the --- line. That text does not end up in
> the git history.
>
>> diff --git a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
>> index f179062c7d148..6e2721a74f287 100644
>> --- a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
>> +++ b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
> [ ... ]
>
>> @@ -311,8 +316,151 @@ static void ep_dma_rx_cb(void *data, const struct dmaengine_result *result)
>>   	ep_rx_refill(xchan, true);
>>   }
>>   
>> +static void ep_dma_tx_cb(void *data, const struct dmaengine_result *result)
>> +{
> [ ... ]
>
>> +	scoped_guard(spinlock_bh, &xchan->tx_lock) {
>> +		skbuf_dma = ep_get_desc(xchan,
>> +					xchan->ring_tail & (xchan->ring_size - 1));
>> +		if (!skbuf_dma || !skbuf_dma->skb)
>> +			return;
> [ ... ]
>
>> +	if (unlikely(result->result != DMA_TRANS_NOERROR)) {
>> +		DEV_STATS_INC(ndev, tx_errors);
>> +		dev_kfree_skb_any(skb);
>> +	} else {
> [Severity: Medium]
> What happens to the TX ring after an MM2S DMA error?
>
> In the xilinx_dma provider, xilinx_mcdma_irq_handler() only sets
> chan->err when it sees XILINX_MCDMA_IRQ_ERR_MASK. Descriptors only
> complete when IOC is set. xilinx_dma_complete_descriptor() stops at the
> first descriptor whose last segment lacks XILINX_DMA_BD_COMP_MASK.
>
> So the descriptors that did complete in that IRQ are the ones reported
> with an error result. An error IRQ without IOC produces no callbacks at
> all.
>
> ep_start_xmit() sets callback_param to xchan rather than to the per-slot
> skbuf_dma, so this callback always consumes the ring_tail slot. If one
> callback never arrives, does every later completion land on the wrong
> slot? That would unmap and free the wrong skb, and report the wrong length
> to BQL and tx_bytes.
>
> Also, xilinx_mcdma_start_transfer() returns early while chan->err is set,
> so the channel stays halted. It only recovers when the next
> xilinx_dma_tx_submit() calls xilinx_dma_chan_reset(). That reset is
> controller-wide, so it can disturb the RX channels too, and stale entries
> are left on active_list.
>
> Nothing in the driver terminates or resyncs the channel after an error.
> ep_netdev_ops has no .ndo_tx_timeout, so the TX watchdog is never armed.
>
> Once the ring fills, can this queue stay stopped until the interface is
> taken down and up again?
>
> [ ... ]
   This is the same MCDMA error-path limitation as on the RX side and as
   replied on v3 [1]. The provider sets chan->err but does not report the
   error to the client, and it resets the channel only on a new
   submission, so the TX ring cannot be resynchronised from the endpoint.
   We will address MCDMA error notification and recovery in a separate
   MCDMA dmaengine series. Since an MCDMA reset affects the whole core,
   recovery has to rebuild both the TX and RX rings, and is not handled
   in this series.
[1] 
https://lore.kernel.org/all/0193d8c8-5902-41fc-8469-1f9617a0098f@amd.com/

>
>>   static netdev_tx_t ep_start_xmit(struct sk_buff *skb, struct net_device *ndev)
>>   {
> [ ... ]
>
>> +	if (ep->tx_dma_chan_map[queue] == TSN_DMA_CH_INVALID) {
>> +		if (net_ratelimit())
>> +			netdev_warn(ndev, "Logical TX queue %d has invalid DMA mapping\n",
>> +				    queue);
>> +		goto err_drop_skb;
>> +	}
> [Severity: Low]
> This isn't a bug, but can this check ever fire?
>
> ep_parse_tx_queue_config() does all of the following:
>
>    - rejects queue indices >= num_tx_queues
>    - rejects duplicate queues through queue_seen
>    - requires each node to name a valid channel listed in dma-names
>    - requires count == num_tx_queues
>
> So either every logical queue in [0, num_tx_queues) gets a valid mapping,
> or probe fails.
>
> The queue >= ep->num_tx_queues check above looks unreachable too. The
> netdev has one TX queue per TX DMA channel, and the core caps
> queue_mapping.
>
> The !skbuf_dma branch below looks dead as well. ep_alloc_dma_chan()
> either allocates every skb_ring[] entry or fails.
>
> The commit message says:
>
>    The driver consults tx_dma_chan_map[] only to reject a queue with no
>    mapping.
>
> That wording suggests an unmapped queue can show up at runtime. Should
> these checks be dropped, or the commit message reworded?
>
>> +
>> +	xchan = ep->tx_chans[queue];
>> +
>> +	sg_len = skb_shinfo(skb)->nr_frags + 1;
>> +	txq = netdev_get_tx_queue(ndev, queue);
>> +
>> +	spin_lock_bh(&xchan->tx_lock);
> [Severity: High]
> Is spin_lock_bh() safe in ndo_start_xmit here?
>
> Documentation/networking/netdevices.rst says ndo_start_xmit may be called
> with interrupts disabled by netconsole:
>
> netpoll_send_skb()
>    local_irq_save(flags);
>    __netpoll_send_skb()
>      HARD_TX_TRYLOCK()
>      netpoll_start_xmit()
>        ep_start_xmit()
>          spin_unlock_bh(&xchan->tx_lock)
>            __local_bh_enable_ip()
>              lockdep_assert_irqs_enabled();
>
> The driver does not set IFF_DISABLE_NETPOLL, so netconsole can bind to
> this netdev directly. It can also get here through a DSA user port,
> because dsa_user_netpoll_setup() sets up netpoll on the conduit, and a
> later patch in the series makes this device a conduit.
>
> With lockdep enabled, this splats on every netconsole transmit.
>
> Without lockdep, a pending softirq is still a problem. spin_unlock_bh()
> can then call do_softirq(), which runs softirq handlers with interrupts
> re-enabled. That happens inside netpoll's irq-off section, while this CPU
> still holds the txq _xmit_lock.
>
> If NET_TX then runs qdisc_run()->sch_direct_xmit() on the same txq,
> wouldn't HARD_TX_LOCK spin on a lock its own CPU already holds?
>
> The normal xmit path already runs with BH disabled, and the TX completion
> runs from the DMA tasklet. Would plain spin_lock() (or spin_lock_irqsave())
> be enough here? The same question applies to the second spin_lock_bh()
> section around dmaengine_submit().
>
> [ ... ]
>
>> @@ -343,10 +491,16 @@ static int ep_open(struct net_device *ndev)
>>   static int ep_stop(struct net_device *ndev)
>>   {
>>   	struct xlnx_tsn_ep *ep = netdev_priv(ndev);
>> +	unsigned int i;
>>   
>> -	netif_tx_disable(ndev);
>>   	WRITE_ONCE(ep->closing, true);
>> +	for (i = 0; i < ep->num_tx_queues; i++)
>> +		dmaengine_terminate_sync(ep->tx_chans[i]->chan);
>> +
>> +	netif_tx_disable(ndev);
> [Severity: Medium]
> Can ep_start_xmit() still run while this loop terminates the TX channels?
>
> The TX queues are still enabled at this point. __dev_close_many() has
> called dev_deactivate_many(), but that only quiesces the qdisc paths.
>
> __dev_direct_xmit() is used by PACKET_QDISC_BYPASS and by AF_XDP generic
> xmit. It checks netif_running() before taking HARD_TX_LOCK. After that it
> only checks netif_xmit_frozen_or_drv_stopped(txq).
>
> So a sender that passed the running check can reach ep_start_xmit() and
> call dmaengine_submit() and dma_async_issue_pending() on a channel that is
> being terminated. Documentation/driver-api/dmaengine/client.rst calls
> that undefined. Also, xilinx_dma_terminate_all() resets the channel and
> sets chan->idle without holding chan->lock.
>
> xilinx_dma_free_descriptors() drops the queued descriptors for the
> [ring_tail, ring_head) slots without running callbacks, so ring_tail does
> not move.
>
> When the newly submitted frame completes, ep_dma_tx_cb() would consume
> the oldest terminated slot. It would unmap and consume the wrong skb, and
> charge tx_packets, tx_bytes and BQL with that frame's length.
>
> Moving netif_tx_disable() back to the front would reopen the race from
> the v4 changelog: a callback that read closing as false could wake the
> queue after netif_tx_disable(). Would it work to check closing and do the
> wake both under tx_lock, or to disable the queues both before and after
> the terminate loop?
>
>>   	ep_exit_dmaengine(ep);
>> +	for (i = 0; i < ndev->num_tx_queues; i++)
>> +		netdev_tx_reset_subqueue(ndev, i);
>>   
>>   	return 0;
>>   }
> [ ... ]
>
>> @@ -311,8 +316,151 @@ static void ep_dma_rx_cb(void *data, const struct dmaengine_result *result)
>>   	ep_rx_refill(xchan, true);
>>   }
>>   
>> +static void ep_dma_tx_cb(void *data, const struct dmaengine_result *result)
>> +{
>> +	struct xlnx_tsn_ep_dma_chan *xchan = data;
>> +	struct skbuf_dma_descriptor *skbuf_dma;
>> +	struct netdev_queue *txq;
>> +	struct net_device *ndev;
>> +	struct scatterlist *sgl;
>> +	struct sk_buff *skb;
>> +	int sg_len;
>> +	int len;
>> +
>> +	scoped_guard(spinlock_bh, &xchan->tx_lock) {
>> +		skbuf_dma = ep_get_desc(xchan,
>> +					xchan->ring_tail & (xchan->ring_size - 1));
>> +		if (!skbuf_dma || !skbuf_dma->skb)
>> +			return;
>> +
>> +		skb = skbuf_dma->skb;
>> +		sgl = skbuf_dma->sgl;
>> +		sg_len = skbuf_dma->sg_len;
>> +
>> +		dma_unmap_sg(xchan->dma_dev, sgl, sg_len, DMA_TO_DEVICE);
>> +
>> +		skbuf_dma->skb = NULL;
>> +		WRITE_ONCE(xchan->ring_tail, xchan->ring_tail + 1);
>> +	}
>> +
>> +	ndev = skb->dev;
>> +	txq = netdev_get_tx_queue(ndev, skb_get_queue_mapping(skb));
>> +	len = skb->len;
>> +
>> +	if (unlikely(result->result != DMA_TRANS_NOERROR)) {
>> +		DEV_STATS_INC(ndev, tx_errors);
>> +		dev_kfree_skb_any(skb);
>> +	} else {
>> +		DEV_STATS_INC(ndev, tx_packets);
>> +		DEV_STATS_ADD(ndev, tx_bytes, len);
>> +		dev_consume_skb_any(skb);
>> +	}
>> +
>> +	__netif_txq_completed_wake(txq, 1, len,
>> +				   CIRC_SPACE(READ_ONCE(xchan->ring_head),
>> +					      READ_ONCE(xchan->ring_tail),
>> +					      xchan->ring_size), 2,
>> +				   READ_ONCE(xchan->ep->closing));
>> +}
>> +
>>   static netdev_tx_t ep_start_xmit(struct sk_buff *skb, struct net_device *ndev)
>>   {
>> +	struct dma_async_tx_descriptor *dma_tx_desc;
>> +	struct xlnx_tsn_ep *ep = netdev_priv(ndev);
>> +	struct skbuf_dma_descriptor *skbuf_dma;
>> +	int queue = skb_get_queue_mapping(skb);
>> +	struct xlnx_tsn_ep_dma_chan *xchan;
>> +	struct netdev_queue *txq;
>> +	int sg_len, nents, ret;
>> +	dma_cookie_t cookie;
>> +
>> +	if (unlikely(queue >= ep->num_tx_queues)) {
>> +		if (net_ratelimit())
>> +			netdev_warn(ndev, "Invalid TX queue %d (max %u)\n",
>> +				    queue, ep->num_tx_queues);
>> +		goto err_drop_skb;
>> +	}
>> +
>> +	if (ep->tx_dma_chan_map[queue] == TSN_DMA_CH_INVALID) {
>> +		if (net_ratelimit())
>> +			netdev_warn(ndev, "Logical TX queue %d has invalid DMA mapping\n",
>> +				    queue);
>> +		goto err_drop_skb;
>> +	}
>> +
>> +	xchan = ep->tx_chans[queue];
>> +
>> +	sg_len = skb_shinfo(skb)->nr_frags + 1;
>> +	txq = netdev_get_tx_queue(ndev, queue);
>> +
>> +	spin_lock_bh(&xchan->tx_lock);
>> +	if (CIRC_SPACE(xchan->ring_head, READ_ONCE(xchan->ring_tail),
>> +		       xchan->ring_size) <= 1) {
>> +		netif_txq_try_stop(txq,
>> +				   CIRC_SPACE(xchan->ring_head,
>> +					      READ_ONCE(xchan->ring_tail),
>> +					      xchan->ring_size),
>> +				   2);
>> +		spin_unlock_bh(&xchan->tx_lock);
>> +		if (net_ratelimit())
>> +			netdev_warn(ndev, "TSN TX ring full\n");
>> +
>> +		return NETDEV_TX_BUSY;
>> +	}
>> +
>> +	skbuf_dma = ep_get_desc(xchan, xchan->ring_head & (xchan->ring_size - 1));
>> +	if (!skbuf_dma) {
>> +		spin_unlock_bh(&xchan->tx_lock);
>> +		goto err_drop_skb;
>> +	}
>> +	spin_unlock_bh(&xchan->tx_lock);
>> +
>> +	sg_init_table(skbuf_dma->sgl, sg_len);
>> +	ret = skb_to_sgvec(skb, skbuf_dma->sgl, 0, skb->len);
>> +	if (ret < 0)
>> +		goto err_drop_skb;
>> +	sg_len = ret;
>> +
>> +	nents = dma_map_sg(xchan->dma_dev, skbuf_dma->sgl, sg_len, DMA_TO_DEVICE);
>> +	if (!nents)
>> +		goto err_drop_skb;
>> +
>> +	dma_tx_desc = dmaengine_prep_slave_sg(xchan->chan, skbuf_dma->sgl,
>> +					      nents, DMA_MEM_TO_DEV,
>> +					      DMA_PREP_INTERRUPT);
>> +	if (!dma_tx_desc)
>> +		goto err_unmap_sg;
>> +
>> +	skbuf_dma->skb = skb;
>> +	skbuf_dma->sg_len = sg_len;
>> +	dma_tx_desc->callback_param = xchan;
>> +	dma_tx_desc->callback_result = ep_dma_tx_cb;
>> +
>> +	skb_tx_timestamp(skb);
>> +
>> +	spin_lock_bh(&xchan->tx_lock);
>> +	cookie = dmaengine_submit(dma_tx_desc);
>> +	if (dma_submit_error(cookie)) {
>> +		spin_unlock_bh(&xchan->tx_lock);
>> +		skbuf_dma->skb = NULL;
>> +		goto err_unmap_sg;
>> +	}
>> +	WRITE_ONCE(xchan->ring_head, xchan->ring_head + 1);
>> +	netdev_tx_sent_queue(txq, skb->len);
>> +	netif_txq_maybe_stop(txq,
>> +			     CIRC_SPACE(xchan->ring_head,
>> +					READ_ONCE(xchan->ring_tail),
>> +					xchan->ring_size),
>> +			     2, 2);
>> +	spin_unlock_bh(&xchan->tx_lock);
>> +
>> +	dma_async_issue_pending(xchan->chan);
>> +
>> +	return NETDEV_TX_OK;
>> +
>> +err_unmap_sg:
>> +	dma_unmap_sg(xchan->dma_dev, skbuf_dma->sgl, sg_len, DMA_TO_DEVICE);
>> +err_drop_skb:
>>   	dev_kfree_skb_any(skb);
>>   	DEV_STATS_INC(ndev, tx_dropped);
>>   	return NETDEV_TX_OK;
> [Severity: Medium]
> What happens when the MCDMA segment pool runs out before this ring
> does?
>
> The driver sets NETIF_F_SG, and skbuf_dma->sgl has room for
> MAX_SKB_FRAGS + 1 entries. But the stop and wake decisions in
> ep_start_xmit() and ep_dma_tx_cb() only look at CIRC_SPACE() on the
> TX_BD_NUM_DEFAULT (64) slot frame ring. That allows up to 62 frames in
> flight per channel, however many segments each one uses.
>
> In the xilinx_dma provider, each channel has a fixed pool of
> XILINX_DMA_NUM_DESCS (512) segments on chan->free_seg_list.
> xilinx_mcdma_prep_slave_sg() takes at least one segment per
> scatterlist entry. With fully fragmented skbs at 18 entries each,
> 28 frames in flight leave too few segments for the next one. At that
> point the frame ring is still less than half full.
>
> dmaengine_prep_slave_sg() then returns NULL. The frame is unmapped
> and freed through err_unmap_sg and err_drop_skb, and it is counted as
> tx_dropped. The queue is never stopped, so the stack keeps handing
> over frames that fail the same way until completions return segments
> to the pool.
>
> Nothing leaks and the queue does not stall. But sustained SG traffic,
> such as zerocopy senders or forwarded paged skbs, sees packet loss
> where it should see backpressure.
>
> Should the flow control account for segments as well as frames? For
> example, the TX ring could be sized so that ring_size *
> (MAX_SKB_FRAGS + 1) fits in the provider's pool. Or the stop
> threshold could reserve the worst-case segment count per frame.
>
> Alternatively, should a prep failure with frames still in flight stop
> the queue and return NETDEV_TX_BUSY, and rely on ep_dma_tx_cb() to
> wake it?
   Same as raised on v3 [1]. Exhausting the 512-segment pool needs the up
   to 62 in-flight frames to average more than 8 scatterlist entries
   each, while typical frames at the endpoint MTU use one to three. If it
   does happen, the frame is dropped and counted in tx_dropped, no buffer
   is leaked, and transmission continues as completions return segments.
   I would prefer to keep the current behavior.

   [1] 
https://lore.kernel.org/all/0193d8c8-5902-41fc-8469-1f9617a0098f@amd.com/

Thanks
Neeli Srinivas

