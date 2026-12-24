Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798147818;
	b=3ex6L/zOaUKIuI6JZb4rpRAjk+/ul6XH9xZuc9O0SD2QzEMZ0druxumwny4KkCZiZEZC
	 YOzPVAKo9xJ4E+aQZfuSRRNWUPUd0+6NpQrKcmFVLhJ6fn6Lb7H48H7Vf9LG4kZEN+cvL
	 cVp+5nWkqjdxVwA/FWMu5ePKNzDhYzMT7GDZWqbslHMca3osXCWXFOsjRze3WobIrpdB7
	 Z+DM9dQVC/V6HV8DJ8La5b6/sSdS1bDmJwAF8C2JtkC1Po/N4TWIKV9Ef367gs5jJbNK5
	 qnmRWTrzTgque+G80KWkE0sajuZxb6M76rYhB/l2YRNxe9NGyGgi1eXaKXZXp/v7qXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798147818;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:From:Date:Subject:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iG7fSy1JYe2lxdiPCty0xDYVTVhFpc80UixjmF5myj8=;
	b=0SEh7FJ7yHf1Jg3hG3Y2n5JLf3RgUqLfXNPKWU9YhjU4ZrjG8XibFYDbDLf4VQKbPaqR
	 lc/FOcLgIQXCycuu5KeugLQCgorBeCpWusylf7/MKKRnURG5hSyPnhGMT7xZ0KLyjhJHm
	 c4KC2IpCfyQZYb9C10qX9SjFsphqv9TjZm2E9YMriZxeRSscIywnh3uEBJuPVk/r+rzjJ
	 OK4rxpTmLbndqH2opxRpxUyChxc0G426u1b6Zj8ZcRHmtL28ykRyBOmic6PCa1QUMyo9/
	 /J+zo4YGEh5mfimXSlv2wlXJR8ttdKjB+wjoN5U/oPKBKpI9X4m+vN1yCjTZJ+cRCvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MtHhw01x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E24F1606A31A;
	Thu, 24 Dec 2026 21:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MtHhw01x
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798147817;
	b=H07o9RHEC3RHObq8ujmPAO3sY52kYdNcL6nfuB1BqHdKgGgVaO9LgKsuNMdpMO/KLSNa
	 MSriUJjngRrPuFn5EdiqOg4W8oM33HzO8rY+B9orlaZBcaOxCDttfYtJV1Zqc+iGg2ffA
	 BbTI4PvdlY490KpNDBgsqlVkIl7oYmTwkZ1hm60loLCdlpkYLoou4vvSpfTdicsMC+4gu
	 fON3V/OApGHbCqF/ZCrjB6YEMq4coMT9QV1/SD6jDVFyaexwX1JTGPVMxA1PEvJDoMFz1
	 8babmi/H6WZ97vhc9PjQtx1uDLdKCJNTrAfwwiUzTtXppJgQrR7AsaLSgiZh6LFILww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798147817;
	h=DKIM-Signature:Received:MIME-Version:Content-Type:Message-Id:
	 X-B4-Tracking:X-Change-ID:From:Date:Subject:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iG7fSy1JYe2lxdiPCty0xDYVTVhFpc80UixjmF5myj8=;
	b=LFW6JiEDhBLg56T9zMovw7gVKlUIshtfLjKfH743mw/5Ii5YhdE915+KtrzsMoTm6s+s
	 5LIAHLcylGlt1VAysw1j/e5Tsz0plJdcfFulByNVGV5ysz0jNesXTBWqUaGutttAN+KOe
	 CPzD1URQIgvIXC1S0CG4vv21XSXC+yyHvIHUoP/H3wAqhsi4NsNIeJa5dfXMrLQNDtpej
	 8Rtl+zd3ojW77Nnjzl2pSZpyP/6gWvQZuZhd+zQcDJmtXEmZ8Phz4buEyCqY+1E3aPCEe
	 dGfa45d4mjfE58aSimNl9qEhDlPW3TLI8abngVLmBVtxFh6WEAUojEJZQr03wmuQ/Fg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0ABC51F000D9;
	Thu, 24 Dec 2026 21:30:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798147817;
	bh=iG7fSy1JYe2lxdiPCty0xDYVTVhFpc80UixjmF5myj8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=MtHhw01xFeELt/ztm2v7Ys0vu2A4igt9QIK3oHTwIprOou8gtlBCsmZb5B22oJKAa
	 wZv62tZdyG69zoWKOe9PsjJCpbohKA1nYWxFX6Y8u8DzopozJdPbifi+dPQyIZ2EHF
	 MFImtJb9vb0POTqdaQdBoZwZ1MWX+dcNvC16BIBlMnH/4uXtnGPZXUxBxFvu5cukmF
	 PAK+AJ2mfdSbEC5FIyvo16eKuSp2l7ne5ZNtgpnkb7holaCBDxwS1ds5loZAOAe3qj
	 mIdlJ93QioEaPfDu5K+hpyG4G8pB6T7n/caCA4bebdZcQbt4x9cWbva/ELyvya4wC7
	 PQVSINu5GllmQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 77552576C1;
	Thu, 24 Dec 2026 21:30:16 +0000 (UTC)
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
Message-Id: <20261224-ipv6-rthdr-bound-v7-v7-1-c79b075e5a85@certik.com>
X-B4-Tracking: v=1; b=H4sIAKmNLWsC/yWMSwoCMRAFrzL02gZtdQJeRVzk0zER6QxJJgjD3
 N1El1W8VxsUzpEL3KYNMrdYYpIO6jCBDVqejNF1BjrSfCK6YFzajLkGl9GkVRw2hVftSZF3xtk
 z9OeS2cfPr3oH4QqPvyyrebGtozdmRhdGk7XYMFRhcTWlNw4P+/4FNTaxmJwAAAA=
