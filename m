Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008806;
	b=lBliIYXHuJUHFkAJtjp/HoYU6R+bBXuas0mGM0doZaksaxnuzOp9Gedv/N9IUkqtTRs/
	 Mc0PgHS8fu/T7IQE3Zze9I2OUtWH6a8LrBm+3fA0SPZ54NGpjrl/2ZJZ7cXjJ0tAUVd2P
	 JloPgofRAmuFIfA5s3/APESeprUzMPm7+cj/1WeDlNfBwNef1vjHWvhw7eqaKZEq10aej
	 N/yUHshHmdLdRHQJp9XlfoKx6pl7EWD88KX+nlQ1V/0MOergSlM7aQjYTTtY/13WOOfYG
	 a51oa+OOlZDbwsEe+VpZT9HgdM+E0wmwq4kglMA+tGMwltUivFOS1DskZD0tksVJtIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008806;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:From:Date:Subject:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d5av3iapS4gb4A9op/x/ZhUjkWshRiEgbD5j05zcQNo=;
	b=WPKB1FyeNTbiCszgkE6os4C+/NlnDJdGKYid216Zph3iRgqDaqCsvN/Z+q0GziuxgRNi
	 3zXiKX7GVuQ3CZW7FbP3I6ghGF3xdJh+2Os5ZNYuBkE2pvyn2zJj/YhMJyX2psbPpnsOU
	 ztXQWG0CR3Z64t43CKV7DJQ41572FHcZNZdx0Dj3uCrN4eEn65ruFiteO24yuPdFsic4j
	 xRLya18vz2GbzU1wvVuqBL0SyEK7sjQOJ7z6ZVFquf5K3qnkjFVS7e7R1Nw6ArSQlTfHw
	 +3ea61mZjgGUh6AXRQ2jDKevG0V1IzxP/lReeCiLSrukTqf6+OPb+hjWR3h3FDcQVHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RvCL9LrW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFCA0606AEAC;
	Fri, 11 Dec 2026 17:06:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RvCL9LrW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797008806;
	b=lh3D65/1ZvWMg2a0yw3oAIttsK9pySDuLlQ85cZ+qtnyyFdSRe2WKGaYYgLTYNe7QosY
	 NGfIEglVqGyj7W0tRDaljdg7AxDhg9M18rlurc5mcPH4KcoTW7/CjGBUyo6wnPn7tVb3n
	 eYtslLnjpNb9NL5dxCRVWYHmrmYTX66ai+qCw2Mi+SHN3/edawsIO19JlWPd/sZCkCqAy
	 yjF8ufMG8ZWedNaKBcWc1PRWPV9OKk5/HJrcnXRGMX8JfsbKJXk2SxtyR6Mw0dDMbQ5He
	 ak/J/0R2Xrr24Q+w7Xgade8/tqZKWCIQRWcqrX8hbjYItx3Mv2FR8ZbKPC+KjkkVHNw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797008806;
	h=DKIM-Signature:Received:MIME-Version:Content-Type:Message-Id:
	 X-B4-Tracking:X-Change-ID:From:Date:Subject:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d5av3iapS4gb4A9op/x/ZhUjkWshRiEgbD5j05zcQNo=;
	b=gsTYJcAsd8Iqjw2/Nh26ZaGdEj6QXrDsQlkfU99PSDW28/DriymHi5+4d0Yy4LXLqJRi
	 3AxcYytGvHOOnXwnMi3O+oY20OlyRKh4SfRT9J46ryIZ4SD9008G1+DxbOCCe7mSV9Lzn
	 IZeS/DIZs27SLA9otOgO+PjaBr5N3RPnfPyJvGpyCqej2nnALi6D8jRFMp4aEIMbzhlJF
	 7L7q8ExPrUclTgs9kMZQjKXzOodoQ7hrwcJ/Av45+Og8+7ablDH273b4vbswKHy1a8LqZ
	 SsvbEoWHvyVjoaWvWLkgt5PjsbgpSGLc/p1/hKvMl7Xb9D86jR2scNARcDQKTfbVSEg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D601F1F01562;
	Fri, 11 Dec 2026 17:06:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008806;
	bh=d5av3iapS4gb4A9op/x/ZhUjkWshRiEgbD5j05zcQNo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=RvCL9LrWR2W+/S6EQqDta1W9LpHxqZooYgEgrpTwSV+xLitaofj7puBpYL8yHYRR1
	 8yKFwdx91bDji1LlypuCCligBJjhd9w6Xl2IMl1OLVwqeWC6J7EOqgv8tdWFCFsLPj
	 E/JTGxmTEWvSSrOoT2ChzJkmgmr+ArRRdQT0ebOjrJIqtRPO1eqSnlv/+2Mvr32kvF
	 IddnfM5tonfgykK4+QgjvBlxtkEEbDU6tntRnbYddlZ4hYi7JXHt1243SiO9gr8bB1
	 eFgv0y6eX58t3CKrc54UlQwKIlYU5bC0aiJ1PW1cOWrtY73tkMRiOTBt+CH6gg7D0U
	 NFPMMN4PmRu4w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 66F2D52919;
	Fri, 11 Dec 2026 17:06:45 +0000 (UTC)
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
Message-Id: <20261211-ipv6-rthdr-bound-v4-1-fe0e0d233aff@certik.com>
X-B4-Tracking: v=1; b=H4sIAFUsHGsC/yWMywrCMBBFf6XM2oE01GD9FXGRx2giMimZtAil/
 26iy3O49+wgVBIJXIcdCm1JUuYG02kAHy0/CVNoDFppM+pxxLRsBkuNoaDLKwekizpro808Twr
 abSn0SJ9f8gZMFe5/Kat7ka891mfOCqErln3sSohDzfmN3cNxfAGphOXdmQAAAA==
