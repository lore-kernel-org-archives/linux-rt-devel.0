Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375351;
	b=P/g/zB7s0ZRTIKm0nbU7zwwd6La3GzD1Nfg9waGh9dwM8AfztsUj1zyDk7MwzJMJloj9
	 3Hc2HX/Tels7EoDhzFDVFUelugQimeqDSRxmpIlSNCQyPDzP/+rYsvDdScsvXQ2aN7SHH
	 cYOFb13HHi7hR4AIE1dHSyZv/jy+dbX8ZejbBGD9405ajAtmvrT+88qVFh87feUVuLQZd
	 oswiCra53HzjyCqS/sY12eXgeIJIhwFr42BpoRAp+V4bygFT/2SHRmec8u413mtpKYtox
	 bmSvk0narQLuQF2QCdafJnnfZufPQ5JHmbPw7j0ukJA4qS6Ijz4viwVKm0XicrzHknA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375351;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=50G/Q9vCFx4BF8eA8pGXilX38nYpKCduae++dkSPa7M=;
	b=V1kVkLFJl4qiuwp1KFLdD+HiLWg31WHgx1S98kRLa1htAuA4uJQ5laVaMsULmiU/60HW
	 KDT3BIKAKu8XAurwsrsDNKVLL0IMP4Hgoe6++YxVCiNCfVC6zStbKOExSN7qZa7V5xMmk
	 co95uxE2o30ljhByiIu4fQFJmCK6PA+CbTKlYIjy0xt44UxkDX4jfBVjMBKG7Wyx26eB8
	 9mVTfRmAfAljst9Pjys/UyjX7MxjjrVQrfb18yf3Rdcq/LUSBM8hx1PBE/RALfkv5nuAO
	 MazynmUoypfph9ys2zDAZ84Szm2oKqEE36R4KVmgxWJzIdU7karXDGaM3q36CbBlebw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lymPCHnp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eUC5RZ0z;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A24BF606A32D
	for <linux-rt-devel@lists.linux.dev>; Fri,  4 Dec 2026 09:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A24BF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lymPCHnp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eUC5RZ0z
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GTXt1974999
	for <linux-rt-devel@lists.linux.dev>; Fri, 4 Dec 2026 09:09:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=50G/Q9vCFx4BF8eA8pGXilX3
	8nYpKCduae++dkSPa7M=; b=lymPCHnpb1+G91OwbVo9WO4zYAmXLzgFpJMe95g/
	PM/6lUKOUfWnnvgZUrmbECe3vCNvt0bXJtaqQL3yIkN42pmKcp0YW2S1eVLBkFMp
	wcn/RqdaIT1S3Nq5u9wKHnPQqnoaMbWccbi866Jav2LpL9ET8c3SkbEpKfk83xNn
	fvkyYe6DW+4gHGR75H4Xi7Xv1h7JV/4oc2YEZUWfeBJLGq2ZW4RbQ3Aflzhs/igv
	QN7HBb/wy5aUuCfQSZmftHHYVvIpaQcdZR4DRejakz4YzmYByRvlLpsmDuBz41cy
	8s4Cupmcc+OtOyFjyIWpMMnJXEhoRaVk6UGw11lMSfXgzw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r0ngb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Fri, 04 Dec 2026 09:09:09 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d3232fso96333285a.1
        for <linux-rt-devel@lists.linux.dev>; Fri, 04 Dec 2026 01:09:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796375349; x=1796980149; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=50G/Q9vCFx4BF8eA8pGXilX38nYpKCduae++dkSPa7M=;
        b=eUC5RZ0zQI8gMHh8H3/HHx3XbTlXs7Qg6NKZrFaduRk74qu4ERfkhPToE2xwWlsyc4
         ydrg4EQaPjmYQG9FQKLET2O9JP6rWbkmhKqdyOp55fDsvTHenJdwhMgOj8WlH5muFsII
         5kYSRhyl91FhP8IdQLmdq3sCu0GM4JJk2VxlkAj+//pC7hzGpzZIDmcO2oGvwm7Wn167
         bmWdI343KAe1wSyoQAT/006BOIDleNbVqsk/TPVzcUbZWIj5mSXciWJTM+IKODSjeRMm
         KxUZsdhfyaTHBYqo38wejd99sdc7TC+n/Y4rzwChdC4ArCUM9P0mxfGUsVomLFjOxoD2
         NBlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375349; x=1796980149;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50G/Q9vCFx4BF8eA8pGXilX38nYpKCduae++dkSPa7M=;
        b=MzjeZNrX+Cp/AyGoje9NrlFqDK19rAc9IwIMlOxCsKYe43E1IV+l0SdRoAAeMlgvIM
         AQXCA23oGEbH3A1BezXX9zk3vcQ8SvNJCN3XdkJI4JrhjiOwgSwS0nLso4meUXfLxkcF
         lakPnpQY+bYoNglLkeYMDH0c5MYZsfcprgcblfkXK61Nh00fatpNnNlr0KCa1u5w++Tj
         +N9iwABhq/5m7plB8/VCtco7IXtdQiaF9LHrZPnHflUsPiOEjoxUcKkFkU+k6prOm04F
         t7QsBM4wCrxqnT/1OrmZ/IF0kg6cJvFYDyDrQYX3mZSW453we2cmW6C54ZNN68lVHVnL
         z8Jw==
