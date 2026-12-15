Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.210.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797364680;
	b=Rm2v7Zkcdcuzd2Z9MhfauOW2Q5FO/cynsLJVkQc3zUP2g3cmC8SVNv/pq4IFStEfi/3B
	 X3t0f8Jcu7v12hYCpkfO14SAdQ5NQHeTyzKlCTdwAmmiHHDdV+Zk7C8Qwd1symZUmEHia
	 wFYUI5LVOfASQVjT6boRf2LuFawL9VfCELbR1R8fxks460LzebLv94PwTTEZQ34gbqx36
	 6H/dgmK3CIo0pm881vEb8wem4N52/G1d96QqChyJyfD+k+JNumxpeqTyXWVzoCmauYqKl
	 ISK71bPCcl5lm2X679d3U5WoHcMJ5eXF8NKaO8XEn+EW4vUAtFEOPCKBzQFhJCwrWyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oysot4U2RoevpNhNwpFn69oFEieXgrgFnMiUIMDYOlc=;
	b=UgUJHVaHYcUbSMUkDdrFEEKfOGNwOFrMY1e9pOhFgE2wNUO0NyDZwxe167riSrkCVPL1
	 x6sh0wNbSpSRMh9cYik0aTYjwTdRQu/cqza3m5GueFKnXDAKx1IWQv7VyyT/AIUXGkIQm
	 CBCunUFwCs2qKSImmm2LG4gNCIBNjG+jSci8OKbK7pWHJBhxrxWqWhy7jD2pjXuBBUyey
	 BOXInRAVYbsaK10x5x+zb3jFBNF0xR2Gdz4FkfqRUOEse9aqmT9nm+pYQA1gtB6Fiq5fr
	 TUK/6doL/JIP/zG9TJj4MG2fJW5IXAwI1KuHKQ14C/PlyknNWDqCfmthy1WeTGuV9Tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=CmiKNyzp;
	arc=fail smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A2C0606A31D
	for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 19:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A2C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=CmiKNyzp
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e060f22dc2so667708b3a.0
        for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 11:57:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797364679; cv=none;
        d=google.com; s=arc-20260327;
        b=ENIzSj2XeN4RR0UJOdIT+LuMq4H0TSy54Im/i9+kfLYHYU9c5hntzdndBFOKaa0CM2
         nEykeVT91QXOMyXhO/sFv6HEXwUMM4dzVWSQ0esClpYtxpfFRynpQmBPPxJM0Z+N6ji6
         zTm3nY24/sBwJspYvBvKSZ0L7xzolDXh4ToKMvGfqdeIRzuzLPfluy4ajaJfm69z6+Rt
         BR8sCjvnyy7lwPs3LPJT9CSVKy8Athk750u5b88ujK743qQ8UEv/bArUyMvzO9lNJgy/
         gLJb768iwhfmaRNwaruRurfzzrIWuyrmwhGKNZ9TOK9knAfwQR4iIPrqOjYnKP4+kZdJ
         7Fhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oysot4U2RoevpNhNwpFn69oFEieXgrgFnMiUIMDYOlc=;
        fh=J0CT40ZHY0M5/i5dcEGqrWizgKM7GuVcp6lzCyCzOnI=;
        b=ZGqVBmnh2759pfVVc5NawTALFpS8cFlSmmKcNtdIWFHXUYTx/x+uqr2+OOFFDFk8gf
         yfghvddQiUfVRtm8I/SB5yCp5AURPTxqilpnN+L84KaIop6oRjG/jJEz/6J/bBwVs65a
         48lnG9czw5aATGMEoNrj1+NEkYYOQ1tPQbzW6VoMUFnWAGf11LnwDFr00enCuSjWWND0
         kTOfY8cyhMx0FuII4tan6X4nVcLIFj5Ju506seIKHZQi5qx/jCEqADqOumqcdlvtGppB
         6Gdtv35YiZh6PhiO6i+QRqAy4Rl4A82r6KwPYXgncDPnDBmN5VGzF5tSykffFEpvcplD
         T1hQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797364679; x=1797969479; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oysot4U2RoevpNhNwpFn69oFEieXgrgFnMiUIMDYOlc=;
        b=CmiKNyzpOFs0NXaNMi5CJnX9jlN/piMzm/+0LjICpeajsyDRzykK37jbQJcOPpVZeG
         uPEO4lgzMjeXbiA/vf+cuqKgPLHGuE9FbxRZwsrxuTxemzQvzT4P2VCLdKwfSRXYZnMv
         N4TIg8gZ8NYMjT3GvxMVqnILipVX+bof04cCU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797364679; x=1797969479;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oysot4U2RoevpNhNwpFn69oFEieXgrgFnMiUIMDYOlc=;
        b=Jvfh5ARoCLIEPwYTCS/eLMzalmi0SsF0BZijNSqvQZebXph+3XZ0U8VZGLbgF4ii/E
         jEjBsuLUXUn4xAlWVmcrAr+1Q9v4FPB1cBnj1nUdGMklZFZGpzxx3KVLNk3HFTYqpf0V
         EPzvGS/lyRYZpyabOITMasZ1/AULpeH9xKX0X5bMexAKRTJBx7lZJsuULsaiMfpYz8Ls
         BL8zLl6yz8tWpjDu92wa++bVGN0HrqJciXQZn6a1m2fBG4lhBgNwOJ27KYtfFvpIuyT+
         7jV3Xb+3cm4AhzL3xT5EBGjMZxtwiX5DoJ0NGny3zez+g23m0nsP36a1w1BMF+2wVInp
         RxlQ==
