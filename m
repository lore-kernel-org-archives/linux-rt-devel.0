Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141948;
	b=3/3BAWh98t73LsJoYKLXrp+900pHHLRh3U/RbbxPmazby0KuxqJoSXS5rAJobBeXuQZd
	 2KxbgLCIrrwyfoFjoP7aRB33YT37wh9cWNjdzbugWk2NXU9TJiivyJpDVo3xVm28bVuK7
	 TuLGEIkTt38ZGbe2osyQknBTIgcE/ffIptBlR4l+eMZZx4hJWYrN9d/ZKcnI298aIp2zN
	 1nX6MHNLiE8VZzsywH/7VQLZdEUqw6nh4nEwV6JzDswCh/47E029yHoHOm6vKRNhgq8Q6
	 pMpkUV5tvTzalDPSik2OrHRbrAbOl4eveBKXtOZq/oKsmbSeOEYUDY3b25v+6sjbbBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141948;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NTASlO72CbghqCjQxz+zGHEVyHq9lCkBFiYTXOg3xYI=;
	b=r6f+FaGbpif4f+nSaceOvLA/FXY04ojDRlIv/UtwaOFQjF7NaSOZf3yGyYX6yptvbkzQ
	 GKOxdIBcILqNTbe7rkG4B3F2bEb5YL8fLo7/e0uxFEtb7wNwnuCoAH9hLeaO1QTg7oweg
	 g0ob3yb9ZwyfTMumokPKT5lyhjdD8cJH2yfq635bop2vaiHv5XOCOP7+AHJnh5ub2yhld
	 u/xahn18K4jKhjC3u1+fe29V1tYgLehYyNrp39V7YTsdJ6ktiavFI6RdnsyGilmliSlTO
	 UYZ5btNVwZWpcALnrM6IU2yHTyybUwwf9pfsnI2qXdvHfI6VYVnGJIbmc9Sovyvky6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=UwzByIoL;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5173660A260E;
	Tue,  1 Dec 2026 16:19:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5173660A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=UwzByIoL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796141941;
	bh=NTASlO72CbghqCjQxz+zGHEVyHq9lCkBFiYTXOg3xYI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=UwzByIoLb1MjeUtjOvIqPnlwrxScB8Ay7bOYWk3hb6sX/5zmJw8laFO7czVplMBYb
	 NWUiVoDAQfJ8GggbWirFo+Uz9lbemhmfi2AAefytEnj7vAa0Zs9g6obr0vxV7NZ2tv
	 G/6EQmjeqKGzHk1hG54+QO0Wk2UJQ2yQiDylLPO6IcLPbmxAnl9vzZ9q8bokR6gUGV
	 vHVag4s25wznLAXrQKhPVmE/u1v06dStmiE4DaR3s/Sib54Dxofit9Zgyp5tSaKFqj
	 5lpbC4yUUs3U2sPrXOY8tA7Rqq2MjSn0XBjMe0K+/rOAGaNK5xExZn8bBncfh6p+Fg
	 6ei/wIApKEGwg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jf5g948ryzZ63;
	Tue, 01 Dec 2026 11:19:01 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v12 39/43] sched/deadline: Boost an owner throttled after its waiter blocked
Date: Tue,  1 Dec 2026 11:18:57 -0500
Message-ID: <20261201161900.284450-12-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-238021@kernel.org>
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com> <128cc48c0630c9f7197e29fab8cbc086ed34bd83.1795771148.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-238021@kernel.org>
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

> Can rt_mutex_ask_dl_boost() observe a stale pi_tree.prio when a blocked
> waiter was promoted to SCHED_DEADLINE before becoming the lock's top
> waiter?

Yes. The stale pi_tree keys are a bug of v7.4-rc2. My rtmutex series
fixes it, in "locking/rtmutex: Clone the sort keys in
rt_mutex_enqueue_pi()". With that patch, rt_mutex_enqueue_pi() copies
the keys of a waiter as it puts it in pi_waiters. try_to_take_rt_mutex()
and remove_waiter() both call it. rt_mutex_ask_dl_boost() then reads
keys that are up to date.

> Should dl_boost_start() also hold the boost when dl_se->runtime <= 0?

Yes. In the PI series, which will follow v13, dl_waiter_boosts() and
dl_boost_start() will both use the new dl_cannot_run_own(). It is true
for a task that is throttled, in its constrained gap, or out of runtime
with its deadline still ahead. So dl_boost_start() will also hold the
boost of an owner out of runtime before its deadline, and run it on a
period of the donor.

Thanks,

Mathieu
