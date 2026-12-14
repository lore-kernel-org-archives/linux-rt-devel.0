Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271952;
	b=OhUQcf34lQF1GCXUt2qrO6G8CAUyybPKNdcoK6iAgR+v/eTyZoXZixs3qYsh2EvdgCJH
	 mxz5pVu8sFPgK+OenMHUx3MHcNznYaeVlJLh/ik75dvJMdT/FMkaZQC/xxhc3As0z+Zeb
	 fUWqlHNVxasHVWlix+X2G6MvAW2vu2CF2pO4PqtpnQvuOSoURciuX81zRK6uBm+oY/V6V
	 +farqMWgMSVyUYYMPH62OC53RAwN+xrQIGeRPW3mWhBZguvN5kbFCJN9ZGZr9jHinwcU9
	 9ZZr3U6fmhqkLXSSD2R+D4MiWQKdqr4OZTQzrYfv5mukRPSxmo3lnxNcwuGzk3Vt7FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=16I/Ux0pbm6Jehuz9UE9aTk8nGBm1TDV99yR7mrV5mg=;
	b=PMF5bCmiuvFX/MNCf85uzlvXtjM7gqE1eVVUzdS6j0/78tO4Be2+SnljiMRxR9gkz73B
	 lThw+EvD6XzUR8XFrPyQwnYVgcYA/IjC3SmhRd9qwXPA3ma0lFZgH7aG2p0E6u9jw0fT7
	 yJm2jTp6SEnk73S4yC2i38WxIM28d1oBcoh2XRp98h3ciCVthOW9l9b2eyhnyCExxYFae
	 dGXqJxOXw9wZa+lpon+pnE03ns+nhIdO5kaqwEbIV2hVlYpKkvD33fxsP/GAThNmlYYOX
	 DIZyXIicoq+rKHUWGgS6mhQ8uizY3Ehe/1VD8o+G8jsfC/1bjz3YOpKah9lzTy9aIIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O3Pxjt1J;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74971606A31D
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 18:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74971606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O3Pxjt1J
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce1655b89d2so2036552a12.0
        for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 10:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797271952; x=1797876752; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=16I/Ux0pbm6Jehuz9UE9aTk8nGBm1TDV99yR7mrV5mg=;
        b=O3Pxjt1JImJnjocWcYunt6uoeYD8Oe8FhehdRBVBd4QgEKkWOoLPqJ/KUeyy10fe6r
         cpFnZJ8P5ozf/SltQbqy06V+TCYOG41v56w5fyrd/EjMJLLX/L88aItbD9P7e1d3cTSt
         Ar7JPIchz1mtBJRY239Upj6F2lFjc+uKcCsRa6gFZvZWvpxi+HL1La+5WCenp4ldMW9L
         Xo++vkfz7bZMNzKuEuOK3HIiJ1ZNEb1/+vF99pCXCiFzduJuRD6URIkzC0SxQjxZolYQ
         9hQEXrL1CNjSG5MIKylXqkGHyFaI/nFEtBILwUfbJEdLMyV6wmsgL0kQFOzCeSz5Elw7
         7wMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797271952; x=1797876752;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=16I/Ux0pbm6Jehuz9UE9aTk8nGBm1TDV99yR7mrV5mg=;
        b=StO3ALXJDG3nif7UB0IHq/+7VbOrj0q93Ep4PaYjFSEGTactoGodVdvhU8Ei+/G0xn
         /+Bdh5a/eBMVyu7ch3lrSHyBoO8e7lLokWUWmsqVTzADn/s98ZP+qQ5wWF9AmApQec71
         dzBBqg2PQDelTW90cK+hEIZT4Tyx55gKzKA5LPkCvXeB3b3R1fLZCn4kUzSa45Q4lkyO
         hgIOfexQNx4du648cT0a00m/vM2HV35Kuu0/P0jXOEg/JE5NWHJ99sLNMGUdjHT8lxyi
         uiqg/depWO8XsWnpl440o0lygsbU8NanOr5SVyzwj1oNIH61FfEDIY7sFsXLOnkL0c+0
         HljA==
X-Forwarded-Encrypted: i=1; AL+hErHkSaRK9dYqqmUXq4UWW78eKKD9gRZj3HFk9gEDjC4TyJbybtnKQ8/uhNUv7ZLGtxd3C1VzXGwUh2InF397HA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+P5Rx/VJkimkWlD2apFiBpNX5QijkvQbOAd6pQXSM5m9qY7ONs
	IiLzsYlmM1qaDN1USAmgyRoXBHI+/9SmV88YKn8FaIMYTvXKHHJvrkwfXhLO6iX3sS2FVnAjy+Q
	1K3EnwQ==
X-Received: from pgby6-n2.prod.google.com ([2002:a05:6a02:6506:20b0:ce1:5aba:2380])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:6116:b0:424:7898:4828
 with SMTP id adf61e73a8af0-42478986a99mr4219165637.23.1797271951613; Mon, 14
 Dec 2026 10:12:31 -0800 (PST)
Date: Mon, 14 Dec 2026 10:12:30 -0800
In-Reply-To: <20261214081221.34097-1-kartikey406@gmail.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261214081221.34097-1-kartikey406@gmail.com>
Message-ID: <ayAxjk9s6dCtVQwK@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: x86/xen: Fix IRQs left disabled in runstate update
 on PREEMPT_RT
From: Sean Christopherson <seanjc@google.com>
To: Deepanshu Kartikey <kartikey406@gmail.com>
Cc: dwmw2@infradead.org, paul@xen.org, pbonzini@redhat.com, tglx@kernel.org, 
	mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	hpa@zytor.com, bigeasy@linutronix.de, clrkwllms@kernel.org, 
	rostedt@goodmis.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, 
	syzbot+9163f51a35c2f0823135@syzkaller.appspotmail.com
Content-Type: text/plain; charset="us-ascii"

On Mon, Dec 14, 2026, Deepanshu Kartikey wrote:
> kvm_xen_update_runstate_guest() takes the GPC locks with a manual
> local_irq_save() + read_trylock() when called from an atomic context,
> but releases them with read_unlock_irqrestore().
> 
> On PREEMPT_RT, rwlock_t is a sleeping lock and the _irqsave/_irqrestore
> variants do not touch the IRQ state, so read_unlock_irqrestore() ignores
> @flags. IRQs disabled by local_irq_save() are then never re-enabled and
> the syscall returns to userspace with IRQs off:
> 
>   WARNING: syscall 16 left IRQs disabled
> 
> Add kvm_xen_gpc_read_unlock(), which releases the lock with
> read_unlock() + local_irq_restore() on the atomic path, matching how it
> was acquired, and keeps read_unlock_irqrestore() on the non-atomic path.
> Use it on all exits that previously called read_unlock_irqrestore().

Please dedup against lore.kernel.org before posting.  This is a long-known
issue, and is being addressed by switching away from rwlocks entirely.

https://lore.kernel.org/all/20261105020104.2507083-9-dwmw2@infradead.org
