Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269732;
	b=ZtuO+JjZIHvotOkOPzN0PtNNRXkbN1mZlG1/YdswjE7RNJkiqXVJGF/IojLq8XF171Tj
	 n1184SgeBBdplsKVVW++cv0UGj8ayfFD9STnBahkeKBh2N9MlzNSQ4N+b9Bmb6PWF3jtK
	 nhYJwiBtLV0qMsXRG5WZG4TfZf4jhAuGyjp8DCH5exKIZX0e14l6gxqsryRyYEwO/URVI
	 lJQij8dWG9gnEI2DdmRsnp4PPyaHZagRD9glOrXX5ancoEfygj4cpbEQtFZPR7ajlZ6+w
	 zDYxRmeMKGFKFjCWe+LEUTir+xrFVB+669zZQ3K6o2Kqs/b670SfM6oXQdYalTx3B4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=M4Rl+i2xAy2oKRLuf/EayCP7uFGri5q03ZVd6J0LojQ=;
	b=1pQdm8UyJ/5Z5BqYKKgYl8+WKINtl4huhMfJG55cj8BwHNI0FS17cMwvrVmhHeyb0vPi
	 Ekd8dUm+g5cmpUvnhDIlhb/olGABzaxAhrgFFpq9+ifk1lED4fd0V515SsXZdRqp0Sy+v
	 aSk0QT7Fk2GVEH4KRytMjXPz1HFS/qksQX+3+rNqxzmKo4T4K4L5eZa4HjMXifolw0x8F
	 6HhJJX3gUahS0oHJDdfIuXwWXdOnHnuWsfxH0wvWHY+mWXZawKqyOio+/WCjxSSQLMC7m
	 nyx4pXlMXniLrXdnEJo5bhJ282Rh6F196JTyUEhlPwUTOJapcAdpSet9vg/EimEJRJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IyepHoke;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A7E606A31D
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 17:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66A7E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IyepHoke
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b58410c467so4361978a91.1
        for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 09:35:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797269732; x=1797874532; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M4Rl+i2xAy2oKRLuf/EayCP7uFGri5q03ZVd6J0LojQ=;
        b=IyepHokehFqEiVb4QmuQJGR32AymP+WCR7uouPR5geRgzFVHA8QsG9UMlzjkKJle9T
         rrGTo5ciB4IqnAoSj155P07bqLkBqd9+ZYCkBc2XBrn+hmAKASSukNAWT7r0ddGhPNRx
         GA3HSM1+1gUNQ5/547Oqit9q9D7hwbdu6MSTXd1lqNgU9H7Ku0ubVLtlkvhpt5YM8xd8
         cplc22neYa4Cde8XJ2TZQQIfY0+8oN6LufRC91Kb0umGIh9jtXpsugOWLR8Bg2szoiHF
         qM5Cy+I6fwyW0gCAgkT4dtYnAMv+m+WEZ46biVnMwl4bJ0kW2e3fENuRhTvv7Xu/tfpW
         oJkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269732; x=1797874532;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M4Rl+i2xAy2oKRLuf/EayCP7uFGri5q03ZVd6J0LojQ=;
        b=sAO1iHp47G7Xl2iHBHovUj8RcLQUnrNYPoMuvCZ6JAKS+0lozAT5W9yiyv3s4IGxbi
         hr8t+kg7xUs6CrqZV6SpS+0DG+0wCzoEdiPQt0vrOjyt3FJeZ6Wn4aKQZ5nD0wV8LXPK
         8EY5VjofxBuFu2fqKVmNto/lNAsq3n5EeO1XAPzrCeuTiXRG4H00HhJeRp5ax5IoH6Qc
         pJ02UU7mG/A1CfRfwz1SpT5a8giSNy8BCE2mdiROI73GUBWpq4sCeoeZGbYAA1u77yMd
         qCcpMMQMvM1jgNlv4Fm3gvZZL/aiHvrAqII0jvgdIpQ3lwtQRVlewBVfugJMqHmz75Ob
         FREA==
