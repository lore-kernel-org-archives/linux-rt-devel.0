Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446951;
	b=OYomLS8S0N79TuLvuXBMXb2md+J4KqOtVXEVwKO+hWXxtFthlz+ftlPpac9lR0XLupSO
	 n4J7TV9Z3NY0xsoFsnQKxv4f2B6LeWtBYjbbA1au5/2T2Vdz5G1yjsLHQOIx/AVkHoxqm
	 5mFF6yqznOvM9vazbKBsPdvNDj3eRcNJjYN1iXmVJhFfnesufynS1HD2LVSLmNLivKxas
	 alXrbZTk9dREDWXZxIFHPSPYqzUvHrpZFAmPBtWWhlYI/uAMggk0N/3mIm+lsf6eP25yJ
	 pwnX6QSnCb9gO2zVOxBcWtnn3ZYyk0lgCeW/OFwCMW4KUbvNgEwwuAj/FuPSIiCXpvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WxQteLpr1xLVUKEUEoFwkv5V+NYmXXinEZ2ZfceIygE=;
	b=FMQtqgnCL2D8L/2Lr0TLZ9c4COCQoSS3WLvZ3Ik9JJB6APdzIlLoaiIYJz4C/D44A4a3
	 ANljD+EmA8xxAgJbO+rN5muhMSgMAx+8Wm10RiH70F5msdJ3b/S4mY7d0Cp4d9LCw7fCs
	 GgIZ0F6Spef70bKBQZwtZ1pzojHUenOsQf/ocS+yzRTuEcEBzBetw8kZMCTKJveo0NkS5
	 LKNPC+6qDvyV77g5xjQudan+oOi0eRamLolQcVoi1RyPsM+aaOwzcgFwGVCVrZNAptIx2
	 qwCwV+v4GIGs1IosEGn6/80BnytYl0p5m39k8yvvcMLXwLL3QA6NWxo7Jv9PmhXFRbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aQEtteP+;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47023606A682
	for <linux-rt-devel@lists.linux.dev>; Mon, 28 Dec 2026 08:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47023606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aQEtteP+
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f720af013eso32177135ad.2
        for <linux-rt-devel@lists.linux.dev>; Mon, 28 Dec 2026 00:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798446951; x=1799051751; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WxQteLpr1xLVUKEUEoFwkv5V+NYmXXinEZ2ZfceIygE=;
        b=aQEtteP+03CriHKORfKjgpZrtUktb2k0D7NBrOcWanDGYxDeTuc0UpYTH6xBIXvIUL
         qhWy9O+TMN7gyvZ1814HGB3kIT47dSwNZKxbHig+F7JKv0HBT0+7FzIWAS8yw3fV5Cn2
         LHNCvIHzk4ZKy11WIjnWDPH2xsJ7MwlE5CNFaYF2a3h6BKP054LKoTdwIUTMO1A1vCM4
         mV80MuDvcdDrrIbZczs55pEwscWmGpCnWDlCYti8HrQugukb+/qrCTlopUpqXhcQg3Tg
         d8rsaeZ4s6GHwn5NbTRHCp3oPW4hYDvhRT6dbZCg3uEpQO/RRkXG5tNVpXmF7BGsftrO
         LORw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798446951; x=1799051751;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WxQteLpr1xLVUKEUEoFwkv5V+NYmXXinEZ2ZfceIygE=;
        b=zQxT3IY2I2vGmMJaSMh9Ocjc+nDg2yRPBtasgP5XqIejDywtRqlngo+eOlCOFu9vsa
         BxFKaNGDHm6zs/DpFPptZtV40ENX+3ZDWqxtdRFyZWZSZ7OsvRZtANl9Mh0ty2jRKvbY
         4Fsev4pVEflGlaoKrJXbY03qyUK7STRoA3p2Kc2lRdKM4xbt6D+yoOZ5sZ9uhVZfzoRU
         8Ep1WO9+LVOZUeVVikYnJqK07GSd4Am/2LnY2f5B/yR+q90fLDToXrKsdV0YX4koT6oG
         l728vznAjoRFpfAoF24BF0zL4lIxim2bjALcfHV1aj7ic/x05cRzh5ILldTEAXaOn8li
         /lIQ==
X-Forwarded-Encrypted: i=1; AL+hErGegqyKukgHqZWqZgQqdAVTx04cq38DqoypBX/X2yqu6mT7TEIzlQahhYz7/dtiowHEOqy7K22+NKz7CW1eMg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHcQZAuPdqy8VIysQj/UbLm2mtLQaXPAXyXFc8fPgAJxJ4pZcfs
	UwvKUvVYSMdw34LWULkqkkSJDSg8TclmcnarhQXp5vSMMXCHFuxcyhm0
X-Gm-Gg: AZFdTZfA4GFhODT8YlqYm8uoZa+oQG3CVxMFgkV4p3p/0KHbCX7qDP9L3t7AMowxo+H
	rrJsa1e2N+fGBhrChLuk3Kdjjrf6TXm1M7jtzIJ61GxncDjU4Z5Froe0eWIwKtcQrAh5Pq/YiV+
	hosxEgaqBDOkuEzV+ZNrH5KhVy1jJ246+GK84KPdQLdqvkSzYQQX9z7mbQiLZE64O8WFfAtcH84
	N2lIJMixL9TtJfnyF/H6ypY8/b8NiNT8vq+LbRPJOYoNxhqsn4PP0FA4UTIQ7c3qNPMuNGarJhs
	nJGCl7ZoNWMGekncPimjOWR2of/tSae2nNm+q2oQtZI0SvTxlpnTwuuLqHw4wd7yIMKFNPnGhf2
	qEKBCj5QBzinmk2k/0VbXA5ChsaGPEsEa0FmTJfSqNLjAl5MK6OJEA7bZGp1Odj+ekNhwHXNqm5
	OPUDAbCtLBDeIqcl+eHNP84MMb/bTWDW5uR27cWk965Os1Q3E/1Abje3ifqvRgO9A+8DGYUfloK
	GOPBUuH7je81D5NVbRGeig2RgjJpniSbI27Vzxd9aIsWcU1hxj5FF5m0DldExoguSj0/8qu+MCT
	LWSJyoGPv0S96KmNZ4lCx8SKMEXDqxPsZVhf//pm11+vxzcvXnkMaswOlk5iQRjvrw==
