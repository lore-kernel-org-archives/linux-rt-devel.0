Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679420;
	b=aO/fBZewqy1oqN+Llbw8jK2j/rYbzkKTDAvpfTfTuUbfe0U0ZFudwsm+8cKt13VtVGOm
	 eBzP55f6tZcIZYY35hGYzobm8GH0FJA5h0fWYkIu1LmFH8bPa4FPTccEgS9ZMpQ9rIJEB
	 XlC5qcSiGe5rw3C/iDFtAJp6k1yZv8fRUdJGCf+/8FRy8xf/PcQlodbaZjQzRRYwEODmo
	 8IPx30WP2x31nBOBbd2O0JkaAxFCaMbwj3cjNwBxBPieUnDqwDbVAbOObjPFGMI8VmMI1
	 QTqChifCkQ1UPFx71rYJP9I5TvYCwMubkHmUM8dLMD65jK0RgiUOXDagcOybCQPuT8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KyVfqZbRjaGabBZ5h+OyhVKvoyIyNO8iL8U8VRPQSiQ=;
	b=4WvkIfIxEZAIAV5AOoB2EizTpH+ImLcyFZDf3bXb6/Pr2tFS9LCEJl4JiY5XWw74qXv0
	 c+OO+A0nlrqYeYhxr0cchDDF8B7ELybERqEGYxfmYzdYuIDwxukV292/dOnOOuQI5M/Qu
	 pZq9JT5do3XZL2QPqfRo41xgujyVOHmM3BV7d1kTn3zzzVlDxajgwvxV7Hu3vFfXXFebh
	 Zjp6Z2TnI1D9qJuVJ9WvWMZnVghcAf2uOMAD2KWy4lUAzDQzXQh9NjkddiIJiyuO3Ugph
	 qSN2eMgSCBb9x6ZH8SCGV52uy3fm9B8ODxhGXyj3CgIgH8USNYEwRO4xdf7qfPPKvIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tPI4RqO3;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB84B606A684
	for <linux-rt-devel@lists.linux.dev>; Mon,  7 Dec 2026 21:36:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB84B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tPI4RqO3
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb8ecdcbb8so1197875e9.2
        for <linux-rt-devel@lists.linux.dev>; Mon, 07 Dec 2026 13:36:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679418; x=1797284218; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KyVfqZbRjaGabBZ5h+OyhVKvoyIyNO8iL8U8VRPQSiQ=;
        b=tPI4RqO3mWPHplw2t7rWu/NFnPeBprp27wKe1unqsj6w3Ue5Vh7u7yvkogYaT+cbIb
         PVvDlAEgP48IyqyAVf6vGa/y14LjTf6GObFGPPfPHkSX5i5lSh0l12Pa6kCmnbpjEG93
         PZ6avpZn2oSw8+VYkp+VQWEQgFTgJHSo7nBXU2NxKankzQ/JMYuOt/8lkJeEawNlSzOI
         +DV2HZ7yWu6BUkEWRaqJcwKKOTJ3OYBtNBd2PK39EnyywCRMfQq2/md/orV8HWRy9gD/
         AvVN4QrwIJW+IOQIg4ai/gjPbUyy14yna24pJexgNpsHY7XpFu5RqgpqtiEEF55o67La
         BA8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679418; x=1797284218;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KyVfqZbRjaGabBZ5h+OyhVKvoyIyNO8iL8U8VRPQSiQ=;
        b=CRF+Xf97ShM8mp5yrxGeV44xHMumQ4TJYklZDEywO7+HphHxggvqYsb161Y6gT8lv+
         SEUf9tVWHin5B/JZcU5RBZybU0qHjyHgnDSWWz4E+XGHKudfPt+fnTDbhTL8SRsi4zAA
         l3W1iRoJADFme3ETovEF7PQHPEOwHAThUbBI0PaTWzjCtp7JDQr6jBYsSvNNtia9ddEf
         MmrlrnOOHruIkk1yyWpTsM+ICtn7i65CuPyg34R4FsasBlJofqmokZOPXny0aBsJK+gi
         bevy+7oVeeg6Vtoa8OFRwBPdGIEUsf/xWYUomrQWIICRJv3VNujnfUQ42YdhnZzIZiKJ
         qDcg==
