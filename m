Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796211218;
	b=UMRIDh01m7dFVHDZfB5CvdG+/ALhOjyaa2nv5QEHt8Vt+6OFTV6PxMQgWP+KO4yYUH1P
	 RUuwppT4HowJju9nyl3FByCoxg1h78hZ+I+/QWG+uD98Cnb3pah97PtYeXM8UWf+ILnV/
	 iqJ5HiQDbk81V4QAy5fMT4x34jafxDGqF9WYFWeqYNxSUasc/EBqRqUK5FUVWwtlbjR/8
	 sc58k7XceWNtoeTfTgXj5LLMp1J+O9HGdhOU9Wto/3ptiWhQGrdTy5pHrc7x8LCNnut/r
	 +k1UgCgOM6U1WFPW8Xgdg5wdCHAOlPBdbSdql0NZMLj3rtbauUyby4Hv2NoNUAdoQjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6KW7AaNYtGSkNccMpXE0BdzWwfYPWWuuPK5+P+d8sdE=;
	b=2W7yW1Uq/s4E7HMgxsxmCw136A7ZBT84Hfn70dnCa8LY/7Wvf/fG8pAH/1auV6kmdJD7
	 q42UjSs5D3D8fdmzniJg9XMZKLZyUrJ1BcV3r5LclYTRU6e7hRJBcEGN/LU+XRWLOlmDL
	 9g9cyAFjJ6BIJ5EnJGZVV+EeXHDgvARwZTs5fX9ylEHdv/BCf+WgR/J1Hpb6OQaWQTazx
	 8k7sbBaJPwz+KZ5c3BlnD0F21y9n2m00r4Y+h4LX1EAG+opflaisH0JcxUvgo/stgm5jA
	 tcuk+xNqshbl/RZle2yXd39enqGa8v1mJd5b/w3rVAwb/K1qPL2DHfZjNdlh0we2Teg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YhnrTUuz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F8B4606A31A
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 11:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F8B4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YhnrTUuz
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-9211bbce3abso99496626d6.3
        for <linux-rt-devel@lists.linux.dev>; Wed, 02 Dec 2026 03:33:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796211217; cv=none;
        d=google.com; s=arc-20260327;
        b=WupFmq4E1UP6yNa1exYRbx4VqIErt0ohiyVRBCKx3gOmmOejhCUNfyoCRfaUl/w97m
         BL7hOrZ1B6k6f5qJaNlBjxqwl912sWeffJTAXe4Ruj1OHNm2Ze5JoheH0vhJda73ddZn
         KQKvLpQ1GSk+HIow6SEBDM3q++NiGfLrEufceThmVa4ftpiIMYFYa2n/q7Z9N6xQu598
         y4ESKvpD9Q3WV+mbqFHs4VEk3HrEWvM0aB4DL+bECnT3tvTK0FcalWZg1D1+bGwR9Tfa
         W16kWHfW9uBuGTBu4lJQ2u8RxqyLga01ZLcm9Yvlw2wYKYBm9epIFFoQJbvz5/i0lljh
         YdJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6KW7AaNYtGSkNccMpXE0BdzWwfYPWWuuPK5+P+d8sdE=;
        fh=JvUGZGARogBQmZpokEzETirquChjACViarr83sz8Wd4=;
        b=sLpah1fucATPcAvJFMsdrlEOR+EnJkSSzLCDZ8CfiNjP4JWijb73dyH7+VBOUCUW3k
         nSpLA9DbMIfm0ZS/L3F3ikOXiTlqN9vKgI0291/P7aj8ApnadSBavB3Xhn2Bj7VkCOOP
         1OmDziTK5gg2ygQ7pxpiDnQjPqQSJVpupDwm2IvyBGi3w6toexIq3pZJcaUsh3HWy30s
         +PBBvPc90bvw/fvRMkJnPL81qdrtUzr7tovmAziCQbNfk9rvz5Zhjtct1oXijUDajEm+
         UAfOBM9CTZUYP69CJsvlmqXW9VGeyruwzFPeRJq/pUukwokw9/0o2QwrpoA7Tpk05lV4
         jsrQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796211217; x=1796816017; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6KW7AaNYtGSkNccMpXE0BdzWwfYPWWuuPK5+P+d8sdE=;
        b=YhnrTUuzZ3HItAv1llVxhbjWDsCzdeJTLgKjTDGAaIQX2uyPw3ETDBisBxaIzGFLdZ
         AW9skknnimaFmnykV8+i6bYCpJNYFf1tONAHsOKX0+h+/6XI/Wfp/vDMTFUUsULYNtap
         WbP2aNXJ0auSILB8dk+vRwVJlVAn6S1r6QffODG3vOXSlkoLSAUASfUitdQNIEL49Yfy
         C2FQ8qFKgfY671Deu1Hi0cBwy1n1F5frQXF1366rS7X7R3rCi/YanthUlyjI6C1b+Sbg
         j+zalLg6d/AwgbCizFyKL0mXp1TzVq2865onMk2nxdXgUEduVBtKHnywRQxNQimqKCOh
         xqHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211217; x=1796816017;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6KW7AaNYtGSkNccMpXE0BdzWwfYPWWuuPK5+P+d8sdE=;
        b=jv73dKfgJ0uBhBucSW2/DiiBqq2g6AvJ/4F/ktlv90mc0ru92ethrYwRFmuMuDbfl6
         SEDzE1ltztoPzTfnA5hxj2ACwjpb7DBibqdkKjVpprt2CYIoUtlUIiwDnuIm3SzeZ4Mj
         fEicnbOIHgDUisB8KfhYUiZ6+pqQk/CtVz3UhzDrWcmSpdjaPKNnb1NZGCD83RwUyjGg
         kuQomYjh+/oj2pOxrUb/4pYefR9FsEzv9B//8MS+2+wSAoti3UcqJpammuNQTB7KO8w9
         PlT/bC0PTd8bYj5kLICgGV68Zh4M1Lb9SIv4Gegdy7Op1aGD/SH+EXk2ZGyPbwORm/UJ
         qYlQ==
