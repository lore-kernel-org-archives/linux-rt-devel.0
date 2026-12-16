Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460004;
	b=AHJjEForwWF8fkIgNYx9g9Q+y77cDec8+cT3iv4949ha6bs/FgqGJUnMFo9Jn9CgGtAm
	 PUmBlI7Vl1YPLo9itgpyFtHIh/cPMlii61xaNZ1SAzBka6dkP5o6Ht+YBfqt9puDRaCXk
	 ia9BkYtHVYFyfJtxcZk07blURAjYBcI6x/AQdRZa8+ZGQkeTY1iHmAB2fjtZyV/fz6L8U
	 HZ9HYp62/kgl9n9evNgeVKyl/Lgx6MkRD3YGgjIUu0HlsKaYlbLGTaHhStVO5eJp1HuWY
	 00KmvGCVMUf2CBbs3OkbHZMqg57XmNnnjqDk9JYU9OIozCbEF0U4bWgRQAv7io4X62Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460004;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bdwxHOiNmGsBLh6HsV2NZMNNjrZRVX2YVW3yAfmFI9Y=;
	b=VSVPjSeQIx6AFR/SOWjIzxxWwgFkSzGAP4UtzNnxIMBviDNoq+dn/8wXzxzYRGM+6ODS
	 cE3hgVAw1WPwFtl1DIutzcUmRPvSXTI9MNndWwt9zSBk1qwnSAwlzDh9Ymj9nyXrX+r8z
	 McNq+pOzrfVEYdnF7lFpymyu/VMBb0IIJiRyQgDxRpPRzaUvrrhZq0Uvd0l6n6BxhcnuA
	 AJC4nj/y4CA3053fF1ySUZ6c5mxGjIn3iEsV17O0vXXuRQok2M5JJj71gwzaFXzFYmrfK
	 i62nfcxNjrGAjoXVklpE8C/Ed0AeoS4xJJYYuEnzO1NGDWfWUS+h38i5xulsuofo+zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="l740TTk/";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989A160A260A;
	Wed, 16 Dec 2026 22:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 989A160A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=l740TTk/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459996;
	bh=bdwxHOiNmGsBLh6HsV2NZMNNjrZRVX2YVW3yAfmFI9Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=l740TTk/Bq6m9xvY7GL/j+XW4hVSZqRqHz6nj4oHk7JR0KuHOIYzCDgTNtpj2YDcV
	 rT/eXzXzpyNZryTnS+CWunKJ2JvignTy8EusL0AX6SxGHrXiHmNsbk8FGglU9qscU7
	 muBrJkvMmvCWZFCxshrLfK+qNV0gQQKqKxltikUqDtExDby6s8HfEGlcgDXkOQwPD9
	 q1n3W9QXaJWoYxDnvH5bj+t3kDVmALs1JhD3DxUnNnbSLVjIDxhfuNpJ10yQJLsT3y
	 z3r5c3KAUPIQT/zF38hrJ1smcwQwCOYSnn3IopziBUcjnloAZPAcSpXSqWJ+h4eNoN
	 7x6cE1KjKWw+w==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6N3y49zhMW;
	Wed, 16 Dec 2026 17:26:36 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 41/58] sched/deadline: Cancel the replenishment timer with the parameters
Date: Wed, 16 Dec 2026 17:26:20 -0500
Message-ID: <20261216222630.904622-26-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-269061@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <137d95b9231ae392e40b8c1c32763681b6bd442f.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-269061@kernel.org>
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

> Can cancel_replenish_timer() leave dl_se->dl_timer queued when an
> earlier dl_task_timer() callback is still running on another CPU?

Yes, by reading. hrtimer_try_to_cancel() returns -1 while the handler
runs, even if the timer is queued again. The window is from
task_rq_unlock() in dl_task_timer() to the end of __run_hrtimer(), so
CPU1 must stall there. In that window, the task, just refilled, must
yield. The yield throttles it with runtime left, and arms the timer
again. Another thread must then make it SCHED_OTHER after its 0-lag
time. The timer then stays queued after the release. If the task comes
back and throttles before the timer fires, its refill comes at the time
of the old reservation. If the timer fires on a task out of the class,
it drops its reference: nothing leaks.

By reading, the case where the handler has not taken the rq lock yet
does not get there. The re-arm with runtime left needs a yield, and a
task throttled for this handler does not run. The next version will
state the window in the message of this patch.

Thanks,

Mathieu
