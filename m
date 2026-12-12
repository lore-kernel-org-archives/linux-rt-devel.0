Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070526;
	b=vS0s9Gl5GN64deIH9i89LpIBgzS9zUW94ngb1LUCMeGphKR5c63brHixtAroBL0rDpx7
	 Ai9063bO1coqoS7bPpq2pTvoqv53OBDj/SD3s/z2tuqUMcSFvA3u3CHeHVAGTqGyGLmZp
	 +nRPxMfBp3SGxDpVLsjp2BKHEvKjQyiINYcITb9aKWr4VT58TVAoNHRScI1J/bNKx+vgf
	 05VzGo5wyY3QNItOPNFr3gEb6P3WEfcik7tkAc38QFnLdB5k66BoMo96a218WwzvqEY7l
	 btbXWk+1BdBAyrFwez/cA+jIfl/njB1XTmgNfMRdX0zu8/EINKSQVqXkPG6nRdhX4Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rYcdouVp58cu0vw3zcH/Lu/LGua6uklMzCbGUA975f0=;
	b=tyvHKSZsc/9qvopGXW3PXgRbPnvH9Z6faLSk4ymba9N6cB/hbgaTKFADCUXd9auXPjgP
	 xqB9Y3/Kayn/M3l0Bn2Hpd4rHwCwpakdPsM+s6JAmAZpxUjuMFt7D//oG+nPpO+mmbpzf
	 YmjPVeeANYGl/gnNg+lSUmzDA5gNHJ0sJobCBki5wbN6h4gsNLJEfDJfROS/cx/3A/e67
	 joasX+nbIekXSfLzCqvHr6hF/pdAyQo9zIW0ruhsxBoz+SwEMX9yFu+l+dApUl8NMM9TR
	 5Ea0jCVtHevu+2G9Q1GPzQAeOWfivXaBCquVqpFUiF16z6RRhuWYJ02EsDZS1DKpTtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hRKfmWQp;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04FC2606A330
	for <linux-rt-devel@lists.linux.dev>; Sat, 12 Dec 2026 10:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04FC2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hRKfmWQp
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a2af4c8d00so3373967c88.0
        for <linux-rt-devel@lists.linux.dev>; Sat, 12 Dec 2026 02:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070525; x=1797675325; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rYcdouVp58cu0vw3zcH/Lu/LGua6uklMzCbGUA975f0=;
        b=hRKfmWQpBcJLxg5XtAIuTHMmA20wmAgDWbKdH+6ZQPxXnR5LxJSWBiay0Waf+/aoB8
         uRu0y6gDKsfFWp+DjxvNsfEASMz5lVOnFrV9vxF/sw6gzUrBOKtNsdGHzwcjbU/0ZSTv
         8YhofsXbmQfKRt3qQ8WpZdU8QO+bvsJEQuuQZfKE2E4NQ7BN5Po0jeYIrICNlHxjJr64
         VQMkI/wrujXxQ/xUwdhCTCwqiFd7FEDDoTCXFf6Hx60komu7vAwNbm2HlkVkczJnKDPk
         a6kiW1XcTeXVVxfZI5ZnOkcBcMscyIiLulMBQOA6Evxd+YfGaU8rAKEz0Gkqn0MnKTru
         JliQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070525; x=1797675325;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rYcdouVp58cu0vw3zcH/Lu/LGua6uklMzCbGUA975f0=;
        b=M3WzpCJhcL5LqyxR7RQK6DaFSdvW8GeC+egSBl87NFz4TyshWzuXQf8VtmKyTahAQ6
         TnjpZzWuje44yJ0b2kTicZVr/Mnc9tgM9FKNNizPzsxrM/zhLF08lSoy17L9zJilx6qM
         jrhRA4df1rqz/0l3LcDcUzeRTKGaPiHo7BSSZZqFG5k/9r9DODKEG2qwdJ95a5xuz9A9
         D67S6TzRVVufW5HfmB3t3MeJ4EseezV4y87yWZwC1+Qcgx4eB6eSo0W5cq4JV3QejTmg
         vSK1aax9s85Q10aK7emuDw501eqh1DcLWy+EDAMxWMdjhYu0oC+Y9j31TWms3r6Li+3R
         UMJw==
X-Forwarded-Encrypted: i=1; AL+hErF8mSEesXDpK6Og98VKTtPswNWzgKLYkKxpYr6bJWdTwH7/0AbksiErFb4GI/+y5qOogAtDV/3B8CXzHfKzaQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+P1LF5/vEh0vwTPa88ri7gzBv9AxAkTwFQ0FBfP6I8Ho/rQiNm
	0OsuE15G07MjelU8olpPipeAEd9bK2CcRubjj/POotF6L9V9sor4Q7RU