X-Forwarded-Encrypted: i=1; AL+hErGDCG38A90C1eIsft8p6UtGKI9dAxvwqesLOHlyCOGCjsGBxn8LTt0AZLQqMCUXhIKTQfrXyh9HZ/heNPfa5g==@lists.linux.dev
X-Gm-Message-State: APuU4Z9qCT7mbJPjRhLg/EZOL14CoZA4nzv8ShfYL3R5kKwOoymxd37G
	Vbbq8D0/zzD5Dd8UzzMAjl65jVliw3r2nfAcm7Z5IVOhiqWxcQrEF8/V
X-Gm-Gg: AZFdTZdh1N5IoH7MUE5lpZDOnhcySY0n6vImCRSX6CIORHV0u+ipEDOwDEGvid4yQWT
	5wZM4Aqc68ykrntgokHcJH+xpkfZbJjwgpAGlb8SPtvElp4oCwcKmoXbihxRNAZ+j5MSaGwLEnU
	LEfhJnFyniQfCcwKWPv7kWAtDwCpJePtVMt/Prj9WycMjTt8VNElICl5kdXmJkwEF6h5fkjClJR
	huzRi6MOmeToWFQAfAQvl5Phve1NIXh/Le2PxQQ026aN1f4XlY3li5L1tw0m5HHWS4I+Tx2eFmx
	OYKWNMCpwMnS9eCKCJyECC3fNHi397TkRpgd/MQI/c8IujRqhgC/VYtTgou7m5/XsDj/LxkfvcM
	OTE7gD3WnKP/syJXkUZs2oItaAyGRCMy9UZke3vg3S1Ck+nAwdXsGabwfi2elEf1bRhdd7pP8/B
	W/Eea6sScYYEWqGbtOs+XehZsTAEAbFfZT126LwN3Vgr61cAGpr4PxYERsM+GFJk4SiFsJ3Ile1
	i3pSOnerlvcOL8RbtoMEkbOesJKvNr+VCEJi8cQTLefYfP94CHmNUDX/sQSpxPttXoYpfdfZVCH
	u4gUyr06r79CauL0gAYFQ7NpZwdekOW0lU7MvlugNvJercUzjMzn/1/CWSFqT6/2gkXzCNdI6gd
	fINrJZeHlp67FCB/h7bz3P4wQnEYkEcYSqD+inZXbvUXs1ngz/LKaSGPIriQtPcX0Vq9TArZUuT
	TmnuoqOw==
X-Received: by 2002:a05:600c:5707:b0:4bb:b884:7ec6 with SMTP id 5b1f17b1804b1-4bbf101f084mr121633065e9.0.1796679417946;
        Mon, 07 Dec 2026 13:36:57 -0800 (PST)
Received: from L-022584.energy.envision.com (dynamic-077-012-155-244.77.12.pool.telefonica.de. [77.12.155.244])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06b4de3asm17951305e9.0.2026.12.07.13.36.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:36:57 -0800 (PST)
From: Xin Xie <xiexinet@gmail.com>
To: netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	shuah@kernel.org,
	kees@kernel.org,
	petr.wozniak@gmail.com,
	qingfang.deng@linux.dev,
	fmaurer@redhat.com,
	luka.gejak@linux.dev,
	bigeasy@linutronix.de,
	xiaoliang.yang_1@nxp.com,
	skhawaja@google.com,
	liuhangbin@gmail.com,
	stable@vger.kernel.org,
	sdf.kernel@gmail.com,
	xiexinet@gmail.com,
	lukma@denx.de,
	fmancera@suse.de,
	danishanwar@ti.com,
	syzbot+fbf74291c3b7e753b481@syzkaller.appspotmail.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-rt-devel@lists.linux.dev,
	richardcochran@gmail.com
Subject: [PATCH net v11 2/3] net: hsr: detect transmit recursion
Date: Mon,  7 Dec 2026 22:36:50 +0100
Message-ID: <20261207213652.1989-3-xiexinet@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207213652.1989-1-xiexinet@gmail.com>
References: <20261207213652.1989-1-xiexinet@gmail.com>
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

