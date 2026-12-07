Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.37.255.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633331;
	b=r/UBAYTq4LzZGeyTUL2/4d5g+Z/eCZsu75XdvPg4rHmLOTqbZlp6b/RksSWNvv767CdS
	 AZ0ww2i2DT5QlmiRkKXmNfo68IiKQzY3Rcyj8OW+ER27wWnH3AvwhWIxmGPQjK3kqmoLc
	 7NkKUke4byqorQmexnik6ibmgZRhs5bq6LLW6wdGLZ0I/LnDiv1WwfWvCOmG+OZnm1udL
	 06WT/N8al80By5EIcx+vc+HEyLPvnXkrHIscTmWqyfkIw3MEURsYaDzvgQUUMEZbi1PZw
	 HhdZyKR6FkGqs4k+un7SEYc+nAJ3xvM7ojWDJ1MY2JkCX3Jp8vPbe3Kd7EV8Do59dGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633331;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Spam-Status:
	 X-Spam-Checker-Version:X-purgate:X-purgate-type:X-purgate-ID;
	bh=rFot2jDfU8wEg0oyVy5pgkR0sQy2QoUJSdmAtbiwmHY=;
	b=EulpNURfKS9B7exxdPXWavQeV75s6AdI5q4bDUG9uEtvLl71ZlGRaiaG9voT1nW3ZIM9
	 PWQ5HrsegSJz7n3zCaA1PUyM4OoHT1CwlMM+qSoCcjbj5tsq3HfRlok+6PiX+nP6piLnd
	 QcViRrWHchhU1tu8vx2bK4IeeZgx52VMLzLCNqH2tQ6bgv/dj666RTEOW6bh6hNb2OAD+
	 ziCTo2xwbGcmDAUgghd17lyqdqy5osvHH8KN17HSt6CpzpBV+dppHgSL2DbVBDfS8Nrt6
	 RVQpGvD48Jc43KNOMrSWXS36iDghbPoUh1KT6ek+B+j6jumUxObkHoog4BtQWqCOm8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dev.tdt.de;
	spf=pass smtp.mailfrom=dev.tdt.de;
	dkim=pass header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=bMyeV7xW;
	arc=none smtp.remote-ip=194.37.255.70
Received: from mxout70.expurgate.net (mxout70.expurgate.net [194.37.255.70])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFE54606A31D;
	Mon,  7 Dec 2026 08:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFE54606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=bMyeV7xW
Received: from [194.37.255.9] (helo=mxout.expurgate.net)
	by relay.expurgate.net with smtp (Exim 4.92)
	(envelope-from <prvs=6815da45b7=ms@dev.tdt.de>)
	id 1xaUOs-0000fy-Qr; Mon, 07 Dec 2026 09:48:46 +0100
Received: from [195.243.126.94] (helo=securemail.tdt.de)
	by relay.expurgate.net with esmtps (TLS1.3:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.92)
	(envelope-from <ms@dev.tdt.de>)
	id 1xaUOr-000TeT-VX; Mon, 07 Dec 2026 09:48:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dev.tdt.de;
	s=z1-selector1; t=1796633325;
	bh=rFot2jDfU8wEg0oyVy5pgkR0sQy2QoUJSdmAtbiwmHY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=bMyeV7xWzUqQ0LZtmz5fHBbZFDlwJYBpxP9unV+AjaQNwdupz1XmFTU1Ag3BoW0i0
	 8f5WI2N4tz7OAz4+ePhwA1RT/6MkhT5OuMAAe9Nr6yTQdkCgO5oxUtaMe9j9alX6YD
	 OJAsCetp944KwJkCbTihdaet0QGZEAYer6FgLMLMsvejq9kW1sGqetLwcO4XC+3QsA
	 v5k+iG+c5djJ+HVHB0x18psrl1Grmb2TEGZejgBDZNllXdRwVZbhMTSK68cP8tBR8l
	 rJUrho2AhJjMafvOQon1/zjOzL+uq2BSJajKLRhDnC/Z1EOKrc0ChTPTUwbw2Cb0vR
	 McL0u8j1/pYdg==
Received: from securemail.tdt.de (localhost [127.0.0.1])
	by securemail.tdt.de (Postfix) with ESMTP id 3587124004F;
	Mon,  7 Dec 2026 09:48:45 +0100 (CET)
Received: from mail.dev.tdt.de (unknown [10.2.4.42])
	by securemail.tdt.de (Postfix) with ESMTP id 24D8B240045;
	Mon,  7 Dec 2026 09:48:45 +0100 (CET)
