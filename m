Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796012909;
	b=fwZJQqqAJch0ZZciBRps6snHIbVZM0ms6n7u3Emd6wq0PldRgnbKCu1wCgzEjh39AQXq
	 iQuuShtnV5HJz0w40ztyYrlLZSJBzIqLugjdubPrYUbKRTfXzjkRiU8BSYsihcBVLfVBt
	 O1Z2exvawW6A07rl6sZBRg6sBKZw4wZhhaVkcJJYrmA3BQ5Z1hloK6PZ5WOKgQfjrbntn
	 dwnBfisyX0lCeCXv4vhfJHPuAmt+KhN/tw1Zv5ZYuOCrv/at8w/PicigYXL33TVEEPBif
	 tL7jNoZUb9UQuWU3LIODO2Bsa7o1nlV3kMuU6LbpLacGnrVIuiFyp4sgJ3qwOojwa0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796012909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=O+373NbJTG3iu55N6zF5eE9VxgGEZ0RQsPZ7KjIzSaA=;
	b=vE1zhp70IUzDbv8lUPYW6rRoJQFbFBtWyye4J3SpQzIRMTALt94iCd4WFm9pkLg7YNCq
	 MhUUM3+rDwloiUQ8Vm/nYajjFtrhBCKr28pqksOl0JI5Ren75rB8HYHuytWam64uEiZNg
	 uRumBIRXBgxM+b4JoDv+NDTxvhUZmNUJhVLH4BIcjBMKfLaLDQEaP5tlFszZXYIUwgVSA
	 LRNpcG/0Y30lSh1d8hEy5CxAWP7n6dTjZQ8RGbjRuceTQMjAcF0fOwVnNsvsj7XPADnWP
	 z3iSZ5qepmfKNF1jA12sfwPx49jSYQJHStlEiMg5eb4WjXLEQvpefSUjn5BAfJLy4Qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b="Sj+q59/V";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64445606A327
	for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 04:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64445606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Sj+q59/V
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so81600915e9.3
        for <linux-rt-devel@lists.linux.dev>; Sun, 29 Nov 2026 20:28:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796012906; cv=none;
        d=google.com; s=arc-20260327;
        b=i2j8fdriYZduMyXxV94cDI87njm7RT5SB77QRTEALSNx+D9m1lUS+u0XDf5x4RhHX/
         kXVAOjDnXf0MMZAu8wmxbDOukjTpJUKJrTsV74EGXnv7DvbcgxaQsgKRgZFImFed7cvg
         mWzCQx2JSYC0KS00QXWkmb/XGCHmiyvN5ApwcrkpFP4lVhusy1xDeaXsypK7jK6i1fNs
         XLcpYAlGSfCAJ/FwLf9XeH7Fst+47PxmcHYl0Dx8fAt6PmvKaQ5WEhwwA4vMcOdjC3NV
         MvQm6H/PHks1BUAD9iQLD5zHWn5Eagp2ojPiLfz9p+qmNVAJzOYBjo5+rZUIuHLGZDeI
         B7Rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=O+373NbJTG3iu55N6zF5eE9VxgGEZ0RQsPZ7KjIzSaA=;
        fh=ZcUK0IFNSKX4PWk6fgYqhyFO7bK+Od8dsK3ZIIMAA5A=;
        b=h2XHkGuACbicBJGItwxViDH7EFSw48JWPqd7ho047ajMrjaJqTgsqQm1dRGgpBY0CL
         IQhnrK/EJ9a8LGfDYu5bg/bgo4+5+EbDzLtyjeH/gUhREGdDzDEqUUuymTIPNlDJlyOd
         cHGJTVBA8dPVgeAYYnATpW4vy54AJt3V3WIaRPWRCswg5YuZGh3ynPgzMyQYcAkAIFOG
         aUCu+J/NFrF7p0hljZRa+4QblJjVrkGVoiPzYYr2p8V4AYFpqbLdDRMvupoAMZFT/m4X
         6kbGdjq2tcxuLT+CS5QUvVWV/NBhoGznJh/W/Gu5QYZPpSlO3nxD/dAljIdDZv3vqGlD
         HIpg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796012906; x=1796617706; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O+373NbJTG3iu55N6zF5eE9VxgGEZ0RQsPZ7KjIzSaA=;
        b=Sj+q59/Vdm8gSG41YCoPbGGw53f3GswGnZok4qIpBT17epdiufLoEpopKU5g76xHk6
         YrTokmLZaerdXp8nUQ6X+TxY/NGIaZzAS6rUGZRsgN+4WDLuXYIs51vLrc6kqy4mBVCF
         kLCpHLDSAdy4txG+hJQ1rv0agsUwloKitd2zb6LgptCh33JmvCL83heiUpuElYE79mEQ
         UNX3TkqFvlUMzhzgn74sf7vO/sqna3kDFQ7jPl5GSGlSy9BL/gGX8nWp/CDGMDLtx4SG
         +k2ojTgr3o2hEPyif+nCc55KuIcpf0Zl8neP0ZznDC2QkOhy14Y9HnMGYH9T/dD4irJJ
         IZJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796012906; x=1796617706;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O+373NbJTG3iu55N6zF5eE9VxgGEZ0RQsPZ7KjIzSaA=;
        b=cYgQZg8mXwudFWqmOZ0B7zZZzUGxWITQDye4v4hrUGAOk/ZezVAjHNkVhmjDlR/jMG
         b34fErZAzT27nYAyRQS75FUu44Be6Kw+NeKAGXOOnYoH/SlBXRvhWy6GZtpHurGwqJEL
         vZxUgpGkl/uAUWhTaYihQaZaREk4FuGw30Aq6u8JmlfcZZ4/GrbvuXcYo0+eWxaBBMtE
         oxa8KNb/My8pLGkM0rc+14dFWjn+ZTxa86GXyo/Gn2rN1RsS978bwK+wt5NZi/QPsk0L
         iM3UGR3NpfdfeyVoDwRRPNW0O/5/i8S8xYKt8WTWrKxlFBBO4rsl9P6/fz/hIEyljRfy
         Sfiw==
