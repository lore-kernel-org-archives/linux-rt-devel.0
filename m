Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235965;
	b=g5DZOKAuH1yH7XqAbqP16zfa4VCtyuRo6lYD83ZaCPFuKR5gQSasSZZ+q7Yu7Q3TovBQ
	 o+rKoFvMTsKT7IlKETozOa4ci5jBCxzWi58jeE+vtbo1n5wIM9bNeQlPfBAqX1nJKAd2S
	 cY4T6jOzSKIg69Ez6BzP94E4bkP+rdbldYESFqimLIA9f/AV2M+zmCWt1J0zxSKW4NXTx
	 lPVVYi5ub+r9J1ufB6O/c+ImRSBOvrvdEgzdvLfW5EfxTKdyVAyRfGWXaqO2PJxQKlWx9
	 Z8+k4vwAZLHVy3pPXEeneU1ldemQzyUEdSu/7pL81Wg5yK0hPt5e46Q4f4QiqP827ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=50qg1BtQciuennhNBWQr4XqlgkB4iW+BJOUoEpoxsEY=;
	b=tZDZetrAWwNh2ipLiO1yHuYkJLACwIpLr+071jOEKTQr6cEnoriMS73KJ9wdPG6KQNOa
	 U8aSgVbq/jKSUOlOCcla55/w+LpwNWKr5UKESkttDfHLXtOMTW6i4lKA88mJO67jy+XdS
	 iKDamffEJVj3WnRyd60yqjR+Oio/kTbtC/8SCHz8JwP7oquQtXiFBVDD0K+iqERsWjSkb
	 fIhTMy6ZwxZs7UAcmms4Y3oHS6c20c+MesbBcqRyh35E5fv8MR9MZZz2r7JOi+TBww1ea
	 SMMXVuXbNqpApNJhR9gYXmaMWDUgFpkbYqbancOTN9/7Pgp3flg8GPb7Tmypc/tfTEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LT4lDhqD;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F858606A32C
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 08:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F858606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LT4lDhqD
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e8f515955eso1577753b3a.1
        for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 00:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797235965; x=1797840765; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=50qg1BtQciuennhNBWQr4XqlgkB4iW+BJOUoEpoxsEY=;
        b=LT4lDhqDNFh+V3Pn9mEd/SY1Du3GlBPSgNRxLqlTdcxeiLKu1tDE2VuwJ0GnVadj9g
         0l5I9AbYH/XPXHhFoQX4qhoqTFJGZOuDo3ff63A9uQRhEkErO3URXWLj8z1zNuo5Q+7Y
         nJwz62P0ZDOEWMPE9V528lsNYAtX0lCM72QM1GVOlGZbIf3MkC6VF8wpBs/KmEiu50zF
         ZIxqEzI237vJZFHR+fjor9tLroW6PmpfuopkMZD2YQ0xu9qJHaWq9a+34KVTUNREKDoK
         +X8PAWGowzkqq/Mz4sYSPXBDt50RCzDaMgTWpxxuO/jFu8Ts5G62wmDV1w/A3o3rDp7e
         1ftA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797235965; x=1797840765;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50qg1BtQciuennhNBWQr4XqlgkB4iW+BJOUoEpoxsEY=;
        b=YXQDcf/uMBWmwG0lnkTaaUpIfyPUGREi86JzQUWI29JXPWn/yt9ghe2oFJwUNZy01h
         OYzkrGLJlztDh3711RRX3PbXy6UUXBxJRDXdvL7yYhiOz1zLgRe6hqwdoHoy5m/lpKdH
         RrkIselAhIyb+qI79T+b6jITu3o+BQti1xAAD831rRQ0cwyLbJhcaQeIuOuKcwlwlTPm
         nlNOTjlMQrlvPIcZtVs3UQ/ehaL4dzxK6vifEHP2EXLr5vuNf+iyIrhjSg6ObU7HDeuT
         sEAu8lxc3OvXGX49YpIy18d5jE3BuEl6NTy+/Yzv0F7Jq7XzasJoFye7l3foR/+UFXKU
         Es2A==
