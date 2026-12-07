Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.37.255.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633331;
	b=cHZwm/wLVc7iHxBrGcRlikpoLBKyea9RC4vkManGCjiCoBJPU1dojF65TN4Tn8WFRWgD
	 0Fx96Wsk21H2teDTN1UqicPfUYCMVRomAGjmEMdlqtG3IN24+T/wFEG/pb0cxK/EdEzZu
	 kPHxVnVkAZUoiAYGnwefQ4ZB49LyH3nakjyQQCE3a3qPtZfpFt2gtequ8RmkbzTZUbFBP
	 e2nEPUMXlcjGS9DQ1FgwF+wVpH1u0yqGJFrpK3g76Qo+lauecx5D9W6kDzkpaQXJPhs+K
	 cE8s1n+zPgQ1ScLJYJdbzWyeOalR0CT12dwt6EMcyqSw2doSoHUiYhXBQZTEZAvRMVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633331;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Spam-Status:
	 X-Spam-Checker-Version:X-purgate-ID:X-purgate-type:X-purgate;
	bh=yjJJRueXrAoacZJ0PcROqlikbNyNlp4S0/PRFNM+ooY=;
	b=jGz3ys9vngDMBDB7ZKhHRZwcRlHEJdIvik6paimz4EYdm3A9T+s37GsscxLo/yWeefbV
	 I8eEM7YrAtFvww2n19lteOeSXFch6DzS5xJSvlm6O1P5OFSlQmKas3eLdHu+v4e1M2hOq
	 SMHg9MyFDrNWLSSnb2x5Ba/QhzIgI0/JBjXDbY7ufV8SMg7ygKAjETltBuIM3ELiI98Mo
	 2AVW41lxl7j/g42HQxE0YvMq0xtWnLHAeTuMsknXmgLYo+r3lrIn2yal6bzXJwc+64S9x
	 DbjsX+H2F+lxpS31wjhP3lLcDEGwATPOZwc4G5CukVD/vbjDW0Ng6MvM5KuWS4UXfpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dev.tdt.de;
	spf=pass smtp.mailfrom=dev.tdt.de;
	dkim=pass header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=idtqYfyP;
	arc=none smtp.remote-ip=194.37.255.70
Received: from mxout70.expurgate.net (mxout70.expurgate.net [194.37.255.70])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF00606A321;
	Mon,  7 Dec 2026 08:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFF00606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=idtqYfyP
Received: from [194.37.255.9] (helo=mxout.expurgate.net)
	by relay.expurgate.net with smtp (Exim 4.92)
	(envelope-from <prvs=6815da45b7=ms@dev.tdt.de>)
	id 1xaUOs-0000fd-NT; Mon, 07 Dec 2026 09:48:46 +0100
Received: from [195.243.126.94] (helo=securemail.tdt.de)
	by relay.expurgate.net with esmtps (TLS1.3:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.92)
	(envelope-from <ms@dev.tdt.de>)
	id 1xaUOr-0000dy-U1; Mon, 07 Dec 2026 09:48:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dev.tdt.de;
	s=z1-selector1; t=1796633324;
	bh=yjJJRueXrAoacZJ0PcROqlikbNyNlp4S0/PRFNM+ooY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=idtqYfyPsMEsov4uF6UZMbr9bdkSILvmgGZAwrkol0TxjeAYZ4lYJ5U2wOLmByKAa
	 UNxbkSVr45WxH8GRIfgg/9JtsatGxwoijqjAoVN26TbozQmhHGeGA9qOpJ/juaT+RM
	 QH8Dm8uVyvOPF4Ym2gqRnhy9mBWvSfN2IENq/74YzZmd1n+Urmhb+CXGAIWkUB3A0W
	 h779k0HcYwNe6gzKdmpkyycsigkDpnrTSoJto3llTJnONgNTyfO4ooBeYovoamJLQB
	 TtTwQurivXmZxvvzLy9VH0j383LReV/4ijG2RGQTm6aEtZMlFm0aMfDZ3OgcSMSOPG
	 CDphY3VzFunfA==
Received: from securemail.tdt.de (localhost [127.0.0.1])
	by securemail.tdt.de (Postfix) with ESMTP id E2163240047;
	Mon,  7 Dec 2026 09:48:44 +0100 (CET)
Received: from mail.dev.tdt.de (unknown [10.2.4.42])
	by securemail.tdt.de (Postfix) with ESMTP id C43B2240045;
	Mon,  7 Dec 2026 09:48:44 +0100 (CET)
Received: from [127.0.1.1] (unknown [10.2.3.19])
	by mail.dev.tdt.de (Postfix) with ESMTPSA id 8FD3E2B657;
	Mon,  7 Dec 2026 09:48:44 +0100 (CET)
From: Martin Schiller <ms@dev.tdt.de>
Date: Mon, 7 Dec 2026 09:48:38 +0100 (CET)
Subject: [PATCH net v4 1/2] net/x25: re-check x25->neighbour after
 re-acquiring the socket lock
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
Content-Transfer-Encoding: 7bit
Message-ID: <20261207-x25-kill-by-neigh-v4-1-88eea241a0cb@dev.tdt.de>
References: <20261207-x25-kill-by-neigh-v4-0-88eea241a0cb@dev.tdt.de>
In-Reply-To: <20261207-x25-kill-by-neigh-v4-0-88eea241a0cb@dev.tdt.de>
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
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev,
	Martin Schiller <ms@dev.tdt.de>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796633324; l=3996;
 i=ms@dev.tdt.de; s=20260220; h=from:subject:message-id;
 bh=kNtturSVft/BDGJVmKrbNpD5/lSWvw9qiZ1VOKBCmRc=;
 b=2x4tBPEtJ7qhm+0682pzwCIzdn7elNzzPL3OH+S6j0jS5ZKFV/aztWD4PZhSppsuVbIYBu4Wt
 aSdYDv1JyPoAoBN+Jc3VrpEHbAnVwxdvBYmfRkVOQy4VmUc3lg/AVZQ
