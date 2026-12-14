Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269642;
	b=JZUY/XhP9iDIoNY/8/HO72XeoT+kUEyPRWADYdUc4YgozdE+Jz/KAKt1clM4dqlQ9I0s
	 oV0maNiuB0F/U10VbsDvfaTuu9+MPQiUpg/NCzUPF1j8wv2ua5jsPOkHr9M55AzjhK061
	 6zFW3TyY9A1wGrEbEoSMDi+7C07YaqhLFpN/h6UCGeDHQ1G55H3QH4MK+ZmYJaaG+Ip4C
	 Wcr/+jksmN9wW1t7iOD88Rd8ZUOAaqwDpIdd1ARW13Vj8e+c6VNT6CeBo3ocdY5Iry+/v
	 jXVtqBZ5FeAVjJdmBfXetIPh536yH6E9YJbjp1aLRLZ/QkgUwy7TU/gIiwD7whSjHjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q9Ihl8106v7tAuHL+DG3yt8uBWgJjPrR6ZbLG9SMIvA=;
	b=lV7q/TOtDOLimqe/bjAdqhaHzGdUsdyeYyuSkxPWC753gZ44Ay7xniva6B1vMk9eSgIS
	 OoB9MqNS+Gbgii9RkLzgRpGraAhbzSX5AKA1g/6/4RmMsVAtg15nbRzEFaUHfWf4hD2U4
	 UN1w4i99EAsmnhCrgNSKAcAqLK7QOps7W9S/IzPpFFAgrJDjEz/8DkXRi3SAWXnaR7NFm
	 V3aV2tcdxSo6ys+tnAsnR4qrc6wUpEYYPXf1r4Ju4WGmMqVffxXicN5G4t4hKhUiJTwnj
	 /u6El6E3t+7BlOlc4bzdlaUG6rH7K3Z3rHZOR6lWYKblulMGyi4X7igk7P1iGnuIpxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=r9JNBdrX;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E32A9606A329
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 17:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E32A9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=r9JNBdrX
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-921e7e4b493so51679696d6.1
        for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 09:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797269641; x=1797874441; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q9Ihl8106v7tAuHL+DG3yt8uBWgJjPrR6ZbLG9SMIvA=;
        b=r9JNBdrXNoEZEUBmmNWJOslGE6oUZgKNpAANaeilLqhua5At6q7qIw6YYelqAJrdKP
         DeOYioOGKb+bd103FFN8rUU9QnpliQVeE14+A84S4fdomAtZso8IkqstfwY6HdE0I8xS
         FGlAZhjfzrwS3e+9yncHsATGZpHnf8VR9u2QE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269641; x=1797874441;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q9Ihl8106v7tAuHL+DG3yt8uBWgJjPrR6ZbLG9SMIvA=;
        b=cahwmZ//ACv8iW9sLL/CngWkfFacHn1/iWc/bCufJqS5YsZYpdgAndnrhx/BPL4cJs
         N+729WqpNvMxi8V7EU0s4Gd8DjqLmxQ7RAV8/+sde5N9+T1Bre2S5tjlnABcrKDQkGOx
         8H9JlYGyEkLj3fWG6QjCm63LGwUKgTYD9FQLieJi+EqF0YXCHCJLhijryx3+pi5Axikk
         UNHD/49JY8I1xiAq2eN9LpubA7RLn3kKxvICCjSdc5DgP29I/WR1O/VKWGnAG2UDStkg
         sNr0xb0c0+9VzdLE2t3xMMqxuADtWdgL+mN+A4rx4cXEIWrC3/797oUEAVL7l8UYZhcn
         aCYg==
X-Forwarded-Encrypted: i=1; AL+hErHxVOKdKPi7iigaP+fEzUQBvbd0G9D4heuE372VVlpL+mamnOtoXZiVpUcrzhs3yexA6H0QlPEmqibECAR6bA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGj5Gw1lVjkvET64q6qvtRUDHvg8KqFygwfNuhOmWppT47b4joS
	g57lRZ6lJw9ad8gqhGa3q2H+wC11IkyOzqugc+w/MwBuwgR2vhFDPSh463Mpw5tseQ==