X-Forwarded-Encrypted: i=1; AL+hErGmELFJhUkHXkvA++feJrZJZID8K6g9g8YpgEwvwQYLxT+DipaA8gDcU9a8gNshFC+7htPVS3+YCMJOILI5Jw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9daeKQxPWHSU4Mlu8mhQnmI5kSTV2n5vHL0HuvaXQikXqgGMrL
	834bIhbBvFtnBaM9MtqELtQZyzQzBwQmK3ntFy4tICg3LWm7Kw4LEv9PLXVxHytIVNnVgINTlDR
	cCPZB3qBUWDsJCAJN+p+ZTIxS8X8pngCljIKX+JybqDYoak9MmrW8cV5sfP0Lnbq78sUztA==
X-Gm-Gg: AZFdTZchfwGIHLngwGEeWRsXK8LoQtuzzH/ASM2K4bxBqwrQuWkqn0dIiQn+C2kUNb/
	E+oRDAzdLKXRp8gG1QOOfc82nYHjTJPFvJfFTs4n/hRPj8TGS+bVM2p4zlzA9QjDO/4JgJ4V6ss
	IeAZlfhfGjcyJaHa/Go3zDER+mEcwKAymTPMwmqwODey1R0y8d3U6FJbW3ilvmevUcQ37aPhJIM
	arhf3s4ik2sD5mGKirrTmZIDVVI3saPRCCHHyv/VmEeq5SnVv6qFX1INLYWWp8hgff8+s/E9gRN
	lchqys6jA0yDHwfYrkD7dqVa1bJ9Gf+xsMWqgx8v8vY+OIxgj1JT9lhyK/qv4eMnrDYjc5yo37H
	QeNQ2Ig9YC0jt7lTMh1GFmduLqwbQ998ThaeFE06xSUUwC5Va86/KamjSTPn7AQ==
X-Received: by 2002:a05:620a:459e:b0:949:5c62:e77e with SMTP id af79cd13be357-94a827e24b0mr192979685a.14.1796375348515;
        Fri, 04 Dec 2026 01:09:08 -0800 (PST)
X-Received: by 2002:a05:620a:459e:b0:949:5c62:e77e with SMTP id af79cd13be357-94a827e24b0mr192974185a.14.1796375347717;
        Fri, 04 Dec 2026 01:09:07 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm144570335e9.8.2026.12.04.01.09.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:09:04 -0800 (PST)
