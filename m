Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552900;
	b=UOb3tfnxXjyhaKliLq8PnmRu/DhiDEeIjSOAg4sys6nu6r6u5ApJI+eS9nI5j0LAwIhr
	 F66ibnq2SZagh0/CRHkhWIDdCIDnJDcB0JRZl2p0smFxUiiEaiSqe4N7F2/uhFMCTx6tp
	 eaLVHx9vIbIlcpFr0lcNAl3U8d4oEmtYNH+AQn5dXtHAGhZIXTmBfizJWCJMLLDgDY3Cv
	 U4w4P9+4kw31ODQbhLOE88pSwj8X+usro4IsxSSMbt/NFMcwZHC3PROHWMfj9PiB399UR
	 Y7CBnHbx0NkdmNEtbX/z798qMrDltJZHSKqj9vg5XeZKEVIZd/TrDzkPtBMp43uKJtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BbtW8CwDs3ujDsXyPCY8Y/J9HcB3wAM911Mu6kGR/jA=;
	b=tAM34Fgu0V8z8oHkNmUc5a4unMx+xIn+ImeGXufDroLN2JyhpnGFgrqli7QhRRzb+bhL
	 dljhj+oKkbVhf6sd6HMORQC4iMyp8qnbQGUkoUR66i4bN17Dm6x3mQENq5Gk4wq0+Ai/D
	 dY51tkcI8W91byPq57267FgJTOysv5xoSaNyk01jvUO3Q+wzp4xfhE/dEIBeE8iTj3cEc
	 Cn9ZsYSYDRoQWjlXVQcDeVB0JQJY6VLYI4OJ6TJvMfJ9YUpMpV8WjR8rvHf474I/5K02I
	 iXROXDjVm77EmGsDxnbCekUKAZMauct1pt4LYr0VLc1tjoBN3VTREKs6Ic+p7KddgLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ZHYMh70;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D803606A682
	for <linux-rt-devel@lists.linux.dev>; Tue, 29 Dec 2026 14:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D803606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ZHYMh70
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f72cbf9d45so43055615ad.0
        for <linux-rt-devel@lists.linux.dev>; Tue, 29 Dec 2026 06:01:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798552899; x=1799157699; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BbtW8CwDs3ujDsXyPCY8Y/J9HcB3wAM911Mu6kGR/jA=;
        b=0ZHYMh70cld0vXBGFIIS4loOcbNFxMHtJsglXVst9pIEWmn092mOt10/q0iDzv0VVH
         kmLfiL7BELWPh0yfr/Fa27NjMvICxdyOvY9sCJa4cRuekHD7Kp1qx6RTcnRTBg299Sry
         Uag2Rz1YqeSMPXq+ZJT6BUxooK9KqFzXN8ACtEx+A33YYi/oTHT2UB/onKC4+lgnJfvx
         QG+CZZfkZEyX0YodxiiBawqGADxsnpA9Pm7FEfB8buetw4qExUtHZinPyOGPzEeia6nn
         Ux2sbQktK6/vIYyXaHv0j6DixiJGFvRvNL0QrHz9uh+QmU+hvoRjXu1Qm/3KmYjDyUYA
         qT6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552899; x=1799157699;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BbtW8CwDs3ujDsXyPCY8Y/J9HcB3wAM911Mu6kGR/jA=;
        b=sU+JidrERtfEdLiDrQdrdH3HbkDYUh1VPC60FVMzxV4dX8hbj8XXSEjpJWYWGt7dQy
         10ocDDvzjLF0iTpHSjRlgd51a4xyhPL2G59y/kz9uV9yoAOFLk0opzRlwd/eCaDyfAit
         eJJwfGwjsTXPSZ4kn3dpEp4JujkOE4G1rZaTgqv3ZR5nIiYoF/4FO+1eGcBT54pEVZLZ
         nyUSV2SufNasKmZABS1owLUpdKawVYcfbsIPkn5fMrtmqSf+kuBOP5axQQzMprhanW71
         LCgoqAepCilYHUzsZ2tj5VPGlqBGDQvvvm5D2V+y2C1ZRrlqcdX/kdaiLIko6R/ek7nK
         J5Ng==
X-Forwarded-Encrypted: i=1; AL+hErEK4+CRYEb0VpLqVrgv2Q9vtm6fZL2pNykRPGm8RezvUXb9ojIfj4ql1ejznJLLSc8ThPR1pd7lcRAPBojfVg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGDC0kJLifLECW9dfngZO0AHB1aOQuxdvNlfnjFvtAB1Vf1uMCw
	7PGh6JwukBS6oiacNFXYfsBVDEFA7qsEumsuhyB0FEjKm5oLhSxEGbXT
