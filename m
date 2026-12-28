Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798450394;
	b=chTaQTrI7I2akoBq3DjinGYeaavbyBih8F6DM5DCdGO/sOgc6o7u90lcR/VgAN9iP1v3
	 MR4xyaiC9747QtWLAqijkHya8qNEWCCoWlOtSOww3fxtUp6T7DvvVDub+PFBTbOJP1fYd
	 wNAEaQoGbBgzdN2auYPu/R1POdZR9F1irLkzGg98J5PnGobcqupZO4bInzAgm4yyPcwud
	 0qszfRySU5FgeV8yvBULHrhuPLJ1j615s0+79/Ix/LLCm6ysSpE0z0B6px70UkunGnxRl
	 /xT+sGPIPBBkdOXmX6R5py/84QAX63P32NLQfEFUilUMLdBqEb0zDcnqKalNy57xFnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5mEEDd6lp+Emo23QKFVMO+hTYtKbjvNfdTGanBA1Y3c=;
	b=CMk18yBmn4uBbVxeaWmBrWC3izxbAUm8/Ff3yDaIWRDEXqvoxje2zYOzYlgoGqKVE8sl
	 TXFSfhbb3SDfoPpFyKNgf6bbhSU15J1teQeDsqAG+c//ZJ4Kv0A0rQkJYQbjg0hV0EkC4
	 RNUkVDLHVv+kW5E3/Dv0TMQYBQ6Z8wWKWt9B6nLT9ORPYtPCl9mSNs8sGTZW3mUujIX3S
	 1B4CWe5Bfshz/Q9j91jyPPnXhk/oDMVTdIoA1VSRe17fmqLV9nkC1COo5gY/F07TpB6oY
	 o+94t1sOic/QWtRpJBd4AeCoHhWmXnyyqslJ3waC+5bn6/TIPZQ29S4cFOoWsy67oMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qqRxLRz8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1796D606A685
	for <linux-rt-devel@lists.linux.dev>; Mon, 28 Dec 2026 09:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1796D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qqRxLRz8
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-681e3bfaee2so4444245d50.0
        for <linux-rt-devel@lists.linux.dev>; Mon, 28 Dec 2026 01:33:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798450393; cv=none;
        d=google.com; s=arc-20260327;
        b=QE3OZUpMtcu9IegYPoRok8UhxJMh3c3rZhqtMeDFNRcQRPD4d1k61Db4RjXPO3/1mH
         JE2SBnPsYxXlqOWFrXwcNk/1NGfAguqFV3apghPn3a8QK2OrZHhpbeWS32NB8BE4rMdy
         Xeih/j7ueKMOUEAdxC+NXS5knAYDTscFbsaQI/FoJBenNsma6OdXxpU0HYcVwXKF+moC
         UxeKcTPU7niuLWbHBiRTlERHLOt3Mn9AF1Ucp4xe0JWnlPwegqb6gYEyFRp26MJLAabU
         EOuKhJVoqKNFvtaXT7yvrFPjpGzTs3vaxUM45Z8IdTuZZGTuxKJ21gXmiNm3ic/Zxcqi
         8/Hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5mEEDd6lp+Emo23QKFVMO+hTYtKbjvNfdTGanBA1Y3c=;
        fh=Nl4Cl+ENxWZ0Gnw5pUQUSMJilqRSzeiLO8t1txMaIbU=;
        b=QOwHUhkYTeth012++hjBLdiOySazbXfAoIdLiRFjWzaM83SWUiG8zKaxalzTjXk32c
         7mA3rJStT7IxgktjqYueqaOHqAfRydoI9Yw01kfEGTRqK1/CZTHxKhHCC1ovUMEisGlg
         YIyUvKJjznpVJ8uS5mv5ZerEbjP56GrxEaT/oUZjMTo2NJGjAjUYaNS8AWnBoZd3UQ1q
         clv8tydCEdrn23U6HN0fnP2WyUZsecf2IBp4a2VD7mzNeq7VQ5KLGR/KnqxTJS909CDA
         /Nd+rXIKK96XA3Zo/kuZzC9VHZ0SA8LDrwWGeVk2BG2P6fV7WybXUmixAnTwjnHkVvmB
         Vzew==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798450393; x=1799055193; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5mEEDd6lp+Emo23QKFVMO+hTYtKbjvNfdTGanBA1Y3c=;
        b=qqRxLRz8UbI12xCrcapJU519ovdbdcW86Obk/W3liDGsH+OJCAPhXGFOl17Lvu+hRU
         bnO4f2sZuNxybC3/YRJISJWOAGCxmKBaXq3IMyZrOG0PrQPZ1mDW1/Z6JDchOlPCmWCE
         RwVED/MCcv6Nqd0MAMXtCe8DQGFCmfL3qzCuB+nJe1lAzi0/N+4zADU8NPeQC5ZYpZC9
         AseNU107Rmb4ZYNdBHiTGANEFsRiiCrZ2bxe35DmVqrE0nD4ZQx/ev2BP5NEVGmIlvx9
         qg7dvh80DJL87f3gH7Hef4mwGPrOSIPU4pCLPh+jPau76mFlC3e3gZf0/CJuCTFV1RO5
         1GTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450393; x=1799055193;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mEEDd6lp+Emo23QKFVMO+hTYtKbjvNfdTGanBA1Y3c=;
        b=spHG5mJ2CUlgqEwpmKCt+ULMBn0kMFoeRTzTKeJlunLp4sF6ua0+L0VISPuDWKA41Z
         KybxN5TaFqVZNa4HcvNCO1Dnf+KNhogMuEcG5OjZsl6ywaYSC3opSYkCfFNR0F8kNbEV
         83SpmLZ3C5eM60M292mdW4rtf5Nj1O6vYDTAxTKoN2DLYqWfPx5Go9gAvs0YV8Sb5Y9j
         lG7KUgrQNjk4WIpBuJPJsEIlq1ag5G6GzUmL2cXz5Aus7kRfMAP1m8G61waPLrU9bh3V
         BxTMvrIoCeAQdmHICvdIbtoxcDiMbh7QiV7Xa5NHB+8nXQEJ62hBmSwIMCrdI+VC6X7L
         uTYg==
