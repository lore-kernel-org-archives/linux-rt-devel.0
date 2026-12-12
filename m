Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.37.255.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797056822;
	b=O0JtTQv0t9FT04BTKD85JILXapc5QtolCcPw/+7XgVLUAX1ejOlcou7t5LPt9N42iVle
	 fAvvMpC58tujbz3mht7TiAfHDZSOkjrCpTJiN3gNAGtc34nzSmaJ/GjgXMjsQ/IlhEefY
	 BGFkGeKnM8HnheDQ8Go5JMXHYhtqJO5GXGpbNtIVlJuKNJeW/ydw99/EFyL2uCKt4jX5G
	 S4f2/4+aoBLdFvdQDORmcU6aCZggCSjmpFQGbuHMny1YgyoeVpbxDYEdPLz7lt4eGcTic
	 U57S71VlRgA7x3bGQh6ERa567q0UwemK3O2LzUp+cdXi+h9EMVzzD5cjrWL8opNaa3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797056822;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Date:
	 From:To:Cc:Subject:Organization:In-Reply-To:References:Message-ID:
	 X-Sender:User-Agent:X-Spam-Status:X-Spam-Checker-Version:
	 X-purgate-type:X-purgate:X-purgate-ID;
	bh=Gtd5lFmfTvwMtbUcnffT9m39PYGok/D6f8H1rvuMz2w=;
	b=TnSBHTbO/2iNKHAjbTQYIe8jCwLQNz9/wQ5NDDskfcR18KzI4Q/gyNyhScA5hlL3Dc8k
	 LkvqsYvDrwCMR6cMXfsfVFEmS1Dw03gwDYnXfdrunRvzcbNjy5koGSWBSLnxEcaFeA63a
	 Pyc3lahXrTegNCSDQKRMG+Eb5czxOX/+KHtRL5vn+e0dVUpxYfhNUnrDhfbJMhPD07uWr
	 9qpsEsrK6CrNdVTfNRVuK8GUgIy2V2mWOnNavCYy2jhYRLSJBBM9f2ccqA5U1rEvT9SLA
	 9blrvJAXCEM3z3Wuv6hqap25cOIzzscvvvev+GwAaL/uIz7dzXB/sMgw1yHhsQZrRtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dev.tdt.de;
	spf=pass smtp.mailfrom=dev.tdt.de;
	dkim=pass header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=XlHjXG2m;
	arc=none smtp.remote-ip=194.37.255.70
Received: from mxout70.expurgate.net (mxout70.expurgate.net [194.37.255.70])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68751606A31A;
	Sat, 12 Dec 2026 06:27:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68751606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=XlHjXG2m
Received: from [194.37.255.9] (helo=mxout.expurgate.net)
	by relay.expurgate.net with smtp (Exim 4.100.2)
	(envelope-from <prvs=6820b448db=ms@dev.tdt.de>)
	id 1xcGZJ-000000090iD-2LX2;
	Sat, 12 Dec 2026 07:26:53 +0100
Received: from [195.243.126.94] (helo=securemail.tdt.de)
	by relay.expurgate.net with esmtps (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:SECP256R1)
	(Exim 4.100.2)
	(envelope-from <ms@dev.tdt.de>)
	id 1xcGZH-00000008O2C-3XuQ;
	Sat, 12 Dec 2026 07:26:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dev.tdt.de;
	s=z1-selector1; t=1797056811;
	bh=Gtd5lFmfTvwMtbUcnffT9m39PYGok/D6f8H1rvuMz2w=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=XlHjXG2mJdEuqz2AYIsG4/kzHK+yxMRZZC64Ob77a1PNqe2JgNO4cubBScNbBvdLn
	 eNDsDUGWxumwFVkxzRO/nd81O7MlBqk/gnDUzeD8nQKMCJ/NzmQmaK/+zXfptLaW0t
	 /XHpIYz2wGd0xDEXj2bT9pKtAflTLVPth944BZ/cE2n7AvtunB+fVxtKNaxWcVBIiP
	 +1CcHfx4UT1qjLZ97cNYKwFxQ1V+bLw10MDaCjWsVva6um/FnvWfu980YxM7EHvVQ4
	 b0+bzTld0H7gkKck59mc1ujVOY0cPXDJTaAkk3DqJH69AuqeE+xSM7QUjZIBGMyrk5
	 qEwJabFp8zNCw==
