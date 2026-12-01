Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.37.255.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126521;
	b=ZjgHi+Zy3x8tAvsKoS9U9nURKhqxwm9m3isPXeqfeL72zJ4d00trmyrJkpnL2MqBer3E
	 2aJojtHDmsrXs7bU5Wi78iDnnImF0ieny4M6tceCiJ/l4/WZ2yDK2qZk+dJPa0h75VcV9
	 QKJDBtLAYuu7gvcX6PgTmtmFKZJg//YZgf4QW24WXIfcLV3mmTE+Cs8WWyWePcqP87KMr
	 kDsaJVMhMqF8aoFAvmt7Vk2+hn5G0mnG3yo5ZxIAGz8d0dkCHYixXDfJmWn2g0r9JNxbX
	 qHMTn9nfL/j6EEPT68AadxFnnR1GTOS832oEt0wVcs1HBlEkHVnS9B2PtQKZ1X7v5rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126521;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Spam-Status:
	 X-Spam-Checker-Version:X-purgate-type:X-purgate-ID:X-purgate;
	bh=w+EougH6CapFvM6V79G5I6wq9YhPZBI0yIWH2F+sjLU=;
	b=X2nehgA79MLmTIM8uHERGgjR90+5w3HGDkXXXpM3VRHmxbJvVkWKEoMUrNS86pCLvpqc
	 A8z2d+T9PtX3KDxfbwmPh6jm7ovKOSSTO5T6i4CPCqFtlNoZE/RQzQNO/o2CUZJtoBxSM
	 jjTf8/dXF0gRBtLPObESISrAhDXEaNUOZCS32ewveQudjsTtIieu7K1v83dyHKF+JKxIN
	 /DokUKf07JVusrI+JEyBnqixLYix6F+ouq6gKNoj9CuTdO8DSxSGod27xBvsa5BUTOh5E
	 ocaZqOYhE3wuQfVR8EPSNofJemgI8S+KB3f+APaixx7/gYlU9gcByT+s3n0jx3JWX8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dev.tdt.de;
	spf=pass smtp.mailfrom=dev.tdt.de;
	dkim=pass header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b="Uo/VrTkt";
	arc=none smtp.remote-ip=194.37.255.70
Received: from mxout70.expurgate.net (mxout70.expurgate.net [194.37.255.70])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E450606A325;
	Tue,  1 Dec 2026 12:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E450606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=Uo/VrTkt
Received: from [194.37.255.9] (helo=mxout.expurgate.net)
	by relay.expurgate.net with smtp (Exim 4.92)
	(envelope-from <prvs=6809d4f748=ms@dev.tdt.de>)
	id 1xYMYD-009Mbx-6d; Tue, 01 Dec 2026 13:01:37 +0100
Received: from [195.243.126.94] (helo=securemail.tdt.de)
	by relay.expurgate.net with esmtps (TLS1.3:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.92)
	(envelope-from <ms@dev.tdt.de>)
	id 1xYMYC-00GYyi-C5; Tue, 01 Dec 2026 13:01:36 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dev.tdt.de;
	s=z1-selector1; t=1796126495;
	bh=w+EougH6CapFvM6V79G5I6wq9YhPZBI0yIWH2F+sjLU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Uo/VrTktqV5fs+bmowOUkUmWlsh39aLZ+wXDmFbR3UeEYlafNpR5aj51Ri6cf08Ho
	 01uX5tSIxqhf1XM+TveKUpAipAJjeoWUXdoPXA/uAjFOCneziSlYjbMaSe//9jKF3v
	 c96VmeCrLUn5g3Sy2w4GcUGvg04Hhq9ta+RjWEUnww8J8+lZBctTrn0ZJBSU8JkPM4
	 CcBGuKPO7FZoOspvXgIHTPg3bCIH902+ufbPU8mCOE0TQxvw5R1Sy0vC1VfUO9MNim
	 jVJzsJsDa2sDCqhguJSkW2jxIIkCL4lmrLDnVtuDN68B9XDavqj8Y7bDKz6p2e5Gst
	 M+qreqqjYXclA==
