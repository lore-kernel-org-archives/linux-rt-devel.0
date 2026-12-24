Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113568;
	b=fwZmBOt6X/LW+DFlJ7yslwyDRA1gGf9qBEFSpKsq9tXelUpkY9qY/CV7xpY+HEDb2WqJ
	 a0ZTiGeio3PGlJPNYwR7wCxU5MBWK/LZE6OcT3Nhx60pEDDwNZYYgrLLZosFjDDXbUGcd
	 9i2yZKNeqxTzyRxY3yL8HSbJ6yzkVuXmW6o3yI20dr2oFEbODTimEYFxr/xU4EJYQAcGs
	 7svEiU4g4IHXuN4+zTKoFGICFbIA01WWxQdr+2S84YbLz5g7Fk46B32MBtjqEZN3z75yn
	 rM2tH62/roz2pv1UCXC3rIM7IJkdlWp6KLc51chPE2CK9dp9MvK+JcrpDQu5VqowEKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IDYQ923i9EN32SWOcrjMFVXRqIbFT68oqrZB7X4Waog=;
	b=lZEUsdGnbCgqRbHTp5qR4+SRERazOC6mwLfvnWPrCF/xLgyhdl8KMVSZsIPDREculLX0
	 RzCEJcLuUmVmJ/Xh5zt6UZofEVVNRVJ/HDEIXOnOinlu0ujUlq+NEREgOjlWCVdR7ad4l
	 qtNoax/2BIiqqd6wgbrUvxQLiNKVr6RNy96/u3sN9LkJsyOfRiq/4lyYnZWe3NQnK/JIX
	 CsoA4o9wtg/pt+sYNjImD9NslbsZuyNiNB7gnZhNlK8rycbfEMnXENrSFRw7L1ftrmIge
	 UaQX0SWHJDHhKTNLduMwFBI3X10Md/3Uuyx8AYZ4PWUlpiUOt7KCUh7PguNL6cPuH6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aibUMmTm;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA08D606A324
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 11:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA08D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aibUMmTm
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b7839816d1so1826382c88.1
        for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 03:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798113567; x=1798718367; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IDYQ923i9EN32SWOcrjMFVXRqIbFT68oqrZB7X4Waog=;
        b=aibUMmTmO778txpmlCuBxi59f/+i041EB2RAKe3CJenNhQl6U1sVbF8rdPQoR3oNhc
         N3y7NtmtL2+2qwsY3ZpqTrM6P3p0BPC5DsHaxgvc9x02fWKyzvoAJgH+/LeG2mw3g8y+
         8YnCO2PBQq1GAfbbWfP4A8zNQ8yWU4z04+AsWcedSwtxAOXX6mnBtnI00Mr7NmidGnL9
         Zrchegspsnh0r+15tT9KtG5VoHUT8LvPgCs6DdorgKu6N4XFeMVX/IUjYTe/LBfAUj1i
         NZQ2aE+1AjjadZAciwa5yfhT4UOaD6TD9tPnPG3VXWVcXpPH9qt+ZzRl/Pc37qWq9mVP
         yymw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798113567; x=1798718367;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IDYQ923i9EN32SWOcrjMFVXRqIbFT68oqrZB7X4Waog=;
        b=ylxXE/VZOuq5u3BURc8MfA2x9T8HURFi7l2stKhZzyYglZExMkUkIF0K65z7qudEee
         JG0feZ8u2rtqkmybEtUN9eeYcBdR0+FD9DlmdOm6oXTJu6f1uWjuAHlRi5LH4T+C0PYy
         VzZClNNSriOL4KpirJxcRqtKgdIHwlSFvZI6AQdkUnbr8odK2iQpbmu71czGAj7oq0TW
         lY+DgRYHBZFoe2iDV6pmZ81XcUOBlcjPlm/EsEiKCkgh+VPaVUKwdeo3/SdSP5rY9Aiq
         7OD3DenG+jsRLp7W74ToUrl/PTHAkiHXaFlGb+F9cscBvfGrstlJpOJi9eGLXSj29k0T
         vavg==
X-Forwarded-Encrypted: i=1; AL+hErGSAruhJ/55Zdb6WL6W+fWn9KGr5r5aq9INuG5+JI9POIX6HYR5S6bBVvOwPoSU2AdCuhnQOMpqDv4BpV02cg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGVJiCwN3ZEYiQdDGP0n6FQVLNkTrWEL3hM//dNCFABusW5DKrZ
	dCkVpiP01s59e0vsBp4hMeEVGE9MmkKji4uWA9LKS5MdHF/dHMAc0Mmo
