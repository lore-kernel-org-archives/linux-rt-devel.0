Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797571481;
	b=nJBCD57IvIWAZJgWSN87gtGpLiZ512ptoaIkdNqUbJH1IPohR9f1USocLQNIFq3d7vrv
	 sr1h5rc53Gg8vkLK6C82M6OozVj4WjKPv8IlSFN2bEQwnxiqAQb3uYdAitgsWHuSVLbl2
	 Xodeq38KO5JgrEQpA5/isvqCDOg558s9i/fMLwKxVdz1jRer7V+4x13pFsGaYzPk1U9wG
	 1jvVARKsKlhmLAHW2aovRTavo38+SlAkJ9Q85JFkK7ooddHIlaRSM+Ib3c4amGjmVR/8D
	 nikaLQBTJf5IXS2/SvhLJd7+bbIw26dUSVLJfkQZuAdFzboOHQCvINzlL9nKCl/f2vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571481;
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
	bh=biiGtEUZ5k7M9igzoUjEinccnTsFomQinakls6MfOVQ=;
	b=htS2m6Rf1+9lqKwhfSbIJeWL8dfsB7dg9Nq7ecDgC6QAMGejVvdJ6sIfN7HCTilHfhZu
	 WUQO13WC4ZY2Chyh2Ye2HFXghlKIG8bCnvBUCe8dZWrH4yGCxtqX1O1aMBOFfeLZ/fGOk
	 03RUROeOBm3yegSwVs9PSWM7QfHGAw1okf5t/hlLm5lynNP4vSR1D2XlPE81Yc6EQm60S
	 IWVC43YzW7+5Tf0PGiJApKoWvn2d9CFKrkcqUeo6XIOUZyVYVT4/S0WQTRJXL3aOGLSrN
	 TVDsORERcYVscIdXQZvXpS5xYCcpocbjGptGEZrOcEA16b5TUAVHwM05aMD+FMQQTzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JNdMI0T5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.32
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012032.outbound.protection.outlook.com [52.101.43.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0AD4606A32C
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 05:24:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0AD4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JNdMI0T5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e+0hgh9xaH95qAhf/Xdylcoe3cnQfFTWmV1UZqyr3EyY7VcaEhB3sJJ2RDlrPIJtzQcfALWVTWTsjjB5TAjkaetHbJDwLmiXUZaE3R2u/pIQtjw041rKX/AWQyVEVANE2BcjDQWJUraircVgYhH6e54diy7x5Xk4CSn5iP7RQUsFa2THijKhupZ+GGCWo5jfgZNOgUSmsSeOHXYQgWd9kyn6WKy6PZRwYaC7Ee+YQ3hZVDXmPkGVg5CH1Up/ZWIljG0+8wMHhR/vB9d3YmQRObxwmr8xWx4p9xQD0memi/xSuvCPAmOV1i5SHjoPJvqiWWv/RGCgc/GX96bKhNdawQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=biiGtEUZ5k7M9igzoUjEinccnTsFomQinakls6MfOVQ=;
 b=kWaR6orm15wgpcVZaniUiR+1S+MjtxHaTyoXZmHynstiAT4DFRY7bbprkjP2e/SEtL2CodAlQ3LCqrU9PhDShVYjB/Wo10/1kOkBbadIT+IvZJoJrDexnarMVa4w3JV+x1Y+CjaUFwNmu5TWw/Gy1iYj2ciUa0AvFbe12bGHiZ6BOP8OF1mnB/GeFaW3xnrUWCg2Dp8GeEqoAuQ5k0l+51UfcIzXqa7K2EdncujRAg69fhG26vJ+y67rVf8W79DnorLUmTc9/w8wQf5whYROjh+BBZIkPIq37l5DbKZBpG1qQRI7xg08w9zQXvfehxypECvls/7NIqwAfJxi035yEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=biiGtEUZ5k7M9igzoUjEinccnTsFomQinakls6MfOVQ=;
 b=JNdMI0T5WWZXLsdC+FY/wTIQKnarngb9gP4gB/iqlQMtyZ8w7IP/86W9a6N/arrvIp5tQGIZ6P9iT3sXdoJiujV3iLJMVr1AYRtV72df2TBEq0yam3L5HooyWpNcSRgqVOjxU2SeWipD2AkdzZVCF0eYJpxPHVHfdTP1XRPIGWk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS4PR12MB740486.namprd12.prod.outlook.com (2603:10b6:8:4be::21)
 by DS7PR12MB6166.namprd12.prod.outlook.com (2603:10b6:8:99::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 05:24:33 +0000
Received: from DS4PR12MB740486.namprd12.prod.outlook.com
 ([fe80::7c61:8be6:5f57:543]) by DS4PR12MB740486.namprd12.prod.outlook.com
 ([fe80::7c61:8be6:5f57:543%2]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 05:24:33 +0000
Message-ID: <5772e533-8237-4a9e-bf1c-f30141935782@amd.com>
Date: Fri, 18 Dec 2026 10:54:23 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v5 1/8] dt-bindings: net: add Xilinx TSN Endpoint
 Ethernet MAC
To: Rob Herring <robh@kernel.org>, Srinivas Neeli <srinivas.neeli@amd.com>
Cc: Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Richard Cochran <richardcochran@gmail.com>,
 Michal Simek <michal.simek@amd.com>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
 git@amd.com, neelisrinivas18@gmail.com
References: <20261216-patches_v2_external-v5-0-94be9c41fec7@amd.com>
 <20261216-patches_v2_external-v5-1-94be9c41fec7@amd.com>
 <20261217153430.GA177601-robh@kernel.org>
Content-Language: en-US
From: "Neeli, Srinivas" <srneeli@amd.com>
In-Reply-To: <20261217153430.GA177601-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0016.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:177::14) To DS4PR12MB740486.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PR12MB740486:EE_|DS7PR12MB6166:EE_
X-MS-Office365-Filtering-Correlation-Id: abe54424-1e20-4dac-bff9-08df5cc732b1
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261022075727099003|261026140227099003|261028144727099003|261026121527099003|6133799003|56012099006|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	cMXuczpxBB3NHhLkW9jg64jc7ZRFtZXInABwl1JnHu+DOnms7B1qMnoDaajDoyvGan3SZbTuI1dq6Fkf+Q8TNO2cDPp7a3aNaxa7Ap6gf30eUMPZnS/AHH3SkHjSf1KC6kXmjSbANUthofELeyi+wQ1JkL0MVUoxRjq1dXgPbmAt6DTybMdz1SU3JBs4wTh/DmbV/N7gS9iUgPR/pgM/s8vqcqU6pAwvtUBkdDL9DDxDzJZOvkwp25GaqC9fDyIZPwOw5laii/fszgytwE3PmUNSsU0F7Ln1PzOhp89tIZ1JQ0vUGP6EEIFmaj0k7s5GQwNwNe3gFZDmZrAg78wcDNUrqAM/6EO0NvEUDnQqokP22CFMHrOk/yHzGLgJKB1qFbIi7BOjTHUZfC7zJ+SVAB4M65KCZ02Va0HwIvfrcWxrZUO3a7rxztC4DrceBQ/1qHc/PMa4i2yEsYxWew+wdq61aNaubVzqMzys0ylV8kiM7250/Lwz/x2opnQEw4wH8kuG39bbTkPHHN+9eVSYYJoVtkIK5aVVP9NVM5GKqOVM8SoxNrbLS2fnxMRshilatN+1ff9750wKcxGSSjsaEiODqk9kzBURjPBmNg0i9zg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR12MB740486.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261026121527099003)(6133799003)(56012099006)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MFhzMnAwTkdPUmtvSVM1VHM0Q3BVOGNkOXNjcVBsOUFVQUplZnFQNkNTalg1?=
 =?utf-8?B?dU1wRTJoTi9EdDNQSUE0Lzg4RzdqU2VFczI1bm91dXU1NENuRzVEdjdja1FZ?=
 =?utf-8?B?MzVmU0gyTXNSRTIwTkF0TjZXN2g0QTZLV2FPM1pVTG1WOVN5dnA4VFBDdHFX?=
 =?utf-8?B?RTRQZGdqK1VXQkM0cDg0UjFQRFR2MzBnSTErUlJaSjI0L2t3cWFJaWpYMTZB?=
 =?utf-8?B?bTZvUzF6cEk5aHBXZ0N1a1pxV1dFODk5Z0x0V3dzSUQxdVBHQkFLSFhKd1VF?=
 =?utf-8?B?VFBVMFcraUFHSmlPeUNFZjNrYUJ6QjJRRUtBYTFrUFNiUnhjTHF5SzRiVXd3?=
 =?utf-8?B?QkM5VSszTzBFdFB3SWZyYi9vR0pPaXpIK2haaTUvZ09NbERRVHhIZkJkZklG?=
 =?utf-8?B?enJ1ODFhQXhkMmVpdzdHa2U2M2p2dDhiRDFNTkFvcWl3T0cxNFFiMytCNjJK?=
 =?utf-8?B?SnlqVXd5LzlxQ2QvTWRRdWtUVFlBTzg2OVovSi9IamNKZE80LzlaZlE0UWJK?=
 =?utf-8?B?b01WU2pSb0RvZWFESTgwT2ZTbjRNVnZTSnNZTXNNYU1mbEc0Z3Z2VVNia1E4?=
 =?utf-8?B?ZlFKSkIyWkpxbzRyT2dnYjV6V0xmdHo0RnpQampMdWtiYXZlYjk1M3B3cUhY?=
 =?utf-8?B?dC9FRTNuTUFOdEMzWGFOQ21lZkNsNitzeWR5T1Vsa1d6MlhiQjFQU1hoUXZx?=
 =?utf-8?B?c2tFMS9FM0liN1lmTjRvOExtejFseHlmWDdKT3hDd3ZJalF0cmpsTHVxdjRr?=
 =?utf-8?B?Zk5HR21abXZqWW41c2J2MUQxNFY3TVVuSVZEUVFESTExZld6TzZNTnVQQjJt?=
 =?utf-8?B?S3VGTXhJSC9DSTJEdGxjTFZwRmY1UW5jSVVxWHhRRmhoWDN1MEl1bTBNczlT?=
 =?utf-8?B?MUs1ekVHdkx1RU1Kd1AvQ01PcndDZGlGQnR2c0tSVGplUFBMcW9raFk3S3R1?=
 =?utf-8?B?V21XUGVzSnQ1WStQcjZRZlRVRENWNjYvSFBRc1ZQUFMwa1NGQ1VkQ2JqZ0t4?=
 =?utf-8?B?dEp4VWpBRFpZR0hvNXErYUVmT1VZV0VpYVFxR0tLTmtrVHU5and2N2hkSEFQ?=
 =?utf-8?B?ZzdrTzFjVGtzOXZTRXVURDRiekhtUEk1Q0xua0pRZTZpRWhXV0tOQ1g5MDU2?=
 =?utf-8?B?b21sMldEKzJIZks5ZjJxanhodVNqY3RZY2YzSlQ4UmozS3NYYkIyRjdPTlQ0?=
 =?utf-8?B?V0k5SFdSdEtObWRRY1dZUEhTSDBVejZXeHNLaER1RU5rZHVrUG4yQVFaalVY?=
 =?utf-8?B?ckhHMklNKzFVb1M4QS9uWjFXWlpSY1d5YWhqTzVMUzdTZ1YzOE9LaXZVS21U?=
 =?utf-8?B?YTNDeEFNSmdVUzR0eHcyOWo2OTVwUXdoZlRNMzVKTzRuM1BTOUdpeUk4RXVT?=
 =?utf-8?B?RnlBRXhmWUt6REpnUHZvQTZzNWxYTitlZ0FKWUFTNllSeEQ5WU1Jc28zd0dv?=
 =?utf-8?B?Z3MxUXJvODM4ZXFhZU9sYzBMUGFKZG9oQlVHNng3ZWliekJPSDQrbGFyWjdL?=
 =?utf-8?B?dWFTMGhIRzYwNy9rbElCcG1YQ2pXZXRtNTVVcG1ZRzZvcjk5K3JKaTFnVncw?=
 =?utf-8?B?K1VSb2xLOUtCSWV4b3FLVk5zY2pVbWhwMUgrZUVMZEFHRWpDMnhQZzlUcnA5?=
 =?utf-8?B?eENxUU5HZkZmdEZaQUh3R0ZCK0JXRm9lUlZPVEd5QS9OMXpPTWp0bDg2S2dm?=
 =?utf-8?B?RjZETjF2Y1lIVExUS01HeFVZOUxDQlJkK2dvZjdyaVRpdFRCUVQrZlV1WXE5?=
 =?utf-8?B?VEtQNVBlTlR5Z2c4UGZ2dWNZOGNmK1J1QnNXS3ZwYWtTVTcyanAwOFN4VDk5?=
 =?utf-8?B?RUsrNk5BVmR1dWtjQkFzS3IvMTJXRFdEcGZvYlBIYTZxNVNUTFlmM0NqbkpY?=
 =?utf-8?B?TElqSnVodi9lYzRiRWx2STZLbTRPVmxNWWtRMms4NDVMMk5vWjZLTGNSTW15?=
 =?utf-8?B?ME1pZStQdmJneFpYSUFQUkVoVTBGbnBZemV0dnlJZG1iMjM3S2VUTXVuVjND?=
 =?utf-8?B?cnNHMnBXWkFnN1lUMWV3andxMFcvOVIrNFF0aERQQWh3N0tFeWcyY29nY3BV?=
 =?utf-8?B?aERlMTZoUzZYT0pQQVdncTllL1lCV3ZGeUVEUWJETWxuaTRXdkpkdHJrWWt1?=
 =?utf-8?B?YzEwdXBSdStxdlNKSWpZbWErRi9yZDBxcjExMWRqd2syY1JNMERsaVJEVlNQ?=
 =?utf-8?B?WThWcmxTT1l3TnZ1Z1Y5MHB0TDlXQ045L2l2Zyt0Qjd0VjUvdUZKeXRoeDh4?=
 =?utf-8?B?ekxqU2pRc3BqeVFZN1k1RitJM1dmN0dmbkpyc3FPQXZBVFhuVDB6WGtCNTF1?=
 =?utf-8?B?UFNoUHVCWlJzVzlKSy9rT3I1RUhIcGRRbHl6dVBHN2hBU25UWTJFUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: abe54424-1e20-4dac-bff9-08df5cc732b1
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB740486.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 05:24:33.2065
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fBKJvztGfAvZVErd6hChVCyS3TacOLTd78Oh3CnN8+MriSyijBt788OvHReKV9cr
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6166