X-Gm-Gg: AZFdTZd4j+8MvOAUKTuQEKD6RoztiX4gbYMjwxRqIRQ6WcO2fZVk5Ph9EuLzFBKi4Te
	TzJKRGRTkD6DrnJU/dSo3d+xa2cnrmPicEIvUCRQ4Ab0a1B0sfslU1f/bbCIVVHxgI2CvZRsFp6
	IDJE5V2P071cGkDYXHQVondBWevNDYoZKrnUSQwuh0FJrJzWcz48CgdjNUiFjeMWzRRtbhP2On6
	EiqvpBNzDVKpACuuT+kHc0iIlHEqedWfqbTUEkacUEEDaX9n2MYErUCD/+uSsHLlqYTVYxHop0a
	X4Ck5Niie4vPXUqP3g5K67J8pdM5sFV0Zxf2iumJU9H4M0anONz9Bs3l0NpxT5WZtLkj6zfBsAW
	JIZoBD+6JOA5RIbBGpBfo7/XLUheEmrA7ctPAYX8IoGPT4L8xLoQfQSVILMKSHKFsmBiRjx889H
	AnJgi5nueQNRRC9LNZwmKoprXLKEmLtTrNhoaJV5HAi+uMbvZ2FWr+zENJYWRBs/+/Aii0VvfDC
	JGWshgb+o0r9D0FpXLMBy0l6942RsgsmwlY5sKb/V7uiHHzqSmp5yhfKYITi4ErjCE002pK9X82
	gqMuTRTvZgDHx/KBZvbIrgczDfNRUi3yzHqoMdBK
X-Received: by 2002:a05:701a:cc51:10b0:1b6:18db:1664 with SMTP id a92af1059eb24-1b62532c2dfmr278839c88.27.1797070524983;
        Sat, 12 Dec 2026 02:15:24 -0800 (PST)
Received: from shan-YTG-XXX.. ([23.151.104.236])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622160283sm4887948c88.14.2026.12.12.02.15.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:15:24 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	M Chetan Kumar <m.chetan.kumar@intel.com>,
	netdev@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH] net: wwan: iosm: Use raw spinlock for task queue
Date: Sat, 12 Dec 2026 18:15:11 +0800
Message-ID: <20261212101511.82121-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Five hrtimer callbacks post work to the IOSM task queue:

  ipc_imem_startup_timer_cb()
  ipc_imem_td_update_timer_cb()
  ipc_imem_fast_update_timer_cb()
  ipc_imem_td_alloc_timer_cb()
  ipc_imem_adb_timer_cb()

hrtimer callbacks run in hardirq context on PREEMPT_RT.  They call
ipc_task_queue_send_task() with wait=false, which reaches
ipc_task_queue_add_task() and takes q_lock with
spin_lock_irqsave().  q_lock is a plain spinlock_t, which is a sleeping
lock on PREEMPT_RT.

Use a raw spinlock.  The critical section only updates the queue index
and element and is short.  The hrtimer callers use asynchronous posts,
so none of the reported paths waits for completion inside the timer
callback.  Existing synchronous callers remain in sleepable contexts.

Fixes: 3b575260cb86 ("net: iosm: bottom half")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/net/wwan/iosm/iosm_ipc_task_queue.c | 6 +++---
 drivers/net/wwan/iosm/iosm_ipc_task_queue.h | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wwan/iosm/iosm_ipc_task_queue.c b/drivers/net/wwan/iosm/iosm_ipc_task_queue.c
index 069075481825..70f12252160c 100644
--- a/drivers/net/wwan/iosm/iosm_ipc_task_queue.c
+++ b/drivers/net/wwan/iosm/iosm_ipc_task_queue.c
@@ -92,7 +92,7 @@ ipc_task_queue_add_task(struct iosm_imem *ipc_imem,
 	/* tasklet send may be called from both interrupt or thread
 	 * context, therefore protect queue operation by spinlock
 	 */
-	spin_lock_irqsave(&ipc_task->q_lock, flags);
+	raw_spin_lock_irqsave(&ipc_task->q_lock, flags);
 
 	pos = ipc_task->q_wpos;
 	nextpos = (pos + 1) % IPC_THREAD_QUEUE_SIZE;
@@ -121,7 +121,7 @@ ipc_task_queue_add_task(struct iosm_imem *ipc_imem,
 		result = 0;
 	}
 
-	spin_unlock_irqrestore(&ipc_task->q_lock, flags);
+	raw_spin_unlock_irqrestore(&ipc_task->q_lock, flags);
 
 	if (result == 0) {
 		tasklet_schedule(ipc_tasklet);
@@ -180,7 +180,7 @@ int ipc_task_init(struct ipc_task *ipc_task)
 	/* Initialize the spinlock needed to protect the message queue of the
 	 * ipc_task
 	 */
-	spin_lock_init(&ipc_queue->q_lock);
+	raw_spin_lock_init(&ipc_queue->q_lock);
 
 	tasklet_init(ipc_task->ipc_tasklet, ipc_task_queue_handler,
 		     (unsigned long)ipc_queue);
diff --git a/drivers/net/wwan/iosm/iosm_ipc_task_queue.h b/drivers/net/wwan/iosm/iosm_ipc_task_queue.h
index df6e9cd925a9..2413773575a0 100644
--- a/drivers/net/wwan/iosm/iosm_ipc_task_queue.h
+++ b/drivers/net/wwan/iosm/iosm_ipc_task_queue.h
@@ -44,7 +44,7 @@ struct ipc_task_queue_args {
  * @q_wpos:     First free element of the input queue.
  */
 struct ipc_task_queue {
-	spinlock_t q_lock; /* for atomic operation on queue */
+	raw_spinlock_t q_lock; /* for atomic operation on queue */
 	struct ipc_task_queue_args args[IPC_THREAD_QUEUE_SIZE];
 	unsigned int q_rpos;
 	unsigned int q_wpos;
-- 
2.43.0