Master TX, interlink input and both supervision senders hand each frame
to the ports with the device's seqnr_lock held, so that the frames leave
in the order of their sequence numbers. If a port's transmit path leads
back into an HSR/PRP device in the same call chain, that device takes a
seqnr_lock while this one is held. The core does not catch it: the HSR
master is lltx, and one level of nesting is within the transmit
recursion limit.

syzbot reported this with an HSR device whose slave is a bridge, and
that bridge has the master of a second HSR device as a port. The first
device sends its supervision frames with its seqnr_lock held; the
bridge floods them to the second master, whose hsr_dev_xmit() takes
the seqnr_lock of that device. Lockdep reports recursive locking of the
same lock class; the two devices do not deadlock:

  WARNING: possible recursive locking detected
  ...
   hsr_dev_xmit+0x18a/0x210 net/hsr/hsr_device.c:234
   ...
   br_dev_xmit+0x1202/0x1b40
   ...
   hsr_forward_skb+0x171c/0x2ac0 net/hsr/hsr_forward.c:728
   send_hsr_supervision_frame+0x63b/0xcc0 net/hsr/hsr_device.c:351
   hsr_announce+0x1f8/0x3a0 net/hsr/hsr_device.c:408

When the frame comes back into the same device, for example through a
tc redirect from a port's egress to the master, the same lock is taken
again and the CPU deadlocks.

Mark the locked section in the per-CPU struct netdev_xmit, per task on
PREEMPT_RT, as the core does for its transmit recursion counter, and
take seqnr_lock only while the mark is clear. The mark is read and set
with bottom halves disabled. A frame that arrives while it is set is
dropped, counted once on its entry device and reported with a
rate-limited message; userspace can set this up, so there is no WARN.
LAN A/B input takes no lock and is not affected.

The mark is shared by all HSR/PRP devices. While one device is in its
locked section, any frame arriving at the master TX or interlink input
of an HSR/PRP device in the same call chain is dropped, whatever
produced it, for example a frame queued earlier on a qdisc of a second
master and dequeued in that chain.

Reported-by: syzbot+fbf74291c3b7e753b481@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=fbf74291c3b7e753b481
Fixes: 06afd2c31d33 ("hsr: Synchronize sending frames to have always incremented outgoing seq nr.")
Fixes: 430d67bdcb04 ("net: hsr: Use the seqnr lock for frames received via interlink port.")
Suggested-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Xin Xie <xiexinet@gmail.com>
---
Integration with net-next: Sebastian's pending series "hsr: Allow to
send packets on specific port and pass the timestamp" (v14) keeps
seqnr_lock in hsr_dev_xmit() and in the interlink path of
hsr_handle_frame(); with the previous patch's resolution both call
hsr_forward_input() instead, so this patch has no lock to replace
there. With both series:
- in the two supervision senders, keep his four-argument
  hsr_forward_skb() calls between hsr_seqnr_lock() and
  hsr_seqnr_unlock();
- in hsr_forward_frame(), pass req_tx_port and has_hsr_header to
  hsr_forward_skb() on both paths.
Checked: on net-next a16891a6c2f7 with his v14 applied, this series with
the resolution builds without warnings, and on a lockdep kernel
hsr_ptp.sh, the two tests of patch 3 and the existing hsr selftests
pass.

 include/linux/netdevice_xmit.h |  3 ++
 net/hsr/hsr_device.c           | 18 ++++---
 net/hsr/hsr_forward.c          | 87 +++++++++++++++++++++++++++-------
 net/hsr/hsr_forward.h          |  3 ++
 4 files changed, 88 insertions(+), 23 deletions(-)

diff --git a/include/linux/netdevice_xmit.h b/include/linux/netdevice_xmit.h
index 286ae5a6101e..dbfbf5260e51 100644
--- a/include/linux/netdevice_xmit.h
+++ b/include/linux/netdevice_xmit.h
@@ -21,6 +21,9 @@ struct netdev_xmit {
 #if IS_ENABLED(CONFIG_NETFILTER)
 	u8 nf_xmit_skb_recursion;
 #endif
+#if IS_ENABLED(CONFIG_HSR)
+	u8 hsr_xmit_busy;
+#endif
 };
 
 #endif
