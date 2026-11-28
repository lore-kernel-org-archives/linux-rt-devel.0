Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795892703;
	b=h84HbkeW4aXvBeDAtHMKyuygt//ZLOaA59Bt7XaWLLFgpcLbwmVCIwTbFF9i23GoKgSZ
	 LL/YX7F/jOR1BYkbhpiQ/T4ENixzZEYi6pukuyGgmeOHi72NufSpsUsMZx/znbHDVQNvx
	 6LUJq5YS2QgJpjitwheIEoUogH+lTsLhquGTqgIcP6udHgjSzW/c6G65raMplSpPcAOvg
	 OATNhG3n4gOz/4N7Fq1nXzLPwzX9hOhWRdqhKhh+XlBRlkeUVVicuX30WODSZl8BpvsYJ
	 prdrPpgOfN5wlpB9NOamMQvBnp8ok5SGM7B0F8C7I9qFMhObifQBB+YX7ntwGyh8pGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795892703;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=N8IDsrDnaCfd8w0OxJvwdAqmLFTMSnb/X/Y+tBcm0z0=;
	b=XoSQApe2+Gj+dNqDuOez9CcWfqX8z2c/DWu6n0mnyK7tZfCTfsFXgvgv24BwMtAtLq0K
	 oo3Or0+wLBWUGicNGzKADpwPAFTNWzoTp2YoiFCwWjSdAKLBrrP2cHSQtT+Uj3hXIdjDV
	 z5oTUo2wIBbI9SH//X4Yx7OFKjY1ls7IDwO6HSgczvSllRF4dhDweoH0TPfqbM+d17eiG
	 SfsjpmopvWrMKKqceoBkWEDDo9p4cvtGCi4blqlRxuOt0d2p8FlcOnzgHxFfPhSRYUfp5
	 +3P4H79QMFggZS1Subz1mhrF5htSh8xdalwTvYe4TWPlWSw6pGT/etaYmEGJi0HYF5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8hqeZWM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA1D606A325;
	Sat, 28 Nov 2026 19:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8hqeZWM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795892703;
	b=CXjCMlRXbS6bZwT9yAjf6lndPdYdGSNmbQ+Rvo7w337vsmJ/POdHTXNJLKHO3kIXtQ26
	 52hLOA+90zO7lDCvyBoPS1xJXBQrMaXYWLvopr9VTKKpQFi1oiG8Biqts/IRVs4D5OkqO
	 FqF5SlyO5thOCVvqvb8zmxylS9KaoIjohmJpWL460Ii7Nbdd8H+QjntZtjlBkJO68V/E7
	 W5B67PvXOQyY2RBgKQB/j8Sm0PLMnOos9MipXxK6iqc5q6mLb6LIrHP8RRmtNAzZtkPaL
	 hqEc77kJ5PtoTu8MLruYBc8OsXbGCshvJfyRsNAi/oWouY9qVY+nWC3WW4fyKTb16Ng==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795892703;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=N8IDsrDnaCfd8w0OxJvwdAqmLFTMSnb/X/Y+tBcm0z0=;
	b=kAmLVg6hriOwlCK5+HSXjX83LXJ520H81yQZZHqKCh+DKHBoS2aEB5JkoSo9kPq2CVEf
	 k3NgGWCyGIouXLZOCc6l7AuRQf36ApYuzwmIvkgEEnbd8iyyisl/kwd6vFhK1h9xCOZNx
	 jSUumfl+R316PzW3joplyGLKgTH2O74H2jU9bFbZhOrsFsrFfkTIqmNSDYmxWDi3Fzt4y
	 ult8bO91ESVMOltDVXtGtGpD1f05gcyMZtfPRIdlciY+WE7F1B9X01fQr2usSnK5h5c/u
	 7CCgyw2Pr+810AoBU1hOVmWZa4a/QBDgeCbADmEtMAw6wDJH5gxX5uLfH+7EGc2s/7w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 35A941F00893;
	Sat, 28 Nov 2026 19:05:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795892703;
	bh=N8IDsrDnaCfd8w0OxJvwdAqmLFTMSnb/X/Y+tBcm0z0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=n8hqeZWM4OXvCRldwQBGhhvJvofGQ9gpy8TD7eeTrmbzyNzFjXP2sOocQ1uIvAFFt
	 6f6EKBeTeUiUD61f88vqXJ+oRrMNzEh2bXf6D8HvYQpGoWHrQuUEKjrNRGF2z1fPFJ
	 uBmiBxf8szsx+KEpT9b6667rw4li8PyFUvPUgL2D5dIgh4GZK2sQORLGdbj2FmkNhD
	 wmvY7cWrj5TlSdjxAmBIXpKXxfGxoLORUolIRL7lGIKUp4lwUNOrIeoD3eLtQhKxut
	 zsUlHp0ke3hLay2wmztOELKLig4s6bxA1wIy7/Iz9bdLqicbL67MezQRUNJGWqfppk
	 uVmoi/zZAXHfg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 85DA04E1EC;
	Sat, 28 Nov 2026 19:04:59 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sat, 28 Nov 2026 19:04:59 +0000