X-Change-ID: 20261211-ipv6-rthdr-bound-e80526269940
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 11 Dec 2026 17:00:05 +0000
Subject: [PATCH net v4] ipv6: bound routing header recursion
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net, 
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
 horms@kernel.org, david.lebrun@uclouvain.be, alex.aring@gmail.com, 
 andrea.mayer@uniroma2.it, rostedt@goodmis.org, bigeasy@linutronix.de, 
 clrkwllms@kernel.org, linux-kernel@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797008470; l=5173;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=XhWKApLeuofyIJLRm4aiHRbUCYDgB6ZP/2+zXSSsc4I=;
 b=MSKpLrkIdpDpjTHxZSL2Rafo7eHPrgCi2b3hgaI/eY3GYjj+WwCW3/qmYGabY3qelGsTtStf3
 1spYHqeGh84Ak7o7sFhOP31sOgq4eqZqS+yX26jZb/TpkOHYiI8On/O
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com
Content-Transfer-Encoding: 7bit

From: Dickson Wu <dickson.wu@certik.com>

The SRH and RPL receivers call dst_input() after looking up each next
segment. RTM_NEWROUTE RTN_ANYCAST and SIOCADDRT RTN_LOCAL or RTN_ANYCAST
routes can select ip6_input() without setting RTF_LOCAL or RTF_ANYCAST,
leaving a non-loopback, non-VRF dst device. Proxy NDP can also re-enter
ip6_input() from ip6_forward() before decrementing Hop Limit. A
127-segment routing header can overflow the kernel stack on these paths,
including when CONFIG_NET_VRF is disabled.

Seg6local End routes enter lwtunnel_input(), which already uses
dev_xmit_recursion() to bound nesting. Alternating End and VRF-local
segments followed by VRF-local segments can stack a separate routing
header counter on top of that limit.

Bound every non-loopback dst_input() handoff from the SRH and RPL
receivers with the existing dev_xmit_recursion() budget. It is per-CPU
in normal softirq processing and per-task on PREEMPT_RT. Keep
dst_input() so LOCAL_IN still sees each processed segment. Account for
limit drops as input discards and report RECURSION_LIMIT.

A reproducer is available on request.

Fixes: 1ababeba4a21 ("ipv6: implement dataplane support for rthdr type 4 (Segment Routing Header)")
Fixes: 8610c7c6e3bd ("net: ipv6: add support for rpl sr exthdr")
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Changes in v4:
- Cover non-loopback SRH/RPL route and proxy re-entry, as found by the
  Sashiko automated review of v2 and confirmed against v3.