X-Forwarded-Encrypted: i=1; AL+hErEcFmn0IwS03tsMgL4ZM0XqrmrylaoMohnfdt+QWWa3uzYOKdMaLg3C/LZxC2sYcUocwbxc1ZOTxiCLx3FRQg==@lists.linux.dev
X-Gm-Message-State: APuU4Z979mx2D6bek1z6Y6+pRplJdn4v7kONBdpFghJYwoHefqd1skbw
	HAWwk8cICarENsbNmiJfC6FVq+JTAeobK898p2t+CUiAzpx6VO0RAYS36JUMNSJaKeOihmkMgjA
	159qo6WQOyzwnrrCofQrmfj6+7G5UZ9k0M2a1DMNsCg==
X-Gm-Gg: AZFdTZfs21Pvsc0K64bwWR+xx8JOburisxDZoXjOdOgl9ysGRy+nEMP1Vnr1mQfpR9k
	+HzJHikeJJMawe86gTwR1fQyXwC3qDWLHZs6i698jTh+eM/4fU78qMV16RZurgHZi4pKLaNWn+t
	wGmW/S9GlXIXVy1afbDU4gkgEouv5GtDi+B2S/GUWh7FAYREmq2T2EZFHZA+A18mUTruzBDGdWn
	r/+sT+2MWybndE6KhMqgog7cCCKH1nvPvkiLYrzea5ceVjdMiud4JjBFaLHUm9QvHXuxxqlLyrE
	bhVZCWx75s55mW4+VaXgHgRRM/iWBIVHQZzMudYAWgl5FfpclgVArnmf7tD3kH4Cec/cO1HWoly
	RPsTOmPk2u8tisjGLTqBDPkx+3vQXZuuBVAlFPH4nKlT5qohKCwj7HJq+qduzJ3xTFI2ekfKb08
	5/cQC1dS0GkaKk8Jucpv40J1MLcTZDdTlJvh+4pqw3FY8sAW52iBvODBxU
X-Received: by 2002:a05:600c:530f:b0:4bb:680f:9a3 with SMTP id
 5b1f17b1804b1-4bb887e220emr640715255e9.2.1796012906566; Sun, 29 Nov 2026
 20:28:26 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261118062104.2912910-1-den@valinux.co.jp>
In-Reply-To: <20261118062104.2912910-1-den@valinux.co.jp>
From: Anup Patel <anup@brainfault.org>
Date: Mon, 30 Nov 2026 09:58:15 +0530
X-Gm-Features: Aa3M54qqFvFmFNjmocDsPDAQ3XqFDdKuyQLTXkZzJ2f9pyxQ5TyaI17e1QF_Kfw
Message-ID: <CAAhSdy1RgEj1MwuiCz1e+-i5-ssT4hJQuWWgiOkvU9W33a4Zcg@mail.gmail.com>
Subject: Re: [PATCH] RISC-V: KVM: Run vCPU timer callbacks in hardirq context
 on RT
