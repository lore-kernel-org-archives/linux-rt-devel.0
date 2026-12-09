Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796830568;
	b=GCQ6TBBODJrdXgBQyyGnXxCwUg00imSI6h3qHHfhkvR2bZuueGEsUmWB7zVsuEbCYUpd
	 n/Ag6rTBzNSm59r95BxFryZASk1cJdD05kPJreSVGssRw5Tc4xJq5XUL2FZ5H4jFVIZP7
	 9nsHCaLSlLl6s0PdTqa8ofRWKW01MbS2ZQeq1llyvmBeHcX6MfASZRMZQwz2CwzvNkT9N
	 jULT1/bB4Hp1OKJlMpRiypfmX+ENQ7FfiG3L3hwYWke89h97+sKWbHkV8JH3iPNrzEH3Q
	 y3oeGKpUwg7wv3pIKzWnZ6mY+Z6e0auXHHh4CF7LOD4QwOEdTAUzKPEwEC9v4h1ro6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830568;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=hRe0nu4Flzw4PwZBVXLoyRJKSlx4Vq1hgzErkLNsjeg=;
	b=XqBINZT/DQO2+M0lm1GoHTihRgTJpcFfwiipOXqjPohDAFGxl2lCu2jzgYPaBcOJyKlg
	 Q1yRq5UIR0/NDiEa9+0F3sa6JkNfCjWJ3QraZgUqyw7T95h68iu+swero47ELCxoiLlBu
	 eH2cMfHB5BlcpdA7uaKCcWtr6kTMK+cdmw2GjfLUO539jGGWmBPzTrhTueaI738UXD03x
	 zYnJ7tQrihWocVcQHn0elgvLxEX/rudWHooTwnWaPhRsdbuivtF/1AjT0Z4+2XvjVzKfb
	 +fX5j7rJ8daYO8E4tWgJflOPXE9FO3/gNt2Rl0qRE6oBMdL5BPyAEH2+YPZRY4z8OTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ca9fj5kB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.45
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011045.outbound.protection.outlook.com [40.107.130.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA519606A32D;
	Wed,  9 Dec 2026 15:36:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA519606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ca9fj5kB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kDWhGrWBp/OnyvSNNmx9kUHkr9cqQAUJf96KwyxXQ86TeNjIpfv7bpz3VtiP+wGQdisyt7mCEvYvnd+Dr9ukGeUGj5uW6lRwVTvvzFW4hobo+xaY+Zzjly4G7zPrIqvnyin5IDg0bTey/CNB7ijtf+xOZR3KRknU0LCLyEugywLKmXbOuWMGgheI2+bGARivqma43cycpq3IwDZljFoArW5Dshqa6l5PO2p1ZAMGstbv1WqRL2c7Gy0G5J0hhrWdNIwf6c77PwcL8rjy6TnzQIvGzvG0T424giGITleoSCGMWD0T/AYZrdRpeswi5GQsKXmB1E/GC00KwknZKcT1vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hRe0nu4Flzw4PwZBVXLoyRJKSlx4Vq1hgzErkLNsjeg=;
 b=NuGlwPD3w/Gpk5heiOelZIaLS6DQfKBMMhzAsIdKUO8o+LICIsxyf/A2NO2aeruXbSY/CC+3k7tY+9YhbshHujCM0p5YbOCGfrbKSMVD3gaOfK2UxBmrsLt2gTcLMyZ2z3hzDjBQRswKuVvuuBwzfHa0N9gSZG8Sr7jWdDI6NDoKMz8AUKiH7ClpY2Qamg+0nMFyJpPFuhlGPfowZo7+vbBpiE4wDeLPsQJm27Yoiv5os/pNzR47f7D5X/C0+RH2MHEpoFCnbXPl/KCggJjs2LbtpxCpKiTD+qwIietqQydZOghq59mlaAcwaxJrB4eX2UJJLUTzswusP2vbhKaGPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hRe0nu4Flzw4PwZBVXLoyRJKSlx4Vq1hgzErkLNsjeg=;
 b=ca9fj5kB2Tgv86zbIta44ZEpxCP+UWyo5JPaM/mVr1jpuJN/qOa0KvzloR7RMjVRljEgXiG7C+Pv6ZFnVqLcShODNnCTDEtF3MDCmf+XpQCCmfLVJxIWHVYlXilXtTg90vtmQEZI1S4sUlbb1rE02rTOISJa+A5tQ03yuwhreSK2EJ+hkQQmTPClozlMVO5aU86Z5JWJtVsDKFCt97abKEab/K4lB+XF2G52LK1m6iPEtxl8Zkbr13yls2t2IPx0RJgCKoCUr8Pm5bcd3Xn+6DN16B8mAgrCHyJMePURZn12WCHqVjPnFmyf3M8aTPg/SzhDrCOf8QngjIUvJHf4vQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV4PR04MB11378.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 15:36:01 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 15:36:01 +0000
Date: Wed, 9 Dec 2026 09:35:50 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Lee Jones <lee@kernel.org>, mfd@lists.linux.dev,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Denis Carikli <denis@eukrea.com>,
	Markus Schneider-Pargmann <msp@baylibre.com>,
	Juergen Borleis <jbe@pengutronix.de>, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH] mfd: fsl-imx25-tsadc: use raw spinlock for regmap