X-Forwarded-Encrypted: i=1; AL+hErFhKbKD8Ov7roksEtcLKRZwBMNULy+Nw1LGKEo01vWonVz9K8Lq5M9wYh+r6xx9mncXvwRVugPzoOMvPqKHmA==@lists.linux.dev
X-Gm-Message-State: AB4q+uE16wfquAfzCChq1gqPaJzV8WL9NabiqXItqGpbQJMQRhMjWQ19
	XxDC0hVwKruuzWofVGhX55vqJnNyr1CePuZYVzCD5IsdDtngv++J8yW2
X-Gm-Gg: AZFdTZfvPgY8ItSuQ5SYjSDl3SGTQOuanv3karxVD3Ok3NPnAajF+bCDIpqF+tAtZ7u
	ruJzDoVp+p1ZAIzDcMlQOcRHD0NcP8jkUWCG/vcPdYDtHh7qye/TmNn+VIKPMdsu4e3tJ6AUGRo
	v7YsHa+ytMY9MPqyQ2TNxv7Frh7vcBlGvt+stcFQHuQfE7dkzknpyivyYLRDWM+kqs+RIx4ML/h
	Kmo1RMo2XA0LfsTP6oz3G2aJBA+FPCIvZlGZzS07FB69LfGHiKJhVyGO61rhY99z7TL+ExdXiBr
	M/cODhvvTm5rWf7eJ58+V8jlbpvJ0ZUKoEvtJm4fSJL9+VkPTVDkYcUjGeMIVHkjEHYKtAYdfE4
	T3+hEE2ly0OdMXItZQPT0m/z9foZ5XoK4m6VHhrJDscBJ+Ubrm49exZ/u3pEzhjoxJRyLQIQEik
	NwsBhIDrzg3OpyLXRt57wqGOV9/sja+Uo+RnSX9EwAK6WUYZUJjqX/Z/zdejGp9QQIF/0RfQsIO
	GioMraR0ddIrWHe+dmnvqfGDs/aZVRjeyzvXWStPuwHgynfGEtAjMnTqQGXPG1ZDpcMzLGp+GgL
	buZThQw8gAh6KQya7dni5ApHgb5kkj7KTSdpBbXeCZV4Wwkg+oepAi7hMw0B5bxK3WZUU3at2gc
	+sHLRGHkjn8Yr3MRJGBCLgPlYpXRsLeJJJobjSVpPb39mo1Y=
X-Received: by 2002:a05:6a00:1d9c:b0:8e7:9bd8:5b2a with SMTP id d2e1a72fcca58-8e984bdcde9mr3870687b3a.12.1797235964759;
        Mon, 14 Dec 2026 00:12:44 -0800 (PST)
Received: from deepanshu.. ([2405:201:682f:383f:996c:5736:944c:2303])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4574d37dsm2927286b3a.54.2026.12.14.00.12.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:12:44 -0800 (PST)
From: Deepanshu Kartikey <kartikey406@gmail.com>
To: dwmw2@infradead.org,
	paul@xen.org,
	seanjc@google.com,
	pbonzini@redhat.com,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org
Cc: kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	Deepanshu Kartikey <kartikey406@gmail.com>,
	syzbot+9163f51a35c2f0823135@syzkaller.appspotmail.com
Subject: [PATCH] KVM: x86/xen: Fix IRQs left disabled in runstate update on PREEMPT_RT
Date: Mon, 14 Dec 2026 13:42:21 +0530
Message-Id: <20261214081221.34097-1-kartikey406@gmail.com>
X-Mailer: git-send-email 2.34.1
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

kvm_xen_update_runstate_guest() takes the GPC locks with a manual
local_irq_save() + read_trylock() when called from an atomic context,
but releases them with read_unlock_irqrestore().

On PREEMPT_RT, rwlock_t is a sleeping lock and the _irqsave/_irqrestore
variants do not touch the IRQ state, so read_unlock_irqrestore() ignores
@flags. IRQs disabled by local_irq_save() are then never re-enabled and
the syscall returns to userspace with IRQs off:

  WARNING: syscall 16 left IRQs disabled

Add kvm_xen_gpc_read_unlock(), which releases the lock with
read_unlock() + local_irq_restore() on the atomic path, matching how it
was acquired, and keeps read_unlock_irqrestore() on the non-atomic path.
Use it on all exits that previously called read_unlock_irqrestore().