X-Received: by 2002:a17:902:cecb:b0:2f0:dc93:78a4 with SMTP id d9443c01a7336-2f772126fe2mr163459855ad.26.1798446950653;
        Mon, 28 Dec 2026 00:35:50 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a511353sm177489505ad.54.2026.12.28.00.35.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:35:50 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-rt-devel@lists.linux.dev,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net: count qdisc transmits in the tunnel recursion level
Date: Mon, 28 Dec 2026 17:35:36 +0900
Message-ID: <20261228083536.578-1-sbfmt06@gmail.com>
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
that can be bypassed calls its driver from __dev_xmit_skb() on the same
stack, but is not counted.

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

Count the qdisc path too, separately from the level that is checked for
devices without a qdisc, so that nothing changes for them. There is no
check in the qdisc path itself: stacks of devices are bounded by
MAX_NEST_DEV, only tunnels can lead to another stack.

Since tunnel devices with a qdisc, such as gretap, now add two levels
instead of one, raise the tunnel limit to 8. The deepest stacks tried on
x86-64 then leave more than 6K of the 16K stack. Keep 5 with KASAN, where
frames are much larger.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
(also with PREEMPT_RT) and 6.18.71.

Fixes: 6f1a9140ecda ("net: add xmit recursion limit to tunnel xmit functions")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
Nested gretap devices with the default qdisc now reach the limit after four
levels instead of six, and earlier with VLANs in between. Tunnels without a
qdisc can nest four instead of three deep.

 include/linux/netdevice.h      | 29 +++++++++++++++++++++++++++--
 include/linux/netdevice_xmit.h |  1 +
 include/net/ip_tunnels.h       | 11 ++++++++---
 net/core/dev.c                 |  5 +++++
 4 files changed, 41 insertions(+), 5 deletions(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index e7a91d3febc..3f1dba67ec2 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -3716,10 +3716,25 @@ DECLARE_PER_CPU(struct page_pool_bh, system_page_pool);
 #define XMIT_RECURSION_LIMIT	8
 #endif
 
+/* dev_recursion_level() also counts the devices with a qdisc that the packet is
+ * nested in. They use the same stack, but are not subject to
+ * XMIT_RECURSION_LIMIT: MAX_NEST_DEV limits how many of them can be stacked.
+ */
 #ifndef CONFIG_PREEMPT_RT
 static inline int dev_recursion_level(void)
 {
-	return this_cpu_read(softnet_data.xmit.recursion);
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
 }
 
 static inline bool dev_xmit_recursion(void)
@@ -3740,7 +3755,17 @@ static inline void dev_xmit_recursion_dec(void)
 #else
 static inline int dev_recursion_level(void)
 {
-	return current->net_xmit.recursion;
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
 }
 
 static inline bool dev_xmit_recursion(void)
diff --git a/include/linux/netdevice_xmit.h b/include/linux/netdevice_xmit.h
index 286ae5a6101..c51c1015e93 100644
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
diff --git a/include/net/ip_tunnels.h b/include/net/ip_tunnels.h
index 87046ba50d4..9489b60d895 100644
--- a/include/net/ip_tunnels.h
+++ b/include/net/ip_tunnels.h
@@ -28,11 +28,16 @@
 #endif
 
 /* Recursion limit for tunnel xmit to detect routing loops.
- * Unlike XMIT_RECURSION_LIMIT (8) used in the no-qdisc path, tunnel
- * recursion involves route lookups and full IP output, consuming much
- * more stack per level, so a lower limit is needed.
+ * It is compared with the number of devices and tunnels the packet is already
+ * nested in. Up to MAX_NEST_DEV more devices can follow the last tunnel, and
+ * tunnel recursion involves route lookups and full IP output, so leave enough
+ * stack for that.
  */
+#ifdef CONFIG_KASAN
 #define IP_TUNNEL_RECURSION_LIMIT	5
+#else
+#define IP_TUNNEL_RECURSION_LIMIT	8
+#endif
 
 /* Keep error state on tunnel for 30 sec */
 #define IPTUNNEL_ERR_TIMEO	(30*HZ)
diff --git a/net/core/dev.c b/net/core/dev.c
index c28fc8e415e..167bb29c2ba 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -5069,7 +5069,12 @@ int __dev_queue_xmit(struct sk_buff *skb, struct net_device *sb_dev)
 
 	trace_net_dev_queue(skb);
 	if (q->enqueue) {
+		/* The qdisc may call the driver directly. Count this level so
+		 * that tunnels stacked below see how deep we really are.
+		 */
+		dev_xmit_qdisc_nest_inc();
 		rc = __dev_xmit_skb(skb, q, dev, txq);
+		dev_xmit_qdisc_nest_dec();
 		goto out;
 	}
 
-- 
2.43.0