X-Forwarded-Encrypted: i=1; AL+hErGeud42TEp0FoNutsHko+1IPlZ/0KlzVP6iXYCwVmB42vpIonYXHjfJAOAPqlmzJluArKsiVZttDEfiA2hb7A==@lists.linux.dev
X-Gm-Message-State: AB4q+uEv55sscAOLO+l9J3soqTH8Rc1V7d/9/HWDi2IsAHBBemAQQeCI
	W8IoyV9GILLC504FKrgp55dJ8+e7XwWE6E/hUlfUSuG3GJGVxImeEkZYjj+j2EWQ956ZzclzhU4
	/pmDRCoPSGVOTw+IJKadH6tkG44wdh/Q=
X-Gm-Gg: AZFdTZfD2qfUTrSvu2r7lnlqQnjDYEEkPsAGnSBABXLPAqjpGXrm9zWh4idKgqOQnKG
	z26PQjDChE1TtXvnRjGwBgXFNUlfB20fmykvIFfQgiDh2f5sjarR3FH3NwmpRwB8j/2CvyEvmTw
	oLmocrTljBuUF3qq2NzZQ1yHYVcBDZFWIAqzUbuEpJte/cCFLA8Age+P5bBTPiqBxgdnyOm/Y3C
	CU41l9v0WL48ra9fATwmIGx0UtKShDxNJSb9PYkDkHUgw06ckTkMiYot3JfExw9A/I3nrTVTheT
	vLFzyqWf8D7ZQLPGbPG4MUIPlRvCISicyneuB+mBD7dWbOP9qFnA4nZcHd5nl/HYw0EeGpUgyqj
	CzgQtN9En/TICwOazIQl9//g9brWrdXHpScz0vA5Iz6XQcT4Z8eyYNYGjPK0pbkUg4CsA4lp4MY
	LcVTgLQ4FEVW/hD+q9cguOxXGuuJXCFISHKrgE9qe+mqCOPyVUw43SQajEw0lWxASZj9WaKAWiR
	9qt0euEtUU1zTtR870aE4in9rWmmorpGso8dST5rFICVNHVk2bO6oV9EWiU8A==
