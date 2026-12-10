Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890055;
	b=2wrzGjKMnpg0El/kND2EOf7q1zf3yGCmyV3NHIlx/6hzYQl6hpkPDQjdmALr5qMsqd1k
	 oYwxtbk1ZSxncvOaeGjkDnn02wdnjHQzmCI9TcRRy5MFIVhGS/Y6Y0PPX0ZOuDOqqn7v6
	 9jIaZgW2yXc+aH+X1GJKw0WfC32bmuQFj+adgiMxJRs87DzcBAF7aWr5EP2Vfadpz0aI4
	 1Q/zDMN0hl89rep9T5aE6Blhax2Vav40RfFncc9eAleB7zn5z6BEki7sYYGapbVZrCgWZ
	 znz/1T5F45MmrnpvY3x97PTn7wepMpF16uGOTEo89atOvv6ZuwnYKYR3yCIdszSriDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BOy1v4qGiny5wec34l/tGxTVpJ6cUwqEvdld3Jsgs8U=;
	b=1hBMt9eh7onY7UyezVY4QsIZqBsu34rHRJ0LQyuBHc14/GD1SbiI8RR6lWmslPoABVfZ
	 SdCJ+OYVpgvFQklRIJtCw5YDtYFMlu3tBvWo4G4BG8UDBRgOuZ4XMoLHwXu94DIjaYWiK
	 rmQZfAKwewUXCeYEX4AbwQzMBTsSi7caS4JxX8kdaxbdMq/Lqv2Gpn3DCCywMR67uMYAB
	 gut5LZHtb7AbDrrdSc5nO3tFQ0bvzF288qDs0et6uf6sQzVI72o6Ta007yiCHeWG9dxPI
	 +Ntmhke+kw3OcrV3gIx3/hQvbRFEUSsNaZxMPAnO8KJ7sUVnXZ+jIF0o+aVWQnjAI5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=jZr9IB7T;
	arc=none smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C10606A31A
	for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 08:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4C10606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=jZr9IB7T
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7cc603a168fso548748137.3
        for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 00:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796890053; x=1797494853; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BOy1v4qGiny5wec34l/tGxTVpJ6cUwqEvdld3Jsgs8U=;
        b=jZr9IB7TEdgKZiL32W8QoqGUks/31uhRCeFPKLCAWKb+zd9CjAGMx3QgY+1ulQYGzf
         kfqlvx0iCByxGxowwqR4lM13pqreLs37iqdj2ZB0NU7nBOUPJmgiv2/5KOxO2eON6GFl
         8rRfb1QUseWNJOASQEH1dDAoTo2b0h9GVjz38=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890053; x=1797494853;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BOy1v4qGiny5wec34l/tGxTVpJ6cUwqEvdld3Jsgs8U=;
        b=k/p3OsKCmF7XDnvEiT5f4EFclruEUPA+nxxeV4DoQo6hrX+XIFXMcErq03ZqklsWfe
         gAu14WKtg0RhHp8Byfs+AKxJViflItnuH8LXbWi2fHdzZJWrKrjHtGT8FMfgeaUGUm2d
         Q9p1dR2yUjix4Y0bzPxHFpGOKT9W3zl7MdAGRLUpqJc1mhqo1fLlyEZe6vVUFiEGug6v
         tsdZ6WsK9+4nv4vue2CbY9V1SilsPHUw23OYL7qOujsmqOA+aDN4/wIpdQrJypODyf5l
         CaQvzzTyzSJiAE8OK9shssvr9BxqcmTAHsQ+zmJtj91ZaLsatFFWj049qsI/5+ZCjayl
         5H4w==
X-Forwarded-Encrypted: i=1; AL+hErH8FVoOz11jbX0nIucFqiG9oxT3ll4yFR33DfdSGAHaEAwHvOhQLCfBrgN0VXoq+26k0AYi/uL9caZ8XsnEMQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHJGALz33OWoSsalTesff9AnMwQGJpSCmTnK4YZIr55p3dfGtjK
	qsSNZXm9UQUYguS3bRRqOl+368eSVwswlS93zhTiGtLIibdZDlxtZ8K6xT/1mcxccQ==