diff --git a/net/hsr/hsr_device.c b/net/hsr/hsr_device.c
index 2521a72280ac..a3c53ef0fc7c 100644
--- a/net/hsr/hsr_device.c
+++ b/net/hsr/hsr_device.c
@@ -325,7 +325,10 @@ static void send_hsr_supervision_frame(struct hsr_port *port,
 	set_hsr_stag_HSR_ver(hsr_stag, hsr->prot_version);
 
 	/* From HSRv1 on we have separate supervision sequence numbers. */
-	spin_lock_bh(&hsr->seqnr_lock);
+	if (!hsr_seqnr_lock(hsr)) {
+		hsr_drop_nested(skb, port);
+		return;
+	}
 	if (hsr->prot_version > 0) {
 		hsr_stag->sequence_nr = htons(hsr->sup_sequence_nr);
 		hsr->sup_sequence_nr++;
@@ -355,12 +358,12 @@ static void send_hsr_supervision_frame(struct hsr_port *port,
 	}
 
 	if (skb_put_padto(skb, ETH_ZLEN)) {
-		spin_unlock_bh(&hsr->seqnr_lock);
+		hsr_seqnr_unlock(hsr);
 		return;
 	}
 
 	hsr_forward_skb(skb, port);
-	spin_unlock_bh(&hsr->seqnr_lock);
+	hsr_seqnr_unlock(hsr);
 	return;
 }
 
@@ -396,7 +399,10 @@ static void send_prp_supervision_frame(struct hsr_port *master,
 	set_hsr_stag_HSR_ver(hsr_stag, (hsr->prot_version ? 1 : 0));
 
 	/* From HSRv1 on we have separate supervision sequence numbers. */
-	spin_lock_bh(&hsr->seqnr_lock);
+	if (!hsr_seqnr_lock(hsr)) {
+		hsr_drop_nested(skb, master);
+		return;
+	}
 	hsr_stag->sequence_nr = htons(hsr->sup_sequence_nr);
 	hsr->sup_sequence_nr++;
 	hsr_stag->tlv.HSR_TLV_type = PRP_TLV_LIFE_CHECK_DD;
@@ -423,12 +429,12 @@ static void send_prp_supervision_frame(struct hsr_port *master,
 	}
 
 	if (skb_put_padto(skb, ETH_ZLEN)) {
-		spin_unlock_bh(&hsr->seqnr_lock);
+		hsr_seqnr_unlock(hsr);
 		return;
 	}
 
 	hsr_forward_skb(skb, master);
-	spin_unlock_bh(&hsr->seqnr_lock);
+	hsr_seqnr_unlock(hsr);
 }
 
 /* Announce (supervision frame) timer function
diff --git a/net/hsr/hsr_forward.c b/net/hsr/hsr_forward.c
index de820b8e2100..2860fb7fcc2e 100644
--- a/net/hsr/hsr_forward.c
+++ b/net/hsr/hsr_forward.c
@@ -798,6 +798,64 @@ void hsr_forward_skb(struct sk_buff *skb, struct hsr_port *port)
 	kfree_skb(skb);
 }
 
+/* One count per dropped input on its entry device. */
+static void hsr_entry_drop_stat(struct hsr_port *port)
+{
+	if (port->type == HSR_PT_MASTER)
+		dev_core_stats_tx_dropped_inc(port->dev);
+	else
+		dev_core_stats_rx_dropped_inc(port->dev);
+}
+
+/* seqnr_lock is held while a numbered frame is handed to the ports.
+ * A port's transmit path can lead back into an HSR/PRP device in the
+ * same call chain, for example through a tc redirect. That device
+ * would take a seqnr_lock under this one: its own again, or a second
+ * device's in an order another CPU may take the other way round. Mark
+ * the section per CPU, per task on PREEMPT_RT, and never enter it
+ * twice.
+ */
+static u8 *hsr_xmit_busy(void)
+{
+#ifdef CONFIG_PREEMPT_RT
+	return &current->net_xmit.hsr_xmit_busy;
+#else
+	return this_cpu_ptr(&softnet_data.xmit.hsr_xmit_busy);
+#endif
+}
+
+/* Returns false, without the lock, when called from inside the section. */
+bool hsr_seqnr_lock(struct hsr_priv *hsr)
+{
+	u8 *busy;
+
+	local_bh_disable();
+	busy = hsr_xmit_busy();
+	if (unlikely(*busy)) {
+		local_bh_enable();
+		return false;
+	}
+	*busy = 1;
+	spin_lock(&hsr->seqnr_lock);
+	return true;
+}
+
+void hsr_seqnr_unlock(struct hsr_priv *hsr)
+{
+	spin_unlock(&hsr->seqnr_lock);
+	*hsr_xmit_busy() = 0;
+	local_bh_enable();
+}
+
+/* Free a frame refused by hsr_seqnr_lock(); one count on its entry device. */
+void hsr_drop_nested(struct sk_buff *skb, struct hsr_port *port)
+{
+	net_warn_ratelimited("%s: frame re-entered HSR/PRP transmit, dropped\n",
+			     netdev_name(port->dev));
+	hsr_entry_drop_stat(port);
+	kfree_skb(skb);
+}
+
 /* Master TX and interlink RX are numbered locally: number and submit
  * one frame at a time under seqnr_lock, as before. LAN A/B input
  * is not numbered here and needs no lock.
@@ -805,23 +863,18 @@ void hsr_forward_skb(struct sk_buff *skb, struct hsr_port *port)
 static void hsr_forward_frame(struct sk_buff *skb, struct hsr_port *port)
 {
 	struct hsr_priv *hsr = port->hsr;
-	bool numbered = port->type == HSR_PT_MASTER ||
-			port->type == HSR_PT_INTERLINK;
 
-	if (numbered)
-		spin_lock_bh(&hsr->seqnr_lock);
-	hsr_forward_skb(skb, port);
-	if (numbered)
-		spin_unlock_bh(&hsr->seqnr_lock);
-}
+	if (port->type != HSR_PT_MASTER && port->type != HSR_PT_INTERLINK) {
+		hsr_forward_skb(skb, port);
+		return;
+	}
 
-/* One count per rejected GSO input on its entry device. */
-static void hsr_gso_drop_stat(struct hsr_port *port)
-{
-	if (port->type == HSR_PT_MASTER)
-		dev_core_stats_tx_dropped_inc(port->dev);
-	else
-		dev_core_stats_rx_dropped_inc(port->dev);
+	if (!hsr_seqnr_lock(hsr)) {
+		hsr_drop_nested(skb, port);
+		return;
+	}
+	hsr_forward_skb(skb, port);
+	hsr_seqnr_unlock(hsr);
 }
 
 /* Return the inner EtherType using the core's bounded 802.1Q/802.1AD
@@ -931,7 +984,7 @@ void hsr_forward_input(struct sk_buff *skb, struct hsr_port *port)
 	 */
 	skb = skb_share_check(skb, GFP_ATOMIC);
 	if (!skb) {
-		hsr_gso_drop_stat(port);
+		hsr_entry_drop_stat(port);
 		return;
 	}
 	if (skb_cow_head(skb, 0))
@@ -953,6 +1006,6 @@ void hsr_forward_input(struct sk_buff *skb, struct hsr_port *port)
 	return;
 
 drop:
-	hsr_gso_drop_stat(port);
+	hsr_entry_drop_stat(port);
 	kfree_skb(skb);
 }
diff --git a/net/hsr/hsr_forward.h b/net/hsr/hsr_forward.h
index ec08c4330259..a7f041eea60a 100644
--- a/net/hsr/hsr_forward.h
+++ b/net/hsr/hsr_forward.h
@@ -15,6 +15,9 @@
 
 void hsr_forward_skb(struct sk_buff *skb, struct hsr_port *port);
 void hsr_forward_input(struct sk_buff *skb, struct hsr_port *port);
+bool hsr_seqnr_lock(struct hsr_priv *hsr);
+void hsr_seqnr_unlock(struct hsr_priv *hsr);
+void hsr_drop_nested(struct sk_buff *skb, struct hsr_port *port);
 struct sk_buff *prp_create_tagged_frame(struct hsr_frame_info *frame,
 					struct hsr_port *port);
 struct sk_buff *hsr_create_tagged_frame(struct hsr_frame_info *frame,
-- 
2.53.0