X-Developer-Key: i=ms@dev.tdt.de; a=ed25519;
 pk=MAojd7D5IafMnqCYSFC7hY/u/jppX58CLIEhsEsSOYE=
X-purgate-ID: 151534::1796633326-327FA326-3F8C26D2/0/0
X-purgate-type: clean
X-purgate: clean

x25_sendmsg(), x25_output() and x25_recvmsg() release the socket lock
while they wait for memory or data, and use x25->neighbour once they
own the socket again. The call may have been cleared in the meantime:
x25_disconnect() drops the neighbour reference and sets x25->neighbour
to NULL, for example when a CLEAR REQUEST from the peer or a link
failure is processed in softirq context while the socket is not owned.

sock_alloc_send_skb() only notices this if the disconnect happened
before its error checks. A disconnect during the allocation, or before
lock_sock() returns, leads to a NULL pointer dereference when
x25_sendmsg() builds the packet header or in the fragmentation loop of
x25_output(). In x25_recvmsg(), x25_disconnect() leaves x25->condition
alone, so if the receiver was busy, x25_check_rbuf() sends an RR
through x25_write_internal(), which dereferences x25->neighbour too.

Re-check x25->neighbour after lock_sock(): fail with -ENOTCONN in
x25_sendmsg() and x25_output(), and skip x25_check_rbuf() in
x25_recvmsg(), which still returns the data it has dequeued. Fragments
already queued by x25_output() have been purged by x25_disconnect() at
that point.

The x25_sendmsg() and x25_output() cases were also pointed out by the
netdev AI review of an earlier version of the x25_kill_by_neigh() fix.
Krystian Kaniewski found the x25_recvmsg() case by code inspection and
reproduced all three in QEMU without modifying the kernel: a second
thread owns the socket, stalled in a userfaultfd copy, while sendmsg()
or recvmsg() waits with the lock dropped, and a CLEAR REQUEST from the
peer goes to the backlog. Without this patch, KASAN reports a NULL
pointer dereference in x25_sendmsg(), in x25_output() or, called from
x25_check_rbuf(), in x25_write_internal(). With it, send() fails with
ENOTCONN and recv() returns the data.

Fixes: 4becb7ee5b3d ("net/x25: Fix x25_neigh refcnt leak when x25 disconnect")
Reported-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>
Closes: https://lore.kernel.org/all/02419845-bab8-4e36-9a98-6830761da1b9@gmail.com/
Link: https://lore.kernel.org/all/179121364205.434549.10310203820251738113@kernel.org/
Tested-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>
Tested-by: Shuai Liu <847807867@qq.com>
Reviewed-by: Shuai Liu <847807867@qq.com>
Signed-off-by: Martin Schiller <ms@dev.tdt.de>
---
 net/x25/af_x25.c  | 10 +++++++++-
 net/x25/x25_out.c |  6 ++++++
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/net/x25/af_x25.c b/net/x25/af_x25.c
index 802688d5ad5687850764d0b779c72f039097b3d5..98febf1aa3898711b28d9c624520314a89bfc7cc 100644
--- a/net/x25/af_x25.c
+++ b/net/x25/af_x25.c
@@ -1174,6 +1174,12 @@ static int x25_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
 	lock_sock(sk);
 	if (!skb)
 		goto out;
+
+	/* The call may have been cleared while the socket was unlocked */
+	rc = -ENOTCONN;
+	if (!x25->neighbour)
+		goto out_kfree_skb;
+
 	X25_SKB_CB(skb)->flags = msg->msg_flags;
 
 	skb_reserve(skb, X25_MAX_L2_LEN + X25_EXT_MIN_LEN);
@@ -1359,7 +1365,9 @@ static int x25_recvmsg(struct socket *sock, struct msghdr *msg, size_t size,
 		msg->msg_namelen = sizeof(*sx25);
 	}
 
-	x25_check_rbuf(sk);
+	/* The call may have been cleared while the socket was unlocked */
+	if (x25->neighbour)
+		x25_check_rbuf(sk);
 	rc = copied;
 out_free_dgram:
 	skb_free_datagram(sk, skb);
diff --git a/net/x25/x25_out.c b/net/x25/x25_out.c
index f8922b0e23a4f17c1f5f74aa24806a35325e92dd..d237e1bf28f00526868e3bce2e39397773518442 100644
--- a/net/x25/x25_out.c
+++ b/net/x25/x25_out.c
@@ -78,6 +78,12 @@ int x25_output(struct sock *sk, struct sk_buff *skb)
 				return err;
 			}
 
+			/* The call may have been cleared while unlocked */
+			if (!x25->neighbour) {
+				kfree_skb(skbn);
+				return -ENOTCONN;
+			}
+
 			skb_reserve(skbn, frontlen);
 
 			len = max_len > skb->len ? skb->len : max_len;

-- 
2.47.3

