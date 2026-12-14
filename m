Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269765;
	b=1HQem/hPT4uLlIofatq9sCgzddsVDX7mJJrv27dxo3BIdbHGRtnotxvi+piEjnRiVQ9z
	 PiuYM6egCS0WkpWmumClsVCJga2oguUR6+2GdM415zPQ+WEZShCJUoe6Gr1vFxre/gjRz
	 C4rNfkqIbdJUps5g6WUCXwpWekZvURNOuvBSzJk+2kSiIvCBzLBQdLasHjpaw98aGrmJE
	 zSuWhvpjsw3sL6c7A/+X0vQbucYV3aJlS/SpX1tmYP4yuXWIRezsPXvAdlNAT0POrZ36g
	 Q+SbiQNiT6RIJE+BJtQdKrQC3/VKg7k9e9VRIKUUxRwICFViXueqx9jNH0+EPPE6psQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=jPwYB/RDi30AiFxrlydpPNuYK1wVdanT9dXg2IQdwhI=;
	b=f2x2OTgS1q/vu144AyyhuF1Gq6fK9TEgZCte7sM46r9Nh4gEN+R3raqiWcUTrD9Vre5O
	 +c+GmqIHSdgy+bIkX0mbwIi+TR7p7uO6JoBX0KWTeEs/FixtrEo86WHwtsePdOJiIDmru
	 41uDvd9eaPFVLPkg0Y9E7cJVPcf3koVrTiuDa4T32TA/S2ddiK5CDFka/cnUL2kbqXjXI
	 7XMJchMWZWwY6ZKuhhM/jBEwMU1v3lJalNrlPcQjyrwRxLWIF44L0aj5pr6v6ICR00y1X
	 3XVrdCIOanTq7knoytlTKcjXPz8/Tp1ng5wEcR9iCV4Hgh+NMIRU5TBJ4jkMffOGyTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QemsxmJB;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D407606A31D
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 17:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D407606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QemsxmJB
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so4754513a91.2
        for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 09:36:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797269765; x=1797874565; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jPwYB/RDi30AiFxrlydpPNuYK1wVdanT9dXg2IQdwhI=;
        b=QemsxmJBytPKpXO2LoIjMXHe8qUmDfHYuOIpaU4VEOHvIHZnSzNDMsW8tT7d5LZahk
         QrmhuRlAJwZznKmCot/U/gdWHdjIEfO3HkOf2OB3tD0ZdbWOsbudQhOaLLGFm2LA5/5t
         sOkT6bhvQIku44IGCcgJ0vGoLHnRCcmACSKdZOvCEfCSGFJis4nMczelm4xPQCXo4CBr
         WOqgO40vlpGpmJQJsAtDY6emlHZdb5pHriAqsaWdTEaUg0VKGnOjZ4dpdQUHVEhm9lPg
         oqRG1WZSUhimI2Qf24tO8QXkpkRrwChKY3f6L8O2vSKIFyoaSSCX86b3CzQbBAFc0ZU+
         R8rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269765; x=1797874565;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jPwYB/RDi30AiFxrlydpPNuYK1wVdanT9dXg2IQdwhI=;
        b=ifbpFoE1iviK0+pZTuW0Bz53PZV/289gSHVQ/y3tCJ9U+dr1x1giuK8Ahc6jNQLp6v
         wZ8rQaGoQm4+CeoVF3x3RVw7QYJkkXpv785O3gWcgDZ90TJFdmZ4Qn47+Ad+dJzuGP4Z
         Hc5AEvXW52ZWubi5d+AN7bZdN2jKkqhvCpcnzO5LZrhvmH8hvmhNhO52fWFu8HOw7qLP
         QZYovKsCezHCAQnlmhaITLuj8IFALc4DavtKuLEU7AW3T4iG/OO3ZEL+6PyERIwmR7Wf
         Y+s4lzzinmXoIM+zO9/3vs+JfLWbSUkxN3be5c1e+r6PKuCx0pXuBEPuxBfPNJMM1X09
         D13w==
X-Forwarded-Encrypted: i=1; AL+hErFBaaQmnpgXc+ni8ycwomjise0M+1h/TzMdEUVyx3PUBTzPocG5FHQVCFWiMsxJYiNmBW/yg47BceYy8sOTsA==@lists.linux.dev
X-Gm-Message-State: AB4q+uERR5T72Dcj6o0wAKUVDBK9KeAZEJkRoHWwv77dbVV1xf4jBXPG
	0GKssWBsdU5FGVutfIMT64gyas9CUqsXiqb7gWc0H4aSb2qElouWpdEcIu8hQlHkvaCQEFRr7BY
	yuMkhqA==
X-Received: from pjbcx12.prod.google.com ([2002:a17:90a:fd8c:b0:3b3:f7b5:a10a])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4c4d:b0:3ad:ce24:acfa
 with SMTP id 98e67ed59e1d1-3b8e9fdd24emr5161800a91.20.1797269764483; Mon, 14
 Dec 2026 09:36:04 -0800 (PST)
Date: Mon, 14 Dec 2026 09:36:03 -0800
In-Reply-To: <20261213-kvm-xen-use-soft-hrtimer-mode-v1-1-365020da8258@yandex.ru>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261213-kvm-xen-use-soft-hrtimer-mode-v1-1-365020da8258@yandex.ru>
Message-ID: <ayApA6-nKP1-0t-u@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: x86/xen: Use HRTIMER_MODE_ABS for Xen timer
From: Sean Christopherson <seanjc@google.com>
To: Slava Birin <slavabirin1@yandex.ru>
Cc: David Woodhouse <dwmw2@infradead.org>, Paul Durrant <paul@xen.org>, 
	Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	syzbot+e42793f1299e53beb2ee@syzkaller.appspotmail.com
Content-Type: text/plain; charset="us-ascii"

On Sun, Dec 13, 2026, Slava Birin wrote:
> xen_timer_callback() calls kvm_xen_set_evtchn_fast(), which acquires
> gpc->lock via read_lock_irqsave(). Under PREEMPT_RT, rwlock_t is a
> sleeping lock and cannot be acquired from hardirq context, triggering:
> 
>   BUG: sleeping function called from invalid context at kernel/locking/spinlock_rt.c:248
> 
> Use HRTIMER_MODE_ABS instead of HRTIMER_MODE_ABS_HARD so that the timer
> callback runs in softirq context on PREEMPT_RT (matching the Hyper-V
> stimer and PIT timers), while preserving hardirq execution on non-RT
> kernels.

Please dedup against lore.kernel.org before posting.  This is a long-known
issue, and is being addressed by switching away from rwlocks entirely.

https://lore.kernel.org/all/20261105020104.2507083-9-dwmw2@infradead.org