X-Forwarded-Encrypted: i=1; AL+hErGS54hoU0otLHX0UGw8nIFJhGdwSDzrpaiQK00k/dMXqJ0l0LAspegCztt+y8JT5X18+RnRkwz6UwqqwI6tWQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9zSmQCX0JL5b/Tl3lqgcY0rlpq6+6ckj7HmpkelCTydE9iaPc2
	N1vX+xb9so9o1txCnt3BTbZEeyDI6wA36RagRkUK7EhXY4WkKx0k0AO9whguOa4EM1RHH4dBOrp
	Dedqbr2X2+vBjhNMfO0SoZesz+U3K4ks=
X-Gm-Gg: AZFdTZeHMJWUoTExsZfmhZ/EazDQhz/PpMiIwNZ3faydgZGfbdevnbfMEQOlXABvplJ
	Jk+w2HEc/zpb7hu3O7b9OBbkccx60nA5tq17h2Bod7DAznuSgol+Q4ihFvZbhgUU9T/jDf0bzmf
	CJPse1nip9Y0y2D1Vl8hBqsNf3GLkUEPXhtuxepSLbxSNTVa6n0C+I62qAGBwgcfSq1il+kFrMz
	2DhVbX9qXW4ScG6I6qzZoAmjOlKd0cnlFrooV5R4oIvl2gEoThgIBBbvekzo0CDiyPdl2CQ/5Jg
	PleEoLklWkXHuuagmaaSHhPDiYLygt5c/WH/Uznd3nAv5tQKzBQBBUQPWuNx0FyKmGtRf7yPHi8
	1JmLDtyZjbtqy6z39o/yh4OBpZ3zEZyhNPtYYcg==
X-Received: by 2002:a05:6214:5682:b0:921:743f:849 with SMTP id
 6a1803df08f44-921743f0b9dmr552620236d6.20.1796211217071; Wed, 02 Dec 2026
 03:33:37 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201091256.3000677-1-zxyan0222@gmail.com> <37f2c70f-d37a-4022-a5d3-b2863db7c940@bootlin.com>
In-Reply-To: <37f2c70f-d37a-4022-a5d3-b2863db7c940@bootlin.com>
From: zhu xin <zxyan0222@gmail.com>
Date: Wed, 2 Dec 2026 19:33:24 +0800
X-Gm-Features: Aa3M54rvxKKVfRYURMp8AYfDRxmPoCZhsMdXls5LNmBvK-DhsnxTqqZWXWS5C88
Message-ID: <CAP7veTLihDiX348nW-Jqp_q8MJCgbKqGpBe2aj8W_7vdN=jBtw@mail.gmail.com>
Subject: Re: [PATCH net] net: stmmac: remove STMMAC_DOWN
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Jose Abreu <Jose.Abreu@synopsys.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, ClarkWilliams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Maxime,

