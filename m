Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796922057;
	b=OdKGNYPmWMNuepnZQNqBcSjQp8nrV5uoJvN5eh4OSqdpEXZFE8oc6MTr9iLXj82DsoFg
	 wZhY0jjLsRovPB3CCOGk732uJVWvanBEIuJxcz67YxteWxWnl35bHTr1uh8k+9bkTgUxv
	 Kq5ssf0w0h+4ZbkyFvGek8ZP/N51cUL0wIttnQAWs/nEbrwcvVHwhdDPPfaWTCK0YKquk
	 Qi35cbW01wSLn/toDDJRAWbtGhRMVMY/dqm6euBWBOU8ayqsUvRHkXcQrHiTjYv+INk+K
	 KNvuJjtQt9Ye834EHu5GEUKnDI4MDQBSUTkMLPRhxD+SLG9mknrh0EL0EujbLPi7iWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922057;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:From:Date:Subject:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qytBL1Px+7mN+ntU5Hd8E3WURd2qt8YQBJXjAEVPiYk=;
	b=YS0BHAbH/x8wMaTFWAU9VJ/p2PV7lR65/H+4WdMPBRXgqLoF/VMbBS0fZ+ciWuavCW+G
	 fqkJdp4uH91gTgmHrN/D4ogxWNCSTtSUFcRXo8ay/whUge74LWKiEcRX4g0Y7J+J3RdJL
	 w/3M6vIZZb0Hnishq9jsB7Ot9V9IffJnU57Q/08KZdiQQNak7dIpN19rdnKaEULD98Mfs
	 CpN7sE+BcCY9ovUHY/EMQdTxu9eLoIuMUpO6T4WF6bQGGWJgx1EdqmsUg+U76vtV/KO1N
	 cU/cW8GKXXPwP7LuO+1Ri54CV59n8MbpwuPT0dyLB53gyBKY632Ej1JXLw4Y/Aq9OXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gKZMDAlv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D45D1606A334;
	Thu, 10 Dec 2026 17:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gKZMDAlv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796922057;
	b=BdbM9uJSDaIrGfgfgwsQW579OVO9qCTb90u6oSz0vnctnOPPtqVw1tBra4jIpkzWxZKR
	 nsbqMryUcxEUWg8eTLxsTaBEBB4Gr7Ip/l7jtgfdwFLrM8cGJ7DsHAWrPPzQClmgrayhv
	 Dq3Es++vpeInWigNjFJNWgBKUmtvLJrB/XkU7GqUhLDBJthNXRFMuKcdXCMsIO7LNICBK
	 yMquy1g5hcP7dYGgMWtWYPCHYvU7FFBNhpjxrjTENTPP/Y8JcqtKFWSHng9XXtwsZokml
	 vcv5zjGnQiCqszAnZn4+oIJGiz7Y6FBACcVgQ/xV5No2b+l+9LezNvatbVbF6d/Yv5Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796922057;
	h=DKIM-Signature:Received:MIME-Version:Content-Type:Message-Id:
	 X-B4-Tracking:X-Change-ID:From:Date:Subject:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qytBL1Px+7mN+ntU5Hd8E3WURd2qt8YQBJXjAEVPiYk=;
	b=3OyHSLBDfjkcfXn4F05KKDaCs3aD2yEv/yZyEU81RQRO8WsFwR34d74BIK0egKcGVu/f
	 JFQljojRG2mYspiNDm4cz+5jFIc8JkoubP0RuqIBnch0nr++k9BHWyX3snkuqXQInBK+l
	 Br929tv+xP15DzeuTE4DCGaejyB+AB7GC7U6fRzAp255q+a634vu5iyGA20ZcQYG3wm5y
	 FfA4utq+mW3VU2ZVOGiUcmfYv/GX0xeVv2LGPN7s2xRz7Y0f3LVsWbYv/8GPcCAdyi7lQ
	 pTqAIZzp79e7sZcqvYD4PtsSqNBH4E5m3bGC3XuV6NhA3HNe3rWhXlrimkZZM3IyH/g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E9ACD1F00936;
	Thu, 10 Dec 2026 17:00:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796922057;
	bh=qytBL1Px+7mN+ntU5Hd8E3WURd2qt8YQBJXjAEVPiYk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=gKZMDAlvMlbF13eHpHmi7UDOIYuE/HrzNtPDLb7hjQlLDQJg63WygESMfJ/D1Md5A
	 HsOIuSJusDL8WZEW/WP0bT/FMB09SZVYZsCiXq+upabmE6Mm9MMMkRYtgid6ndJuyh
	 9bYJ0JZoJDN5gsEIZ3TdLYqB4pz0gcCN8g0C05jJUSJHdn+sguiTt4l5QiWCsoSYMQ
	 bSVersHmPpZcGDkpgl6Ei0QlZ4b/hWfuGYD22rB4+vSDKvknUoCSwcHH/m2oXYIQTZ
	 FFTIH7mgJNuMiMvwbgq8j9WhAsMThvHRn/cZdp1SDxPAd1M3BFWVyV2bBPG7jUeMNM
	 xh3YD6RTOFNSQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 68BCB521E7;
	Thu, 10 Dec 2026 17:00:56 +0000 (UTC)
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
Message-Id: <20261210-ipv6-rthdr-vrf-v3-1-25e3545c9894@certik.com>
X-B4-Tracking: v=1; b=H4sIAFbRGmsC/yWM0QoCIRBFf2WZ5wZco2XpV6IHHcc0QpfRJFj23
 9N6PId7zw6FJXKB67SDcIsl5tThfJqAgkkPxug6g1Z6mfWsMG5tQanBCTbxSKti7d16YSLop03
 Yx88veIPEFe5/Wd72yVRHasysKYxWTKIwVOHkas4vHB6O4ws3yJ7TlwAAAA==