X-Gm-Gg: AZFdTZdxediDUnXIVs8jIXY3/SVtMBIaH9dAOY0mhdzgG3GCqmLkltUD2gnuFqfvxUv
	+Wi6cddy67kPlyOfssxaps9VFMaN0bkDuOKhYoJdpDBGYALhsQA9ol4+xcptKmD+h9BU6lSRpzh
	GmfRmHaQ4weNds30HjRrMF9olOvs10IPWJvX+0RQVZAGeWJIiMGGAlAJMQXWa7B/QhjNh1RLpBr
	YUKe9yoDO0nO/YLZmptz+9gHBhJXUh5PG2HQyJ4GyxAFnz/WIzv4DWAtJoZjmtvQHQc6yDn0Rko
	6KV1Cqg8TQWGOUhJa3yes2u4OGYpo/7AmSrEbiK017kjSkmn2KfdYPrBj4Yjj0CNgGU8ts0luIU
	0zxHj2F6qMkmdcicnyxKy4pqwOtN8jkzLMaAUokkkFqg4jkC2WGVysxjxsszzvSCQvt0/smsBaC
	+Y3VVoZNpC0u7RaWiWk7d/N0HJE9V81pfOS7PXBP+I5RVV0OWqqTP2sWcyRXAjycd0O61mXeyz6
	/gJJyV3dtlzKYL0nV2rrnYVLiH9DIV1tyn/pIz0H1YPeCrBgEC5SF6eZrIvGoELYrPSlWaND094
	PWxQvXrr9zoDskkZQ+gV6g83pc0sVlPumrtBV/tlQEDON8XXMxNAXlQz2yTmbHHOCk4JbwZs3re
	0ZYOldk0qjlueFe9HqBYdiJ8NqeXRom5Ig3r87/I5oeopRmUkpS/N++Z3blJqaaJc4BeyMDy2pI
	Sa
X-Received: by 2002:a05:6214:27ec:b0:920:ee20:af2f with SMTP id 6a1803df08f44-923fbf319camr147848586d6.6.1797269640780;
        Mon, 14 Dec 2026 09:34:00 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407c9fceasm39924416d6.42.2026.12.14.09.33.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:34:00 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	stable@vger.kernel.org,
	Victor Nogueira <victor@mojatatu.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net v3] net/sched: sch_frag: keep the fragment state off the per-CPU lock
Date: Mon, 14 Dec 2026 12:33:14 -0500
Message-ID: <QDISC-R0QC.v3.r0.20261214121019-1@mojatatu.com>
X-Mailer: git-send-email 2.43.0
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