Received: from securemail.tdt.de (localhost [127.0.0.1])
	by securemail.tdt.de (Postfix) with ESMTP id AF8E0240042;
	Tue,  1 Dec 2026 13:01:35 +0100 (CET)
Received: from mail.dev.tdt.de (unknown [10.2.4.42])
	by securemail.tdt.de (Postfix) with ESMTP id A05F8240036;
	Tue,  1 Dec 2026 13:01:35 +0100 (CET)
Received: from [127.0.1.1] (unknown [10.2.3.19])
	by mail.dev.tdt.de (Postfix) with ESMTPSA id 182A32B3AE;
	Tue,  1 Dec 2026 13:01:34 +0100 (CET)
From: Martin Schiller <ms@dev.tdt.de>
Date: Tue, 1 Dec 2026 13:01:23 +0100 (CET)
Subject: [PATCH net v3 1/2] net/x25: don't call lock_sock() from softirq in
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
Message-ID: <20261201-x25-kill-by-neigh-v3-1-7f05bdff15b1@dev.tdt.de>
References: <20261201-x25-kill-by-neigh-v3-0-7f05bdff15b1@dev.tdt.de>
In-Reply-To: <20261201-x25-kill-by-neigh-v3-0-7f05bdff15b1@dev.tdt.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796126493; l=12698;
 i=ms@dev.tdt.de; s=20260220; h=from:subject:message-id;
 bh=5tnCHbYdfyhMQS5hfBGQIEMyfqwJFR5mxxri9+5dDbg=;
 b=x/pDKWZ8a/3q3jGwWujvBOERj4V21P4DsPZq/N95nzSgiVrYvN6/5B09H+uBud4/aaFhB+uy/
 YAHbj1g9jFoA2iCq5TPfW+fI+X3YQQyZFCnN0vNJquCA8Ymlgqh6vBh
X-Developer-Key: i=ms@dev.tdt.de; a=ed25519;
 pk=MAojd7D5IafMnqCYSFC7hY/u/jppX58CLIEhsEsSOYE=
X-purgate-type: clean
X-purgate-ID: 151534::1796126497-A3680872-8C7D9589/0/0
X-purgate: clean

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

NETDEV_DOWN runs in process context and the device may be freed right
after, so keep waiting for socket owners there as before: a sleeping
sweep makes sure no socket still uses the neighbour on return.

Until its owner releases it, a flagged socket still holds the LCI of a
call that no longer exists, while x25_link_control() may already have
confirmed the restart. The LCI can then be reused, by the peer or
locally through x25_new_lci(). Skip flagged sockets in
__x25_find_socket(), so that frames for a reused LCI no longer end up in
the old socket, and clear the flag only after x25_disconnect() has reset
the LCI.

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
 net/x25/af_x25.c   | 115 +++++++++++++++++++++++++++++++++++++++++++++++------
 net/x25/x25_in.c   |   7 +++-
 net/x25/x25_out.c  |   3 +-
 net/x25/x25_subr.c |   4 ++
 5 files changed, 115 insertions(+), 15 deletions(-)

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
index 802688d5ad5687850764d0b779c72f039097b3d5..43c606a6bfa5a3cf69c905f230edf2c37a85e25d 100644
--- a/net/x25/af_x25.c
+++ b/net/x25/af_x25.c
@@ -200,6 +200,32 @@ static void x25_remove_socket(struct sock *sk)
 	write_unlock_bh(&x25_list_lock);
 }
 