Date: Fri, 4 Dec 2026 10:09:03 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Zxyan Zhu <zxyan0222@gmail.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Jose Abreu <Jose.Abreu@synopsys.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        ClarkWilliams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org
Subject: Re: [PATCH net] net: stmmac: remove STMMAC_DOWN
Message-ID: <axKDL2SQzua5MIH3@lore-desk>
References: <20261201091256.3000677-1-zxyan0222@gmail.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="njy6SjcLUqM3dG3C"
Content-Disposition: inline
In-Reply-To: <20261201091256.3000677-1-zxyan0222@gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzNiBTYWx0ZWRfX8B93RFH5Gx8F
 8YLJNozBI0Tg+gw3eKM7HoUK/s4lcme8B7nxJsAfOjgRD97hlcXyhKJVPN7DerJ4d9mP52FOn/a
 6Cpuvxxd0RCE+AmrB4ZSofRHgq8i5lTVmjMaJgqPPXb3oKuRopqLzKokw7Bq/F1t4E97+Frnvby
 xmMdSwvemCnKpoVblyhOiKJRy+T7KEhYC18jGhOUVlWe1fjhN/6TDTO4gUHxmgi/OR53LLK44rl
 eBDlt856DckOGLkY0gxbw/7ggth9p3FOuT4cY489X0V63yyrdJPp9MHRD5TAvxmUrHttfL3myHI
 63Hve+DGtKmhmKyDdstbOAyLFIf8KESt0QWVD/P6RZftUO3Uis+0hsrKFbBxUBnlQy5UA0axL/R
 k7BApPQizgVvIw5pTGU4rR6jAlZiEvR9X3+nV3S/LJaRCCGCjEIYXJd3D28YkM/eChYFfUmRIUl
 aTCN8GrNUkOnGCl5dJg==
X-Authority-Analysis: v=2.4 cv=VsC2kO2n c=1 sm=1 tr=0 ts=6b128335 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=icsG72s9AAAA:8 a=P-IC7800AAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=OpNRSnF71uYn7RV7dREA:9 a=CjuIK1q_8ugA:10 a=W3BaX6b-MBztgYQyYMUA:9
 a=PEH46H7Ffwr30OY-TuGO:22 a=T89tl0cgrjxRNoSN2Dv0:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-ORIG-GUID: rBu_CiJVgVFkI2MlbqVZqwtEHQNi2sIL
X-Proofpoint-GUID: rBu_CiJVgVFkI2MlbqVZqwtEHQNi2sIL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzNiBTYWx0ZWRfX6QIjUhkHA38X
 5rMpvlHrNHQ1qRm0WtKYVlpJE3wZPopVGDjsImAIgMpF6bsWPj5cyTOzV68j/+zr8+bkpqB60tQ
 Z1HeJUwW0sAhqKinD6rtZAeEQq4KCV4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 bulkscore=0 spamscore=0 lowpriorityscore=0
 phishscore=0 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040036