To: Koichiro Den <den@valinux.co.jp>
Cc: Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 18, 2026 at 11:51=E2=80=AFAM Koichiro Den <den@valinux.co.jp> w=
rote:
>
> On hosts with Sstc, kvm_arch_vcpu_load() cancels the vCPU wakeup hrtimer
> with preemption disabled, including when called from sched-in preemption
> notifier. The vCPU reset path also cancels the timer under get_cpu(),
> with or without Sstc.
>
> On PREEMPT_RT, these callbacks run in softirq thread context, so
> hrtimer_cancel() may sleep waiting for a running callback, which is
> invalid with preemption disabled.
>
> Let the callbacks run in hardirq context on -RT. They only rearm the
> timer, update interrupt state under a raw spinlock, and kick the vCPU.
> Similar to commit 9090825fa997 ("KVM: arm/arm64: Let the timer expire in
> hardirq context on RT").
>
> Cc: stable@vger.kernel.org
> Fixes: 3e1d86569c21 ("RISC-V: KVM: Add SBI HSM extension in KVM")
> Fixes: 8f5cb44b1bae ("RISC-V: KVM: Support sstc extension")
> Signed-off-by: Koichiro Den <den@valinux.co.jp>

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Queued this patch for Linux-7.5

Thanks,
Anup

> ---
> Tested on SpacemiT K3 (which has Sstc) with an -RT host kernel.
> - Without this patch, with the vCPU thread running at say SCHED_FIFO/50,
>   just booting a Linux guest triggered "scheduling while atomic" splats.
> - With this patch, the issue disappeared.
> ---
>  arch/riscv/kvm/vcpu_timer.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/arch/riscv/kvm/vcpu_timer.c b/arch/riscv/kvm/vcpu_timer.c
> index adbd1617b78a..79500aa61130 100644
> --- a/arch/riscv/kvm/vcpu_timer.c
> +++ b/arch/riscv/kvm/vcpu_timer.c
> @@ -98,7 +98,7 @@ static int kvm_riscv_vcpu_update_hrtimer(struct kvm_vcp=
u *vcpu, u64 ncycles)
>
>         delta_ns =3D kvm_riscv_delta_cycles2ns(ncycles, gt, t);
>         t->next_cycles =3D ncycles;
> -       hrtimer_start(&t->hrt, ktime_set(0, delta_ns), HRTIMER_MODE_REL);
> +       hrtimer_start(&t->hrt, ktime_set(0, delta_ns), HRTIMER_MODE_REL_H=
ARD);
>         t->next_set =3D true;
>
>         return 0;
> @@ -148,7 +148,7 @@ static void kvm_riscv_vcpu_timer_blocking(struct kvm_=
vcpu *vcpu)
>                 return;
>
>         delta_ns =3D kvm_riscv_delta_cycles2ns(t->next_cycles, gt, t);
> -       hrtimer_start(&t->hrt, ktime_set(0, delta_ns), HRTIMER_MODE_REL);
> +       hrtimer_start(&t->hrt, ktime_set(0, delta_ns), HRTIMER_MODE_REL_H=
ARD);
>         t->next_set =3D true;
>  }
>
> @@ -256,12 +256,12 @@ int kvm_riscv_vcpu_timer_init(struct kvm_vcpu *vcpu=
)
>         if (!kvm_riscv_isa_check_host(SSTC)) {
>                 t->sstc_enabled =3D true;
>                 hrtimer_setup(&t->hrt, kvm_riscv_vcpu_vstimer_expired, CL=
OCK_MONOTONIC,
> -                             HRTIMER_MODE_REL);
> +                             HRTIMER_MODE_REL_HARD);
>                 t->timer_next_event =3D kvm_riscv_vcpu_update_vstimecmp;
>         } else {
>                 t->sstc_enabled =3D false;
>                 hrtimer_setup(&t->hrt, kvm_riscv_vcpu_hrtimer_expired, CL=
OCK_MONOTONIC,
> -                             HRTIMER_MODE_REL);
> +                             HRTIMER_MODE_REL_HARD);
>                 t->timer_next_event =3D kvm_riscv_vcpu_update_hrtimer;
>         }
>
>
> base-commit: e9bf49bbc4227048685c78f97e1446845760df4f
> --
> 2.54.0
>
