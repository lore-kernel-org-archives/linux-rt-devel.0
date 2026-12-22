Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797909737;
	b=zWlm95uceADbqqEA3vE2RS54siP+FMDKYwfQbqOv8e5Nr3TxT5hOZmD5MKLZMRjoeZ4u
	 vQdaV1MlRlzEoH+irS2W8qNHAGD2qzLBz9nopArDtZffWI1S8bf8yuAAxnRn4q5E63/bx
	 5ZYwl5doCypbD/ZJD0dphNElZecirc/+oJuwDEMhzMlloQcPCiTDL0y26jK87O6fuSEAm
	 0MsTw0Rpng+z1PqVoubkt8Fg68EIeujaPcCrNI+Qj7NCKNfIkeMbNFofGBzEXmS2V4YV/
	 FIiSKQswtj6j9z436lN+dDKNGyHyV0pRbJPIRAcgMiegq3DBgrDpDjf3chi7Aopy/9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909737;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=kAei21zBtML0KsyaYRbRojXZlP5x6Wa5R6JRgX7GP4Y=;
	b=RUIhaRR66oyjzc3nnV/VKA9urq2GtfKwrCgZw7pjk0ny8nk5/MV/SKVxN60bEFkMnVDZ
	 oT5FYCIVFdO+q4cig5Aa8pXqW19zfLRitvO1vRCbWIZbP6yHZlnoDvMBoi69exzBkUF/r
	 yMOK/IXhwqT8prUvVJfWvNh4MFowz5RM3z2gdKs/DLqFrw7UEg1VUvNVv/MvaGih6Eb0G
	 5jlx12HI6K6/SoBZVtLIaNS+nByGkmuNl/uaA35El6k6bsicJ1DbIAREQ1oeNoSy/Dk5F
	 BWkuCshgUkYWXIYh3eKe6ROQM18fiesKvQLcIslqOYAD2KfvRqBT27yGkr0JYAnfC+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=LcLszPlz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.16
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azolkn19012016.outbound.protection.outlook.com [52.103.10.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F45F606A336
	for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 03:22:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F45F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=LcLszPlz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qDi0cmwvLdkp/H5Bxltz7Ke7iuJzWD1XPb2ujzzGvqn7jycYumG5FPIiRlHaDRQ2hFUfD6QQwkSllHNVCaGplqcPs3/rEu7JO8UnFthJoCSKebJH5LkBgOEAEEZJMEU+0F+0JyZXIK1X6yf7tA+LFCuQX7qTIcJxgxT9l59eqVpVD4Lfj8oYPt+gz4MD5Fr/emhEgGoYjymcXav5SAmYO5sUt5ZGKAbUzs7f77JpfuqyhHTm7Rj+T+tx5ieBraXuvDbdZZkISf0+ENopRdfi6n+lSl8mlAbjFUc2avfVl1Kz8hDi36bMTyFUjd1K9ZsuuPXUBRVMwh4pH8QtOwdXEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kAei21zBtML0KsyaYRbRojXZlP5x6Wa5R6JRgX7GP4Y=;
 b=ZHnSVmizms6vHOXk8tImtdrWC1GMd573paOB58B3m0aV8a7tkqexBHm/QhpoEB4iq4liILTGcsPSsAO9QfmHdFavAfBQQQjp3H5eV1O/+eQdARfAWEE4BoWcfJ9FJ+qkzCvENDPjLZBQ6SdR9V8psR5oEnLr1HC7qZs4rY03M+lmz+NAUwWrN8nFNWAHsM75HtwyL8BdEDvf/knmOLPxEl6cCvfrm+4nT4ZVgoYvfnnTAqzT6i/30PQl5sM55TJsnxuSxxpuje3r774yODZgoqL6dyN7xyciT8s/pEz2YQFAtc8XtUIX7jU+wyPEVk+Xh22/lOC42uCucQvnFjWOEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kAei21zBtML0KsyaYRbRojXZlP5x6Wa5R6JRgX7GP4Y=;
 b=LcLszPlzsukXq03NfCivnYs/1sk+k7bwB6Cxwe+b04DuFrv/ZSXoSQ+S/S8GWyfDezc4drQg8XEq+LYFboPvXgX83OFbZ60qJkg7yV1bW0gUyrrqk6hCbXuDteJiqF3Qvwe+QyGQMPSRLIww95ZG67fESVoFci9dIMTybrU1vIpyuiXiFg04h8y73AkMXJyT5xSN2WYA+GFC5MNKQotNj6G/aUY+WhZvsn60wM96axx7rrz5HcQqON4Pe5hv46zIZ1uImDgx1Uka5s0NWfNDp441kyUS7kqxxPuSczQGV+21nQ5ksWyyC54cjkOl8KiayzTocRLfqKtvinv3IjVKCA==
Received: from CO6PR22MB2674.namprd22.prod.outlook.com (2603:10b6:303:a5::14)
 by SA3PR22MB4058.namprd22.prod.outlook.com (2603:10b6:806:2fa::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 03:22:14 +0000
Received: from CO6PR22MB2674.namprd22.prod.outlook.com
 ([fe80::ee14:b3fe:32c:e77f]) by CO6PR22MB2674.namprd22.prod.outlook.com
 ([fe80::ee14:b3fe:32c:e77f%5]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 03:22:14 +0000
From: "Josh Lafleur (Zipline)" <josh.lafleur@outlook.com>
To: austin.linux@gmail.com
Cc: bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	josh.lafleur@outlook.com,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	mgorman@techsingularity.net,
	mingo@redhat.com,
	peterz@infradead.org,
	rostedt@goodmis.org,
	snishika@redhat.com,
	vincent.guittot@linaro.org,
	ykaukab@suse.de
Subject: Re: [PATCH v3] sched/rt: Do not account migrate-disabled tasks as pushable
Date: Mon, 21 Dec 2026 19:21:47 -0800
Message-ID:
 <CO6PR22MB267405DE3F4CB7085F23162F8958A@CO6PR22MB2674.namprd22.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214074515.3753383-1-austin.linux@gmail.com>
References: <20261214074515.3753383-1-austin.linux@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0291.namprd03.prod.outlook.com
 (2603:10b6:a03:39e::26) To CO6PR22MB2674.namprd22.prod.outlook.com
 (2603:10b6:303:a5::14)
X-Microsoft-Original-Message-ID:
 <20261222032154.1393721-1-josh.lafleur@outlook.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO6PR22MB2674:EE_|SA3PR22MB4058:EE_
X-MS-Office365-Filtering-Correlation-Id: fff4b1db-2597-40c3-313c-08df5fdac5d7
X-MS-Exchange-SLBlob-MailProps:
	V85gaVfRD4/uZtbPKQiHMaRLDxOOyjp2lzcbyosBY65bqd+w1h6N/8/2UvcCzTlu+Glnqdq3ananME8wLzNecfKs0ooZFsdEIBGTuN2MmEAcR529Iz84nabtWyqVowiNSZFqOK/Qzg8/4W9QGjp0/h08A6haSVCxJ7N7Ejz1le8xUWC4qKQ/X5k2RNdpQD31ZisS9/DxndkBYRPNVDJFSvyuwZRzQmNix3oi/Mq9tUkqSPWMgi/iU2bTryGdHAuL/HoXbZ5Mw/NHiSlCKlCpUdxyT/PJhwKsgNgPXPU/q41oKuPdq43/Niiv3ONgceLcJ10ZHrQQTEVy2pzZN97k3x1sn76mRjoPT7xVovbiaenKpdqhmYnRw9pWry+HT9cIJJulWHDpozWsnycLWWoQvdji/TT1tlzQ6bThpgatADd6Jd4cy7BzuAJFYHDqZqEsrTU6RD1VVq9AyJH0NcQ5DE3i0AIXc3PM78kFHlPCz3UWq//6I01tbJwWPgjjxveKieVAVWci5UBoOfOrpRlCCfPvBWqNYxErWmNuJBWFjtLQzC+gweTjk0O+iRRV//XvGICLqUAteL6iqwdJDoI2GpSnzQCEy3olF7IfdZvhy3MgPRTrTtCopWfVmh8z4zop8+bfdsjofc7lcSo/0FDshsWFebJyLpxEq7O17wr893tLFl/nVJQnZ+yS9XATuW2WBXVO1YsV6XcytoqkU5VyYjCDT59svlgIA9g+bhXQGG8uXgIKr+/GAiMQsPW+P/XuAEjavzQQBVLOU7e8px08ANZYxoPJIRNxadOP4XoBvG0ODDtDWLwOCj+DULQ4lS8qCSImeZgUKPcbBLdUDsnbBg==
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|25031999004|6090799003|37011999003|12121999013|11091999009|41001999006|21061999006|8060799015|5072599009|19110799012|39105399006|24021099003|15080799012|23021999003|25010399006|4140399003|260925184616899003|56899033|4302099013|440099028|3412199025|10035399007|1602099012|41105399003|40105399003|18071099003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?NlhIcnBSeFlkeWgwTUNoMndOY2hia2FBeGRwckFNVUJCdkFUZXErTnAyOUVq?=
 =?utf-8?B?MGtSMGZ1NWZnaUNyZFpMZGJBekZyM1Z2QlpETHFiVy94K081NG5Odkd1YWJj?=
 =?utf-8?B?VnNyd3kyOU14Z0kwQkQxTVJMOXAzVFdaUlhtVEFzTFY0bVZWU3dqd3lQOXdP?=
 =?utf-8?B?UTFrQzIrR1NuNmVIYXl2N2JqbHcwS1RUTU5hL2kxdHRXZmRpSVdPTDVRY2p6?=
 =?utf-8?B?V3BIdC94WmdXY3d5V2MrZEdOYjh1QWdob000U2hDbkd5MEU0VWhTMURLMTJz?=
 =?utf-8?B?akM1ZUkwcys0L1RwNm5nUVhFLy9Mb2dsS2s4aUkxbURVWFpnNjUxM0FDdzlj?=
 =?utf-8?B?Zk80ZHlhOFE3SmtWeGt6ME5tTU80SXVON2hJczQ5a0drVmZYVTZSTGc4TW1C?=
 =?utf-8?B?NDc2cGp4TEY3QWV2TCtYTFR5UGZ3U05tbjlTMklycnV3UHJNYXoxZThhODZz?=
 =?utf-8?B?L3JTeURDejFybzZmVjdyWVY1VVJiSDV2cmdJLzFSdWlFRytXYkNSWk5IWE1N?=
 =?utf-8?B?dkRRTXF3TThvdnE1cU5QT1FPdWJYVDVNMHBMLzJvZ2xjRGVxellnOThvM3p0?=
 =?utf-8?B?V0d0cmhlenBWeXRrZG1IYjNSMTZsVkZ5UkVWUkswamhtQm1pd1Vyem1TZDVv?=
 =?utf-8?B?Z2ZpazI4ZDlOWnBrUnZLb01tQzlLa1FKYmhvd0U5cUc2TmZxSDhOVnpFb1ha?=
 =?utf-8?B?Z3hldTdJN0F5eUFJRHhUWUJIRUxBRlNTdE1xY3hoZEpvZWtZUGVoMUUrS1Iy?=
 =?utf-8?B?Z3IzeDMxdXdUQUEwc1M5ZHowaFVtWEZhTHk1NzVlZzRCaDBQMnJ2RDdvRUpo?=
 =?utf-8?B?enpzNmVSaG5NeWd0R2l1bFNOOGdXcEc2WnhYWDZUUW5xenphcStsV3FIWExQ?=
 =?utf-8?B?a1Bxak5IQ3cwOGEyUFR5Mll6UkZYY1A0cW9yYTVWQmxmOEVmUEFFWXB2MFFw?=
 =?utf-8?B?eVhnTVYxUElTbFM1aDk3anI1QXdoMjIvYStxTTFjT1hnaGlnUHovaEZ0VzI2?=
 =?utf-8?B?TDZIcTZxZGdnWER3bnB5NjZzalNrdExUak04M0dObmN5UitVVWNSOTFtSTFs?=
 =?utf-8?B?c3c5UnBtWUNkSTNlMUNzODBtMWlEUlE0UGNuUExFdEllUkVQRkFGVU9uZTJs?=
 =?utf-8?B?YjRwL29FREF0c2dqNkI5dy9UNGZQTG5zTjZOR3FVOUJPbEhVZmJUbG5sSk5w?=
 =?utf-8?B?cXpRQ3Z2LzkxOGRIenFqaFcrZm9vYlAzNnNDNnUxOG90cHJ6eWgybDVTRnBF?=
 =?utf-8?B?MkVTR2lsT2grQWExVGxTUUtwTEpQNnkrZmhzUHdxWVcwS0d2ZXlhOXl3cFlm?=
 =?utf-8?B?VTNWYXgyZUdXQzBlTDdNdHE3U1BBOHduUkYxWlp4ZTMvTVZlQ3BUZU5EYjE0?=
 =?utf-8?B?YldEMGc4djB4eCtOVjhUWjU0NUNXTHo0blBPUzF3UnNYdnBTbFptMlZma09k?=
 =?utf-8?B?OGNFTGtveFFveTFSM1o0N3FLWElMenNtNTJYZnUrMFdrbFV6eWE5eFFIbHlr?=
 =?utf-8?B?Zm5jUEpIcWhqZkxZRkpWZHMzcG91Sm0rR3pqLzZxYm13bzBLelJQaFIvUjJ2?=
 =?utf-8?B?cWNaNXM4L2hNSUtaUDdDQlBUNFhuTVpKWlpuYjFJRTlhYVRNVUN2SmcydTRL?=
 =?utf-8?B?QkVkK3YwU290ODA0d3VoeGRkNTFCTjhQRXpYZ3BlbTd5Y1hmRE03QWVnVW8z?=
 =?utf-8?B?RUIrTGdLTjdDeDcwM1M1S1hLR3FGN1BiZmhpLzhOTFhqbzVnYW1MakhOZndQ?=
 =?utf-8?Q?rNk3tYGy7Q2WxI4vr8=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ekhXbWVvZzIwb2lNRi9MYnBwUkViVEh4MkFheU1LdlYvK1FBd1ZwdjE4c0Jo?=
 =?utf-8?B?VDg2WW91Q0h3ZkYyU2ZBZHBuUHR0eEY3cE1hWDl2Mm5BQnl4L0NFS2tTOGN1?=
 =?utf-8?B?aFg2bzVHNUlpdmRSVXRTdGVDV0dMYXZxQzBLRW5yVFJPVkJ3VVp1Ujg5aXZJ?=
 =?utf-8?B?R0xzQ2lXN3BuM0lTU09NTVhVODhocEx1ZE52MHVYSjFScXFzTFBrMlY3cU5y?=
 =?utf-8?B?SmE0S2N1ZDZxSGZSOXd1T29zcGtjNm1JcTBxMFBMcnNUbHVKRFZsT1Z5cnhL?=
 =?utf-8?B?UUJKZDU4bGZJK2hKQ0ZqQ3dDZGYvR1ZRd3BSVEZGM1FhMzFFYWdHTEpmS2Nw?=
 =?utf-8?B?M1FWOFU0OFhKdy9LLzJCell3cTFYQWJXZjd5Tk01RFMrYW5Ld2FSU3B3dHo5?=
 =?utf-8?B?MTRHRHhkOUZINXJCR2hyNFljZ1VjR2RnR2VHNkxJZlJoTG1Ba09GZytjWDU4?=
 =?utf-8?B?UmJPMHlWUDQ1QlhlUlkxUTlYMmt2NWUxVGx2RXdOanF5ZkRrZmIvdGtRSjRY?=
 =?utf-8?B?Tm1QZTBTUFMzd0d3OHhseGw1ZmsxSUQyK2dVditiS050RkhOaTUvRXBKMEY2?=
 =?utf-8?B?V3VPUHZuemtvYUJPRjdoVy9VS0s1Q1FxemxNL2N5aTU3eUNuSkw1ZCtRL1Ay?=
 =?utf-8?B?Q1FzUU5oajlETm9lN1AxdnlFdGdTbFkwRXM4OTVhMVZuR3dOSUxweHovSnRJ?=
 =?utf-8?B?RlV5MDlvNGNhcGlPS0g4YnlBSTFBNUtRYnJSdTQ0QnZUSUxuSDFaVHgyTktx?=
 =?utf-8?B?WjZ2Yk1aZUZZNU54U1FjelI4RVdRMmdFKzFHVmVNeVFOdzNnai9OUzdYcGIv?=
 =?utf-8?B?MGZjaDVxWFpUc3RjYlBxNTFpVFIycStNZWZ5bmlUejZPb21EM3RyaEhCaXhp?=
 =?utf-8?B?dTVjcFFSY2RRMmF3RlpxdW15dlI5V2RTSDJKenBmTDBqT25XdmFidy9pRHBj?=
 =?utf-8?B?M2k4V1ZtYWFmTFZmZi9DNFEvelJ3RUV0OTVFYTlpQVJSSURXTlZObEJLQ3Jj?=
 =?utf-8?B?QmJZSkNBcHhHaG91TklrMHk5VnpxZmpYWUVibTdOTmo5eXkwTloyNXB1S0J6?=
 =?utf-8?B?V29NOXpRN3gzaXVlSUtVaFlGdVhBRDV4T3U4WTBDbkRoTlNTQVRXVkpFOU1O?=
 =?utf-8?B?VWx1NkFHWDYvcHRnenNReEdjT21NMVVDT1FXWmhVQ0pqeGpjaVBKR1F5WTBi?=
 =?utf-8?B?aHFLdFhqTFBOcjFUMWExTmszRkFEaDRlSGg5ejQzNzFnb1diWGoxdGtPNHQ5?=
 =?utf-8?B?RVdvdUp3bGVQdXRzTVY3UngvMldJRDA5QkFZRm1hMWJROHdXV0E4Snp5WFJl?=
 =?utf-8?B?K2hTYUJIbFVIVHVob3VnY1NLVVZCdFUrTUhRazkzandMcHBQUEEyZGVOdlE1?=
 =?utf-8?B?SDAzcTlCa2FDRW5Sd3JoSGVNT0FCNERpTmRMVysxQ05XUVR1c3psSG1vZGZC?=
 =?utf-8?B?SEJDeG9mM0RXRWhtMlF3NSt2K1dHYzJmbk5WYW1HT294dG9KUTJ3RFJERUky?=
 =?utf-8?B?QnB1bUcwblV5S3pwbmYvbHVTcG9jQUswWVVUbjc1VXVlMW1ZSzdlSkNISFdE?=
 =?utf-8?B?UnI1b2tBUFpISHhXR09SUEtVc3B0TG1ERG15eTRkVnYvcVR0OEhnQW9NakRW?=
 =?utf-8?B?WmoyaStzcWdhS0hNWmFJSFM2Z2gwalFHTXZkdnFQVVZiTjN2cmtYZFdxRDlh?=
 =?utf-8?B?MUVFWUVyZFJKNXc0S0xLbWhuMGtBdmY3N1BxTHVzallIUjB4bWtzVlZPSWtF?=
 =?utf-8?B?UngwdVpWdnV0K2dXOWttNjRUZ05KMDRTSzZrc3pibmwrOWNUZ2FXbmxEanYv?=
 =?utf-8?B?dUhUQjc1VHJ2NzN6TC9JLzhSVW15Z2pJQXdsaWlyODg3Q1ZkcTlKcVRYTGVa?=
 =?utf-8?Q?5jY5lF4chKZfB?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fff4b1db-2597-40c3-313c-08df5fdac5d7
X-MS-Exchange-CrossTenant-AuthSource: CO6PR22MB2674.namprd22.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 03:22:13.8772
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR22MB4058

> > > I'm not sure changing this is going to be 'trivial', so perhaps
> > > sprinkling more is_migration_disabled() is the simple solution for now.
> > > Dunno.
> >
> > For the spurious IPI thing sure, but I still think the RT_PUSH_IPI
> > check is necessary as well just because deadline doesn't even have a
> > PUSH_IPI.
>
> A data point for that from PREEMPT_RT, where a task preempted inside a
> spinlock_t section is migrate-disabled. The !RT_PUSH_IPI pull path you
> kept is now the only thing that pushes rq->curr away so that such a
> task can run. With RT_PUSH_IPI, the default on PREEMPT_RT, that
> fallback has been gone since dae5c0292080 ("sched/rt,dl: Skip
> migrate-disabled tasks when picking a push candidate"): the pinned task
> waits until rq->curr sleeps, even with other CPUs idle. v3 doesn't
> change that.

The more I poke at my investigation and these recent discussions it
feels like there is a mismatch across `rt.pushable_tasks`,
`rt.overloaded`, and `rto_mask`. The 'ideal' behavior might look like:
1. A task should only be directly pushable when it is migratable and affined to multiple CPUs
2. A rq should only be overloaded when its current task is directly pushable or there is a directly pushable task on the rq (with # tasks on rq >=2)
3. We should only have rto_mask set when the rq is overloaded
4. We should push the current task off (assuming directly pushable) when the next task is not directly pushable

I think the discrepancy between the current behaviour and 1-3 falls
under the concerns originally identified in [1].

As far as I can tell, resolving the balancing mismatch seems like
a hurdle. I have some ideas which would synchronously track migratable
tasks per rq and only then set rto_mask that I can try and put together
though my context is pretty PREEMPT_RT focused so could fall apart
elsewhere.

> Josh's series removes the stalls and most of the IPIs, with one stopper
> run per stuck cycle, and doesn't bring the loop back. v3 removes most of
> the IPIs but not the stalls. Could the two be looked at together?

Thanks for testing this.

I could very well be missing something, but I _think_ Mel's v3 and
my series [2] don't entirely fit together as-is. As I understand it,
with RT_PUSH_IPI enabled, v3 would prevent migrate-disabled tasks
from entering the pushable list. This means my series would never
discover the migrate-disabled candidate needed to trigger the
stopper fallback, even when the running task is migratable.

Given that restoring the fallback also appears to substantially
reduce the IPI rate in these workloads, I think it makes sense to
address these items separately, while keeping both in mind.

Restoring the fallback addresses the RT latency regression, and
reducing unnecessary IPIs when neither the running nor queued
tasks can migrate seems worthwhile independently.

[1] "[PATCH v3] sched/rt: Do not account migrate-disabled tasks as pushable", 2026-11-13
    https://lore.kernel.org/all/20261113160655.2909479-1-mgorman@techsingularity.net/
[2] "[PATCH 0/2] sched/rt: Restore the PUSH_IPI fallback for migration disabled next_task",
    2026-11-23,
    https://lore.kernel.org/r/20261123-migrate-on-ipi-v1-0-eacfe7e4b808@outlook.com

Thanks,
Josh