X-Change-ID: 20261224-ipv6-rthdr-bound-v7-5af272fdbdc3
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Thu, 24 Dec 2026 21:28:27 +0000
Subject: [PATCH net v7] ipv6: bound routing header recursion
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net, 
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
 horms@kernel.org, andrew+netdev@lunn.ch, david.lebrun@uclouvain.be, 
 alex.aring@gmail.com, andrea.mayer@uniroma2.it, rostedt@goodmis.org, 
 bigeasy@linutronix.de, clrkwllms@kernel.org, linux-rt-devel@lists.linux.dev, 
 sdf.kernel@gmail.com, kuniyu@google.com, wang.zhan@smartx.com, 
 mkarsten@uwaterloo.ca
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798147497; l=2847;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=pyuKZ7b/urVCQ61w29QpHfL/ZHnk8hWQm5E0t7FiFSo=;
 b=2tlaIEsSIQcbxFBR40ed2XkpgelEpNtb6UFYTqiv0zOafIv55R1kOh69Hu6TT2L7645LYi5p6
 3zetqFdAVzCA/U0S5+iHWyQbf3ysK6r+SRxZyfTPhfbAP+Vsd26lQ/l
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com
Content-Transfer-Encoding: 7bit

From: Dickson Wu <dickson.wu@certik.com>

The SRH and RPL receivers call dst_input() after looking up each next
segment. A non-loopback local route can re-enter ip6_input() without
consuming Hop Limit, so a long routing header can exhaust the kernel
stack.

Bound these non-loopback handoffs with dev_xmit_recursion(), as
lwtunnel_input() already does. At the limit, count an input discard and
drop the packet with RECURSION_LIMIT.

This bug was found and fixed with AI coding tools (OpenAI Codex agents,
with review by Claude).

Fixes: 1ababeba4a21 ("ipv6: implement dataplane support for rthdr type 4 (Segment Routing Header)")
Fixes: 8610c7c6e3bd ("net: ipv6: add support for rpl sr exthdr")
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Changes in v7:
- Return to the v4 approach using dev_xmit_recursion() (Ido).
- Shorter commit message, testing notes moved here (Ido).
- Rebased on current net.
- v6: https://lore.kernel.org/r/20261217-ipv6-rthdr-bound-v6-1-e5e891496975@certik.com
- v4: https://lore.kernel.org/r/20261211-ipv6-rthdr-bound-v4-1-fe0e0d233aff@certik.com

Tested on net at 4fce10a18a46 in x86_64 KVM guests:
- Without the patch, a 127-segment SRH or RPL header on an anycast
  route hits the stack guard page. With it, the packet is dropped,
  InDiscards goes up by one and the guest stays up.
- SRH with local segments forwarded into an ip6tnl device, without
  KASAN: 3, 4 and 5 segments are delivered as before. 6 and 7 are now
  dropped at the tunnel, because its recursion limit reads the same
  depth.
- W=1 build of net/ipv6/exthdrs.o (normal and PREEMPT_RT), no warnings.

 net/ipv6/exthdrs.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
index 9e88a0e942f7..9cddc252b583 100644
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
@@ -481,7 +495,7 @@ static int ipv6_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 		goto looped_back;
 	}
 
-	dst_input(skb);
+	ipv6_rthdr_dst_input(skb, net, idev);
 
 	return -1;
 }
@@ -647,7 +661,7 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 		goto looped_back;
 	}
 
-	dst_input(skb);
+	ipv6_rthdr_dst_input(skb, net, idev);
 
 	return -1;
 }
-- 
2.43.0