X-Change-ID: 20261210-ipv6-rthdr-vrf-c80e2fd85ecc
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Thu, 10 Dec 2026 16:11:20 +0000
Subject: [PATCH net v3] ipv6: bound VRF-local routing header recursion
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net, 
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
 horms@kernel.org, david.lebrun@uclouvain.be, alex.aring@gmail.com, 
 andrea.mayer@uniroma2.it, mingo@redhat.com, peterz@infradead.org, 
 juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, 
 rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, 
 vschneid@redhat.com, kprateek.nayak@amd.com, bigeasy@linutronix.de, 
 clrkwllms@kernel.org, linux-kernel@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796919638; l=5666;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=rp6echy1kqbT1dRLCzAYq6Jd5BdD7mm/ZOFI5nx2AFc=;
 b=mZIyWuOD87qLm7XrMGs2DBe6MvWdSuuDPQGnirRdYC7pot0Ll0E6NZ3K3yM59wqznx+QYCxzl
 6cJfyAWlEmNAcn1PQUP/4inqQfeQyGQ78DUko0NYeaHRlmARF/1SKFb
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com
Content-Transfer-Encoding: 7bit

From: Dickson Wu <dickson.wu@certik.com>

A route to a local IPv6 address on a VRF slave uses the VRF master as
its dst device and ip6_input() as its input handler. The SRH and RPL
receivers call dst_input() for each subsequent local segment, which
re-enters the receiver through LOCAL_IN. A 127-segment packet can
overflow the kernel stack and panic the host.

An unprivileged user can trigger this on systems that allow user
namespaces by creating the VRF and sending an SRH. A peer can also
deliver SRH or RPL traffic through a VRF slave when the matching
routing-header sysctl is enabled on both all and the VRF master
(seg6_enabled for SRH, rpl_seg_enabled for RPL).