X-Gm-Gg: AZFdTZcDewHrec48PQ62JlJMPwDVOffVE7GtiCQWgN9pZD+rvigaDP7gRRCbGw/z4yk
	NslBehMsLRXoBPq0OXc1hSkPVz9bjzmfi3DS/hULxv+LMf8ycRCLIDRyCWz4SBEghvqWMa2cjKm
	06DRP8bV/4vBP15QNcxIYPFDqZwczRAKP63ijjTENryC6MAN7MqKDefgftlf3I4+kjVcngEbfYO
	230efMZq0nEAItzeKqG/M5tNr0hCHXM02nNyYHTwzz0hV0xTuzrAY0pw6C27uJqMgK1nZxA923x
	2YOBxLNOMNoXaUpAUabuHu4MOSa5oYJRU215gSkopUjFoEG+HZhNqVETv5nRpJbKtNVUKzvCxU/
	sHxYz/K6xO6y8NBP6q3LZPxroTNeRMjcEwcLu5lm2oWcTfO9hTBKXbb+uLTCzeiviz/Ib0smTlF
	GoME8wXFHt8JZiZN9450BkAlpKqAjqjibr294F0DNP3ycqvf5jNZsow4qcIhOxw1iptEHZ8uyIF
	B3IeqD7HbMhWhGWLSwG2ogtrxMG3yBsTV0ARtYJJU+d9KOKrnGP2CET4lA5U0rjiByOrhpcAwOa
	4Krvd+YuwNibiIO6v4E4hzWIDW0m52bjwXuVatvMk/PjhqLNAWEfBuLpGF/ieCUzlecMD8gnvDh
	IInoitYFA/M41MRpntEPGs1v8ebE51SpzQA==
X-Received: by 2002:a05:701a:cc02:10b0:1c7:592a:50a7 with SMTP id a92af1059eb24-1c9b8c2a1c9mr8765072c88.23.1798113566757;
        Thu, 24 Dec 2026 03:59:26 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm54640212c88.8.2026.12.24.03.59.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:59:26 -0800 (PST)
From: Lai Jiangshan <jiangshanlai@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>
Cc: Waiman Long <longman@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	Lai Jiangshan <jiangshan.ljs@antgroup.com>
Subject: [PATCH 2/2] locking/rtmutex: Remove rt_mutex_wake_q_add_task()
Date: Thu, 24 Dec 2026 19:58:59 +0800
Message-Id: <20261224115859.64364-2-jiangshanlai@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261224115859.64364-1-jiangshanlai@gmail.com>
References: <20261224115859.64364-1-jiangshanlai@gmail.com>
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

From: Lai Jiangshan <jiangshan.ljs@antgroup.com>

Commit 9321f8152d9a ("rtmutex: Wake up the waiters lockless while
dropping the read lock.") split rt_mutex_wake_q_add_task() out of
rt_mutex_wake_q_add() for __rwbase_read_unlock(), which wakes the
writer directly now. That leaves rt_mutex_wake_q_add() as the only
caller.

Fold the helper back into rt_mutex_wake_q_add().

No functional change.

Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
---
 kernel/locking/rtmutex.c | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/kernel/locking/rtmutex.c b/kernel/locking/rtmutex.c
index 5a9534c715b8..fee426104369 100644
--- a/kernel/locking/rtmutex.c
+++ b/kernel/locking/rtmutex.c
@@ -548,26 +548,19 @@ static __always_inline void rt_mutex_adjust_prio(struct rt_mutex_base *lock,
 }
 
 /* RT mutex specific wake_q wrappers */
-static __always_inline void rt_mutex_wake_q_add_task(struct rt_wake_q_head *wqh,
-						     struct task_struct *task,
-						     unsigned int wake_state)
+static __always_inline void rt_mutex_wake_q_add(struct rt_wake_q_head *wqh,
+						struct rt_mutex_waiter *w)
 {
-	if (IS_ENABLED(CONFIG_PREEMPT_RT) && wake_state == TASK_RTLOCK_WAIT) {
+	if (IS_ENABLED(CONFIG_PREEMPT_RT) && w->wake_state == TASK_RTLOCK_WAIT) {
 		if (IS_ENABLED(CONFIG_PROVE_LOCKING))
 			WARN_ON_ONCE(wqh->rtlock_task);
-		get_task_struct(task);
-		wqh->rtlock_task = task;
+		get_task_struct(w->task);
+		wqh->rtlock_task = w->task;
 	} else {
-		wake_q_add(&wqh->head, task);
+		wake_q_add(&wqh->head, w->task);
 	}
 }
 
-static __always_inline void rt_mutex_wake_q_add(struct rt_wake_q_head *wqh,
-						struct rt_mutex_waiter *w)
-{
-	rt_mutex_wake_q_add_task(wqh, w->task, w->wake_state);
-}
-
 static __always_inline void rt_mutex_wake_up_q(struct rt_wake_q_head *wqh)
 {
 	if (IS_ENABLED(CONFIG_PREEMPT_RT) && wqh->rtlock_task) {
-- 
2.56.1