X-Forwarded-Encrypted: i=1; AL+hErEo/qd1/xlhg1lwXN6iERaBrxiprz+os0B69qDGQlhuoaQ5i9buvk3IErRYFK0/ts8OTnIyg/s4ZPT9SaW81g==@lists.linux.dev
X-Gm-Message-State: AB4q+uFx6DRZbybyBBYUgRz19LK/f0Kf5PEMLyt1iYG+85t6u5toeAiS
	QYQhRIITTDrCA14IgTEbUfFmn/17/lPUkxzcOcwfHL3zRG2tZeRs+q/bSWxMOKDd7Yezczsnq1o
	xUyIwfQ==
X-Received: from plhn5.prod.google.com ([2002:a17:903:1105:b0:2f0:3fc0:c08])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:37c6:b0:3b3:ec88:72a6
 with SMTP id 98e67ed59e1d1-3b8e9d2be7fmr5542952a91.3.1797269731547; Mon, 14
 Dec 2026 09:35:31 -0800 (PST)
Date: Mon, 14 Dec 2026 09:35:30 -0800
In-Reply-To: <20261213050834.89030-1-rkun422@gmail.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261213050834.89030-1-rkun422@gmail.com>
Message-ID: <ayAo4rEjNxcpJNa4@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: x86/xen: Don't use the fast path for timer delivery
 on PREEMPT_RT
From: Sean Christopherson <seanjc@google.com>
To: "YuKun.Song" <rkun422@gmail.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, David Woodhouse <dwmw2@infradead.org>, 
	Paul Durrant <paul@xen.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H . Peter Anvin" <hpa@zytor.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, kvm@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, syzbot+e42793f1299e53beb2ee@syzkaller.appspotmail.com
Content-Type: text/plain; charset="us-ascii"

On Sun, Dec 13, 2026, YuKun.Song wrote:
> The Xen timer is a hard hrtimer (HRTIMER_MODE_ABS_HARD), so
> xen_timer_callback() runs in hardirq context even on PREEMPT_RT. Since
> commit 77c9b9dea4fb ("KVM: x86/xen: Use fast path for Xen timer
> delivery") the callback calls kvm_xen_set_evtchn_fast(), which takes
> gpc->lock with read_lock_irqsave(). gpc->lock is an rwlock_t, which is a
> sleeping lock on PREEMPT_RT, so arming a Xen vCPU timer is enough to
> trigger:
> 
>   BUG: sleeping function called from invalid context at kernel/locking/spinlock_rt.c:248
>   ...
>   [ BUG: Invalid wait context ]
>   swapper/0/0 is trying to lock:
>    (&gpc->lock){....}-{3:3}, at: kvm_xen_set_evtchn_fast
>   context-{2:2}
>   Call Trace:
>    <IRQ>
>    rt_read_lock
>    kvm_xen_set_evtchn_fast
>    xen_timer_callback
>    __hrtimer_run_queues
>    hrtimer_interrupt
> 
> On PREEMPT_RT, treat the fast path as having returned -EWOULDBLOCK, so
> the callback takes the existing deferred path: it bumps timer_pending
> and kicks the vCPU, which delivers the event from
> kvm_xen_inject_timer_irqs() in process context. This is what the
> callback did before the commit above. The timer still expires at the
> same time; only the delivery moves to the vCPU. Non-RT kernels are not
> affected.
> 
> Fixes: 77c9b9dea4fb ("KVM: x86/xen: Use fast path for Xen timer delivery")
> Cc: stable@vger.kernel.org
> Reported-by: syzbot+e42793f1299e53beb2ee@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=e42793f1299e53beb2ee
> Signed-off-by: YuKun.Song <rkun422@gmail.com>
> ---
> Tested on mainline 007722b8211f with the syzbot PREEMPT_RT config and
> the syzbot C reproducer, in QEMU/KVM with nested VMX and
> "-cpu host,+invtsc" (KVM refuses to load on PREEMPT_RT without a
> constant TSC). Without the patch, 3 of 4 VMs hit the splat about one
> second after the reproducer starts. With the patch, 4 VMs ran the
> reproducer for 15 minutes each (about 22,700 runs per VM) with no splat.

Please dedup against lore.kernel.org before posting.  This is a long-known
issue, and is being addressed by switching away from rwlocks entirely.

https://lore.kernel.org/all/20261105020104.2507083-9-dwmw2@infradead.org