Received: from securemail.tdt.de (localhost [127.0.0.1])
	by securemail.tdt.de (Postfix) with ESMTP id 1F45F240042;
	Sat, 12 Dec 2026 07:26:51 +0100 (CET)
Received: from mail.dev.tdt.de (unknown [10.2.4.42])
	by securemail.tdt.de (Postfix) with ESMTP id EFFC0240040;
	Sat, 12 Dec 2026 07:26:50 +0100 (CET)
Received: from mail.dev.tdt.de (localhost [IPv6:::1])
	by mail.dev.tdt.de (Postfix) with ESMTP id 7E74C2B3F6;
	Sat, 12 Dec 2026 07:26:50 +0100 (CET)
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
Date: Sat, 12 Dec 2026 07:26:50 +0100 (CET)
From: Martin Schiller <ms@dev.tdt.de>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Lin Ma <linma@zju.edu.cn>,
	Duoming Zhou <duoming@zju.edu.cn>,
	Xiyu Yang <xiyuyang19@fudan.edu.cn>, Xin Tan <tanxin.ctf@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: linux-x25@vger.kernel.org, netdev@vger.kernel.org,
	Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>,
	Shuai Liu <847807867@qq.com>,
	Krystian Kaniewski <krystianmkaniewski@gmail.com>,
	syzbot+300375dfd44665f063a6@syzkaller.appspotmail.com,
	syzbot+9faa82ae2e94c5c7d2ef@syzkaller.appspotmail.com,
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH net v4 1/2] net/x25: re-check x25->neighbour after
 re-acquiring the socket lock
Organization: TDT AG
In-Reply-To: <20261207-x25-kill-by-neigh-v4-1-88eea241a0cb@dev.tdt.de>
References: <20261207-x25-kill-by-neigh-v4-0-88eea241a0cb@dev.tdt.de>
 <20261207-x25-kill-by-neigh-v4-1-88eea241a0cb@dev.tdt.de>
Message-ID: <b03dd5fead543ec4b7ca789cbda0570e@dev.tdt.de>
X-Sender: ms@dev.tdt.de
User-Agent: Roundcube Webmail/1.3.17
X-purgate-type: clean
X-purgate: clean
X-purgate-ID: 151534::1797056812-724FE01D-F6253BED/0/0

The netdev AI review [1] asks whether this sentence in the commit
message holds for every path that clears x25->neighbour:

> Fragments already queued by x25_output() have been purged by
> x25_disconnect() at that point.

It holds for x25_disconnect(), but not for the error path of
x25_connect(). x25_wait_for_connection_establishment() checks for a
pending signal before it checks for TCP_ESTABLISHED, so a blocking
connect() can return -ERESTARTSYS after CALL ACCEPTED has arrived. Its
error path then sets x25->neighbour to NULL without purging the write
queue. A thread that is waiting for memory in x25_output() at that
moment fails with -ENOTCONN with this patch, but the fragments it has
already queued stay on the write queue until the socket is closed and
x25_disconnect() frees them. Nothing transmits them in the meantime,
as x25_kick() only sends in X25_STATE_3 and the error path has set
X25_STATE_0.

That error path has a bigger, pre-existing problem: it drops a call
that the peer has already accepted without sending a CLEAR REQUEST.
As sk_state stays TCP_ESTABLISHED, the next connect() even takes the
call as established and returns 0. I'll fix that separately, and the
leftover fragments with it. This patch only keeps the threads that
wait in x25_sendmsg(), x25_output() and x25_recvmsg() from
dereferencing the NULL neighbour.

[1] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-x25-kill-by-neigh-v4-0-88eea241a0cb%40dev.tdt.de