- Share dev_xmit_recursion() with seg6local input and remove the task_struct
  field, as the Sashiko automated review suggested.
- v3: https://lore.kernel.org/r/20261210-ipv6-rthdr-vrf-v3-1-25e3545c9894@certik.com

Changes in v3:
- Read dst->input with READ_ONCE(), as noted by the AI reviewer.
- Correct peer reachability to require the matching sysctl on all and
  the VRF master, as noted by the AI reviewer.
- v2: https://lore.kernel.org/r/20261209-ipv6-srh-vrf-v2b-v2-1-c3d7de0a71a5@certik.com

Changes in v2:
- Keep dst_input() for VRF-local segments, preserving the per-segment
  LOCAL_IN DROP and NFQUEUE behavior Andrea Mayer reported.
- Bound nested VRF-local re-entry with a per-task depth, so preemption
  cannot charge one task for another task's packet.
- Use a limit of four under CONFIG_KASAN and eight otherwise, following
  the transmit recursion limit's KASAN stack-budget precedent.
- Remove v1's CHECKSUM_COMPLETE change: this patch does not decrement
  Hop Limit on the VRF-local path.
- v1: https://lore.kernel.org/r/20261205-ipv6-srh-vrf2-v1-1-422e7756101c@certik.com

Andrea's RPL checksum series is now in net. It moves the RPL
segments_left update to the decompressed header and updates skb->csum
in the IFF_LOOPBACK Hop Limit block; its second patch unclones the skb
before editing it. This patch retains those changes and replaces only
the non-loopback dst_input(skb) call after that block. No RPL checksum
hunk is dropped. Net-next commit 47f89dfc930b updates the SRH
IFF_LOOPBACK Hop Limit checksum; this patch leaves that block untouched.

Tested: W=1 normal and PREEMPT_RT bzImage builds completed without
warnings. KVM base and v3 guests panicked on all eight 127-segment
non-VRF route/proxy SRH/RPL cases; v4 normal and PREEMPT_RT guests
survived them with RECURSION_LIMIT drops. Base panicked on the mixed
seg6local/VRF-local chain, while v3 and v4 survived with drops.
With CONFIG_NET_VRF=n, base and v3 panicked on 127-segment netlink
anycast SRH and RPL; v4 survived both with RECURSION_LIMIT drops.
Plain SRH and seg6local End forwarding delivered packets on both v4
configs. Earlier local/veth SRH, RPL, LOCAL_IN DROP and NFQUEUE
probes passed on v4. Final v4 guest logs have no KASAN, BUG or WARNING.

This was found and the fix prepared with AI coding tools (OpenAI Codex
agents, with review by Claude). I went over the analysis, the review
and the patch before signing off.

 net/ipv6/exthdrs.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
index 843f78d2c6..2c3516f9a1 100644
--- a/net/ipv6/exthdrs.c
+++ b/net/ipv6/exthdrs.c
@@ -368,6 +368,20 @@ static void seg6_update_csum(struct sk_buff *skb)
 			   (__be32 *)addr);
 }
 
+static void ipv6_rthdr_dst_input(struct sk_buff *skb, struct net *net,
+				 struct inet6_dev *idev)
+{
+	if (dev_xmit_recursion()) {
+		__IP6_INC_STATS(net, idev, IPSTATS_MIB_INDISCARDS);
+		kfree_skb_reason(skb, SKB_DROP_REASON_RECURSION_LIMIT);
+		return;
+	}
+
+	dev_xmit_recursion_inc();
+	dst_input(skb);
+	dev_xmit_recursion_dec();
+}
+
 static int ipv6_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 {
 	struct inet6_skb_parm *opt = IP6CB(skb);
@@ -473,7 +487,7 @@ static int ipv6_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 		goto looped_back;
 	}
 
-	dst_input(skb);
+	ipv6_rthdr_dst_input(skb, net, idev);
 
 	return -1;
 }
@@ -639,7 +653,7 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 		goto looped_back;
 	}
 
-	dst_input(skb);
+	ipv6_rthdr_dst_input(skb, net, idev);
 
 	return -1;
 }
-- 
2.43.0