Keep the dst_input() path so that LOCAL_IN still sees each processed
VRF-local segment, and bound its nested re-entry with per-task depth.
A preempting task cannot inherit another packet's recursion count.
Allow four levels with KASAN, whose instrumentation increases stack
use per input pass, and eight levels otherwise. Count and report a
recursion-limit drop when the bound is reached. The loopback and
non-VRF paths retain their existing behavior.

A reproducer is available on request.

Fixes: 1ababeba4a21 ("ipv6: implement dataplane support for rthdr type 4 (Segment Routing Header)")
Fixes: 8610c7c6e3bd ("net: ipv6: add support for rpl sr exthdr")
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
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

Tested: W=1 net/ipv6/ objects and bzImage on the patched normal config,
with zero warnings. The patched KVM guest survived local 127-segment
SRH, 127-segment RPL, and veth peer 127-segment SRH. The matching base
guest panicked on local 127-segment SRH and veth peer 127-segment SRH
with the ingress slave's seg6_enabled=0 and the VRF master's=1. The
patched guest logs have no KASAN, BUG, or WARNING. The original veth
probe reported seg6_enabled=1 on all, default, the ingress slave, and
the VRF master.

This was found and the fix prepared with AI coding tools (OpenAI Codex
agents, with review by Claude). I went over the analysis, the review
and the patch before signing off.

 include/linux/sched.h |  1 +
 net/ipv6/exthdrs.c    | 33 +++++++++++++++++++++++++++++++--
 2 files changed, 32 insertions(+), 2 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index e4f6323d78..f59649ef54 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -1073,6 +1073,7 @@ struct task_struct {
 	unsigned                        in_thrashing:1;
 #endif
 	unsigned			in_nf_duplicate:1;
+	unsigned			ipv6_rthdr_recursion:4;
 #ifdef CONFIG_PREEMPT_RT
 	struct netdev_xmit		net_xmit;
 #endif
diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
index 843f78d2c6..6756d67835 100644
--- a/net/ipv6/exthdrs.c
+++ b/net/ipv6/exthdrs.c
@@ -27,6 +27,7 @@
 #include <linux/icmpv6.h>
 #include <linux/slab.h>
 #include <linux/export.h>
+#include <linux/sched.h>
 
 #include <net/dst.h>
 #include <net/sock.h>
@@ -368,6 +369,34 @@ static void seg6_update_csum(struct sk_buff *skb)
 			   (__be32 *)addr);
 }
 
+#ifdef CONFIG_KASAN
+#define IPV6_RTHDR_RECURSION_LIMIT 4
+#else
+#define IPV6_RTHDR_RECURSION_LIMIT 8
+#endif
+
+static int ipv6_rthdr_dst_input(struct sk_buff *skb, struct net *net,
+				struct inet6_dev *idev)
+{
+	int err;
+
+	if (READ_ONCE(skb_dst(skb)->input) != ip6_input ||
+	    !netif_is_l3_master(skb_dst_dev(skb)))
+		return dst_input(skb);
+
+	if (unlikely(current->ipv6_rthdr_recursion >= IPV6_RTHDR_RECURSION_LIMIT)) {
+		__IP6_INC_STATS(net, idev, IPSTATS_MIB_INDISCARDS);
+		kfree_skb_reason(skb, SKB_DROP_REASON_RECURSION_LIMIT);
+		return -1;
+	}
+
+	current->ipv6_rthdr_recursion++;
+	err = dst_input(skb);
+	current->ipv6_rthdr_recursion--;
+
+	return err;
+}
+
 static int ipv6_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 {
 	struct inet6_skb_parm *opt = IP6CB(skb);
@@ -473,7 +502,7 @@ static int ipv6_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 		goto looped_back;
 	}
 
-	dst_input(skb);
+	ipv6_rthdr_dst_input(skb, net, idev);
 
 	return -1;
 }
@@ -639,7 +668,7 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 		goto looped_back;
 	}
 
-	dst_input(skb);
+	ipv6_rthdr_dst_input(skb, net, idev);
 
 	return -1;
 }
-- 
2.43.0