Received: from [127.0.1.1] (unknown [10.2.3.19])
	by mail.dev.tdt.de (Postfix) with ESMTPSA id C216E2B513;
	Mon,  7 Dec 2026 09:48:44 +0100 (CET)
From: Martin Schiller <ms@dev.tdt.de>
Date: Mon, 7 Dec 2026 09:48:39 +0100 (CET)
Subject: [PATCH net v4 2/2] net/x25: don't call lock_sock() from softirq in
 x25_kill_by_neigh()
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
Message-ID: <20261207-x25-kill-by-neigh-v4-2-88eea241a0cb@dev.tdt.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796633324; l=13383;
 i=ms@dev.tdt.de; s=20260220; h=from:subject:message-id;
 bh=5QEEuCO0p5GTkzFtZx5s+2gAa2LcQ1/zb/eDUSpymBk=;
 b=QpjfJCS44mxS/L5B8z3EV/YxTtXKzbDnAbAD3FtOu9dTBguPCflU48C+dUfCstsviPAS3fl2Y
 uYwgbhtWRxAAn2yJCCIlMiPm0jBxrY1ZLXrhZ92mF5T+wrEg6/GaP4x
X-Developer-Key: i=ms@dev.tdt.de; a=ed25519;
 pk=MAojd7D5IafMnqCYSFC7hY/u/jppX58CLIEhsEsSOYE=
X-purgate: clean
X-purgate-type: clean
X-purgate-ID: 151534::1796633326-81227326-E0ED677E/0/0

From: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>

x25_kill_by_neigh() is reached from the receive path when the link layer
goes away or the peer restarts:

  net_rx_action()
    lapbeth_napi_poll()
      x25_lapb_receive_frame()
        x25_link_terminated() / x25_link_control()
          x25_kill_by_neigh()
            lock_sock()

lock_sock() may sleep, which is not allowed in softirq context:

  BUG: sleeping function called from invalid context at net/core/sock.c:3832
  in_atomic(): 0, irqs_disabled(): 0, non_block: 0, pid: 29, name: ktimers/1
  RCU nest depth: 2, expected: 0
  ...
   lock_sock_nested+0x56/0x130 net/core/sock.c:3832
   x25_kill_by_neigh+0x134/0x2a0 net/x25/af_x25.c:1778
   x25_lapb_receive_frame+0x1b0/0xfb0 net/x25/x25_dev.c:138

Without PREEMPT_RT, lockdep reports an inconsistent lock state on
sk_lock-AF_X25 instead. syzbot found this, and it is easy to trigger:
"ip link set lapb0 down" on a lapbether device with a connected peer
makes LAPB send a DISC, and the peer clears its calls from softirq.