X-Gm-Gg: AZFdTZf2DuoGUGJ1g4leTEs7WvpHOjKANAmLTXdlLbPMtx3BZbZ5yCmzrgp6Qh800VV
	V3KexCOMKPP6OMIMsM3u3rIiiih/3PcDxxf4+6UdvIpZKNkwnWLb3OrEKL/xUD4MxRhYaDKu9ZN
	j8FlwF2O6dVldY1smvpNtAmefxcRwhCVvV2gRe6njlvOKurK+VOlLr+C7Sr7u4zxx0/5FM4j3ly
	p8xlJYP8/AqUF2/G70PIyy59D/EvrKciA1J/+euPI501xUq8+KbxhBBDkhNu/qWuiyv+2G49pfr
	72LyT6ZfN0r2Ohd26DGv7D9zZGUaGcLh50bsfcxI8GmWwAxth6SYzDPzMhn3QflQe9gHMCpTd+t
	CntVWPOLlZ0QRHUIcORL+IaMUt96QZmUlCFC3BR2NumRW7EKD3Ygx7YCxCoaFlKEJ/LaL0jlowg
	ZbM0QADcVXSt1J3rBvOcSkkrvdnxJeLCV0o7+0PHeFqLMpObb+8icL/V9jTNvmDc67grGb7vGtk
	lhQIbn5dCns//cTHojJDFfLVImEgggczpz7e1g/aA411MRbn5RZ710jw4IfkAvouOdtqFrZX4GS
	pAmK0ejGJ2zXJw9jlFkmG+Sid4+BYgTD+/Syd+oznjre9+q+r3ahDUieofMOI4v21GmkAghEfug
	e47qHkRNkluskOC0oUtXGcZ2GD94PEFaXcJKg2Pz72hmUa911FuN/R7fTzQ5Q3r4j+R/tZ7j8GG
	I=
X-Received: by 2002:a05:6102:3712:b0:7db:f6c:c544 with SMTP id ada2fe7eead31-7db48ae05d7mr2342269137.4.1796890053502;
        Thu, 10 Dec 2026 00:07:33 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db484c6e67sm1858088137.6.2026.12.10.00.07.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:07:32 -0800 (PST)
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
Subject: [PATCH net v2] net/sched: sch_frag: guard against same-CPU re-entrancy
Date: Thu, 10 Dec 2026 03:06:33 -0500
Message-ID: <QDISC-R0QC.v2.r0.20261210030600-1@mojatatu.com>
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
sch_fragment() holds the per-CPU local_lock_nested_bh across
ip_do_fragment()/ip6_fragment(). Their sch_frag_xmit() callback calls
data->xmit(skb), which may re-enter TC egress (cascaded act_mirred
redirect to a qdisc that calls sch_frag_xmit_hook() again on the same
CPU). The re-entry acquires the same per-CPU lock a second time:

- on PREEMPT_RT bh_lock is a real spin_lock, so the task parks on itself;
- on non-RT the inner call overwrites the shared sch_frag_data (dst, cb,
  xmit, l2_data). The in-order path does not read it back, because the
  nested call runs on the outer's last fragment, but a call that resumed
  afterwards would fragment with the wrong state.

