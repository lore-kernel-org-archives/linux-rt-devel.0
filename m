Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798194393;
	b=tBHhKstibbt1RwNkpzSMDFOu7j+n3p1hY+1tidYi8iFV15HWN7+RfbFJC0Gdrk2ohOR9
	 BiNE8i6Xk7KRPXRaRM2BouSHbLQriZJMifo8FXUcyFoLRvclK6jII4G3+Uofd+/F2xN8F
	 tYPDLUFcjZ4X/KWe46Juh9anU1cDY9TImdIThuHWXRvMycQV7h5w8CqSw106Xp9f1A5AV
	 iXrIuF1a+ylf0pNXxUNzbYb4N7peKImHJBJ72ayHbmeF/Dk9jQdLqRBf03F88SK4Qgmaw
	 cdZlqy7MqPMfbBz1iDyVPQxH85Q5lICvOuRfEG3yYgRR953M9JUcttPwp7PzWQnyBwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194393;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=avMlflxaPMtjPWEChXRzmxRK0AP0uFIYmpvYLPAcF6k=;
	b=XGAJB1oIQ81zijbn3KHIGEQ97c1Jfp5Mo5zY6S/XXDVh8XKUd9/WXOVKb9tjQPmcZfu4
	 mfGBgDfhbNgDLyAcIZ7To4UZKY1Slged4Pmz7kIBBs2HKXKBYHqo6pyWWEb9ESUYaS2mt
	 1uKV/9B16mzfR7Vxt75BL7Nl/HrqaU+8szMLKAjplH4alUTwHnKfq5UWypvhclI/0KV7l
	 2rD3YoMxMRDXL7KutAEeG5QdlPIa7wENM8IKhcmWKZJCyrJZHnszZ5wPBtLf3H4Ko3ZsM
	 2gYilg70ASmSNKSQfsCQf2ZjiMb7bws/Gf2gPBqrwkJnpeFKckbZKnXiUB4i96EBp0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Di2An5cI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=acca3481;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7FD606A320
	for <linux-rt-devel@lists.linux.dev>; Fri, 25 Dec 2026 10:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D7FD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Di2An5cI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=acca3481
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP864Y22619831
	for <linux-rt-devel@lists.linux.dev>; Fri, 25 Dec 2026 10:26:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	avMlflxaPMtjPWEChXRzmxRK0AP0uFIYmpvYLPAcF6k=; b=Di2An5cI9oGxijpy
	L4uO2I09aWIl22wyHuyswiDOj8lo555ehY3D9O0aItm87pTZcC4m3FcW0N6TaEHK
	j/Bw2sxgTBoVDyMWILD0Y716b9fmOGTy9Y30vqMjNPg3RGbWB5Kcr/O1l55Ik1wL
	nZdrrbq/KZk4K59TQoS/GOoDyKcrk+k3eSV3Z1q5J3f97zdASYCWI0DB7SBqyko3
	nTEAE3MwjMiKHkFUnPgeRYHQlOdc7dw8uiX5m+zSjrfKd/VQNvsH0yqhfCyodJ9B
	JtIDzkhOP/EO5IVyzizUvTEWEG5HTXo/lkDCLD3UatmKch48xZbiCn7hMNPr/Cr8
	aqmwdQ==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js8hfhuux-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Fri, 25 Dec 2026 10:26:31 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b0cfe694c3so48844857b3.2
        for <linux-rt-devel@lists.linux.dev>; Fri, 25 Dec 2026 02:26:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798194390; cv=none;
        d=google.com; s=arc-20260327;
        b=Klaed1gRbIPmYT9uZryh6Ze+XZ0PWe7kQ1mcM8PGTHXYKirK8OdRT4Cpc+Tyx/X5AH
         yMtX9CorPEDfEH+2CKIGbQt222iWhXLVZXYi6fxQERGc/mDeaDYNI2mymDqJjZ3nSfZ5
         qZJRgbUAMHgwgn/giJ7FfgkQXieYXy9A9FU2+9CP4gMle+fGAL2sSGJalNr77prCO+Su
         6/Olar21caTWxP2zaHnuSNw3YW9AboeMGHGkWvCDYNLwMuBqEAUBFsPg2AXZF1JXgF6L
         YXCuYSZJI30kWo9s2Bbt8oSYbIa5OC5PAEa9SSMhCUjWsqkWVP0a2sR+pwb09dzsHuho
         tY4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=avMlflxaPMtjPWEChXRzmxRK0AP0uFIYmpvYLPAcF6k=;
        fh=seW9wNmWOQnYbkYYPEEIiFE4XhubD74Kp1CMhJdOza4=;
        b=Py8Xk8GqkR8exeHU91JFR0rUzuzJIEUfwm3T3QYSqQCJGSOochPfUub9TQ5Bgzdz4N
         FlVP01UWTEuxQn84TxBp/6T2Ftd70hLUuYtPuaT8vP+jVvpzK/qQe7oNj2wWxgQmmUf3
         B2g+NeJYyjITni2VKRkRLGjAdP3hiPPm2pjiwNsoRDWLKlxsmp3QfEyUSmwb96Id7AxF
         MKZ94YyA38ym7xf5hiQJEqM9vuxzSpWdJge/fQSiY3uMVqiY0XeiwIPx9AaNxygQFotQ
         ZXX9lZieYwu82Ht05ktH8cMW2yP5dT6nQeVqrioPnKJrI/3NRHpSTl9r1P4QJDJae5CC
         +mfw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798194390; x=1798799190; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=avMlflxaPMtjPWEChXRzmxRK0AP0uFIYmpvYLPAcF6k=;
        b=acca3481p7Q0hGZs/Gcql9szwEPu6FI3GdVLjSojr9DSA1P/PHaCa6QMYznYpbdoO7
         4RFPG1mzdNII2Sz2DVdNvolXgdzSyx0crh3gyy33Pm1EdYnGIjczVC2IpT/8TnDj8lUy
         gKGQzWsJwUaUqMAMj6vk9nhuxYtaONdyR7Md45K8xdb3cCaoaoeXaxmu8PD5ymOWj9Qk
         X+RDkbaaCrt/T5+sp6/KQ+V/iLf9/jh7uxXklAiDNW8cQdZzS847F1lHj7uHDR7Qgc7V
         BgME2gdmoswcIfIC89kImjdudtqdcVstzR5k+3RrejpGXMg24wyOUIuxAIp1vfzvfGqE
         H2Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798194390; x=1798799190;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=avMlflxaPMtjPWEChXRzmxRK0AP0uFIYmpvYLPAcF6k=;
        b=hWwfEgO6tp0Fkqy/EgVTivbQE1vnbc6kDWnowz3tGuJVbSGJNq9hnA3x5HaM6/mMWd
         Irp5hXr27c/OxqZZOX3s7Ah8rmUCA7bWFEoZ95q8GemJwqPKC/uZz3hbOwYYnifvbL6k
         fB8lmQEdK9cwP5fiiRvV3iq2ZOEmwbn6Lg1aR7zUxxWQ+aCRYZIm7ld/D4TtPy6Lav7Q
         pwVrGusAYSNN2dBlrud8FhcEPZ8xQPEKShKT3au8DGxfVxtZDhi2bxh0dJ5f075Fcfa3
         cLDk7rX6dMH90CkG04LiT7Tn6cymGhp1GkHaEffxz9G4kM6EqPtuyZt5ZxR5YmcQKVtv
         B1Cw==