Take the socket spinlock instead, the same way the x25 timers and receive
path already do. If the socket is not owned by user, disconnect it right
away. If it is, mark it with X25_KILL_FLAG and let a new release_cb do
the disconnect when the owner releases the socket. This keeps the
serialization against x25_sendmsg()/x25_recvmsg()/x25_connect() that
commit 7781607938c8 ("net/x25: Fix null-ptr-deref caused by
x25_disconnect") added lock_sock() for. Sockets that already have the
flag set are skipped, so the rescan loop always terminates.

NETDEV_DOWN runs in process context, so keep waiting for socket owners
there, as lock_sock() did before: before the notifier returns, a
sleeping sweep disconnects the sockets whose disconnect
x25_kill_by_neigh() had to defer.

x25_release_cb() also runs from the release_sock() calls in
x25_sendmsg(), x25_output() and x25_recvmsg() that wait for memory or
data. The previous patch makes them check x25->neighbour once they
have retaken the socket lock.

Until its owner releases it, a flagged socket still holds the LCI of a
call that no longer exists, while x25_link_control() may already have
confirmed the restart. The LCI can then be reused, by the peer or
locally through x25_new_lci(). Skip flagged sockets in
__x25_find_socket(), so that frames for a reused LCI no longer end up in
the old socket. Clear the flag only after x25_disconnect() has reset the
LCI, and under x25_list_lock, so that no lookup sees the flag cleared
together with the old LCI and neighbour.

Keep flagged sockets from transmitting in x25_kick() and
x25_write_internal(). As the flag is set under the socket spinlock, take
it around transmissions in process context and around the backlog
processing too; otherwise a transmission that was already under way
could still send frames of the old call after the restart has been
confirmed. With that, the deferred x25_disconnect() only changes local
state, and the old call is gone on the wire before the restart is
answered, as it was before.

x25_connect() accepts a listening socket, so a listener can carry the
flag. Clear it in x25_make_new(), which copies the listener's flags.

Fixes: 7781607938c8 ("net/x25: Fix null-ptr-deref caused by x25_disconnect")
Reported-by: syzbot+9faa82ae2e94c5c7d2ef@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=9faa82ae2e94c5c7d2ef
Reported-by: syzbot+300375dfd44665f063a6@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=300375dfd44665f063a6
Signed-off-by: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
[ms: hide flagged sockets and keep them silent, add the current report]
Signed-off-by: Martin Schiller <ms@dev.tdt.de>
---
 include/net/x25.h  |   1 +
 net/x25/af_x25.c   | 122 +++++++++++++++++++++++++++++++++++++++++++++++------
 net/x25/x25_in.c   |   7 ++-
 net/x25/x25_out.c  |   3 +-
 net/x25/x25_subr.c |   4 ++
 5 files changed, 122 insertions(+), 15 deletions(-)

diff --git a/include/net/x25.h b/include/net/x25.h
index 414f3fd99345455dd30f0cc827736fbce61fd99a..ed8ba01fa3cb396f80344a23f4de8d23d5e4a010 100644
--- a/include/net/x25.h
+++ b/include/net/x25.h
@@ -118,6 +118,7 @@ enum {
 #define X25_Q_BIT_FLAG		0
 #define X25_INTERRUPT_FLAG	1
 #define X25_ACCPT_APPRV_FLAG	2
+#define X25_KILL_FLAG		3
 
 /**
  *	struct x25_route - x25 routing entry
diff --git a/net/x25/af_x25.c b/net/x25/af_x25.c
index 98febf1aa3898711b28d9c624520314a89bfc7cc..bc00d68812244990b274b1a86b1c05bf23205daa 100644
--- a/net/x25/af_x25.c
+++ b/net/x25/af_x25.c
@@ -200,6 +200,33 @@ static void x25_remove_socket(struct sock *sk)
 	write_unlock_bh(&x25_list_lock);
 }
 
+/*
+ * Process context only: like lock_sock() in x25_kill_by_neigh() did before,
+ * wait for the owners of the sockets it had to defer, and disconnect those
+ * sockets before NETDEV_DOWN returns.
+ */
+static void x25_kill_by_neigh_sync(struct x25_neigh *nb)
+{
+	struct sock *s;
+
+again:
+	write_lock_bh(&x25_list_lock);
+
+	sk_for_each(s, &x25_list) {
+		if (x25_sk(s)->neighbour == nb) {
+			sock_hold(s);
+			write_unlock_bh(&x25_list_lock);
+			lock_sock(s);
+			if (x25_sk(s)->neighbour == nb)
+				x25_disconnect(s, ENETUNREACH, 0, 0);
+			release_sock(s);
+			sock_put(s);
+			goto again;
+		}
+	}
+	write_unlock_bh(&x25_list_lock);
+}
+
 /*
  *	Handle device status changes.
  */
@@ -222,6 +249,7 @@ static int x25_device_event(struct notifier_block *this, unsigned long event,
 			nb = x25_get_neigh(dev);
 			if (nb) {
 				x25_link_terminated(nb);
+				x25_kill_by_neigh_sync(nb);
 				x25_neigh_put(nb);
 			}
 			x25_route_device_down(dev);
@@ -305,13 +333,16 @@ static struct sock *x25_find_listener(struct x25_address *addr,
 
 /*
  *	Find a connected X.25 socket given my LCI and neighbour.
+ *	Sockets flagged by x25_kill_by_neigh() are skipped: their call no
+ *	longer exists, and the LCI may already belong to a new one.
  */
 static struct sock *__x25_find_socket(unsigned int lci, struct x25_neigh *nb)
 {
 	struct sock *s;
 
 	sk_for_each(s, &x25_list)
-		if (x25_sk(s)->lci == lci && x25_sk(s)->neighbour == nb) {
+		if (x25_sk(s)->lci == lci && x25_sk(s)->neighbour == nb &&
+		    !test_bit(X25_KILL_FLAG, &x25_sk(s)->flags)) {
 			sock_hold(s);
 			goto found;
 		}
@@ -331,7 +362,8 @@ struct sock *x25_find_socket(unsigned int lci, struct x25_neigh *nb)
 }
 
 /*
- *	Find a unique LCI for a given device.
+ *	Find a unique LCI for a given device. The LCI of a socket flagged
+ *	by x25_kill_by_neigh() counts as free, its call has already ended.
  */
 static unsigned int x25_new_lci(struct x25_neigh *nb)
 {
@@ -492,10 +524,31 @@ static int x25_listen(struct socket *sock, int backlog)
 	return rc;
 }
 
+/* Finish a link teardown that hit while the socket was owned by user. */
+static void x25_release_cb(struct sock *sk)
+{
+	struct x25_sock *x25 = x25_sk(sk);
+
+	if (!test_bit(X25_KILL_FLAG, &x25->flags))
+		return;
+
+	if (x25->neighbour)
+		x25_disconnect(sk, ENETUNREACH, 0, 0);
+
+	/* Stay hidden from __x25_find_socket() until the LCI is reset. Lookups
+	 * hold x25_list_lock for reading, so none of them can see the flag
+	 * cleared together with the old LCI and neighbour.
+	 */
+	write_lock_bh(&x25_list_lock);
+	clear_bit(X25_KILL_FLAG, &x25->flags);
+	write_unlock_bh(&x25_list_lock);
+}
+
 static struct proto x25_proto = {
 	.name	  = "X25",
 	.owner	  = THIS_MODULE,
 	.obj_size = sizeof(struct x25_sock),
+	.release_cb = x25_release_cb,
 };
 
 static struct sock *x25_alloc_socket(struct net *net, int kern)
@@ -611,11 +664,39 @@ static struct sock *x25_make_new(struct sock *osk)
 	x25->cudmatchlength = ox25->cudmatchlength;
 
 	clear_bit(X25_INTERRUPT_FLAG, &x25->flags);
+	clear_bit(X25_KILL_FLAG, &x25->flags);
 	x25_init_timers(sk);
 out:
 	return sk;
 }
 
+/*
+ * x25_kill_sock() flags a socket that is owned by user while holding the
+ * socket spinlock. Transmissions in process context take it as well, so
+ * that a flagged socket sends nothing more, not even from a transmission
+ * that was already under way when the flag was set.
+ */
+static void x25_write_internal_owned(struct sock *sk, int frametype)
+{
+	spin_lock_bh(&sk->sk_lock.slock);
+	x25_write_internal(sk, frametype);
+	spin_unlock_bh(&sk->sk_lock.slock);
+}
+
+static void x25_kick_owned(struct sock *sk)
+{
+	spin_lock_bh(&sk->sk_lock.slock);
+	x25_kick(sk);
+	spin_unlock_bh(&sk->sk_lock.slock);
+}
+
+static void x25_check_rbuf_owned(struct sock *sk)
+{
+	spin_lock_bh(&sk->sk_lock.slock);
+	x25_check_rbuf(sk);
+	spin_unlock_bh(&sk->sk_lock.slock);
+}
+
 static int x25_release(struct socket *sock)
 {
 	struct sock *sk = sock->sk;
@@ -640,7 +721,7 @@ static int x25_release(struct socket *sock)
 		case X25_STATE_3:
 		case X25_STATE_4:
 			x25_clear_queues(sk);
-			x25_write_internal(sk, X25_CLEAR_REQUEST);
+			x25_write_internal_owned(sk, X25_CLEAR_REQUEST);
 			x25_start_t23timer(sk);
 			x25->state = X25_STATE_2;
 			sk->sk_state	= TCP_CLOSE;
@@ -651,7 +732,7 @@ static int x25_release(struct socket *sock)
 			break;
 
 		case X25_STATE_5:
-			x25_write_internal(sk, X25_CLEAR_REQUEST);
+			x25_write_internal_owned(sk, X25_CLEAR_REQUEST);
 			x25_disconnect(sk, 0, 0, 0);
 			__x25_destroy_socket(sk);
 			goto out;
@@ -805,7 +886,7 @@ static int x25_connect(struct socket *sock, struct sockaddr_unsized *uaddr,
 
 	x25->state = X25_STATE_1;
 
-	x25_write_internal(sk, X25_CALL_REQUEST);
+	x25_write_internal_owned(sk, X25_CALL_REQUEST);
 
 	x25_start_heartbeat(sk);
 	x25_start_t21timer(sk);
@@ -1263,7 +1344,7 @@ static int x25_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
 			len++;
 	}
 
-	x25_kick(sk);
+	x25_kick_owned(sk);
 	rc = len;
 out:
 	release_sock(sk);
@@ -1367,7 +1448,7 @@ static int x25_recvmsg(struct socket *sock, struct msghdr *msg, size_t size,
 
 	/* The call may have been cleared while the socket was unlocked */
 	if (x25->neighbour)
-		x25_check_rbuf(sk);
+		x25_check_rbuf_owned(sk);
 	rc = copied;
 out_free_dgram:
 	skb_free_datagram(sk, skb);
@@ -1606,7 +1687,7 @@ static int x25_ioctl(struct socket *sock, unsigned int cmd, unsigned long arg)
 		/* must call accptapprv above */
 		if (test_bit(X25_ACCPT_APPRV_FLAG, &x25->flags))
 			goto out_sendcallaccpt_release;
-		x25_write_internal(sk, X25_CALL_ACCEPTED);
+		x25_write_internal_owned(sk, X25_CALL_ACCEPTED);
 		x25->state = X25_STATE_3;
 		rc = 0;
 out_sendcallaccpt_release:
@@ -1770,6 +1851,23 @@ static struct notifier_block x25_dev_notifier = {
 	.notifier_call = x25_device_event,
 };
 
+/* May run in softirq, so lock_sock() is not an option. */
+static void x25_kill_sock(struct sock *sk, struct x25_neigh *nb)
+{
+	struct x25_sock *x25 = x25_sk(sk);
+
+	local_bh_disable();
+	bh_lock_sock(sk);
+	if (x25->neighbour == nb) {
+		if (sock_owned_by_user(sk))
+			set_bit(X25_KILL_FLAG, &x25->flags);
+		else
+			x25_disconnect(sk, ENETUNREACH, 0, 0);
+	}
+	bh_unlock_sock(sk);
+	local_bh_enable();
+}
+
 void x25_kill_by_neigh(struct x25_neigh *nb)
 {
 	struct sock *s;
@@ -1778,13 +1876,11 @@ void x25_kill_by_neigh(struct x25_neigh *nb)
 	write_lock_bh(&x25_list_lock);
 
 	sk_for_each(s, &x25_list) {
-		if (x25_sk(s)->neighbour == nb) {
+		if (x25_sk(s)->neighbour == nb &&
+		    !test_bit(X25_KILL_FLAG, &x25_sk(s)->flags)) {
 			sock_hold(s);
 			write_unlock_bh(&x25_list_lock);
-			lock_sock(s);
-			if (x25_sk(s)->neighbour == nb)
-				x25_disconnect(s, ENETUNREACH, 0, 0);
-			release_sock(s);
+			x25_kill_sock(s, nb);
 			sock_put(s);
 			goto again;
 		}
diff --git a/net/x25/x25_in.c b/net/x25/x25_in.c
index e47ebd8acd21bff8d8fa1f5f48163145e9ac00f2..297acfdbfb05da00894651bb7ee27d8753ef3339 100644
--- a/net/x25/x25_in.c
+++ b/net/x25/x25_in.c
@@ -450,7 +450,12 @@ int x25_process_rx_frame(struct sock *sk, struct sk_buff *skb)
 
 int x25_backlog_rcv(struct sock *sk, struct sk_buff *skb)
 {
-	int queued = x25_process_rx_frame(sk, skb);
+	int queued;
+
+	/* Serialize against x25_kill_sock() like the softirq receive path */
+	spin_lock_bh(&sk->sk_lock.slock);
+	queued = x25_process_rx_frame(sk, skb);
+	spin_unlock_bh(&sk->sk_lock.slock);
 
 	if (!queued)
 		kfree_skb(skb);
diff --git a/net/x25/x25_out.c b/net/x25/x25_out.c
index d237e1bf28f00526868e3bce2e39397773518442..89858a3fdf428b3eae5f9c8ba54fee82f73fd0d9 100644
--- a/net/x25/x25_out.c
+++ b/net/x25/x25_out.c
@@ -146,7 +146,8 @@ void x25_kick(struct sock *sk)
 	int modulus;
 	struct x25_sock *x25 = x25_sk(sk);
 
-	if (x25->state != X25_STATE_3)
+	if (x25->state != X25_STATE_3 ||
+	    test_bit(X25_KILL_FLAG, &x25->flags))
 		return;
 
 	/*
diff --git a/net/x25/x25_subr.c b/net/x25/x25_subr.c
index 159708d9ad20cb2e6db24ead67daf1e9d6258f64..dba3b8eb10b0f21402592fe5775e1670f68ed4ee 100644
--- a/net/x25/x25_subr.c
+++ b/net/x25/x25_subr.c
@@ -120,6 +120,10 @@ void x25_write_internal(struct sock *sk, int frametype)
 	 */
 	int len = X25_MAX_L2_LEN + X25_EXT_MIN_LEN;
 
+	/* The call has already been cleared by a link failure or restart */
+	if (test_bit(X25_KILL_FLAG, &x25->flags))
+		return;
+
 	/*
 	 *	Adjust frame size.
 	 */

-- 
2.47.3