Hi Rob,

On 12/17/2026 9:04 PM, Rob Herring wrote:
> On Wed, Dec 16, 2026 at 11:30:58PM +0530, Srinivas Neeli wrote:
>> Add a binding for the Xilinx TSN Endpoint Ethernet MAC IP. The
>> top-level node describes the IP wrapper, which owns the six shared
>> IP clocks and the xlnx,num-priorities parameter, and has two
>> children:
>>
>>    - xlnx,tsn-ep-mac: the endpoint MAC, owning the host-side DMA
>>      channels (dmas / dma-names / tx-queues-config).
>>
>>    - xlnx,tsn-switch: the three-port Ethernet switch covering the
>>      switch fabric and the two per-MAC register windows. The MDIO
>>      controller and PTP block of each MAC sit at fixed offsets inside
>>      that MAC's window. Each external ethernet-port node holds its
>>      MAC's interrupts and an mdio child for its MDIO bus, and references
>>      its PHY through phy-handle. The PTP timer interrupt is shared by
>>      the switch and stays on the switch node.
>>
>> Co-developed-by: Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>
>> Signed-off-by: Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>
>> Signed-off-by: Srinivas Neeli <srinivas.neeli@amd.com>
>>
>> ---
>> Changes in v5:
>> - Move the MDIO bus and the PTP RX, PTP TX and MAC interrupts of each
>>    MAC into the matching ethernet-port node. Keep the PTP timer interrupt
>>    on the switch node. The MAC register windows stay on the switch node,
>>    as reg in a DSA port node is the port number.
> I don't understand why the MAC is split up like this. I assume there was
> some reason, but no link to v4 here.
Sorry, I missed including the v4 link to the binding patch.

   During the v4 review, Andrew suggested moving the MDIO controller and
   PTP block, which are per-MAC resources, from the switch node to their
   respective MAC port nodes [1].

   Accordingly, in v5, we moved each MAC's MDIO bus, PTP RX and PTP TX
   interrupts, and MAC interrupt to the corresponding ethernet-port node.
   The PTP timer interrupt is shared by the switch and therefore remains
   in the switch node.

   However, the MAC register regions remain in the switch node because
   the reg property of a DSA port node represents the port number, as
   defined in dsa-port.yaml. Consequently, the MAC register regions
   continue to be described using the mac1 and mac2 entries in the switch
   node's reg and reg-names properties.

   I will also combine the port 1 and port 2 schemas in v6, as suggested.

   [1] 