Thanks for the review.  I saw the sashiko review result.

Regarding the use-after-free in stmmac_xdp_xmit() that sashiko flagged
(racing with XSK pool teardown): the old STMMAC_DOWN check never covered
that path either, so this patch doesn't change it.  Since it's orthogonal
to the interrupt-storm fix here, I'd rather address it in a separate
patch than fold it into this one.

As for this patch, I'll keep it as v1 without resending.

Thanks,
Zxyan

On Wed, Dec 2, 2026 at 5:04=E2=80=AFPM Maxime Chevallier
<maxime.chevallier@bootlin.com> wrote:
>
> Hi,
>
> On 12/1/26 10:12, Zxyan Zhu wrote:
> > STMMAC_DOWN was introduced by commit 34877a15f787 ("net: stmmac: Rework=
 and fix
> > TX Timeout code") to mark the window where stmmac_reset_subtask() runs
> > dev_close()/dev_open().  However, the flag is only ever set and cleared
> > inside stmmac_reset_subtask(), yet most of its call sites treat it as i=
f
> > it meant "interface is down".  That mismatch is not just misleading, it
> > is the source of an interrupt storm.
> >
> > On a PREEMPT_RT system, fault-injecting an uncorrectable dwxgmac2 safet=
y
> > error (src3 FSM RX parity) while traffic is running makes
> > stmmac_global_err() schedule stmmac_reset_subtask(), which does
> > dev_close()/dev_open().  While dev_close() blocks in synchronize_net()
> > waiting for an RCU grace period, a pending level-triggered DMA interrup=
t
> > makes the handlers bail out early:
> >
> >         /* Check if adapter is up */
> >         if (test_bit(STMMAC_DOWN, &priv->state))
> >                 return IRQ_HANDLED;
> >
> > without clearing any interrupt status.  The level IRQ stays asserted, t=
he
> > interrupt counter storms from ~2.7k to ~14M in about 28 s (~500k irqs/s=
),
> > starving the rcuc kthread so the RCU grace period never completes:
> >
> >         rcu: INFO: rcu_preempt self-detected stall on CPU
> >         rcu:     0-....: (7499 ticks this GP) ... rcuc=3D7499 jiffies(s=
tarved)
> >
> >         __wait_rcu_gp
> >         synchronize_rcu_normal
> >         synchronize_rcu_expedited
> >         synchronize_net
> >         dev_deactivate_many
> >         __dev_close_many
> >         netif_close_many
> >         netif_close
> >         dev_close
> >         stmmac_service_task
> >
> > The board then panics on panic_on_rcu_stall.
> >
> > The STMMAC_DOWN early-returns do not actually protect anything: the
> > concurrent teardown is already serialized by free_irq(), which
> > synchronizes with in-flight handlers before freeing the DMA descriptors=
,
> > so the interrupt handlers can run normally during the reset window.
> > Remove the flag entirely and let the handlers clear the interrupt statu=
s
> > as they normally do.  This matches the direction suggested by the stmma=
c
> > maintainer: the flag only causes problems while the call sites already
> > work without it.
> >
> > The remaining uses are covered by existing mechanisms instead of a
> > dedicated flag: stmmac_service_event_schedule() is already guarded by
> > STMMAC_SERVICE_SCHED; stmmac_xdp_xmit() and stmmac_xsk_wakeup() now tes=
t
> > STMMAC_RESETING, which stmmac_reset_subtask() sets before dev_close() a=
nd
> > clears after dev_open(), so the whole reset window (including the
> > ndo_open() half, where netif_running() is already true before the DMA
> > rings are rebuilt) is rejected; and stmmac_reset_subtask() is guarded b=
y
> > STMMAC_RESET_REQUESTED plus STMMAC_RESETING.
> >
> > With the fix, on a local board (dwxgmac2), injecting the same safety
> > error while traffic is running completes the reset cleanly and the main
> > IRQ counter no longer storms.
> >
> > Fixes: 34877a15f787 ("net: stmmac: Rework and fix TX Timeout code")
> > Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> > Link: https://lore.kernel.org/netdev/20240327110142.159851-1-cathy.cai@=
unisoc.com/
> > Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
>
> Thanks for working on this. The commit log is quite verbose and the
> "why" is drowned in details, if you need to resend when sashiko/clashiko
> look at this, feel free to reduce a bit the commit message or even
> better, write it by hand :)
>
> Anyway,
>
> Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
>
> Maxime
>
