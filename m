Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138540;
	b=z/9hlH6MglmVTBUGrWbQd2vHxeq8fiK/cLzlAl8VP53xxHmgEMLpef/a/y10+Snk5kYu
	 PfyXZYf0d1jwjurP1V64ArB/vXPCzaaXXTDnYNUNqcZW1XZsJVXIGSfP7t/jkXXHEk1IZ
	 ew3S4hwQHoqMPMZv9UUzbrny+HrtBEFLYsk0slAoLIwSRhdB50e1E5Cqhh3oKBxKCOZdC
	 nw6sNUG58HHtTAc5Rj1l+vd4A8TdG5usD8dB2Fp4yJDenOjsoLKuI9eIrrY0DhyhLj676
	 jb0H4MgRB1i9x1f9w7WfpqcfKxzyo3du7q8tptzCWKve6n3WB2MHVjlRA1gw8nVrWPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/tazlx8tQ2gWY+8E+RMNcswrCzDfjGYFcPSwTxHDkTM=;
	b=iu2Xud5v9lVzHSXaZ0QlRRJwyjJSo/T3G7nM+QOASndOWFUIPxJGzhSDskkuUZYkenHJ
	 nVfmWEsoyghdXw8vFDde3VQRuwFQEoAGIVrDkcWBREcEyX+T++LGIm55wwDBK/cZCViOX
	 jinC3Q+QyiwRpxnvWFyHq52CuEVqwXxqIBIkCuY1t6aFzg+KKK/NdBkzRvZMcLG0pWGPV
	 shtftldsXOnRQvsgeY67BM/g1RCIZbETY+1r0/Dnio+1IjuGCQUA9DKCuxVbcco/bSMVc
	 +VLpafsY/3wxMaARJGXBbWQk6KUnaJXpVHlQFbY05IkGQFxxeZzBZQPXOAZVyYM3kFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nleAhj4k;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81341606A31D
	for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 05:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81341606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nleAhj4k
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f1d18fbb98so17334745ad.3
        for <linux-rt-devel@lists.linux.dev>; Sat, 12 Dec 2026 21:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138540; x=1797743340; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/tazlx8tQ2gWY+8E+RMNcswrCzDfjGYFcPSwTxHDkTM=;
        b=nleAhj4kyoYqCtseVKYaUJ59fWkPxhTIB07X+gPWWYD6hXCMJe87DMr8dGU8WoPmre
         8iAKofWB3baUDQqWXhIFiH1zYrQ5S9CksCX0Yh1t7tDWgYfEV+1BPVNENu0SZOcnub3G
         3odjiIu17XDrAueRVIeSB/OUX5E+9c8j6Uw29+Q+YsTy5g2gOhkKuFA8Yzi++7LQ6w17
         8UCH79VuzxO6l4Tr0KAPQYbBgzKdiHDckHn8Zrr8vEvTJ9auTXoiThABlC266xwCeaXY
         VYfLZejNl7Kfwm4oUgs0ix7oFsgtsW/daYR+b7bzFDNPW+BNAiysTweiwBydOKppYTXC
         gvbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138540; x=1797743340;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/tazlx8tQ2gWY+8E+RMNcswrCzDfjGYFcPSwTxHDkTM=;
        b=VAbf4b3/NjAVdJ5axACSTZG/gR8nps3e6elq7bpyAm6UCcJzaNKoMCZfS9mZ6p5bMW
         EDhCOzYetOtwI0VOBzMvgvs835mu5qWjXflbIO2X2+0d69CxcNGIOxr4KgeDxMcLqnkR
         63e7cfFD8mqUA9v/Zm3aurkumir9CaNHzoB4HPiWb4+e630v5Jjrc5/zpKZGp0cb2wT/
         RYhE8I5Q5mRIonxB5rDgMw1lDNAqW441DAfqT9XKgilnND16QcpwvjPj130aBoQS+Fs+
         uktJMv3OaLFU02enhqCC8izP8zOxAszQ+nmPi7i6gfMxQAPjF1AryZqSGb5rDvWdhzWV
         8Eug==
X-Forwarded-Encrypted: i=1; AL+hErFROo/Rt3XuQbftkhoBG4UiEOPftH2FWpHbbCWelJ/miYvDe9fMdpKIMw/C3Pen3BNcihZCnx/IK6qSVNgL/w==@lists.linux.dev
X-Gm-Message-State: AB4q+uHGQpvRNenckLN/NVeZzFG4Q0EdEohW1DedW49hZb9PfOzmSojQ
	D6rFxIUdYsYId688AKfMK5OEobvCnKsuI+gunrYWCgKaqsxgK/rtDCJ7YDtzFHteakC6GA==
