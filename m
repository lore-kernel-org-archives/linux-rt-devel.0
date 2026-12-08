Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.37.255.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720550;
	b=WwD/H0FTfwYKmXK+IJAf0F/94WMJCwGV87FQx0WYJP8lMwWEIOSal6ljXMoRy5161xwM
	 pac0H+kVWNb0OvZCwH6Ocj3f/0YnQPEmB+WF5DswfAU8I0JVh76NmParmSLcGOZHHGqdU
	 RiWvjk1fcvT58mccXaK67bJsD2X7Rks7PmMqCmKz+y3k9EThHHd6PNy7Bj6lelwEanhwd
	 gf52lSxDzKQw9Mt3olkdr6/o9WOE4YZ4twm8dhwz1mFGt6KcDJD0Q/szIETseT3/w4TVl
	 2ZLG1W8vv8PZhCcjPNlXX/t5u+HbpoU9KUHAOcGlOuJAWeEwcc7YN8BbwmFS/ajOkdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720550;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Date:
	 From:To:Cc:Subject:Organization:In-Reply-To:References:Message-ID:
	 X-Sender:User-Agent:X-Spam-Status:X-Spam-Checker-Version:
	 X-purgate-type:X-purgate-ID:X-purgate;
	bh=6iaCEe5gK6i2ks0TrVqMFTGmYsKmmkBhBrySIPO6pDg=;
	b=CEZCBI3qwaUX9hVDdxTVdS0wCIdCZ5z2xS0+1S4HG3Qdf10b7bJEu8SQjWuPr4cbzKZO
	 gFGb39D8nRVrkwf/17YSb47Zel52pAE7vF/9qJ2JKoNekGFmv3qf/NnaLJYcG69iNHCXV
	 b0pelOX3ZZW9Sv3jB/YZsSZofeFywpx2p0ShrnKje1Chbn3Zbjxr1P9bVQC0D1npQAbGE
	 AaQuRH80yicg00jpN1tFkIISV2yr2adbWHZyTs3gbmKsW3/4NNKenKGCu8pFx7a9As1kU
	 Ua9xTGRvZ5ydXIjsmk1w3F2O8EesLSJeRfRhgrLIOMmF36zxwuHYc/uzARJKBBRu99w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dev.tdt.de;
	spf=pass smtp.mailfrom=dev.tdt.de;
	dkim=pass header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=tf103Syk;
	arc=none smtp.remote-ip=194.37.255.70
Received: from mxout70.expurgate.net (mxout70.expurgate.net [194.37.255.70])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 818FB606A31D;
	Tue,  8 Dec 2026 09:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 818FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=tf103Syk
Received: from [194.37.255.9] (helo=mxout.expurgate.net)
	by relay.expurgate.net with smtp (Exim 4.92)
	(envelope-from <prvs=6816364c5c=ms@dev.tdt.de>)
	id 1xar5Z-006Rra-7m; Tue, 08 Dec 2026 10:02:21 +0100
Received: from [195.243.126.94] (helo=securemail.tdt.de)
	by relay.expurgate.net with esmtps (TLS1.3:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.92)
	(envelope-from <ms@dev.tdt.de>)
	id 1xar5Y-006Rqr-1u; Tue, 08 Dec 2026 10:02:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dev.tdt.de;
	s=z1-selector1; t=1796720539;
	bh=6iaCEe5gK6i2ks0TrVqMFTGmYsKmmkBhBrySIPO6pDg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=tf103Syk1CuuIxzX07KzveZj37heCbWXtcBSo/eqJrLWTj1Z6g1wSgcWSDjzAL+Zn
	 +oItEXDkYT/mZXqSn92pFhbo3eD/1odYcpX4VGDb9aY2vovuccxvvmoo1nUOBDViUm
	 +SqF3SjINbMQvf3Gy90vKaGVl42wbVoxaWIo/71JUGPK/y9cE7N8GnTyjzuds1XQmu
	 Ws1nYfeU2KPNV9hedeqIXR8z9Bu1/1zzXqp1n9mDoLydEJR8gpU3aQfg4fMwO0Md5l
	 7TdQGIHtQzpQirLSFDpyF7+xTBTJL+WK1vLrKwk78PJacAea0XvAyHj/uvH4tV3Xf5
	 YDUtFKXb/Hjqg==
Received: from securemail.tdt.de (localhost [127.0.0.1])
	by securemail.tdt.de (Postfix) with ESMTP id 65719240040;
	Tue,  8 Dec 2026 10:02:19 +0100 (CET)
Received: from mail.dev.tdt.de (unknown [10.2.4.42])
	by securemail.tdt.de (Postfix) with ESMTP id 5ECDE240036;
	Tue,  8 Dec 2026 10:02:19 +0100 (CET)
Received: from mail.dev.tdt.de (localhost [IPv6:::1])
	by mail.dev.tdt.de (Postfix) with ESMTP id 380712B0BB;
	Tue,  8 Dec 2026 10:02:19 +0100 (CET)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Date: Tue, 8 Dec 2026 10:02:19 +0100 (CET)
From: Martin Schiller <ms@dev.tdt.de>
To: sashiko-reviews@lists.linux.dev
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org, linux-x25@vger.kernel.org
Subject: Re: [PATCH net v4 2/2] net/x25: don't call lock_sock() from softirq
 in x25_kill_by_neigh()
Organization: TDT AG
In-Reply-To: <sashiko-outbox-256015@kernel.org>
References: <20261207-x25-kill-by-neigh-v4-0-88eea241a0cb@dev.tdt.de>
 <20261207-x25-kill-by-neigh-v4-2-88eea241a0cb@dev.tdt.de>
 <sashiko-outbox-256015@kernel.org>
Message-ID: <9ac1b8a8023912c8d53feceb4802072d@dev.tdt.de>
X-Sender: ms@dev.tdt.de
User-Agent: Roundcube Webmail/1.3.17
X-purgate-type: clean
X-purgate-ID: 151534::1796720540-8D7F407A-459E5C9F/0/0
X-purgate: clean

On Tue, 08 Dec 2026 09:49:03 +0100, sashiko-bot@kernel.org wrote:
> Can holding sk->sk_lock.slock across x25_kick(), x25_check_rbuf(), and
> x25_backlog_rcv() stall softirq RX on the device queue?

Not beyond what RX already does. For a socket that is not owned,
x25_receive_data() runs x25_process_rx_frame() under bh_lock_sock(),
and x25_process_rx_frame() ends with x25_kick(). So for every frame
such a socket receives, decoding, reassembly, wakeups and the window
loop of x25_kick() already run under the socket spinlock.
x25_backlog_rcv() now holds it for one backlogged frame at a time,
x25_kick_owned() for one pass of the same window loop, and
x25_check_rbuf_owned() for a few comparisons unless it has to send an
RR. RX therefore waits no longer than it does while another CPU
handles a frame for that socket. On PREEMPT_RT, the waiter sleeps with
priority inheritance instead of spinning.

> Since x25_kill_sock() only sets X25_KILL_FLAG when sock_owned_by_user(sk)
> is true, could this serialize only actual wire transmission around
> x25_transmit_link() (or use a separate lock) instead of holding
> sk->sk_lock.slock across the entire kick and backlog paths?

x25_send_iframe() and x25_write_internal() also run from the receive
path and the timers, which already hold the socket spinlock. Locking
only around the transmission itself would therefore need either a
separate lock, taken for every frame, also in softirq and in
x25_kill_sock(), or process-context variants of x25_kick() and of the
receive state machines. Both are larger changes for hold times that
are already bounded as above, so I'd keep the socket spinlock.