This is a followup of commit 975b5b067f52 ("ipv6: sr: restore network
header before routing and forwarding") as reported by Sashiko. That change
fixed the negative L2 length that could reach sch_fragment(); this patch
addresses a separate pre-existing bug in the same fragment path.

The issue:
sch_fragment() stores the per-packet fragment state in one per-CPU
sch_frag_data and protects it with a per-CPU local_lock_nested_bh() held
across ip_do_fragment()/ip6_fragment(). Their sch_frag_xmit() callback
calls data->xmit(), which is dev_queue_xmit() for a cascaded act_mirred
redirect and can re-enter TC egress on the same CPU:

- the same task re-enters and, on PREEMPT_RT, takes the same spinlock
  again: a self-deadlock (a recursive-locking report on non-RT);
- another task that reaches sch_fragment() on that CPU waits for the lock,
  which can already hold the redirect target's qdisc root_lock, while the
  first task waits for that same root_lock inside dev_queue_xmit();
- on non-RT the nested call overwrites the shared state, so the outer
  fragment loop resumes with the inner call's dst, cb and L2 header.

The Fix:
Keep the state with the skb: sch_fragment() puts a sch_frag_state on its
own stack, installs its embedded dst as the fake dst the fragment loop
already uses, and sch_frag_xmit() recovers it from skb_dst() with
container_of().  Nothing is shared, so re-entry and another task on the
same CPU both work, and no lock is held across dev_queue_xmit().

Some context:
The fake dst has always been per call; only the bookkeeping attached to it
was per CPU.  The scratch and the re-entry path came with the fragment
support, so they predate the anchor; the nested-BH locking change turns the
re-entry into the recursive-lock report and the RT deadlock, and is where
the root_lock inversion enters.

Conditions to recreate the bug:
  # Minimum privilege: CAP_NET_ADMIN in a user-owned network namespace,
  #   e.g. via `unshare -Urn`; nothing outside that namespace is required.
  # Build with CONFIG_DEBUG_LOCK_ALLOC=y for the recursive-lock splat;
  # on PREEMPT_RT the same recursion is a hard self-deadlock instead.
  ip link add vetha type veth peer name vethb
  ip link add vethc type veth peer name vethd
  ip link add vethe type veth peer name vethf
  for i in a b c d e f; do ip link set veth$i up; done

  # outer: reassemble the fragments on ingress, then redirect to vethc
  tc qdisc add dev vetha clsact
  tc filter add dev vetha ingress matchall action ct zone 1 \
      action mirred egress redirect dev vethc

  # inner: the refragmented egress re-enters sch_fragment() on the same
  # CPU while the outer call still holds the per-CPU lock
  tc qdisc add dev vethc clsact
  tc filter add dev vethc egress matchall action ct zone 2 \
      action mirred egress redirect dev vethe

  # then send a multi-fragment IPv6/UDP datagram out vethb (the zone-1
  #   ct reassembly sets cb.mru so the redirect enters sch_fragment()).

Fixes: 20d677d389e7 ("net/sched: Use nested-BH locking for sch_frag_data_storage")
Reported-by: Sashiko (gemini) <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260827092345.2301937-1-fouriezhang@tencent.com
Reported-by: Sashiko (nipa) <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-R0QC.v2.r0.20261210030600-1%40mojatatu.com
Link: https://lore.kernel.org/netdev/20260827092345.2301937-1-fouriezhang@tencent.com/
Link: https://lore.kernel.org/netdev/179724002276.3136.13136276041353052247@kernel.org/
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Cc: stable@vger.kernel.org
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>

---
v3:
- Keep the fragment state with the skb's fake dst instead of on the CPU:
  no per-CPU scratch and no lock held across dev_queue_xmit(), so the same
  task, another task on the same CPU, and the qdisc root_lock ordering are
  all safe. Considered comments from Sashiko (gemini and nipa) on the
  previous postings.
---
 net/sched/sch_frag.c | 112 ++++++++++++++++++++++---------------------
 1 file changed, 57 insertions(+), 55 deletions(-)

diff --git a/net/sched/sch_frag.c b/net/sched/sch_frag.c
index 75ee52750919..d4ce1e4961e3 100644
--- a/net/sched/sch_frag.c
+++ b/net/sched/sch_frag.c
@@ -8,68 +8,77 @@
 #include <net/ip6_fib.h>
 #include <net/ip6_route.h>
 
-struct sch_frag_data {
-	unsigned long dst;
+/* The state is embedded with the fake dst installed on the skb, so
+ * sch_frag_xmit() can recover it from skb_dst().  The dst sits in a full
+ * rtable or rt6_info because the fragment code casts it to one; dst_entry is
+ * first in both, and the union is the first member.
+ */
+struct sch_frag_state {
+	union {
+		struct rt6_info rt6;
+		struct rtable rt;
+	} u;
+	int (*xmit)(struct sk_buff *skb);
+	u8 l2_data[VLAN_ETH_HLEN];
 	struct qdisc_skb_cb cb;
+	unsigned long orig_dst;
 	__be16 inner_protocol;
-	u16 vlan_tci;
-	__be16 vlan_proto;
 	unsigned int l2_len;
-	u8 l2_data[VLAN_ETH_HLEN];
-	int (*xmit)(struct sk_buff *skb);
-	local_lock_t bh_lock;
+	__be16 vlan_proto;
+	u16 vlan_tci;
 };
 
-static DEFINE_PER_CPU(struct sch_frag_data, sch_frag_data_storage) = {
-	.bh_lock = INIT_LOCAL_LOCK(bh_lock),
-};
+/* sch_frag_xmit() recovers the state from skb_dst(), so the dst must be the
+ * first byte of either embedded route.
+ */
+static_assert(offsetof(struct rt6_info, dst) == 0);
+static_assert(offsetof(struct rtable, dst) == 0);
 
 static int sch_frag_xmit(struct net *net, struct sock *sk, struct sk_buff *skb)
 {
-	struct sch_frag_data *data = this_cpu_ptr(&sch_frag_data_storage);
+	struct sch_frag_state *st = container_of((void *)skb_dst(skb),
+						 struct sch_frag_state, u);
 
-	lockdep_assert_held(&data->bh_lock);
-	if (skb_cow_head(skb, data->l2_len) < 0) {
+	if (skb_cow_head(skb, st->l2_len) < 0) {
 		kfree_skb(skb);
 		return -ENOMEM;
 	}
 
-	__skb_dst_copy(skb, data->dst);
-	*qdisc_skb_cb(skb) = data->cb;
-	skb->inner_protocol = data->inner_protocol;
-	if (data->vlan_tci & VLAN_CFI_MASK)
-		__vlan_hwaccel_put_tag(skb, data->vlan_proto,
-				       data->vlan_tci & ~VLAN_CFI_MASK);
+	__skb_dst_copy(skb, st->orig_dst);
+	*qdisc_skb_cb(skb) = st->cb;
+	skb->inner_protocol = st->inner_protocol;
+	if (st->vlan_tci & VLAN_CFI_MASK)
+		__vlan_hwaccel_put_tag(skb, st->vlan_proto,
+				       st->vlan_tci & ~VLAN_CFI_MASK);
 	else
 		__vlan_hwaccel_clear_tag(skb);
 
 	/* Reconstruct the MAC header.  */
-	skb_push(skb, data->l2_len);
-	memcpy(skb->data, &data->l2_data, data->l2_len);
-	skb_postpush_rcsum(skb, skb->data, data->l2_len);
+	skb_push(skb, st->l2_len);
+	memcpy(skb->data, &st->l2_data, st->l2_len);
+	skb_postpush_rcsum(skb, skb->data, st->l2_len);
 	skb_reset_mac_header(skb);
 
-	return data->xmit(skb);
+	return st->xmit(skb);
 }
 
 static void sch_frag_prepare_frag(struct sk_buff *skb,
+				  struct sch_frag_state *st,
 				  int (*xmit)(struct sk_buff *skb))
 {
 	unsigned int hlen = skb_network_offset(skb);
-	struct sch_frag_data *data;
 
-	data = this_cpu_ptr(&sch_frag_data_storage);
-	data->dst = skb->_skb_refdst;
-	data->cb = *qdisc_skb_cb(skb);
-	data->xmit = xmit;
-	data->inner_protocol = skb->inner_protocol;
+	st->orig_dst = skb->_skb_refdst;
+	st->cb = *qdisc_skb_cb(skb);
+	st->xmit = xmit;
+	st->inner_protocol = skb->inner_protocol;
 	if (skb_vlan_tag_present(skb))
-		data->vlan_tci = skb_vlan_tag_get(skb) | VLAN_CFI_MASK;
+		st->vlan_tci = skb_vlan_tag_get(skb) | VLAN_CFI_MASK;
 	else
-		data->vlan_tci = 0;
-	data->vlan_proto = skb->vlan_proto;
-	data->l2_len = hlen;
-	memcpy(&data->l2_data, skb->data, hlen);
+		st->vlan_tci = 0;
+	st->vlan_proto = skb->vlan_proto;
+	st->l2_len = hlen;
+	memcpy(&st->l2_data, skb->data, hlen);
 
 	memset(IPCB(skb), 0, sizeof(struct inet_skb_parm));
 	skb_pull(skb, hlen);
@@ -97,40 +106,33 @@ static int sch_fragment(struct net *net, struct sk_buff *skb,
 	}
 
 	if (skb_protocol(skb, true) == htons(ETH_P_IP)) {
-		struct rtable sch_frag_rt = { 0 };
-		unsigned long orig_dst;
+		struct sch_frag_state st = { };
+		struct dst_entry *dst = &st.u.rt.dst;
 
-		local_lock_nested_bh(&sch_frag_data_storage.bh_lock);
-		sch_frag_prepare_frag(skb, xmit);
-		dst_init(&sch_frag_rt.dst, &sch_frag_dst_ops, NULL,
+		sch_frag_prepare_frag(skb, &st, xmit);
+		dst_init(dst, &sch_frag_dst_ops, NULL,
 			 DST_OBSOLETE_NONE, DST_NOCOUNT);
-		sch_frag_rt.dst.dev = skb->dev;
+		dst->dev = skb->dev;
 
-		orig_dst = skb->_skb_refdst;
-		skb_dst_set_noref(skb, &sch_frag_rt.dst);
+		skb_dst_set_noref(skb, dst);
 		IPCB(skb)->frag_max_size = mru;
 
 		ret = ip_do_fragment(net, skb->sk, skb, sch_frag_xmit);
-		local_unlock_nested_bh(&sch_frag_data_storage.bh_lock);
-		refdst_drop(orig_dst);
+		refdst_drop(st.orig_dst);
 	} else if (skb_protocol(skb, true) == htons(ETH_P_IPV6)) {
-		unsigned long orig_dst;
-		struct rt6_info sch_frag_rt;
+		struct sch_frag_state st = { };
+		struct dst_entry *dst = &st.u.rt6.dst;
 
-		local_lock_nested_bh(&sch_frag_data_storage.bh_lock);
-		sch_frag_prepare_frag(skb, xmit);
-		memset(&sch_frag_rt, 0, sizeof(sch_frag_rt));
-		dst_init(&sch_frag_rt.dst, &sch_frag_dst_ops, NULL,
+		sch_frag_prepare_frag(skb, &st, xmit);
+		dst_init(dst, &sch_frag_dst_ops, NULL,
 			 DST_OBSOLETE_NONE, DST_NOCOUNT);
-		sch_frag_rt.dst.dev = skb->dev;
+		dst->dev = skb->dev;
 
-		orig_dst = skb->_skb_refdst;
-		skb_dst_set_noref(skb, &sch_frag_rt.dst);
+		skb_dst_set_noref(skb, dst);
 		IP6CB(skb)->frag_max_size = mru;
 
 		ret = ip6_fragment(net, skb->sk, skb, sch_frag_xmit);
-		local_unlock_nested_bh(&sch_frag_data_storage.bh_lock);
-		refdst_drop(orig_dst);
+		refdst_drop(st.orig_dst);
 	} else {
 		net_warn_ratelimited("Fail frag %s: eth=%x, MRU=%d, MTU=%d\n",
 				     netdev_name(skb->dev),
-- 
2.43.0

