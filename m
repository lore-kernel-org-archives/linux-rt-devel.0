Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797602287;
	b=ezJQYeLQRPiwaT02PGLrPpETVDDpMTFWOx5XVIhM/NiwmHnb9dCA3v1MwYu85RkTH3rV
	 TcdUZvXEV1WGaSAz/1Yw3WpEPPUNzBFuS1ApXlHirLr19qznt3PtmE+pbTf+vJhvrcaXr
	 88Ozqzf44Fzm+pNyC8yl+9CdxRtDIDnldVJ8E18zynIDIWnZClsXiOuETsYFU+JRDcJcx
	 9CPyg4/UyuwDO1dK1K6KUK3Px2tmpoz6oz//7BnPeGYYUu312aUq+9c33j+9hBO8AVjbz
	 hYAwV6UcMwxFNyy2DxESeJ2T6GaAl6l71R1PucyYs0ZM5t5OvglDLLVYJyv17yc2Sdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZInOHhagXiN6syK1sA8HF0GcrYnyVMD4WvVF47FQ3WE=;
	b=p4FwgVi2V8dND+lqBzDkx6NSZDUuUzocVSi5bSTeATMxfesQ5wXzDNU68Ic7GnPl8kIm
	 iJl3KBvFW9IasIoJ4GSSVIr1vlOYm/It5PU8aEDROe5IYAJRiCUySezx3AsC6klS/xWHb
	 AeNZvD/b0BWiQ5JmJnXn/3g3Do0Fex6JrspqFI3LIG6udOWQcD5lPHrT5ODdIDGJXJUqs
	 3F53PzI6ciWVpnkeA9GPwby8Ttyzg2911Xoe6ag/c3a+f57pxx8EheyJUKnZ3vgjR42Rp
	 NzdSub8QT3XKd5zR6Ickw+QoPcAySzY95/PXZyMu/zIEtRoxIHdO6K+0dWxO+viZMbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CffOnNca;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06AA0606A32E
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 13:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06AA0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CffOnNca
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3282db206d3so4880400eec.0
        for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 05:58:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797602286; cv=none;
        d=google.com; s=arc-20260327;
        b=Pju+H73tO/PSi7JrBuStUmq6SG0yQvu3sA/OFXT5aL806p4MamtyBClL37qCS5phvs
         cvVShLb0HWihE2jhl/80MkeNCXIggDczTJ62UtwWqVquEv5mZplZFzBf4wQ10DBtkDTR
         b5qyfgSO5ZWyeMivpyBxWtFZlYxj6TmdmjAvO0C2aBxk4eJoq5WiMMzt4wSQKqNmqw9B
         +69jOGUDGYq8ol5+WGwFJngvUJh8ZWcUnz1Ri0AGNKGLg6VHMR37k84dmfNH4XBCC4zO
         cOYMlzwnHjtdzegYHW9mr/Io72obtxGFLRHfp0lsSqs00ZPugkvHQt+1Efiq9EH1/B1s
         jGqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZInOHhagXiN6syK1sA8HF0GcrYnyVMD4WvVF47FQ3WE=;
        fh=y5eMrY16C218bWqsLHuHgm2sCVb0yrNYE+kKNEjL5bE=;
        b=YhKqjzAAmo5yk5O2kP9oP5wxXQHjjLe9r6hyuMUZxAkOrZjIDeVG97rMfAXG/j8bds
         7jipDIrb2zLTs3SOAvk52s5qaukuMhqlrsiNHDzhaudHEn3X7G76TtgBhC93wJzcnFJ4
         lygR5PvcLJ672PiHs3GxYs+t4U1MvBMPNCXe62uDzpW0qBeKEE3XrrZ1vK0QsGl4lBo3
         kBYGk2l74Dx+rfg75SD8RGlA+obeWMHfn0a6hVEdi1u+P01SSs067Lwy3qGMB5u4oY+4
         cA2fnpd5lcSgnvk/p3XJ3pd2c+Vchtp7vH+Dk9RKih9r56ydEjg4uzgRfUVrBCaK9eBG
         wbbA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797602286; x=1798207086; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZInOHhagXiN6syK1sA8HF0GcrYnyVMD4WvVF47FQ3WE=;
        b=CffOnNcaukTMwo2srrV5Za0TMoTgPTth4y8DXLGf9I+uHbk4pBs/n4ZElyvZe0+nic
         s+6nUicqkHeArJOemCIpjl508/mgoYf8I+3X+d8gUWQQVPz8ScrE6uFUD+ttJj7aVw0o
         IMi4AwhaJqYH0/BqOgsnNtRJEu8+3q3JHfsdCLA36K7coGWH93BLSjum1FoSZLsbO8wj
         JvpDDyi0kWbrFonT5pxFXL+LSIf1hxLQEoXfOyQh7GFDYOqcqwNTG2zUjIJpxpKuMZie
         sZCIrMiig4rJNlLHqGHvIJHwEz65HMpniYQ5J2Mo+sbhBNj9g/aeavaqGqTDJAuAjqRp
         hnwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602286; x=1798207086;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZInOHhagXiN6syK1sA8HF0GcrYnyVMD4WvVF47FQ3WE=;
        b=J1hZEklcHwY40sbsIRSDKk/Sqw9MsDx/xRCyZlftNYC1Y00iMTmR83s9HAG6jcxNTD
         L+XQ683zIelWRPDRDS5/i/6f5f7lz/hewzKgVLL46/PfM3Hbn8CTxnJQg+08Qjx7+/z1
         NPNJEUz+jv8OT2yE5spW4wHDeBt1kha5rN9swGpINaKnOWYLI3T/0efK98wnS9IRFfql
         rEncBDnQRwppdvPRK5eDxL5ZVHSzeboeGTArcwaXUCb0NceghgQc3S5TSg1dZTpZScfz
         KMRCjSRu4IKjQr5Q9D6GvPqsu1rTj0SR2wXvBya4Fdg++KBCcBlEVP8r1yRQsl1T+yiU
         phXg==