The control arm reports the recursion as:

 WARNING: possible recursive locking detected
 7.4.0-rc5+ #1 Not tainted
 python3/382 is trying to acquire lock:
 ffff89d2bdf450d0 (bh_lock#2){+.-.}-{3:3}, at: sch_fragment+0x288/0x560
 but task is already holding lock:
 ffff89d2bdf450d0 (bh_lock#2){+.-.}-{3:3}, at: sch_fragment+0x288/0x560

The Fix:
Record the task that owns the per-CPU state. A deeper call from that
task skips the lock it already holds and fragments on its own copy of the
state, restoring it on return, so no level reads another level's state.
A call from a different task is not the owner: it waits for the lock and
works on its own state, where a depth counter would have refused it.

Some context:
The per-CPU scratch and the re-entry path came with the fragment support,
so they predate the anchor. The nested-BH locking change is what turns the
re-entry into the report above and, on PREEMPT_RT, into a deadlock; trees
older than that carry the shared scratch but neither the report nor the
deadlock.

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
Link: https://lore.kernel.org/netdev/20260827092345.2301937-1-fouriezhang@tencent.com/
Cc: stable@vger.kernel.org
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
v2:
- Let the owner re-enter with a saved copy of the per-CPU state instead of
  dropping the nested skb; the owner test now decides the lock, not the
  skb's fate. The initial posting refused the nested call, which discarded
  a fully reassembled datagram in the cascaded act_ct + mirred flow.
  Considered comments from Sashiko (nipa) on the initial posting.
---
 net/sched/sch_frag.c | 54 ++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 49 insertions(+), 5 deletions(-)

diff --git a/net/sched/sch_frag.c b/net/sched/sch_frag.c
index 75ee52750919..31590401ecb3 100644
--- a/net/sched/sch_frag.c
+++ b/net/sched/sch_frag.c
@@ -17,6 +17,7 @@ struct sch_frag_data {
 	unsigned int l2_len;
 	u8 l2_data[VLAN_ETH_HLEN];
 	int (*xmit)(struct sk_buff *skb);
+	struct task_struct *owner;
 	local_lock_t bh_lock;
 };
 
@@ -75,6 +76,19 @@ static void sch_frag_prepare_frag(struct sk_buff *skb,
 	skb_pull(skb, hlen);
 }
 
+static void sch_frag_copy_state(struct sch_frag_data *to,
+				const struct sch_frag_data *from)
+{
+	to->dst = from->dst;
+	to->cb = from->cb;
+	to->inner_protocol = from->inner_protocol;
+	to->vlan_tci = from->vlan_tci;
+	to->vlan_proto = from->vlan_proto;
+	to->l2_len = from->l2_len;
+	memcpy(to->l2_data, from->l2_data, sizeof(to->l2_data));
+	to->xmit = from->xmit;
+}
+
 static unsigned int
 sch_frag_dst_get_mtu(const struct dst_entry *dst)
 {
@@ -98,9 +112,20 @@ static int sch_fragment(struct net *net, struct sk_buff *skb,
 
 	if (skb_protocol(skb, true) == htons(ETH_P_IP)) {
 		struct rtable sch_frag_rt = { 0 };
+		struct sch_frag_data *data;
+		struct sch_frag_data saved;
 		unsigned long orig_dst;
+		bool nested;
+
+		data = this_cpu_ptr(&sch_frag_data_storage);
+		nested = READ_ONCE(data->owner) == current;
+		if (!nested) {
+			__local_lock_nested_bh(&data->bh_lock);
+			data = this_cpu_ptr(&sch_frag_data_storage);
+			WRITE_ONCE(data->owner, current);
+		}
 
-		local_lock_nested_bh(&sch_frag_data_storage.bh_lock);
+		sch_frag_copy_state(&saved, data);
 		sch_frag_prepare_frag(skb, xmit);
 		dst_init(&sch_frag_rt.dst, &sch_frag_dst_ops, NULL,
 			 DST_OBSOLETE_NONE, DST_NOCOUNT);
@@ -111,13 +136,28 @@ static int sch_fragment(struct net *net, struct sk_buff *skb,
 		IPCB(skb)->frag_max_size = mru;
 
 		ret = ip_do_fragment(net, skb->sk, skb, sch_frag_xmit);
-		local_unlock_nested_bh(&sch_frag_data_storage.bh_lock);
+		sch_frag_copy_state(data, &saved);
+		if (!nested) {
+			WRITE_ONCE(data->owner, NULL);
+			__local_unlock_nested_bh(&data->bh_lock);
+		}
 		refdst_drop(orig_dst);
 	} else if (skb_protocol(skb, true) == htons(ETH_P_IPV6)) {
-		unsigned long orig_dst;
 		struct rt6_info sch_frag_rt;
+		struct sch_frag_data *data;
+		struct sch_frag_data saved;
+		unsigned long orig_dst;
+		bool nested;
+
+		data = this_cpu_ptr(&sch_frag_data_storage);
+		nested = READ_ONCE(data->owner) == current;
+		if (!nested) {
+			__local_lock_nested_bh(&data->bh_lock);
+			data = this_cpu_ptr(&sch_frag_data_storage);
+			WRITE_ONCE(data->owner, current);
+		}
 
-		local_lock_nested_bh(&sch_frag_data_storage.bh_lock);
+		sch_frag_copy_state(&saved, data);
 		sch_frag_prepare_frag(skb, xmit);
 		memset(&sch_frag_rt, 0, sizeof(sch_frag_rt));
 		dst_init(&sch_frag_rt.dst, &sch_frag_dst_ops, NULL,
@@ -129,7 +169,11 @@ static int sch_fragment(struct net *net, struct sk_buff *skb,
 		IP6CB(skb)->frag_max_size = mru;
 
 		ret = ip6_fragment(net, skb->sk, skb, sch_frag_xmit);
-		local_unlock_nested_bh(&sch_frag_data_storage.bh_lock);
+		sch_frag_copy_state(data, &saved);
+		if (!nested) {
+			WRITE_ONCE(data->owner, NULL);
+			__local_unlock_nested_bh(&data->bh_lock);
+		}
 		refdst_drop(orig_dst);
 	} else {
 		net_warn_ratelimited("Fail frag %s: eth=%x, MRU=%d, MTU=%d\n",
-- 
2.43.0