Message-ID: <axl1Vp323iH1PnKC@SMW015318>
References: <20261209114750.283399-1-shanshanzhang711@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209114750.283399-1-shanshanzhang711@gmail.com>
X-ClientProxiedBy: CPBP307CA0023.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:2::12) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV4PR04MB11378:EE_
X-MS-PublicTrafficType: Email
client-request-id: c6eafe09-0ffb-473e-86ef-ff31f165fd90
request-id: 0763d16b-ceea-4763-f27f-08df560a20f0
X-MS-Office365-Filtering-Correlation-Id: 0763d16b-ceea-4763-f27f-08df560a20f0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|19092799006|23010399003|376014|366016|18002099003|22082099003|261022105027099003|56012099006|261026140227099003|10067099003|261028144727099003|261021121427099003|261102123227099003|261026121527099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	+/5485vayMGQH9MHBm54qwbgQx5dePHNS3luuLka0e6B+KVUBJFS0OU3soG2LISv9QlxSW2Rt5uv4D/N6oh3IDF/rowsS1CGpExSNFp4jJjlenlzYlSHXPK40dkFh6/2SLvnWkUS6I8cQkdWpLJCbtJxq9XBt839RHTdMyAqia5/cvradOlCp0OfB2E/a99pJL7gF8QCHPsWxN/KJZw7myl9xAP4EDJzdByD+qzh18X1/ZnwDZo9ldSiaFq1upGoZW/RMVwPTlCAykW6fYpoLK+I6sIWEsKsBKd/tgrXBJiZhfaC1ag4pcrzDD8XF7tNsiEYeZ9KpczFo5XiRGeHgCEU6ATitCrVx1GdjzvolX+/1HfFe37mbmE3AT5uLP3ED0MDUic6sVuoKEDAUSZcU43JuVKJMocWKXSabaxWxFCMdGhrSb+66+kxCzkJMeeacEdxoB+EEi9WowcomHvngNaBzI9ZWm2w1e+ziU5usoM1k3AQs3yO9f/xlpkUI/1FWU0dRiIqTMVnRzpNxvIxh80IDY+4AoADlNK8Zk3CnTPkRK3xFzU8Nf41yb/MVoYvvWXQaoMFAMD7BGJEP9moYga4TH+WcJPWWB3H/5CEp7KqNXoKHgAzKdnOPlGK3AN02+giRhOygmjMy+Efx6+3d+bV+cQQSaMczaRLLo2CD08=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(19092799006)(23010399003)(376014)(366016)(18002099003)(22082099003)(261022105027099003)(56012099006)(261026140227099003)(10067099003)(261028144727099003)(261021121427099003)(261102123227099003)(261026121527099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?cBtseDCZ0hMAmu3LYWAk3AryQfy/w80RXTMMUtIbRYZ3z64onlkkZH9V1B+F?=
 =?us-ascii?Q?+b+EMdzqGXl/RD303UDXEki8dnv4LNBR8N0wBwUpNdA9FyTduH3JaRJlBfXi?=
 =?us-ascii?Q?b492XLNLayfXSjCsLwJ97WAvMb0ZqdBx+gg2BkzI6xoAXR4HyASCJ0Np36eL?=
 =?us-ascii?Q?BuIswQNEhptMQPCwQEgKQKNQG9BfCq+aFh1rrSzS2I3Zx48Dsi/M87N+FHtz?=
 =?us-ascii?Q?bH3ETy9/12cK8/A0hIT+e03tnfIM61/SfOwqfyG2qZn4Lg5S6CsU5mfWmcy6?=
 =?us-ascii?Q?Ki1QB4h73Mu0lkHdfQnaDRckk1pRkH15VqbhRUyjlnLFMMyfioXZOZ9ZC2Ol?=
 =?us-ascii?Q?3B/6bb8eaRPWyqplxJmWpLU0NEWvM+0x7glLtsmOgNITmeWa4FaB6Rt7Zh/q?=
 =?us-ascii?Q?cA6zkvQIpCurtpitsLIQ+M9NVw86W7bLtZSbMf8QE4HgC6niujmpk9mI5+Um?=
 =?us-ascii?Q?cGqx6VkuhOPW1eishtI2LUQCl01CO9G6lphVfEGO6mdx6e148ZOuN17iVrCY?=
 =?us-ascii?Q?FMFzQ2VXmNnWCeTCE8+E1W9RTs9F589BqmnTiZyrXn1unUZNBAEqLyXbz2MN?=
 =?us-ascii?Q?AGnu3PzQvE+rGmdP9IM1mcczp9YU3x+SKBEtPI5UqwqMq84DqPKNP7zuOK5u?=
 =?us-ascii?Q?gnSTLzUhWaG2E942ym3oq08RCvE9Wa4Dp8myuWHlCyMs9rITiOFrTuxtPMO0?=
 =?us-ascii?Q?JBhjRzAu8UYJnv4iIynBtrYVd7FTVT8F8+UwMqEGSoEqXOpL8i8+VIZCzfhp?=
 =?us-ascii?Q?bP5IRCpx3C4SpYq3r0/e3qOagao32c+Kwxyz2J60Jomb01RKN0wsB/MdIGSM?=
 =?us-ascii?Q?v1y0+v9skfJvH/19Jq6HAo0yR4i7kY2prgJ19cq+icd5pGwTBJEp2nWWhcJY?=
 =?us-ascii?Q?xhhjgHljNheqAmZ1C0+xidZiy+IwvcQQ1GhnNVjPU9d0WwqPcUjKr18mJfEl?=
 =?us-ascii?Q?/3c+8DyI2okD3pcZo+cBejV9QonRtNPTvpWhK5fx09nHmbrKDd/Rkt51EqIX?=
 =?us-ascii?Q?zD7bdfQ+rElv64LKhCHZYn5qma9SbnCVIZi9L8orMB4uMOvWRlJGNO60UF8e?=
 =?us-ascii?Q?4LrJQhXBeNA0lT/QzcWaevrkJPz3twvkTuRa3LIighreAp9q4ljOayIjWhOY?=
 =?us-ascii?Q?8HAP/9kyGlyrFo9HTLTdIrTyILNdpdc0VIF+XW2CUagQ3SZQqb0E/hOo0xhy?=
 =?us-ascii?Q?nwtNQtdp6x0XbY5rtFi8oj0CH+N0quPidwD4j9DSOT/LLpw82qH1pWd6XP8g?=
 =?us-ascii?Q?I1LmWobt45mTmvpPVEdZBc1t4ufH+7/fRdUfNgp61xREZNFFodmFiCPmREBa?=
 =?us-ascii?Q?onEuDipkuAQKaHCxTMDyIq9VDmyLxrb4Hf2pyN6DZDuDrIOqW0PAJPkhsbzh?=
 =?us-ascii?Q?bxG2cmJmz0uc7f87hNP1ykqvAVRClylTvz9WO2HUHxH1Hc1yJ+jI0B2aV7OP?=
 =?us-ascii?Q?8OL6pQ+iXRNJcANna3HpXsuww40Mrrhc7C2AhEuvz9J4A2M3PDW32iaQpbBD?=
 =?us-ascii?Q?fN90enPvWfXcwuoWqxoL5vP8MsGob0CnnAAMjO+EKBSfKa6/wI2Ad3Mg+Kis?=
 =?us-ascii?Q?JxXmz7uiGfxN3cd0viUrruuxpNJeMNe6QKQSQlmCarlTkJsvuxNf3xfO31we?=
 =?us-ascii?Q?EzKUkSGDyA6HS8/ShkLnSvotBt4ZT8WD9HQLtstM7IBpAHT7ZhRr9jjBbGE/?=
 =?us-ascii?Q?d49cYZsBJ5wO85hNkU0MNzqwUkWlExiWE4oOOXb9QzlPvLEGLt+k29mYwCnb?=
 =?us-ascii?Q?golA85sKHo104IC8YqRg1A5OhP+N28CFCM6r+jlvCCyPIy5isnJj?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0763d16b-ceea-4763-f27f-08df560a20f0
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:36:01.5731
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PtVaaohCmYVcWaf1dGSdqO/ALMjMadPCKdeJzPu7lyHXAIubzPqZc8mG0lpRST1Mt9cc8mZa95sW9ju8FKMyjSevkLOwAZKgwPC8fXtRhzcHl6VG/sJtD0wpMf8+xhOY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB11378

On Wed, Dec 09, 2026 at 07:47:50PM +0800, ShanShanZhang wrote:
> [You don't often get email from shanshanzhang711@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> mx25_tsadc_irq_handler() is installed as a chained interrupt handler
> with irq_set_chained_handler_and_data(). Chained handlers run in
> hardirq context. The handler reads interrupt status through regmap.
>
> The driver uses MMIO regmap, whose bus is marked fast_io. Regmap
> implements fast_io with spinlock_t by default. On PREEMPT_RT,
> spinlock_t is sleeping, so regmap_read() can sleep in this atomic
> context.
>
> Set .use_raw_spinlock so regmap uses a raw spinlock. The protected
> accesses are MMIO register reads and are atomic-safe. Behavior is
> unchanged without PREEMPT_RT.
>
> Fixes: e2fccf5c1515 ("mfd: fsl-imx25-tsadc: Register touchscreen ADC driver")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/mfd/fsl-imx25-tsadc.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/mfd/fsl-imx25-tsadc.c b/drivers/mfd/fsl-imx25-tsadc.c
> index f2c204cc24fa..8ed17b5cc408 100644
> --- a/drivers/mfd/fsl-imx25-tsadc.c
> +++ b/drivers/mfd/fsl-imx25-tsadc.c
> @@ -18,6 +18,7 @@
>
>  static const struct regmap_config mx25_tsadc_regmap_config = {
>         .max_register = 8,
> +       .use_raw_spinlock = true,
>         .reg_bits = 32,
>         .val_bits = 32,
>         .reg_stride = 4,
> --
> 2.43.0
>
>