--njy6SjcLUqM3dG3C
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> STMMAC_DOWN was introduced by commit 34877a15f787 ("net: stmmac: Rework a=
nd fix
> TX Timeout code") to mark the window where stmmac_reset_subtask() runs
> dev_close()/dev_open().  However, the flag is only ever set and cleared
> inside stmmac_reset_subtask(), yet most of its call sites treat it as if
> it meant "interface is down".  That mismatch is not just misleading, it
> is the source of an interrupt storm.
>=20
> On a PREEMPT_RT system, fault-injecting an uncorrectable dwxgmac2 safety
> error (src3 FSM RX parity) while traffic is running makes
> stmmac_global_err() schedule stmmac_reset_subtask(), which does
> dev_close()/dev_open().  While dev_close() blocks in synchronize_net()
> waiting for an RCU grace period, a pending level-triggered DMA interrupt
> makes the handlers bail out early:
>=20
>         /* Check if adapter is up */
>         if (test_bit(STMMAC_DOWN, &priv->state))
>                 return IRQ_HANDLED;
>=20
> without clearing any interrupt status.  The level IRQ stays asserted, the
> interrupt counter storms from ~2.7k to ~14M in about 28 s (~500k irqs/s),
> starving the rcuc kthread so the RCU grace period never completes:
>=20
>         rcu: INFO: rcu_preempt self-detected stall on CPU
>         rcu:     0-....: (7499 ticks this GP) ... rcuc=3D7499 jiffies(sta=
rved)
>=20
>         __wait_rcu_gp
>         synchronize_rcu_normal
>         synchronize_rcu_expedited
>         synchronize_net
>         dev_deactivate_many
>         __dev_close_many
>         netif_close_many
>         netif_close
>         dev_close
>         stmmac_service_task
>=20
> The board then panics on panic_on_rcu_stall.
>=20
> The STMMAC_DOWN early-returns do not actually protect anything: the
> concurrent teardown is already serialized by free_irq(), which
> synchronizes with in-flight handlers before freeing the DMA descriptors,
> so the interrupt handlers can run normally during the reset window.
> Remove the flag entirely and let the handlers clear the interrupt status
> as they normally do.  This matches the direction suggested by the stmmac
> maintainer: the flag only causes problems while the call sites already
> work without it.
>=20
> The remaining uses are covered by existing mechanisms instead of a
> dedicated flag: stmmac_service_event_schedule() is already guarded by
> STMMAC_SERVICE_SCHED; stmmac_xdp_xmit() and stmmac_xsk_wakeup() now test
> STMMAC_RESETING, which stmmac_reset_subtask() sets before dev_close() and
> clears after dev_open(), so the whole reset window (including the
> ndo_open() half, where netif_running() is already true before the DMA
> rings are rebuilt) is rejected; and stmmac_reset_subtask() is guarded by
> STMMAC_RESET_REQUESTED plus STMMAC_RESETING.
>=20
> With the fix, on a local board (dwxgmac2), injecting the same safety
> error while traffic is running completes the reset cleanly and the main
> IRQ counter no longer storms.
>=20
> Fixes: 34877a15f787 ("net: stmmac: Rework and fix TX Timeout code")
> Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> Link: https://lore.kernel.org/netdev/20240327110142.159851-1-cathy.cai@un=
isoc.com/
> Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
>  drivers/net/ethernet/stmicro/stmmac/stmmac.h  |  1 -
>  .../net/ethernet/stmicro/stmmac/stmmac_main.c | 32 ++-----------------
>  2 files changed, 3 insertions(+), 30 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/e=
thernet/stmicro/stmmac/stmmac.h
> index b76acfe0d958..f5c0ff3af1d2 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> @@ -397,7 +397,6 @@ struct stmmac_priv {
>  };
> =20
>  enum stmmac_state {
> -	STMMAC_DOWN,
>  	STMMAC_RESET_REQUESTED,
>  	STMMAC_RESETING,
>  	STMMAC_SERVICE_SCHED,
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index a685ce4638f6..7f7be965604e 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -337,8 +337,7 @@ static void stmmac_enable_all_queues(struct stmmac_pr=
iv *priv)
> =20
>  static void stmmac_service_event_schedule(struct stmmac_priv *priv)
>  {
> -	if (!test_bit(STMMAC_DOWN, &priv->state) &&
> -	    !test_and_set_bit(STMMAC_SERVICE_SCHED, &priv->state))
> +	if (!test_and_set_bit(STMMAC_SERVICE_SCHED, &priv->state))
>  		queue_work(priv->wq, &priv->service_task);
>  }
> =20
> @@ -6487,10 +6486,6 @@ static irqreturn_t stmmac_interrupt(int irq, void =
*dev_id)
>  	struct net_device *dev =3D (struct net_device *)dev_id;
>  	struct stmmac_priv *priv =3D netdev_priv(dev);
> =20
> -	/* Check if adapter is up */
> -	if (test_bit(STMMAC_DOWN, &priv->state))
> -		return IRQ_HANDLED;
> -
>  	/* Check ASP error if it isn't delivered via an individual IRQ */
>  	if (priv->sfty_irq <=3D 0 && stmmac_safety_feat_interrupt(priv))
>  		return IRQ_HANDLED;
> @@ -6509,10 +6504,6 @@ static irqreturn_t stmmac_mac_interrupt(int irq, v=
oid *dev_id)
>  	struct net_device *dev =3D (struct net_device *)dev_id;
>  	struct stmmac_priv *priv =3D netdev_priv(dev);
> =20
> -	/* Check if adapter is up */
> -	if (test_bit(STMMAC_DOWN, &priv->state))
> -		return IRQ_HANDLED;
> -
>  	/* To handle Common interrupts */
>  	stmmac_common_interrupt(priv);
> =20
> @@ -6527,10 +6518,6 @@ static irqreturn_t stmmac_safety_interrupt(int irq=
, void *dev_id)
>  	struct net_device *dev =3D (struct net_device *)dev_id;
>  	struct stmmac_priv *priv =3D netdev_priv(dev);
> =20
> -	/* Check if adapter is up */
> -	if (test_bit(STMMAC_DOWN, &priv->state))
> -		return IRQ_HANDLED;
> -
>  	/* Check if a fatal error happened */
>  	stmmac_safety_feat_interrupt(priv);
> =20
> @@ -6548,10 +6535,6 @@ static irqreturn_t stmmac_msi_intr_tx(int irq, voi=
d *data)
>  	dma_conf =3D container_of(tx_q, struct stmmac_dma_conf, tx_queue[chan]);
>  	priv =3D container_of(dma_conf, struct stmmac_priv, dma_conf);
> =20
> -	/* Check if adapter is up */
> -	if (test_bit(STMMAC_DOWN, &priv->state))
> -		return IRQ_HANDLED;
> -
>  	status =3D stmmac_napi_check(priv, chan, DMA_DIR_TX);
> =20
>  	if (unlikely(status & tx_hard_error_bump_tc)) {
> @@ -6574,10 +6557,6 @@ static irqreturn_t stmmac_msi_intr_rx(int irq, voi=
d *data)
>  	dma_conf =3D container_of(rx_q, struct stmmac_dma_conf, rx_queue[chan]);
>  	priv =3D container_of(dma_conf, struct stmmac_priv, dma_conf);
> =20
> -	/* Check if adapter is up */
> -	if (test_bit(STMMAC_DOWN, &priv->state))
> -		return IRQ_HANDLED;
> -
>  	stmmac_napi_check(priv, chan, DMA_DIR_RX);
> =20
>  	return IRQ_HANDLED;
> @@ -7150,7 +7129,7 @@ static int stmmac_xdp_xmit(struct net_device *dev, =
int num_frames,
>  	int i, nxmit =3D 0;
>  	int queue;
> =20
> -	if (unlikely(test_bit(STMMAC_DOWN, &priv->state)))
> +	if (unlikely(test_bit(STMMAC_RESETING, &priv->state)))
>  		return -ENETDOWN;
> =20
>  	if (unlikely(flags & ~XDP_XMIT_FLAGS_MASK))
> @@ -7418,7 +7397,7 @@ int stmmac_xsk_wakeup(struct net_device *dev, u32 q=
ueue, u32 flags)
>  	struct stmmac_tx_queue *tx_q;
>  	struct stmmac_channel *ch;
> =20
> -	if (test_bit(STMMAC_DOWN, &priv->state) ||
> +	if (test_bit(STMMAC_RESETING, &priv->state) ||
>  	    !netif_carrier_ok(priv->dev))
>  		return -ENETDOWN;
> =20
> @@ -7527,9 +7506,6 @@ static void stmmac_reset_subtask(struct stmmac_priv=
 *priv)
>  {
>  	if (!test_and_clear_bit(STMMAC_RESET_REQUESTED, &priv->state))
>  		return;
> -	if (test_bit(STMMAC_DOWN, &priv->state))
> -		return;
> -
>  	netdev_err(priv->dev, "Reset adapter.\n");
> =20
>  	rtnl_lock();
> @@ -7537,10 +7513,8 @@ static void stmmac_reset_subtask(struct stmmac_pri=
v *priv)
>  	while (test_and_set_bit(STMMAC_RESETING, &priv->state))
>  		usleep_range(1000, 2000);
> =20
> -	set_bit(STMMAC_DOWN, &priv->state);
>  	dev_close(priv->dev);
>  	dev_open(priv->dev, NULL);
> -	clear_bit(STMMAC_DOWN, &priv->state);
>  	clear_bit(STMMAC_RESETING, &priv->state);
>  	rtnl_unlock();
>  }
> --=20
> 2.34.1
>=20
>=20

--njy6SjcLUqM3dG3C
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxKDLwAKCRA6cBh0uS2t
rNOJAQCkWC2z0Zr237SjRVjtsP4Ec5KHRShhw8sSXTKgBhdelgD/WmpceB0Z7vwO
cmz7dkYUriEKbBBHZeSKF5rJjorrAgY=
=JTel
-----END PGP SIGNATURE-----

--njy6SjcLUqM3dG3C--