+/*
+ * Process context only: wait for owners that x25_kill_by_neigh() deferred,
+ * so no socket still uses nb once the device goes away.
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
@@ -222,6 +248,7 @@ static int x25_device_event(struct notifier_block *this, unsigned long event,
 			nb = x25_get_neigh(dev);
 			if (nb) {
 				x25_link_terminated(nb);
+				x25_kill_by_neigh_sync(nb);
 				x25_neigh_put(nb);
 			}
 			x25_route_device_down(dev);
@@ -305,13 +332,16 @@ static struct sock *x25_find_listener(struct x25_address *addr,
 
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
@@ -331,7 +361,8 @@ struct sock *x25_find_socket(unsigned int lci, struct x25_neigh *nb)
 }
 
 /*
- *	Find a unique LCI for a given device.
+ *	Find a unique LCI for a given device. The LCI of a socket flagged
+ *	by x25_kill_by_neigh() counts as free, its call has already ended.
  */
 static unsigned int x25_new_lci(struct x25_neigh *nb)
 {
@@ -492,10 +523,25 @@ static int x25_listen(struct socket *sock, int backlog)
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
+	/* Stay hidden from __x25_find_socket() until the LCI is reset */
+	if (x25->neighbour)
+		x25_disconnect(sk, ENETUNREACH, 0, 0);
+	clear_bit(X25_KILL_FLAG, &x25->flags);
+}
+
 static struct proto x25_proto = {
 	.name	  = "X25",
 	.owner	  = THIS_MODULE,
 	.obj_size = sizeof(struct x25_sock),
+	.release_cb = x25_release_cb,
 };
 
 static struct sock *x25_alloc_socket(struct net *net, int kern)
@@ -611,11 +657,39 @@ static struct sock *x25_make_new(struct sock *osk)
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
@@ -640,7 +714,7 @@ static int x25_release(struct socket *sock)
 		case X25_STATE_3:
 		case X25_STATE_4:
 			x25_clear_queues(sk);
-			x25_write_internal(sk, X25_CLEAR_REQUEST);
+			x25_write_internal_owned(sk, X25_CLEAR_REQUEST);
 			x25_start_t23timer(sk);
 			x25->state = X25_STATE_2;
 			sk->sk_state	= TCP_CLOSE;
@@ -651,7 +725,7 @@ static int x25_release(struct socket *sock)
 			break;
 
 		case X25_STATE_5:
-			x25_write_internal(sk, X25_CLEAR_REQUEST);
+			x25_write_internal_owned(sk, X25_CLEAR_REQUEST);
 			x25_disconnect(sk, 0, 0, 0);
 			__x25_destroy_socket(sk);
 			goto out;
@@ -805,7 +879,7 @@ static int x25_connect(struct socket *sock, struct sockaddr_unsized *uaddr,
 
 	x25->state = X25_STATE_1;
 
-	x25_write_internal(sk, X25_CALL_REQUEST);
+	x25_write_internal_owned(sk, X25_CALL_REQUEST);
 
 	x25_start_heartbeat(sk);
 	x25_start_t21timer(sk);
@@ -1257,7 +1331,7 @@ static int x25_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
 			len++;
 	}
 
-	x25_kick(sk);
+	x25_kick_owned(sk);
 	rc = len;
 out:
 	release_sock(sk);
@@ -1359,7 +1433,7 @@ static int x25_recvmsg(struct socket *sock, struct msghdr *msg, size_t size,
 		msg->msg_namelen = sizeof(*sx25);
 	}
 
-	x25_check_rbuf(sk);
+	x25_check_rbuf_owned(sk);
 	rc = copied;
 out_free_dgram:
 	skb_free_datagram(sk, skb);
@@ -1598,7 +1672,7 @@ static int x25_ioctl(struct socket *sock, unsigned int cmd, unsigned long arg)
 		/* must call accptapprv above */
 		if (test_bit(X25_ACCPT_APPRV_FLAG, &x25->flags))
 			goto out_sendcallaccpt_release;
-		x25_write_internal(sk, X25_CALL_ACCEPTED);
+		x25_write_internal_owned(sk, X25_CALL_ACCEPTED);
 		x25->state = X25_STATE_3;
 		rc = 0;
 out_sendcallaccpt_release:
@@ -1762,6 +1836,23 @@ static struct notifier_block x25_dev_notifier = {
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
@@ -1770,13 +1861,11 @@ void x25_kill_by_neigh(struct x25_neigh *nb)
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
index f8922b0e23a4f17c1f5f74aa24806a35325e92dd..f710d015fcc2ffd6a6922a0c29876bb248125666 100644
--- a/net/x25/x25_out.c
+++ b/net/x25/x25_out.c
@@ -140,7 +140,8 @@ void x25_kick(struct sock *sk)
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