X-Gm-Gg: AZFdTZcPinPXGQYm/XE1c+4Fqh/Sf963YEsfZiNP8GjNRiSHkHCfHTIfRdeduQNlQF5
	yoc9qwRex9UipkXiKBSsnhypeLVVfx0MV3lffPkJfTp90ayJCBLuYBTAGPI4VGW4fKdeC2Hsqp+
	T4w0Nu0FkvJPUl7D5//Rh+YCMAMz0gN9neO/f1Du/3tzaBeU1IXeHyp4nqmkxhbMonaiqvgD+dH
	peHQ/gzulMDsjh5z0CZQbZijz0y7Qdf/xSI/gYi2KHUFENgKJGlFzFghLtCNI01pS9ZoLEP9gWy
	1rRRiMMKcDOBI9W1Y2hEax9rxd5CZQVRjtEg4zEmErQkiCZt7pWEVe5bNNMUPrHlSq2jm5GxRjN
	wMWxqHwxEaYOX9pXjkWolnsd1c9eCwI3+UvgBRHujQsErEV1itDn0hjWsuL5gPEVUecMRE7gFvu
	DgLQJrBvzEA1wtfHiGnTN/vIj8T/pTl8huD76ie5HGQlQvWHvRHxyq/96HyH6xd3n3GCjH1YMkv
	pKSpP7gDNTHYQsdit0Vs10reqksp8bIOjerwwwK1z90GryA2ap/f4x+OSoL6ZKbZ0S5++bbiBX0
	0DHJGOoHF28cH/kjcfmmUU5jX2qWSVCpGhhWHoxFRmK53HErqqKEAPqAkGDy4Lq31g==
X-Received: by 2002:a17:902:e74f:b0:2f7:34a0:8e86 with SMTP id d9443c01a7336-2f772267ee7mr169423575ad.66.1798552899275;
        Tue, 29 Dec 2026 06:01:39 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7b814c1e4sm103723225ad.65.2026.12.29.06.01.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:01:38 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-rt-devel@lists.linux.dev,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] net: count qdisc transmits in the tunnel recursion level
Date: Tue, 29 Dec 2026 23:01:31 +0900
Message-ID: <20261229140131.731-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

iptunnel_xmit() and ip6tunnel_xmit() drop packets that are nested too
deep, based on dev_recursion_level(). That level only grows for devices
without a qdisc and for the tunnels themselves. A device with a qdisc
that calls its driver from __dev_xmit_skb() uses the same stack, but is
not counted.

Up to MAX_NEST_DEV such devices can be stacked between two tunnels. With
three VLANs with a pfifo qdisc on each gretap device, a single packet
overflows a 16K stack before the tunnel limit is reached:

  BUG: TASK stack guard page was hit
   ...
   __dev_queue_xmit
   vlan_dev_hard_start_xmit
   dev_hard_start_xmit
   sch_direct_xmit
   __dev_queue_xmit
   ...
   iptunnel_xmit
   ip_tunnel_xmit
   gre_tap_xmit
  Kernel panic - not syncing: Fatal exception in interrupt

An unprivileged user can set this up in a user and network namespace.

Count the qdisc path too, in a counter of its own, and add it to the level
that the tunnels check. dev_recursion_level() and its other users stay as
they are. There is no check in the qdisc path itself: stacks of devices are
bounded by MAX_NEST_DEV, only tunnels can lead to another stack.
net_tx_action() starts on another stack, but count the device there as
well, so that the limit does not depend on where the qdisc runs.

A tunnel device with a qdisc now counts like one without. So three gretap
devices with their default qdisc can be nested, like three without a qdisc.
So far, it was six.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, also with
KASAN and PREEMPT_RT.

Fixes: 6f1a9140ecda ("net: add xmit recursion limit to tunnel xmit functions")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
v2:
 - Leave dev_recursion_level() alone and add a separate helper for the
   tunnels. v1 also changed lapb and the IPv6 MTU checks (Sashiko)
 - Leave IP_TUNNEL_RECURSION_LIMIT at 5. It is also the limit for GSO, and
   nsh_gso.sh would have failed (Sashiko)
 - Also count in net_tx_action() (Sashiko)
v1: https://lore.kernel.org/netdev/20261228083536.578-1-sbfmt06@gmail.com/

v1 raised the limit to 8, to allow four nested gretap devices. That is too
much. The worst case that I found, bridges and VLANs in turn with a netem
qdisc on each of them, below the last ip6gretap that is let through, left
1.6K of the 16K stack with 8, and 3.6K with 5.

6f1a9140ecda has already broken a valid setup once, and the limit was raised
from 4 to 5 for it [1]. Tunnels without a qdisc are still counted as before.
But more than three nested gretap devices with a qdisc, or fewer with other
devices with a qdisc in between, worked so far and are dropped now.

A recursion check in the qdisc path was turned down for 6f1a9140ecda, because
of its cost in the fast path [2]. This patch does not check anything there, but
it does add an increment and a decrement of a per-CPU counter.

The L2TP deadlock fix that I sent separately uses dev_recursion_level() for the
same purpose. When both are applied, it should use the new helper.

[1] https://lore.kernel.org/netdev/20260401173843.7a2bb607@kernel.org/
[2] https://lkml.iu.edu/2603.0/03799.html

 include/linux/netdevice.h      | 34 ++++++++++++++++++++++++++++++++++
 include/linux/netdevice_xmit.h |  1 +
 include/net/ip6_tunnel.h       |  2 +-
 net/core/dev.c                 |  7 +++++++
 net/ipv4/ip_tunnel_core.c      |  2 +-
 5 files changed, 44 insertions(+), 2 deletions(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index e7a91d3fe..c54774006 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -3722,6 +3722,25 @@ static inline int dev_recursion_level(void)
 	return this_cpu_read(softnet_data.xmit.recursion);
 }
 