X-Forwarded-Encrypted: i=1; AL+hErGbCx/CM78MIH/nqUT4t45lN+wGen6slWvc2rQx1l44vbw2P35TuDQyR0Opqu2uf2N6C/cJ/5m9X2S/2vf9MA==@lists.linux.dev
X-Gm-Message-State: AB4q+uERjMeF2RPi6c1Qo28u8nK35cEnWUFqEnlmYP0shzcm/Zj6OGgE
	b4wf96+uRKCf+BSsU1lfsuuisKKr9Li+Mmvr5oqJ7lIei88UzW85OAfVWZiirNVfOvEXAA8h3jZ
	k2I1pEs4IVYZzzN+B4iNXlCCmhW1eWFZXtHTAymOobpIe+NxYu4V46qPthBPlo0GLyAztivCdt+
	5JoFrPm5PDqp38xS9DaDglTEE0tveCt1Hz+McoUnwLRf59
X-Gm-Gg: AZFdTZdyNpw4mrluH2PZLoIbIgT/GewIHNl8TLT57qKNMxncoRtNStQrzfsoNYSTuv4
	FxU0MIydCpwlXw8sp2bqdLV37uXAGeBbBK/famK5KsBRJgsSgxHJNkt3cdOCVPv1Yby9WQaEEgr
	jbr6Yf6HxNSZcVptHxjBIA4R+FXLzqIOwoxOXtAyeeupGw5ReaHxYUeqmoOR21AvRsD/0s