Subject: [PATCH] locking/lockdep: Use this_cpu_read() in
 lockdep_assert_RT_in_threaded_ctx()
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261128-lockdep-rt-threaded-v1-1-7976173c8c49@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWTuJU8WgVzEsaPsrowbItBISw
 t2tuvwW762UYIpEl2olw6xJx6FAdhWFvhvuYI3F5PbuJOIafo3hGTGxZc69oYuI7OvaH+TYnIO
 ASjkZbrr8rtf27/T2D4T8XdG2fQBB0i8wdwAAAA==
X-Change-ID: 20261128-lockdep-rt-threaded-b55b31489c1e
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Waiman Long <longman@redhat.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Thomas Gleixner <tglx@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
 syzbot+7227d49ef464b1dff36d@syzkaller.appspotmail.com, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795892699; l=1978;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=M6Q70FwjS3gK8WKT+pEZqDFYuamqQecaM5Af55U1tAQ=;
 b=Y/WatsaFLxjB6zXGU0NNMbw+lDx2F/9HF0A4exN0hoF+QHVf3rt8hBSnsYKxe8kSbWUNtyarJ
 N3BOOie6Jn3ASHOxjIztadUFFfir+jzTD2I7gYrWsF2t3abRZDDUsS6
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

lockdep_hardirq_context() is raw_cpu_read(). In preemptible code the
task can migrate between computing the per-CPU address and the load, and
read another CPU's hardirq_context. complete_all() from process context
then warns "Not in threaded context on PREEMPT_RT as expected".

Commit baffd723e44d ("lockdep: Revert "lockdep: Use raw_cpu_*() for
per-cpu variables"") fixed this for the other lockdep_assert_*()
helpers but missed this one, which reads it via irqflags.h.

Use this_cpu_read() like the other helpers.

Fixes: fddf9055a60d ("lockdep: Use raw_cpu_*() for per-cpu variables")
Reported-by: syzbot+7227d49ef464b1dff36d@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=7227d49ef464b1dff36d
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
Tested on an Orange Pi 5 (RK3588S) with KASAN and PROVE_RAW_LOCK_NESTING:
before, the WARN hit from a panthor drm_sched kworker (1 in 4 boots of
the same run); after, 0 lockdep/KASAN reports in 5 boots.

This patch was developed with Claude (Anthropic), which wrote the code
and the commit message. I reviewed every change.
---
 include/linux/lockdep.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/lockdep.h b/include/linux/lockdep.h
index a6451ecbbe9a..d2a6840d03e8 100644
--- a/include/linux/lockdep.h
+++ b/include/linux/lockdep.h
@@ -644,7 +644,7 @@ extern void lockdep_assert_in_softirq_func(void);
 
 # define lockdep_assert_RT_in_threaded_ctx() do {			\
 		WARN_ONCE(debug_locks && !current->lockdep_recursion &&	\
-			  lockdep_hardirq_context() &&			\
+			  this_cpu_read(hardirq_context) &&		\
 			  !(current->hardirq_threaded || current->irq_config),	\
 			  "Not in threaded context on PREEMPT_RT as expected\n");	\
 } while (0)

---
base-commit: 8e7c6217be7f8c016975f5b0954f6736b9ac42cf
change-id: 20261128-lockdep-rt-threaded-b55b31489c1e

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