+/* Like dev_recursion_level(), but also count the devices with a qdisc. They use
+ * the same stack if the qdisc calls the driver directly.
+ */
+static inline int dev_xmit_nest_level(void)
+{
+	return this_cpu_read(softnet_data.xmit.recursion) +
+	       this_cpu_read(softnet_data.xmit.qdisc_nest);
+}
+
+static inline void dev_xmit_qdisc_nest_inc(void)
+{
+	__this_cpu_inc(softnet_data.xmit.qdisc_nest);
+}
+
+static inline void dev_xmit_qdisc_nest_dec(void)
+{
+	__this_cpu_dec(softnet_data.xmit.qdisc_nest);
+}
+
 static inline bool dev_xmit_recursion(void)
 {
 	return unlikely(__this_cpu_read(softnet_data.xmit.recursion) >
@@ -3743,6 +3762,21 @@ static inline int dev_recursion_level(void)
 	return current->net_xmit.recursion;
 }
 
+static inline int dev_xmit_nest_level(void)
+{
+	return current->net_xmit.recursion + current->net_xmit.qdisc_nest;
+}
+
+static inline void dev_xmit_qdisc_nest_inc(void)
+{
+	current->net_xmit.qdisc_nest++;
+}
+
+static inline void dev_xmit_qdisc_nest_dec(void)
+{
+	current->net_xmit.qdisc_nest--;
+}
+
 static inline bool dev_xmit_recursion(void)
 {
 	return unlikely(current->net_xmit.recursion > XMIT_RECURSION_LIMIT);
diff --git a/include/linux/netdevice_xmit.h b/include/linux/netdevice_xmit.h
index 286ae5a61..c51c1015e 100644
--- a/include/linux/netdevice_xmit.h
+++ b/include/linux/netdevice_xmit.h
@@ -11,6 +11,7 @@ struct net_device;
 struct netdev_xmit {
 	u16 recursion;
 	u8  more;
+	u8  qdisc_nest;
 #ifdef CONFIG_NET_EGRESS
 	u8  skip_txqueue;
 #endif
diff --git a/include/net/ip6_tunnel.h b/include/net/ip6_tunnel.h
index d1f0a427e..5afb965b4 100644
--- a/include/net/ip6_tunnel.h
+++ b/include/net/ip6_tunnel.h
@@ -157,7 +157,7 @@ static inline void ip6tunnel_xmit(struct sock *sk, struct sk_buff *skb,
 {
 	int pkt_len, err;
 
-	if (unlikely(dev_recursion_level() > IP_TUNNEL_RECURSION_LIMIT)) {
+	if (unlikely(dev_xmit_nest_level() > IP_TUNNEL_RECURSION_LIMIT)) {
 		if (dev) {
 			net_crit_ratelimited("Dead loop on virtual device %s, fix it urgently!\n",
 					     dev->name);
diff --git a/net/core/dev.c b/net/core/dev.c
index c28fc8e41..087eb14a5 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -5069,7 +5069,12 @@ int __dev_queue_xmit(struct sk_buff *skb, struct net_device *sb_dev)
 
 	trace_net_dev_queue(skb);
 	if (q->enqueue) {
+		/* The qdisc may call the driver directly. Count this level, so
+		 * that tunnels stacked below see how deep they really are.
+		 */
+		dev_xmit_qdisc_nest_inc();
 		rc = __dev_xmit_skb(skb, q, dev, txq);
+		dev_xmit_qdisc_nest_dec();
 		goto out;
 	}
 
@@ -6140,7 +6145,9 @@ static __latent_entropy void net_tx_action(void)
 			}
 
 			clear_bit(__QDISC_STATE_SCHED, &q->state);
+			dev_xmit_qdisc_nest_inc();
 			to_free = qdisc_run(q);
+			dev_xmit_qdisc_nest_dec();
 			if (root_lock)
 				spin_unlock(root_lock);
 			tcf_kfree_skb_list(to_free, q, NULL, qdisc_dev(q));
diff --git a/net/ipv4/ip_tunnel_core.c b/net/ipv4/ip_tunnel_core.c
index 6c2855adf..1c9d0889a 100644
--- a/net/ipv4/ip_tunnel_core.c
+++ b/net/ipv4/ip_tunnel_core.c
@@ -58,7 +58,7 @@ void iptunnel_xmit(struct sock *sk, struct rtable *rt, struct sk_buff *skb,
 	struct iphdr *iph;
 	int err;
 
-	if (unlikely(dev_recursion_level() > IP_TUNNEL_RECURSION_LIMIT)) {
+	if (unlikely(dev_xmit_nest_level() > IP_TUNNEL_RECURSION_LIMIT)) {
 		if (dev) {
 			net_crit_ratelimited("Dead loop on virtual device %s (net %llu), fix it urgently!\n",
 					     dev->name, dev_net(dev)->net_cookie);
-- 
2.43.0