https://lore.kernel.org/all/ff25f481-3ea3-441c-826e-75c22b47fac3@lunn.ch/

Thanks
Neeli Srinivas
>
>> - Reference dsa-port.yaml from each ethernet-port node so the added port
>>    properties are validated.
>>
>> Changes in v4:
>> - Bound the queueN children from above as well as below. Each
>>    xlnx,num-priorities branch now narrows patternProperties to
>>    "^queue[0-N-1]$" and sets additionalProperties: false, so a device tree
>>    that describes more queues than the IP has priorities is rejected at
>>    dt_binding_check and the offending nodes are named. The driver keeps its
>>    own check, since a device tree is not required to have been validated.
>> - Clarify that each priority queue must use a distinct TX channel listed
>>    in dma-names. The driver rejects two queues mapped to the same channel.
>> - Add the optional xlnx,max-learning-entries switch property for the
>>    per-port MAX_LEARNING_ENTRIES IP parameter (256 to 1920, default 1920).
>>
>> Changes in v3:
>> - Rename ports to ethernet-ports and port@0..2 to ethernet-port@0..2, the
>>    preferred names for a new binding.
>> - Require reg on the CPU ethernet-port@0. dsa_switch_parse_ports_of() reads reg
>>    from every port before classifying it, so a DT that omits reg on the CPU port
>>    passes dt_binding_check but fails switch registration.
>> - Pin reg to the unit address on the external ports. Replace the shared
>>    ^port@[1-2]$ subschema with literal ethernet-port@1 (reg const 1) and
>>    ethernet-port@2 (reg const 2), so the node name and reg value can no longer
>>    disagree and each MAC/MDIO binds to the intended port.
>> - Require queue0 in tx-queues-config. An empty node, or one without queue0,
>>    is now rejected at dt_binding_check. The logical queue index is dense from
>>    0, so queue0 is always present. The driver validates the full queue set.
>> - Add contains rules to dma-names so a TX-only or RX-only list no longer
>>    validates. At least one tx_chan and one rx_chan are required.
>> - Tie the queueN children to xlnx,num-priorities. tx-queues-config now
>>    requires queue0 and queue1, which hold for every allowed value, and for
>>    each value 3 to 8 the schema requires queue0 through queueN-1. A device
>>    tree with fewer queues than the IP has priorities is rejected at
>>    dt_binding_check.
>>
>> Changes in v2:
>> - Describe only the Bridged Endpoint configuration. The IP has so far been
>>    simulated only as a bridged endpoint, so the binding and driver describe
>>    that configuration alone. Support for an Endpoint-only design will be added
>>    once that IP variant is simulated.
>> - Rename ep-mac@ to ethernet@ and mdio-mac1/mdio-mac2 to mdio-1/mdio-2, and
>>    anchor the node names (^ethernet@[0-9a-f]+$, ^switch@[0-9a-f]+$), per
>>    ethernet-controller.yaml and mdio.yaml.
>> - Cap TX at 8 and RX at 8 channels. The IP exposes 8 priorities, so it
>>    drives at most 8 TX and 8 RX MCDMA channels. dma-names lists both
>>    directions, so its combined maxItems is 16 (8 TX + 8 RX). V1 allowed up
>>    to 16 per direction, which the hardware cannot use.
>> - Set additionalProperties: false on tx-queues-config and its queue nodes.
>> - Drop reg from the wrapper node. It has no registers of its own, ranges
>>    already describes the child windows.
>> - Add minItems: 7 to the switch interrupts to match interrupt-names.
>> - Use a ^(ethernet-)?ports$ container with additionalProperties: false and its
>>    own #address-cells/#size-cells, and require either ports or ethernet-ports.
>> - Require ethernet on the CPU port@0.
>> - Add reg (enum [1, 2]) on the external port@[1-2] ports and require reg,
>>    phy-mode and phy-handle. MAC1 and MAC2 use gmii/rgmii/rgmii-id.
>> - Require port@0, port@1 and port@2. The IP is a fixed three-port bridged
>>    design (port@0 CPU, port@1 MAC1, port@2 MAC2), so a device tree missing
>>    any of them cannot describe working hardware.
>> - Add #address-cells and #size-cells (both const 1) on the wrapper node,
>>    which the child ethernet@/switch@ windows need now that reg is dropped,
>>    and set unevaluatedProperties: false on the endpoint node.
>> ---
>>   .../net/xlnx,tsn-endpoint-ethernet-mac.yaml        | 557 +++++++++++++++++++++
>>   MAINTAINERS                                        |   7 +
>>   2 files changed, 564 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/net/xlnx,tsn-endpoint-ethernet-mac.yaml b/Documentation/devicetree/bindings/net/xlnx,tsn-endpoint-ethernet-mac.yaml
>> new file mode 100644
>> index 000000000000..a2f6ee5c351b
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/net/xlnx,tsn-endpoint-ethernet-mac.yaml
>> @@ -0,0 +1,557 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/net/xlnx,tsn-endpoint-ethernet-mac.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Xilinx TSN Endpoint Ethernet MAC
>> +
>> +description:
>> +  TSN Endpoint Ethernet MAC IP implements IEEE 802.1 Time-Sensitive
>> +  Networking (TSN) standards and provides low-latency network connectivity
>> +  in the Bridged Endpoint configuration. The IP integrates a three-port
>> +  switch, with two ports connected to the external network and one port
>> +  connected to an internal endpoint. It also supports GMII/RGMII interfaces
>> +  for connection to an external PHY, enabling full-duplex operation at
>> +  100 Mb/s and 1 Gb/s speeds.
>> +
>> +maintainers:
>> +  - Srinivas Neeli <srinivas.neeli@amd.com>
>> +  - Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>
>> +
>> +properties:
>> +  compatible:
>> +    const: xlnx,tsn-endpoint-ethernet-mac-3.0
>> +
>> +  clocks:
>> +    items:
>> +      - description: GTX clock for transmitter logic and RTC
>> +      - description: GTX 90-degree phase shifted clock for RGMII
>> +      - description: Host RX FIFO clock
>> +      - description: Host TX FIFO clock
>> +      - description: Reference clock for IDELAY control
>> +      - description: AXI-Lite register interface clock
>> +
>> +  clock-names:
>> +    items:
>> +      - const: gtx
>> +      - const: gtx90
>> +      - const: host_rxfifo
>> +      - const: host_txfifo
>> +      - const: ref
>> +      - const: s_axi
>> +
>> +  ranges: true
>> +
>> +  '#address-cells':
>> +    const: 1
>> +
>> +  '#size-cells':
>> +    const: 1
>> +
>> +  xlnx,num-priorities:
>> +    $ref: /schemas/types.yaml#/definitions/uint32
>> +    minimum: 2
>> +    maximum: 8
>> +    description:
>> +      Number of traffic classes (priorities) configured in the IP.
>> +      This is an IP configuration parameter that determines the number of
>> +      priority queues available for QoS scheduling. Traffic classes map to
>> +      IEEE 802.1Q priority levels (0-7).
>> +
>> +patternProperties:
>> +  "^ethernet@[0-9a-f]+$":
>> +    type: object
>> +    $ref: /schemas/net/ethernet-controller.yaml#
>> +    unevaluatedProperties: false
>> +    description:
>> +      Endpoint MAC sub-node. Provides the host-side data path through the
>> +      DMA channels described by its dmas / dma-names.
>> +    properties:
>> +      compatible:
>> +        const: xlnx,tsn-ep-mac
>> +
>> +      reg:
>> +        maxItems: 1
>> +
>> +      dmas:
>> +        minItems: 2
>> +        maxItems: 16
>> +
>> +      dma-names:
>> +        minItems: 2
>> +        maxItems: 16
>> +        items:
>> +          pattern: "^(tx|rx)_chan[0-7]$"
>> +        allOf:
>> +          - contains:
>> +              pattern: "^tx_chan[0-7]$"
>> +          - contains:
>> +              pattern: "^rx_chan[0-7]$"
>> +        description: |
>> +          Names matching the entries in 'dmas', one per DMA channel and in
>> +          the same order. TX channel names use "tx_chan<N>" and RX channel
>> +          names use "rx_chan<N>", where N is 0..7. At least one TX and one RX
>> +          channel are required. Example: "tx_chan0", "tx_chan1", ...,
>> +          "rx_chan0", "rx_chan1", ....
>> +
>> +      tx-queues-config:
>> +        type: object
>> +        additionalProperties: false
>> +        description:
>> +          TX queue configuration node that maps IP priority queues to
>> +          DMA TX channels. The TSN IP supports multiple priority queues for
>> +          QoS scheduling. Each priority queue must be described exactly
>> +          once and map to a distinct TX channel listed in dma-names. Two
>> +          queues must not use the same TX channel. The mapping need not
>> +          follow the channel numbering. For example, queue0 with
>> +          xlnx,dma-channel-num set to 5 means priority queue 0 uses tx_chan5
>> +          for data transfer.
>> +
>> +        patternProperties:
>> +          "^queue[0-7]$":
>> +            type: object
>> +            additionalProperties: false
>> +
>> +            description:
>> +              Each subnode represents a priority queue. The
>> +              xlnx,dma-channel-num property specifies which DMA TX channel
>> +              (tx_chan0 to tx_chan7) is connected to this queue for
>> +              transmitting packets.
>> +            properties:
>> +              xlnx,dma-channel-num:
>> +                $ref: /schemas/types.yaml#/definitions/uint32
>> +                description:
>> +                  DMA channel that transmits this priority queue, given as
>> +                  the N of the tx_chanN entry in dma-names.
>> +                minimum: 0
>> +                maximum: 7
>> +
>> +            required:
>> +              - xlnx,dma-channel-num
>> +
>> +        required:
>> +          - queue0
>> +          - queue1
>> +
>> +    required:
>> +      - compatible
>> +      - reg
>> +      - dmas
>> +      - dma-names
>> +      - tx-queues-config
>> +
>> +  "^switch@[0-9a-f]+$":
>> +    type: object
>> +    $ref: /schemas/net/dsa/dsa.yaml#
>> +    unevaluatedProperties: false
>> +    description:
>> +      Three-port Ethernet switch sub-node. Contains the switch fabric
>> +      register window and the two per-MAC register windows. Each per-MAC
>> +      window houses an MDIO controller and a PTP register block at fixed
>> +      offsets.
>> +
>> +    properties:
>> +      compatible:
>> +        const: xlnx,tsn-switch
>> +
>> +      reg:
>> +        items:
>> +          - description: Switch fabric register window
>> +          - description: MAC1 register window (includes MDIO and PTP)
>> +          - description: MAC2 register window (includes MDIO and PTP)
>> +
>> +      reg-names:
>> +        items:
>> +          - const: switch
>> +          - const: mac1
>> +          - const: mac2
>> +
>> +      interrupts:
>> +        maxItems: 1
>> +
>> +      interrupt-names:
>> +        items:
>> +          - const: ptp_timer
>> +
>> +      xlnx,max-learning-entries:
>> +        $ref: /schemas/types.yaml#/definitions/uint32
>> +        minimum: 256
>> +        maximum: 1920
>> +        default: 1920
>> +        description:
>> +          Maximum number of addresses the hardware address learning engine
>> +          can learn on each network port (MAC1 and MAC2). This is the
>> +          MAX_LEARNING_ENTRIES IP configuration parameter, and no register
>> +          reports it. The endpoint port does not take part in hardware
>> +          address learning.
>> +
>> +      ethernet-ports:
>> +        type: object
>> +        additionalProperties: false
>> +
>> +        properties:
>> +          '#address-cells':
>> +            const: 1
>> +
>> +          '#size-cells':
>> +            const: 0
>> +
>> +          ethernet-port@0:
>> +            type: object
>> +            $ref: /schemas/net/dsa/dsa-port.yaml#
>> +            unevaluatedProperties: false
>> +            description:
>> +              CPU port. Wired internally to the endpoint MAC sibling.
>> +
>> +            properties:
>> +              reg:
>> +                const: 0
>> +
>> +              phy-mode:
>> +                const: internal
>> +
>> +            required:
>> +              - reg
>> +              - ethernet
>> +
>> +          ethernet-port@1:
> port 1 and 2 look like the same schema other than reg. Please combine
> them.
>
> Rob

