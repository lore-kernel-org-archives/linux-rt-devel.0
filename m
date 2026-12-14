Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259126;
	b=VJ1Hy0nQUkofhpyGZExGE3U8tti4KZG5xeK2Xgh7WjBAnMWjEjbxLSIy0mMIdMlvPyTv
	 6pDK02P0dAz8NwoSIH3OF/pa44E1eiVZLXK6DPWS4Z4lOdPQc1qThOrViDSMMmKk3rW/r
	 n/yATP0O5k4sNGDDllDknrbXsp35bKuB+QKSkwzWn2mI5+bkOJ5gncq9TC9Ub9RAK5VwO
	 86zXsGMyfqusprQFKdx9Mfv4erIVronJIehKQz59zhXP1+JRYHAp2suRNbqG2ZciJGjAi
	 lfiJlI8zX9+6eHVlxedpvcUniQlsVpKZH2W7cxbk/ALNLhZ7ROgs6WVDoUqcFoQV1Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259126;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BQtLe1DFdEmbpw5z2hopUpFlU235Mdo09WyZJ2+JhCc=;
	b=FmsroR8f2HRESD0kEPE9If8duyb1RMPrO8MfoWYXpTNvchUKtSzss09a8m44KwBeH7W4
	 Wt4UscdDhTVt0yCLW36tyYQR8qd/gAAeGx3adchPwEG9qQZvxCvaoi+CVG6oSanLzwnWk
	 bSOoRwS38wNG1iwttJU+NrMnnu7NafUhz1jhDiNEzxc9TsYByHBYIyO59q6OmDS0VAEdO
	 wxnX8kQGj6+YO0208x3HnKGH5cx806eEp7QI7+qxaTeNzM6yKhPtBHS1uFwQA9g2uMaQP
	 XBArYHc7nbcF+qsMVNi/Yc1+tifnF55AG13xF5MtTnaUCYrMXJ/Xqba/4WzKlfyEnnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=VyvACkVC;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF93606A32F;
	Mon, 14 Dec 2026 14:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FF93606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=VyvACkVC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259119;
	bh=BQtLe1DFdEmbpw5z2hopUpFlU235Mdo09WyZJ2+JhCc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=VyvACkVClIa1sD9xiGCuLD5mbW92kCHxJmWtEURh/dpKph3cl7qnHneIn0PY7sxV2
	 uFKrShiywyje7AkwUCgPDod+U7OB8lrrzD5d9IhrcnRHHB2+pviTowWLCHP0Z8awbL
	 UCV6YNODlr1xeIdhE627szx623+P9EmKH1Y86gbMlneQPKwsDsHizsj4l/T85ZrNKj
	 A+bHdwai4ChowXl9qTRMn4K/NTLjHz3pUOM8nI0fkZ+0vdD/O8f01kZC+OiKejB6CT
	 XqljV3SjGef9KY/YLcudpkbgBvzeyhMpoyTXjH+P8fzMKw+GP9zMiODxgLiSIcTg+4
	 /p98zkDBPtHBA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qM0P5MzfvM;
	Mon, 14 Dec 2026 09:38:39 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 09/58] sched/deadline: Keep the deadline of a departed constrained task
Date: Mon, 14 Dec 2026 09:38:05 -0500
Message-ID: <20261214143837.763930-4-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264127@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <40800c1040dfb412548a7c01675bbde1c113e346.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264127@kernel.org>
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

> Can inactive_task_timer() preserve a next-period deadline that
> dl_task_timer() already replenished?

Yes, by reading. With an overrun, the 0-lag time comes after the next
period. So dl_task_timer() refills the departed task first, with the
deadline of the next period. The release then keeps that deadline, and
sets the runtime to 0. A return in that period waits for the one after.
Only the task itself loses runtime.

v16 does not change this. The v16 cover letter will list it under Known
limits, as a limit of patch 9.

> Does checking !p->dl.dl_runtime miss a PI-boosted constrained task
> that still has its own static parameters, letting dl_release_params()
> preserve the donor's deadline?

Yes, the release keeps the deadline that the boost left. The test of
dl_runtime is for a task boosted into the class, with no parameters of
its own. This task has its own parameters. A deadline task deboosted
inside the class also keeps the deadline of the boost. dl_next_period()
then uses the task's own dl_period, not the period of the donor.

v16 keeps it.

> Can keeping a future dl_se->deadline with dl_deadline == 0 break PI
> boosting in update_dl_entity() when a departed task is boosted while
> asleep?

Yes. This is known. The cover letter asks Juri about it, in the
questions on patch 9. A boost while the task sleeps leaves the kept
deadline in place. The task can then wake up with it. v16 does not
change this.

> Does keeping dl_se->deadline indefinitely without expiring the old
> period cause dl_check_constrained_dl() to spuriously throttle a task
> that re-enters with a longer period?

Yes. The kept deadline and the kept start of the period do not age. A
return with a longer dl_period can then land in a constrained gap that
does not exist. dl_check_constrained_dl() throttles the task until the
kept start plus the new dl_period. Only the task itself waits.

v16 does not change the code. In v16, the message of this patch will
state it as a limit.

> Can the kept dl_se->deadline pin unused bandwidth in dl_b->total_bw
> when a sleeping task re-enters SCHED_DEADLINE and leaves without ever
> running?

Yes, until the next period of the kept deadline, and no longer. The task
came back and was admitted. Its runtime is 0 in that period. For the
0-lag rule, this is a task that used all its runtime: it holds its
bandwidth until its next period. If that period has started,
dl_time_to_zerolag() returns -1, and the release is at once.

v16 keeps it.

Thanks,

Mathieu