X-Received: by 2002:a05:690e:1906:b0:682:53ab:c511 with SMTP id
 956f58d0204a3-68253abdd77mr1629361d50.33.1798450392891; Mon, 28 Dec 2026
 01:33:12 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com> <20261224-rt-mips-preempt-rt-v2-18-be8ce9341ef3@bootlin.com>
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-18-be8ce9341ef3@bootlin.com>
From: Jonas Gorski <jonas.gorski@gmail.com>
Date: Mon, 28 Dec 2026 10:33:02 +0100
X-Gm-Features: Aa3M54oTfxzAs3nNN7W5yIycZ53ro6lhn64g-uGL-Ize_h5aD8EAlqxs53WE_bo
Message-ID: <CAOiHx=kHuo8Ls1RL0tYXYhYYY=j=EXR8iP9Mw7qfvWcFvDrhUQ@mail.gmail.com>
Subject: Re: [PATCH v2 18/33] MIPS: mm: Read the CPU number with interrupts
 off in R4K TLB flushes
To: =?UTF-8?B?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, John Crispin <john@phrozen.org>, 
	Jiaxun Yang <jiaxun.yang@flygoat.com>, Huacai Chen <chenhuacai@kernel.org>, 
	Paolo Bonzini <pbonzini@redhat.com>, Paul Cercueil <paul@crapouillou.net>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Linus Walleij <linusw@kernel.org>, 
	linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, 
	linux-gpio@vger.kernel.org, kvm@vger.kernel.org, 
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
	Gregory CLEMENT <gregory.clement@bootlin.com>, =?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Florian Fainelli <f.fainelli@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 7:50=E2=80=AFPM Th=C3=A9o Lebrun <theo.lebrun@bootl=
in.com> wrote:
>
> From: Florian Fainelli <f.fainelli@gmail.com>
>
> On UP the flush_tlb_range() and flush_tlb_page() macros call the
> local helpers directly. Unlike the SMP wrappers, they do not disable
> preemption first. With DEBUG_PREEMPT, local_flush_tlb_range() calls
> smp_processor_id() in preemptible context on the MTX-1 during exec
> and mprotect. local_flush_tlb_page() has the same ordering.
>
> Move the CPU lookup and the context check into the existing IRQ-off
> section. Use an irqsave guard so that interrupts are restored on the
> empty-context path too.
>
> OpenAI Codex traced the warnings on the MTX-1, prepared the change
> and tested it with DEBUG_PREEMPT.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>
> ---
>  arch/mips/mm/tlb-r4k.c | 17 ++++++++---------
>  1 file changed, 8 insertions(+), 9 deletions(-)
>
> diff --git a/arch/mips/mm/tlb-r4k.c b/arch/mips/mm/tlb-r4k.c
> index dd8d002aed78..608c72c17fc3 100644
> --- a/arch/mips/mm/tlb-r4k.c
> +++ b/arch/mips/mm/tlb-r4k.c
> @@ -111,12 +111,13 @@ void local_flush_tlb_range(struct vm_area_struct *v=
ma, unsigned long start,
>         unsigned long end)
>  {
>         struct mm_struct *mm =3D vma->vm_mm;
> -       int cpu =3D smp_processor_id();
> +       int cpu;

I admit I'm not very versed in preempt, but couldn't you just use
raw_smp_processor_id()? Now you are always taking the lock even if
cpu_context() returns 0.

>
> +       guard(irqsave)();
> +       cpu =3D smp_processor_id();
>         if (cpu_context(cpu, mm) !=3D 0) {
> -               unsigned long size, flags;
> +               unsigned long size;
>
> -               local_irq_save(flags);
>                 start =3D round_down(start, PAGE_SIZE << 1);
>                 end =3D round_up(end, PAGE_SIZE << 1);
>                 size =3D (end - start) >> (PAGE_SHIFT + 1);
> @@ -163,7 +164,6 @@ void local_flush_tlb_range(struct vm_area_struct *vma=
, unsigned long start,
>                         drop_mmu_context(mm);
>                 }
>                 flush_micro_tlb();
> -               local_irq_restore(flags);
>         }
>  }
>
> @@ -214,15 +214,15 @@ void local_flush_tlb_kernel_range(unsigned long sta=
rt, unsigned long end)
>
>  void local_flush_tlb_page(struct vm_area_struct *vma, unsigned long page=
)
>  {
> -       int cpu =3D smp_processor_id();
> +       int cpu;

Likewise.

Best regards,
Jonas
