Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408131;
	b=GWKHmp3CKyKySVRWXLz+S0z1+Osf7zGAAEs3wFAAGm1kD58qiW2szhhWsoZQiyvvBdSy
	 L4xaNj/ceCpbJcmNZBhLEjrPBhY3P/eqydNWgy4H2u0DHNx0stSmZ+WLxplWplf7qDDO3
	 oZ4cV1ONybKscXZAtpk3ZqMwEBHVqSkl4+PSCP1ijg+yGCFNakI72fsU6I1OQmb17jIyt
	 Pa87D92sQhUJTu+AgUS5t91mjtTEqIUl8Ym2eo1BBPDQHhwif4itLeWHI95R1dwSBrMuN
	 FzkJlgdyzJ7Tk2irxnFbOfCjM9HRvKeY40ojsdYPOkv/kzLqJSV4PMXtRHePWoVSbZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408131;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QOhdPZCTP57haJpLBpiAXQwSppjEgy4zzMLzeOGT7wo=;
	b=QcsqcmKVm+pZ+QZl9ilIKKZzfs041E06Gm+Ql+O7gOFIfcif0OfcFZaf0wJzNCJSmi2N
	 Dibs678m5YkZ21TXXP/TAt9HZJCEiAGNxgmZRZ62szP8RxiZPTyS28LsSlMhAgfdvp1x+
	 dpK0bIaVctLN2WoVknbb8itK7QhsJAqx3/3hFbbcS/uFy+hI8VdFnqQ1QFaeIrGtKlCs+
	 oCDVGXmpOY0H+x6a3qgDMFizozt4WfkrGdm0YKst/+PGQ038KykLtFnRPX3D34WqWG+Nb
	 Z5X06jQZOWcm5C+HNWrUxsY4e5n/zlUSjBcfSB3OM94wmfkTDW8W0RC42csKJ707i/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MUHwXt9s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA9C606A31D
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 08:02:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MUHwXt9s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AB2E1F01562
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 08:02:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408131;
	bh=QOhdPZCTP57haJpLBpiAXQwSppjEgy4zzMLzeOGT7wo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MUHwXt9s2T4nMz5FAHag0fhxzx9eWWf7F16LmnREctUFsz8KfsSLHd1bdNq3djWmt
	 evGBvnfeWja40hm1sIUNONiuGrfqLPpArRvLRbQbIUk/fBFjWrcvqTTpyXBI1+tVw8
	 lzUHjY3G963E0Z+IJPqpMYEXVHnJJSqDCxk8DoE8fNGnsRCFSX2e2LY5RJ6DG8dG9q
	 VNkVkcJVe0krJgSN/WwHQkJSeYQj4v0mimxnPeZ0mHdlpK7McGsnZGTwaqeaFyPlA/
	 QpFvuljNxPqgndXFmp3Ro/q4I6kTtNTpzLpUS7gqpXotWR+Cx3UAuQcRVm3ZudNSlf
	 Q7J4GX55mpPTg==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso16139161fa.1
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 00:02:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFVea3APyiR3QuBz27RxeD2WOoXH8u1y58G7MkaFTTpK5TxMjlStRP6jC9ci0VZ9fXWaf56QZmMLolBJGA5wg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFFbXik2Afmou2d/x+Tc2Clv29X7fDn2654ichPoJJpHlXHR4G7
	3bpgH14OCtGmwZcpabj8qOH2Alk8BEHuLL3Lw96ydMeGSpxse+shZwBeGkyiFzH5a5kOvP43el0
	23UE4kEa5XucYecLVeSORFZu3I5029zA=
X-Received: by 2002:a2e:bc05:0:b0:3ae:854f:d042 with SMTP id
 38308e7fff4ca-3ba076e9b64mr3921631fa.12.1797408129848; Wed, 16 Dec 2026
 00:02:09 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261212054622.22107-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261212054622.22107-1-shanshanzhang711@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:01:56 +0100
X-Gmail-Original-Message-ID: <CAD++jLk2juHnq3SziqwrPVQ7VNsHnDw-VmTMQq0PZ9KGmdoAig@mail.gmail.com>
X-Gm-Features: Aa3M54qMBZopRXboqdTzm9_GZK-7yeReFRBCudSDQoDSMcJvPhMztbkuS6jQXGk
Message-ID: <CAD++jLk2juHnq3SziqwrPVQ7VNsHnDw-VmTMQq0PZ9KGmdoAig@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: microchip-sgpio: Use raw locking for IRQ context
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Steen Hegelund <Steen.Hegelund@microchip.com>, 
	Daniel Machon <daniel.machon@microchip.com>, UNGLinuxDriver@microchip.com, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, linux-rt-devel@lists.linux.dev, 
	Colin Foster <colin.foster@in-advantage.com>, Michael Walle <michael@walle.cc>, baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 6:46=E2=80=AFAM ShanShanZhang
<shanshanzhang711@gmail.com> wrote:

> The SGPIO IRQ chip callbacks run in genirq atomic context, and the
> chained parent handler runs in hardirq context.  sgpio_readl(),
> sgpio_writel() and sgpio_clrsetbits() access the MMIO regmap from those
> paths.
>
> On PREEMPT_RT the default regmap spinlock_t is sleeping, so set
> .use_raw_spinlock to use a raw spinlock instead.  The MMIO bus uses
> fast I/O and the protected sections only perform short register
> accesses.
>
> Also convert priv->lock to a raw spinlock; microchip_sgpio_irq_settype()
> holds it across the IRQ register updates in atomic context.
>
> Fixes: 2afbbab45c26 ("pinctrl: microchip-sgpio: update to support regmap"=
)
> Fixes: 7996c5f5ec7a ("pinctrl: microchip-sgpio: lock RMW access")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Makes sense, patch applied.

Yours,
Linus Walleij