X-Forwarded-Encrypted: i=1; AL+hErHBcHo+pi9c6IVzV9j23SXZK4bepkbB2BZfH5Q6YgbskPpf61THVXBgKy4vqPPppcea0nObyA/HxY37Y8sFYA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEiE0LIxjnzJQaB0iKG40cCPqZcXZIT0SlP/xT1XWWFOx47y4dJ
	a8xUVQlfYoH38zPi7m8pyIUjO+0eIeXM78nTbUR6Yz1j4oBuPTFzvvi4f/qcubDHni3OdReegfD
	JdXalyGteHJwReKPM6HLiIkTPIa+4oYUO7ZeZu87ZdjKAD5KKiRGaTAr2
X-Gm-Gg: AZFdTZeKrjh7A1TUBZM0M8o+BCN+GGrPqVYAIIihHn+hbPrLoUT7/fs0iVlvjbn5NKW
	Ju9mr0sj7qygeBEmyQz0Utm3i4T913FDAKFKuI0uFCze3oCEgjFc5JcwaLg+bBgl18ylKT0n+ST
	YyCb2NNbGpnAeQKiL4VuJuiyZ3sKTHCSv8nfd6qeX7f3gvOBAhvUDc7qGbvEs0BSd5aF0ONcju8
	9VaWofRzvqM8tG5yLxF7nqt8J+XYcnjxY47Y0EbjY0iNScbtC7Jh1qB1Ds9yXN2lmwUqGZhGVtK
	TdVjGo9QprqVOAPEJ+bKQumECRVelHgrecR9/PtovbnG2OQy2LWDDKxwKB5hat4FVzeuM5jwhsH
	NyRNmoHmLmUsuaEwe8+XmtwPk9i1XuT0Q6wLfYB3xxrnbktkwCjV3X37jvSuueKrBZzEQY70MI7
	sYt79x0KURiSZGMiox0A351pHNE2FYl6oW5PmdsdiMb2q0zreO/icRLM5ZjH0vS2kd06dQ6d8MM
	4gq92A=
X-Received: by 2002:a05:6a00:9084:b0:881:8b53:f64 with SMTP id
 d2e1a72fcca58-8f08e0786cdmr84973b3a.59.1797364679395; Tue, 15 Dec 2026
 11:57:59 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <QDISC-R0QC.v3.r0.20261214121019-1@mojatatu.com>
 <20261215180733.ntXzcWsr@linutronix.de> <CAM0EoM=ftT_3kgc3ju7G3kDweckbncciG00UbXnVted31qaLow@mail.gmail.com>
 <20261215192719.FnJszyqC@linutronix.de>
In-Reply-To: <20261215192719.FnJszyqC@linutronix.de>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Tue, 15 Dec 2026 14:57:46 -0500
X-Gm-Features: Aa3M54oCbt__hgBCCskI_9q9YQQYiLVX_wJgKwtN-JyKB0YPnWnkpqTiTPoQCwY
Message-ID: <CAM0EoMkjgj6vii56BTSh8SOSKxr=NNXG4P9Uh6SA+Of3cA+q3A@mail.gmail.com>
Subject: Re: [PATCH net v3] net/sched: sch_frag: keep the fragment state off
 the per-CPU lock
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: netdev@vger.kernel.org, Jiri Pirko <jiri@resnulli.us>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	linux-rt-devel@lists.linux.dev, stable@vger.kernel.org, 
	Victor Nogueira <victor@mojatatu.com>, Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 2:27=E2=80=AFPM Sebastian Andrzej Siewior
<bigeasy@linutronix.de> wrote:
>
> On 2026-12-15 14:07:55 [-0500], Jamal Hadi Salim wrote:
> > On Tue, Dec 15, 2026 at 1:07=E2=80=AFPM Sebastian Andrzej Siewior
> > <bigeasy@linutronix.de> wrote:
> > >
> > > On 2026-12-14 12:33:14 [-0500], Jamal Hadi Salim wrote:
> > > =E2=80=A6
> > > > across ip_do_fragment()/ip6_fragment(). Their sch_frag_xmit() callb=
ack
> > > > calls data->xmit(), which is dev_queue_xmit() for a cascaded act_mi=
rred
> > > > redirect and can re-enter TC egress on the same CPU:
> > > =E2=80=A6
> > > > - on non-RT the nested call overwrites the shared state, so the out=
er
> > > >   fragment loop resumes with the inner call's dst, cb and L2 header=
.
> > >
> > > Is this also an issue for non-RT? It overwrites the shared state, so
> > > matters or no?
> >
> > It is real on non-RT too, but the ordering decides whether it bites =E2=
=80=A6
> > v3 removes the shared slot, so both cases are gone; i.e it was never
> > an RT-only concern.
>
> Okay. I was double checking because Fixes said
> | Fixes: 20d677d389e7 ("net/sched: Use nested-BH locking for sch_frag_dat=
a_storage")
>
> Which is the commit where I introduced the RT-locking. If it is not
> RT-only then it existed before that commit so Fixes should point
> somewhere earlier.
>

True, c129412f74e9 introduced the feature, but re-entrancy into that
path was never safe; the shared scratch was clobbered from the start.
20d677d389e7 is where re-entry became fatal (RT deadlock, non-RT
recursive-lock splat) and where the bh_lock/root_lock inversion
enters, so that's the regression that earns "net" designation. The
Some context: paragraph tries to explain this.

cheers,
jamal