X-Gm-Gg: AZFdTZfTw0moKdC9Uk/BzuueBC3MrrckDFDS8+PhvkMgM9POf4iskFY/kxZuLqdwDFG
	8qBFsBzu11bw5LfqWAJI+UmH5PwR3z9sFO4EAhNhKMSBCHmfLEg7F9Ka3+Tt56XnLYTIRMHJ/sY
	2J2Uo2hrvkl4SFCyH+XXO85MnD2gqJzi007zsrFow/fgg9VkTOvFRrsGyt6OcHX+s7jePOntgdh
	I3oqhIV4IvqB9xSaQ8DNkkmWgxi6+jtE4A/HziXiWe+st0WYwcdpdoCV5H5+lE4EUT8pXnSEAQ2
	qNbxOb8J7nEdTPlKWUDF1b2Bl2DRO+JQvg+GBRrQi0wAb1ZcXIx5m34tXfBVeNQDw7AbIjG54o8
	hnOweYiRYML9wvSqv5ExiRZRsNPIGJjzilFCFS0P3ddkGI8NhLnsb5j4jJSwn9TKj3LLY1Zaz76
	2yBze54RdA25aY4X7Zmje1P38J41BVI+X/IEUbPSlXJG0EMU8W6IU+MPc2bBw/jQL7hYH/lpPSb
	RoBI0Wu8y+P0TY3qI2D9e7Lf8+2nUnVgiwgfvyB+38zdw5XAaRkAd5dfX6zJilmMZfO7GQalqed
	jS5mMvETEYPOSZM3NWrA1mSlrZGlIWKKj7vFiVE=
X-Received: by 2002:a17:902:e88a:b0:2f0:7ba2:e9ed with SMTP id d9443c01a7336-2f4a92d843bmr22698745ad.44.1797138539749;
        Sat, 12 Dec 2026 21:08:59 -0800 (PST)
Received: from localhost ([143.92.127.226])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71a0esm12383715ad.51.2026.12.12.21.08.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 21:08:59 -0800 (PST)
From: "YuKun.Song" <rkun422@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Paul Durrant <paul@xen.org>
Cc: Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H . Peter Anvin" <hpa@zytor.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	kvm@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	syzbot+e42793f1299e53beb2ee@syzkaller.appspotmail.com,
	"YuKun.Song" <rkun422@gmail.com>
Subject: [PATCH] KVM: x86/xen: Don't use the fast path for timer delivery on PREEMPT_RT
Date: Sun, 13 Dec 2026 13:08:34 +0800
Message-ID: <20261213050834.89030-1-rkun422@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The Xen timer is a hard hrtimer (HRTIMER_MODE_ABS_HARD), so
xen_timer_callback() runs in hardirq context even on PREEMPT_RT. Since
commit 77c9b9dea4fb ("KVM: x86/xen: Use fast path for Xen timer
delivery") the callback calls kvm_xen_set_evtchn_fast(), which takes
gpc->lock with read_lock_irqsave(). gpc->lock is an rwlock_t, which is a
sleeping lock on PREEMPT_RT, so arming a Xen vCPU timer is enough to
trigger:

  BUG: sleeping function called from invalid context at kernel/locking/spinlock_rt.c:248
  ...
  [ BUG: Invalid wait context ]
  swapper/0/0 is trying to lock:
   (&gpc->lock){....}-{3:3}, at: kvm_xen_set_evtchn_fast
  context-{2:2}
  Call Trace:
   <IRQ>
   rt_read_lock
   kvm_xen_set_evtchn_fast
   xen_timer_callback
   __hrtimer_run_queues
   hrtimer_interrupt

On PREEMPT_RT, treat the fast path as having returned -EWOULDBLOCK, so
the callback takes the existing deferred path: it bumps timer_pending
and kicks the vCPU, which delivers the event from
kvm_xen_inject_timer_irqs() in process context. This is what the
callback did before the commit above. The timer still expires at the
same time; only the delivery moves to the vCPU. Non-RT kernels are not
affected.

Fixes: 77c9b9dea4fb ("KVM: x86/xen: Use fast path for Xen timer delivery")
Cc: stable@vger.kernel.org
Reported-by: syzbot+e42793f1299e53beb2ee@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=e42793f1299e53beb2ee
Signed-off-by: YuKun.Song <rkun422@gmail.com>
---
Tested on mainline 007722b8211f with the syzbot PREEMPT_RT config and
the syzbot C reproducer, in QEMU/KVM with nested VMX and
"-cpu host,+invtsc" (KVM refuses to load on PREEMPT_RT without a
constant TSC). Without the patch, 3 of 4 VMs hit the splat about one
second after the reproducer starts. With the patch, 4 VMs ran the
reproducer for 15 minutes each (about 22,700 runs per VM) with no splat.

 arch/x86/kvm/xen.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/xen.c b/arch/x86/kvm/xen.c
index 6aa00f746c..a623f961af 100644
--- a/arch/x86/kvm/xen.c
+++ b/arch/x86/kvm/xen.c
@@ -136,7 +136,9 @@ static enum hrtimer_restart xen_timer_callback(struct hrtimer *timer)
 	e.port = vcpu->arch.xen.timer_virq;
 	e.priority = KVM_IRQ_ROUTING_XEN_EVTCHN_PRIO_2LEVEL;
 
-	rc = kvm_xen_set_evtchn_fast(&e, vcpu->kvm);
+	/* gpc->lock is a sleeping lock on PREEMPT_RT; defer to the vCPU. */
+	rc = IS_ENABLED(CONFIG_PREEMPT_RT) ? -EWOULDBLOCK :
+	     kvm_xen_set_evtchn_fast(&e, vcpu->kvm);
 	if (rc != -EWOULDBLOCK) {
 		vcpu->arch.xen.timer_expires = 0;
 		return HRTIMER_NORESTART;
-- 
2.31.1