X-Forwarded-Encrypted: i=1; AL+hErGKYWBgfPCmz202pimRDov7QuatUHfY8OKIvaktP4QydXfpOETo5CqNVKFbW4QSMixb1lQ9eYDqzfm4qd0EIQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFrFauyMrGuinM1B5a+imSMYH+DJi2CmvOGB2GX0PRKgGUrofXC
	UrSUblrEWsU90VN7lpG2+qhIOBJ7deKjhXfvpqfXt/vN3Y1zLOEKzE5IStwOcxkvXO35lvVzfiz
	uzr4D3taZ7q1S2lLACgzb0ro5rxCY4nfrR+hnNtH9
X-Gm-Gg: AZFdTZcHBt5UEzeiV2D+p73FzTuqTxX7KZsmn3bB28aXv1FQ11ZADKcGIaWjyaT5nqY
	ddeeBZOKNyRmwA4/G6GVPkr7bi9ftIi+rSXKM1XmkFnzsVWiw183s3/tBOsxXFC8WxwTZFB4kzD
	vbac3vpbpOhQsoaof65+lx9VPbPYbeEZdAukGFkRLI01gMkRBNVTAVIYDJm3gdUD0y1svhVbizQ
	e/bLuoa0HO7zydvwdsWX+grPVRYcP4s+yfyfDzobUKeQSMa+W8KP4AidHQ9TwkcfmaWN5UPeJnd
	dXGo6zcP5BoagMs+5NDwHZYRaq3IBQFImSV1HWGYH6k3LVlO2u9juHu6cnf2avWsuSp0BP5Z6E3
	wj/X2o7nZhzrlgI4TifsXs1wx+xSWhC+VcIN0fkbEtfxLs66NDEEyFn1YrU1Ix5mw84VlsBXeC1
	QkViqe/Vn4Ibvylg==
X-Received: by 2002:a05:7300:23cb:b0:385:ce95:2e14 with SMTP id
 5a478bee46e88-38a7264e2bdmr7273106eec.30.1797602285241; Fri, 18 Dec 2026
 05:58:05 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261107131710.89264-1-kmehltretter@gmail.com> <20261107131710.89264-7-kmehltretter@gmail.com>
In-Reply-To: <20261107131710.89264-7-kmehltretter@gmail.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 18 Dec 2026 14:57:27 +0100
X-Gm-Features: Aa3M54qcPlXO2PIbu2Z3llPbD2gkQ6ROkvZX-IUnExGeAp5uO6dEDaRcOP1qaCE
Message-ID: <CAG_fn=W2MmM0f+nLxu4knsa_csqrG5ZV_PGTtvL_1zybtyNcbQ@mail.gmail.com>
Subject: Re: [PATCH v5 6/6] sched/core: Pause KCOV in wake_up_new_task()
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Marco Elver <elver@google.com>, 
	Bradley Morgan <brads@mainlining.org>, Anna-Maria Behnsen <anna-maria@linutronix.de>, 
	Frederic Weisbecker <frederic@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	linux-rt-devel@lists.linux.dev, kasan-dev@googlegroups.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 7, 2026 at 2:17=E2=80=AFPM Karl Mehltretter <kmehltretter@gmail=
.com> wrote:
>
> wake_up_new_task() is built without KCOV instrumentation, but CPU
> selection and enqueue call helpers instrumented with KCOV. During a
> KCOV-enabled fork, they can record scheduler, hrtimer and clockevent
> coverage into the parent.
>
> The paths depend on runqueue and CPU state, so coverage varies between
> identical forks. Pause KCOV for the whole function, extending the
> scheduler exclusion to new-task wakeups.
>
> Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>

Reviewed-by: Alexander Potapenko <glider@google.com>

> ---
>  kernel/sched/core.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index 4bd0d5736ccf..a63bd78ce5d7 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -5019,6 +5019,9 @@ void wake_up_new_task(struct task_struct *p)
>         struct rq *rq;
>         int wake_flags =3D WF_FORK;

Note that there is a minor context conflict with the upstream code
here (no semantic change).

>
> +       /* Callees instrumented with KCOV would leak coverage into curren=
t. */
> +       kcov_pause_scope();
> +