Reported-by: syzbot+9163f51a35c2f0823135@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=9163f51a35c2f0823135
Fixes: bbe17c625d68 ("KVM: x86/xen: Fix potential deadlock in kvm_xen_update_runstate_guest()")
Signed-off-by: Deepanshu Kartikey <kartikey406@gmail.com>
---
 arch/x86/kvm/xen.c | 26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/arch/x86/kvm/xen.c b/arch/x86/kvm/xen.c
index 0e8ca3e4681c..22e2a6c1090e 100644
--- a/arch/x86/kvm/xen.c
+++ b/arch/x86/kvm/xen.c
@@ -49,7 +49,6 @@ static int kvm_xen_shared_info_init(struct kvm *kvm)
 	read_lock_irq(&gpc->lock);
 	while (!kvm_gpc_check(gpc, PAGE_SIZE)) {
 		read_unlock_irq(&gpc->lock);
-
 		ret = kvm_gpc_refresh(gpc, PAGE_SIZE);
 		if (ret)
 			goto out;
@@ -317,6 +316,22 @@ static void kvm_xen_stop_timer(struct kvm_vcpu *vcpu)
 	atomic_set(&vcpu->arch.xen.timer_pending, 0);
 }
 
+static void kvm_xen_gpc_read_unlock(struct gfn_to_pfn_cache *gpc,
+				    unsigned long flags, bool atomic)
+{
+	/*
+	 * The atomic path took the lock with a manual local_irq_save() +
+	 * read_trylock(), so it must be released the same way. On PREEMPT_RT
+	 * read_unlock_irqrestore() ignores @flags and would leave IRQs off.
+	 */
+	if (atomic) {
+		read_unlock(&gpc->lock);
+		local_irq_restore(flags);
+	} else {
+		read_unlock_irqrestore(&gpc->lock, flags);
+	}
+}
+
 static void kvm_xen_update_runstate_guest(struct kvm_vcpu *v, bool atomic)
 {
 	struct kvm_vcpu_xen *vx = &v->arch.xen;
@@ -429,8 +444,7 @@ static void kvm_xen_update_runstate_guest(struct kvm_vcpu *v, bool atomic)
 		read_lock_irqsave(&gpc1->lock, flags);
 	}
 	while (!kvm_gpc_check(gpc1, user_len1)) {
-		read_unlock_irqrestore(&gpc1->lock, flags);
-
+		kvm_xen_gpc_read_unlock(gpc1, flags, atomic);
 		/* When invoked from kvm_sched_out() we cannot sleep */
 		if (atomic)
 			return;
@@ -466,7 +480,7 @@ static void kvm_xen_update_runstate_guest(struct kvm_vcpu *v, bool atomic)
 		lock_set_subclass(&gpc1->lock.dep_map, 1, _THIS_IP_);
 		if (atomic) {
 			if (!read_trylock(&gpc2->lock)) {
-				read_unlock_irqrestore(&gpc1->lock, flags);
+				kvm_xen_gpc_read_unlock(gpc1, flags, atomic);
 				return;
 			}
 		} else {
@@ -475,7 +489,7 @@ static void kvm_xen_update_runstate_guest(struct kvm_vcpu *v, bool atomic)
 
 		if (!kvm_gpc_check(gpc2, user_len2)) {
 			read_unlock(&gpc2->lock);
-			read_unlock_irqrestore(&gpc1->lock, flags);
+			kvm_xen_gpc_read_unlock(gpc1, flags, atomic);
 
 			/* When invoked from kvm_sched_out() we cannot sleep */
 			if (atomic)
@@ -580,7 +594,7 @@ static void kvm_xen_update_runstate_guest(struct kvm_vcpu *v, bool atomic)
 	}
 
 	kvm_gpc_mark_dirty_in_slot(gpc1);
-	read_unlock_irqrestore(&gpc1->lock, flags);
+	kvm_xen_gpc_read_unlock(gpc1, flags, atomic);
 }
 
 void kvm_xen_update_runstate(struct kvm_vcpu *v, int state)
-- 
2.34.1