X-Received: by 2002:a05:690c:6f85:b0:8b9:2a4:373 with SMTP id 00721157ae682-8b9192ca520mr46025597b3.39.1798194390251;
        Fri, 25 Dec 2026 02:26:30 -0800 (PST)
X-Received: by 2002:a05:690c:6f85:b0:8b9:2a4:373 with SMTP id
 00721157ae682-8b9192ca520mr46025537b3.39.1798194389736; Fri, 25 Dec 2026
 02:26:29 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261222-stmmac-safety-fixes-v8-0-b9c81659dd5d@oss.qualcomm.com>
 <20261222-stmmac-safety-fixes-v8-2-b9c81659dd5d@oss.qualcomm.com> <sashiko-outbox-285489@kernel.org>
In-Reply-To: <sashiko-outbox-285489@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 18:26:18 +0800
X-Gm-Features: Aa3M54oybbey2JtKANhj0AwdoPaPvcXfS7NbaLwEnYi3PF6Voy6wJic4ZzfpFh8
Message-ID: <CAPTcHHTY+7AZPOrO34vHViDhuNkARcNyG17qyEEChOYwu-gKYQ@mail.gmail.com>
Subject: Re: [PATCH net v8 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA0MSBTYWx0ZWRfXxwcz8k3mK2Mo
 qY6kcLU9uegNHnn7+SCrk000AlfT2Bl63Kb+qJWP4j3RzRK49THus1nUSsXMKM+OvmnkGpAOEcx
 3cU8kq0gkiptJYLRxE+hgGyO9+kTEy4=
X-Authority-Analysis: v=2.4 cv=OI+yTiaB c=1 sm=1 tr=0 ts=6b2e44d7 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=jau0nYatgBlVyV-a73wA:9 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-GUID: YM2DqfJUh_Cm_StpADODnc08t-QSmLTi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA0MSBTYWx0ZWRfX24KCEq671aUs
 zMZdyBbdUb/huZayUky4cAH956zoPROjQcJ5Vb9BIak0ayBJ+UxZB7bbQJuoS/WuB8HCSkp8bPk
 hDh72ow43wmiiy8hLMKj2h7cpd0eclwaZxaPfSe/ttYgyFKhcCFdyyJS29gFfy15euZC4Y6LMOb
 QtlpsaLi+lXjwKMZ6cp79143BhRYrWupElgIYNtG9cwIVnWkaH3Bl8lp37tTDFevpCNar1MhL3j
 zi5k05nx8nU0+02p3VMi4ZRMmD4+jtN73qgbhtubJ3Kew2tXDlN0htVXXIqCDdsExZU1IFmvppY
 c7m/qPhFmiIdrLdpytl4T2RbwbaVAbXXHb82J6wFgWLp+MS0ndO/J2URceGV54tqU/T9rdt7BZM
 EoF7RZDStJUZ7as0etjVWLWnKer9uMmcDXSZH27WZ+9SISpz/znNGxKOTQ4VtllduYdEhZhTdbF
 f/HDZ15AoCa0u8QCcgQ==
X-Proofpoint-ORIG-GUID: YM2DqfJUh_Cm_StpADODnc08t-QSmLTi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250041

On Wed, Dec 23, 2026 at 12:28=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 8 potential
> issues to consider:
> - [Medium] net: stmmac: XDP reopen cycles IRQs without draining safety
>   HW or phylink
> - [Medium] net: stmmac: unsynchronized safety status drain races with
>   safety ISR
> - [Medium] net: stmmac: __stmmac_open() registers IRQs before
>   phylink_start() and NAPI
> - [Medium] net: stmmac: NULL safety_cfg skips status drain on link up
> - [Medium] net: stmmac: dwxgmac3_safety_feat_config() omits BIT(5) in
>   ECC disable mask
> - [Medium] net: stmmac: toggle safety checkers while MAC Rx/Tx and DMA
>   are active
> - [Low] net: stmmac: safety_feat_config() relies on fragile all-zero
>   sentinel checks
> - [Low] net: stmmac: Fixes-tagged patch bundles new features and ethtool
>   -S counters
> --
>
> commit 3dc091ef9e6ab90227ae66403d455f971e3cd580
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> net: stmmac: fix MAC safety IRQ storm before handler registration
>
> This patch disables and drains hardware safety interrupt sources during
> stmmac_hw_setup() and stmmac_mac_link_down(), and re-enables them in
> stmmac_mac_link_up(), while moving phylink_start() and stmmac_vlan_restor=
e()
> after stmmac_request_irq() in __stmmac_open().  It also adds per-feature
> gating and new error descriptors to the XGMAC3 safety code.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net=
/ethernet/stmicro/stmmac/dwmac5.c
> > index f1bb981cab7cd..36e1de772a1ac 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > @@ -202,8 +202,45 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr=
, unsigned int asp,
> >       if (!asp)
> >               return -EINVAL;
> >
> > -     if (!safety_feat_cfg)
> > +     if (safety_feat_cfg) {
> [ ... ]
> > +             /* All-zero cfg: disable-only path, return without re-ena=
bling */
> > +             if (!safety_feat_cfg->tsoee && !safety_feat_cfg->mestee &=
&
> > +                 !safety_feat_cfg->mrxee && !safety_feat_cfg->mtxee &&
> > +                 !safety_feat_cfg->mrxpee && !safety_feat_cfg->prtyen =
&&
> > +                 !safety_feat_cfg->tmouten && !safety_feat_cfg->edpp &=
&
> > +                 !safety_feat_cfg->epsi)
> > +                     return 0;
> > +     } else {
> >               safety_feat_cfg =3D &all_safety_feats;
> > +     }
>
> [Severity: Low]
> Can safety_feat_config() take an explicit bool enable parameter (or use a
> separate disable callback) instead of encoding disablement as an all-zero
> struct?
>
Add an explicit bool enable parameter will change all the callers'
code, changes will spread across all platforms.
Separate disable callback looks odd as well beause there is already
configuration callback, should use it as a central callback for both
enable and disable I htink.
Would need maintaners' comments if separate callback is prefered.

> stmmac_safety_feat_configuration() already receives bool en, and
> safety_feat_config is a driver-private callback with only two
> implementations (dwmac5_safety_feat_config() and
> dwxgmac3_safety_feat_config()) and one call site.  Overloading a single
> pointer forces both callbacks to duplicate a manual per-field zero check
> that is easy to desync when struct stmmac_safety_feature_cfg grows.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/n=
et/ethernet/stmicro/stmmac/dwxgmac2.h
> > index f8ab347f7b5b9..c7bb4d3d215cb 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > @@ -274,10 +274,20 @@
> >  #define XGMAC_ADDR                   GENMASK(9, 0)
> >  #define XGMAC_MTL_RXP_IACC_DATA              0x000010b4
> >  #define XGMAC_MTL_ECC_CONTROL                0x000010c0
> > +#define XGMAC_MTL_ECC_CONTROL_MTXED  BIT(0)   /* MTL Tx FIFO ECC Check=
er Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_MRXED  BIT(1)   /* MTL Rx FIFO ECC Check=
er Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_MGCLED BIT(2)   /* MTL GCL ECC Checker D=
isable */
> > +#define XGMAC_MTL_ECC_CONTROL_MRXPED BIT(3)   /* MTL Rx Parser ECC Che=
cker Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_TSOED  BIT(4)   /* TSO Memory ECC Checke=
r Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_HDMAED BIT(6)   /* HDMA ECC Checker Disa=
ble */
> > +#define XGMAC_MTL_ECC_CONTROL_RXFED  BIT(16)  /* MAC RXF Memory ECC Ch=
ecker Disable */
>
> [Severity: Medium]
> Does XGMAC_MTL_ECC_CONTROL omit BIT(5) for the DMA descriptor cache ECC
> checker?
>
BIT5 is not defined in XGMAC databook, keep the logic unchanged.

> XGMAC_DMA_ECC_INT_ENABLE defines XGMAC_DCEIE right after XGMAC_TCEIE, and
> dwxgmac3_dma_errors[] defines DCES/DAMS/DUES right after TCES/TAMS/TUES.
> Because XGMAC_MTL_ECC_CONTROL uses active-high disable bits and clearing
> XGMAC_DMA_ECC_INT_ENABLE only masks correctable-error interrupts, leaving
> BIT(5) cleared in dwxgmac3_safety_feat_config() on cores with descriptor
> cache ECC would allow uncorrectable or address-mismatch faults to assert =
the
> safety IRQ during setup or link-down.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > index c43e8c597a09c..cd19210258fb3 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> [ ... ]
> > @@ -837,26 +839,113 @@ static int
> >  dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
> >                           struct stmmac_safety_feature_cfg *safety_cfg)
> >  {
> [ ... ]
> > +     if (safety_cfg) {
> > +             /* 1. Disable and drain ECC interrupt sources */
> > +             writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> > +             writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> [ ... ]
> > +             value =3D readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> > +             writel(value, ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> > +
> > +             value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> > +             writel(value, ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> [ ... ]
> > +     } else {
> > +             safety_cfg =3D &all_safety_feats;
> > +     }
>
> [Severity: Medium]
> Should the status drain also run when safety_cfg is NULL?
>
I think no need, the previous disable already done the drain, so
before re-enable no erros can be accumulated, so no need to do drain
before re-enable.


> All in-tree XGMAC platforms and DT-based DWMAC5 platforms leave
> priv->plat->safety_feat_cfg as NULL, so stmmac_mac_link_up() takes the el=
se
> branch in both dwxgmac3_safety_feat_config() and dwmac5_safety_feat_confi=
g()
> without draining stale status registers.
>
> Because stmmac_hw_setup() starts the MAC and DMA after the initial drain
> (and stmmac_xdp_release() frees IRQs without disabling safety hardware), =
any
> fault latched before link-up stays pending and fires a spurious safety IR=
Q
> or triggers a reset via stmmac_global_err() as soon as link comes up.
> Assigning all_safety_feats before draining avoids this asymmetry.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 39a65e9753ab9..74f8eafc035bf 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -1085,11 +1085,32 @@ static int stmmac_mac_finish(struct phylink_con=
fig *config, unsigned int mode,
> >       return 0;
> >  }
> >
> > +static void stmmac_safety_feat_configuration(struct stmmac_priv *priv,=
 bool en)
> > +{
> > +     if (priv->dma_cap.asp) {
> > +             if (en) {
> > +                     netdev_dbg(priv->dev, "Enabling Safety Features\n=
");
> > +                     stmmac_safety_feat_config(priv, priv->ioaddr, pri=
v->dma_cap.asp,
> > +                                               priv->plat->safety_feat=
_cfg);
> > +             } else {
> > +                     struct stmmac_safety_feature_cfg disable_cfg =3D =
{};
> > +
> > +                     netdev_dbg(priv->dev, "Disabling Safety Features\=
n");
> > +                     stmmac_safety_feat_config(priv, priv->ioaddr,
> > +                                               priv->dma_cap.asp, &dis=
able_cfg);
> > +             }
> > +     } else {
> > +             netdev_dbg(priv->dev, "No Safety Features support found\n=
");
> > +     }
> > +}
>
> [Severity: Medium]
> Can draining safety status registers in stmmac_safety_feat_configuration(=
)
> race with stmmac_safety_feat_interrupt() in hardirq context?
>
> There is no lock shared with the safety ISR and no synchronize_irq() when
> disabling safety features in stmmac_mac_link_down(), stmmac_mac_link_up()
> (with non-NULL safety_feat_cfg), or stmmac_resume() -> stmmac_hw_setup():
>
> CPU0 (kworker / process)            CPU1 (<hardirq>)
> stmmac_mac_link_down()              stmmac_safety_interrupt()
>   stmmac_safety_feat_config()         stmmac_safety_feat_irq_status()
>                                         readl(MTL_SAFETY_INT_STATUS)
>     val =3D readl(MTL_ECC_INT_STATUS)
>     writel(val, MTL_ECC_INT_STATUS) <-- drains detail status
>                                         handle_mtl_err()
>                                           readl(MTL_ECC_INT_STATUS) =3D=
=3D 0
>                                         returns non-zero (!corr)
>                                       stmmac_global_err() <-- no fault lo=
gged
>
> In the reverse order, draining before the ISR reads the summary status
> silently drops an uncorrectable error and skips stmmac_global_err()
> recovery.
>
> Without synchronize_irq() in stmmac_mac_link_down(), an in-flight safety =
ISR
> can also keep accessing safety registers across stmmac_mac_set(..., false=
)
> or platform clock gating during stmmac_suspend().  In addition,
> stmmac_suspend() leaves the safety IRQ registered, so stmmac_resume() ->
> stmmac_hw_setup() runs DMA SW reset (re-enabling default FuSa interrupts)
> and drains status while stmmac_safety_interrupt() is live.
>
The race is real, but the drain only runs when the checkers are being
reconfigured, never in steady state:

 - stmmac_hw_setup(): right after the DMA SW reset, so any latched
   status predates the reset.
 - stmmac_mac_link_down(): the datapath is being torn down and the
   checkers are about to be disabled.
 - stmmac_mac_link_up(): the checkers have been disabled since the last
   link down / hw_setup, so any latched status is stale.

In all three cases the drained status is meant to be discarded. If the
ISR loses the race, it drops an event that the drain would have dropped
anyway. If it wins the race on the summary register but finds the detail
status already cleared, the worst case is one extra stmmac_global_err()
reset. That is a one-shot event and cannot turn into a storm, because
the checkers stay disabled until link up.

v6 closed this window with a spinlock shared with the ISR. When there is
no dedicated safety IRQ (priv->sfty_irq <=3D 0), stmmac_interrupt() checks
the safety status on every DMA interrupt, so the lock was taken, and its
cacheline dirtied, on the RX/TX hot path under load. Given how narrow
and benign the window is, v7 dropped the lock.

Regarding suspend/resume: the safety IRQ staying registered across
suspend, and stmmac_hw_setup() reprogramming the safety features while
it is live, predate this series. Before this patch, resume already
enabled the safety features with the handler registered; this patch only
adds the drain there.

> >  static void stmmac_mac_link_down(struct phylink_config *config,
> >                                unsigned int mode, phy_interface_t inter=
face)
> >  {
> >       struct stmmac_priv *priv =3D netdev_priv(to_net_dev(config->dev))=
;
> >
> > +     stmmac_safety_feat_configuration(priv, false);
> > +
> >       stmmac_mac_set(priv, priv->ioaddr, false);
> [ ... ]
> > @@ -1199,6 +1220,8 @@ static void stmmac_mac_link_up(struct phylink_con=
fig *config,
> >
> >       if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
> >               stmmac_hwtstamp_correct_latency(priv, priv);
> > +
> > +     stmmac_safety_feat_configuration(priv, true);
> >  }
>
> [Severity: Medium]
> Does toggling safety features outside stmmac_mac_set() leave live traffic
> running without hardware ECC, DPP, and FSM protection?
>
> Both dwmac5_safety_feat_config() and dwxgmac3_safety_feat_config() disabl=
e
> the hardware ECC, data-path parity, and FSM checkers themselves, not just
> interrupt reporting.  Disabling them before stmmac_mac_set(..., false) on
> link-down and re-enabling them after stmmac_mac_set(..., true) on link-up
> (and after stmmac_start_all_dma() in stmmac_hw_setup()) lets frames trave=
rse
> the FIFOs while checkers are off, which can break safety coverage or trig=
ger
> spurious uncorrectable errors once checkers are turned back on.
>
> Should safety features be disabled after stmmac_mac_set(..., false) in
> stmmac_mac_link_down() and re-enabled before stmmac_mac_set(..., true) in
> stmmac_mac_link_up()?
>
Make sense, will make the change.

> [ ... ]
>
> > @@ -3734,8 +3749,10 @@ static int stmmac_hw_setup(struct net_device *de=
v)
> >                       return ret;
> >       }
> >
> > -     /* Initialize Safety Features */
> > -     stmmac_safety_feat_configuration(priv);
> > +     /* Disable and drain FuSa HW before IRQ registration to prevent
> > +      * a default-enabled safety IRQ storm during request_irq().
> > +      */
> > +     stmmac_safety_feat_configuration(priv, false);
>
> [Severity: Medium]
> Does stmmac_xdp_set_prog() still hit the safety IRQ storm on XDP attach o=
r
> detach?
>
> When toggling XDP on a running interface, stmmac_xdp_release() calls
> stmmac_free_irq() and stops DMA/MAC without calling
> stmmac_safety_feat_configuration(priv, false), and stmmac_xdp_open() late=
r
> calls stmmac_request_irq() without draining latched safety status.
>
> In addition, phylink stays active during stmmac_xdp_set_prog(), so
> phylink_resolve() can run stmmac_mac_link_up() ->
> stmmac_safety_feat_configuration(priv, true) between stmmac_xdp_release()
> and stmmac_request_irq(), re-arming safety interrupts right before IRQ
> registration.
>
XDP path issue is not covered in this series because it is not tested
at all in my device. Separate patch may needed to address the same if
people face the same issue when enable xdp.

> [ ... ]
>
> > @@ -4226,14 +4243,14 @@ static int __stmmac_open(struct net_device *dev=
,
> >
> >       stmmac_init_coalesce(priv);
> >
> > -     phylink_start(priv->phylink);
> > -
> > -     stmmac_vlan_restore(priv);
> > -
> >       ret =3D stmmac_request_irq(dev);
> >       if (ret)
> >               goto irq_error;
> >
> > +     phylink_start(priv->phylink);
> > +
> > +     stmmac_vlan_restore(priv);
> > +
> >       stmmac_enable_all_queues(priv);
> >       netif_tx_start_all_queues(priv->dev);
> >       stmmac_enable_all_dma_irq(priv);
>
> [Severity: Medium]
> Can moving stmmac_request_irq() ahead of phylink_start() and
> stmmac_vlan_restore() drop RX interrupt notifications on GMAC and MAC100?
>
> At this point MAC Rx/Tx and DMA are already running from stmmac_hw_setup(=
),
> while NAPI queues and DMA IRQs are still disabled.  On DWMAC_CORE_GMAC an=
d
> DWMAC_CORE_MAC100 in single-IRQ mode, any shared or MAC/PCS/LPI interrupt
> firing during phylink_start() or stmmac_vlan_restore() enters
> dwmac_dma_interrupt(), which unconditionally writes (intr_status & 0x1fff=
f)
> to DMA_STATUS even when DMA_INTR_ENA_RIE is 0.
>
> Any RX frame DMA'd during link bring-up has its DMA_STATUS_RI cleared
> without scheduling NAPI, stalling reception until another packet arrives.
>
The window between stmmac_request_irq() and stmmac_enable_all_dma_irq(),
where the handler is registered while DMA is running with RIE cleared,
already exists before this patch, and stmmac_xdp_open() has the same
ordering. This patch only moves phylink_start() and
stmmac_vlan_restore() into it, which makes it slightly longer.

phylink_start() has to stay after stmmac_request_irq(): otherwise the
link can come up and stmmac_mac_link_up() can re-enable the safety
checkers before the safety IRQ handler is registered, which is the
storm this patch fixes.

The effect on GMAC/MAC100 in single-IRQ mode is that an RI raised in
this window may be acknowledged without scheduling NAPI, and RX
processing is delayed until the next interrupt. That is a pre-existing
issue in dwmac_dma_interrupt() and is not specific to this change, so I
would rather address it separately.

> > diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
> > index 528da651ed7f0..dda37b711eb21 100644
> > --- a/include/linux/stmmac.h
> > +++ b/include/linux/stmmac.h
> > @@ -159,15 +159,17 @@ struct stmmac_txq_cfg {
> >  };
> >
> >  struct stmmac_safety_feature_cfg {
> > -     u32 tsoee;
> > -     u32 mrxpee;
> > -     u32 mestee;
> > -     u32 mrxee;
> > -     u32 mtxee;
> > -     u32 epsi;
> > -     u32 edpp;
> > -     u32 prtyen;
> > -     u32 tmouten;
> > +     u32 mrxfee;   /* XGMAC3: enable MAC RXF memory ECC */
> > +     u32 hdmaee;   /* XGMAC3: enable HDMA memory ECC */
> > +     u32 tsoee;    /* enable TSO memory ECC */
> > +     u32 mrxpee;   /* enable MTL RX parser memory ECC */
> > +     u32 mestee;   /* enable MTL EST (GCL) memory ECC */
> > +     u32 mrxee;    /* enable MTL RX FIFO memory ECC */
> > +     u32 mtxee;    /* enable MTL TX FIFO memory ECC */
> > +     u32 epsi;     /* GMAC4: enable parity port for external interface=
 */
> > +     u32 edpp;     /* enable data path parity protection */
> > +     u32 prtyen;   /* enable FSM parity checking */
> > +     u32 tmouten;  /* enable FSM timeout feature */
> >  };
>
> [Severity: Low]
> Should the new XGMAC3 feature additions be split out of this Fixes-tagged
> patch?
>
> Because this commit carries Fixes: 5c2215167d12 ("net: stmmac: Add driver
> support for common safety IRQ"), it is queued for stable backporting.
> Adding unused mrxfee and hdmaee fields to struct stmmac_safety_feature_cf=
g,
> exposing six new ethtool -S counters in dwxgmac3_mtl_errors[], and changi=
ng
> XGMAC_RCWE handling in dwxgmac3_handle_mac_err() are unrelated to the IRQ
> storm fix and widen the backport surface; feature additions belong in a
> separate patch for net-next.
>
 The six new dwxgmac3_mtl_errors[] entries are dropped from this series
and will be sent to net-next separately. The XGMAC_RCWE change is
dropped entirely: the unconditional write-back clears
MAC_DPP_FSM_INT_STATUS in both clear-on-read and write-1-to-clear
modes, so it is not needed.

mrxfee and hdmaee are needed by the fix itself. Before this patch,
dwxgmac3_safety_feat_config() wrote 0 to MTL_ECC_CONTROL, which enabled
all ECC checkers including RXF and HDMA. With this patch the disable
path sets all checker-disable bits, including RXFED and HDMAED, and the
enable path clears them per safety_feat_cfg field. Without these two
fields, nothing would clear RXFED and HDMAED again, so the RXF and HDMA
ECC checkers would stay disabled after the first link down, which is a
regression compared to the current behavior.

pw-bot: cr

Best Regards,
Hongmei Xu
