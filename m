Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796832245;
	b=uZmh5IE5apte2EeNDP6RJBXF65rj1MUfmQB2ecIs5nw/BBeQ9iIDwH2aP0oc+sJBs8k+
	 /Bgy6oDq45bfx/ZLa75cw5ncoa7DbmI57e0HkG1A9ZquUPVZezQkfcTgnP9krKLMX9pm+
	 8V5jfCUaZG+t5pp9fH/DAu69Z99kbnpZRI3JFg5bvoE2CE9ukDKFmNAzRqfO0WO1TD4ql
	 Ana3D5gjCEsBCR6FCUOc8XO54VJXZHULpwS9c/kYJXqu8hIalV9FpRe2W1vQpyNJiDzCQ
	 eyg3Btzpc9+Vs8YCVPRFpaj8Dw6wlZsmr6sZIOFbfHPYMBPKJkFPDlsqp96tIFZ456A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832245;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:From:Date:Subject:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ucmFh/fltBB3kyKWq69LU+Ru2Yh7Z/oi8E8mJolmKlk=;
	b=OOY4ICkB33Uw7oDV5KWFiZdL3MC/9VmZa0SXuPTnJ3MgaeH1/rwXWsh9TN0ZGNYvHieY
	 i3VykVSLqCRlCbC7nz4EtNm3A49WZ7Nf29JdT8WCeU/anPBBhtQlqkZ9EXC7+/CMkc/41
	 RMB6KS89rz6vmtT0TUhr942vBs4AZB1/7h7pLjRQSQJJknB7yxyq5D29Wu/KBGOmUQOdA
	 7U0yBiwZDZE3DGIFUo85ImO1+X9AtJy5zdc70VT6B8Z5ZNWs5VTS+3nkJGS9KO5WU1krh
	 PvvWnRTdmI1tegOPPBLLO44GivS3gjYmtwHT9okD4R/zbvVm9k9JKI0YF+TavI8Nt/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTeSQxPQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3561606A31D;
	Wed,  9 Dec 2026 16:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTeSQxPQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796832245;
	b=YLgsYS/e3QGw0tKnEpXttCh8UXnZbv4/QxBbCz70r89UmmHU/A3m7S+xSfpeYsE+wXbz
	 o5CpCVKJv71NHzzkVYJnnn2G/pVIM/ALWZD6/jWlnDO4q9vj+p+gMaldDVyXNR5WkQKM0
	 EeU3cZJbgkmB7gQ0GsMuR83A6O52dJlA9rMdqsH5x0pCKzqGo7ApzaHG3Y+rM3rStmj0L
	 KpWxDVlmTl+/tEFsV9G3grqwQ/KIE2GiFL7vx5sjf98NjsU0zlkvHxuzf8493WYk6GdX4
	 rh/nOk2aIySETO9RDa/PhS4IRm9Mdz8RvBPqAwO4PAVxjz6QCUhEvBtl+LfGujc8EPg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796832245;
	h=DKIM-Signature:Received:MIME-Version:Content-Type:Message-Id:
	 X-B4-Tracking:X-Change-ID:From:Date:Subject:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ucmFh/fltBB3kyKWq69LU+Ru2Yh7Z/oi8E8mJolmKlk=;
	b=n2Ut8s6NlQ+9t6SXxvnSTRAxJ63E942WIKNBbzxNXViyEbp7sVB5Vm63MVqF+L5goj70
	 zZbzW/4XVdsrEkCJk9fdw5IxDhWRNPYxBI2bX8EGANY2E80syc6sOHyaXBWJmUucF8zdn
	 G1IET/bRfRw2GbotEOmk7Qyln27ceMi8VLeTvmSPKXg9IgTZjLwl3rCeOMGy0+jHGS8IX
	 c0cu6DyYbhcvV5S8pPX775+lVN7ahlZv8EVi2shI2w7cco69Sm/qca0M/urvHg3b8IRwJ
	 OpTb5RR6gYv+qjHRgEPUZdTDV/CBiVziDY8aoOg6EHuErpZyB3rvfpepp1x+0C+HrKg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 120ED1F0092B;
	Wed,  9 Dec 2026 16:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796832245;
	bh=ucmFh/fltBB3kyKWq69LU+Ru2Yh7Z/oi8E8mJolmKlk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=jTeSQxPQZmElET2AIsA9OSeHjl2gZhGcOLgt5RV6NGIr6cOI6RbwFIzJ2fndJd5Rw
	 BbbgHqUlLa/UUlboJxtw6ujeNRvGe8FWvg/wq0fJrUYsFvQ5PF4tv16DVBEyD7UccI
	 tGhy54z8ptO9gNZtH5WpVDCdSvEmNT/ProDTljci1rszqOzKNF55TjXloi9qB0IKyM
	 JuvPSOqmFRmEoXoyR7t/7Ezh9y0WiO6g7d+uj1WTxu+ROIGuxQ+pp4U86/m4PuX//c
	 MlwsLihrLR52c4BzML0NhoQHZ5RqKD2Es68FsAsQWSbjdhEj2hUURbMDuzzTO3Vm5A
	 /PYaV5CdZqhAQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8514C51A11;
	Wed,  9 Dec 2026 16:04:04 +0000 (UTC)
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
Message-Id: <20261209-ipv6-srh-vrf-v2b-v2-1-c3d7de0a71a5@certik.com>
X-B4-Tracking: v=1; b=H4sIAMN6GWsC/yWMQQ7CIBBFr9LM2kkoi1q8inHB0KlgDDQMJSZN7
 y7o8r38/w4QzoEFbsMBmWuQkGIDfRnAeRufjGFpDFrpadTKYNjqhJI91rxi1YSkR7qympWZDbT
 blnkNn1/yDpELPP5SdnqxKz3WZ2SFkbKNznclHJeS0hu7h/P8AgophvOZAAAA
X-Change-ID: 20261209-ipv6-srh-vrf-v2b-b21b7e080989
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Wed, 09 Dec 2026 04:09:08 +0000
Subject: [PATCH net v2] ipv6: bound VRF-local routing header recursion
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796831939; l=5836;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=Xt9OBVF7iYXUpP0aT3qmblgtlsJIHtGeW7hogTDguVY=;
 b=2dBRlOCswkSE/h+opOoxyYvRZV9l8xtXJFiCGO2B5bWhOG7V5trZY5EQiQpcoegSkW0TZT/VN
 Q35vMekegmsBGahVeUotu9S8N2yfVDwF1adS97w0voYRbTzDbvji4CB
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
namespaces by creating the VRF and sending an SRH. An SRv6-enabled VRF
slave can also receive the packet from a peer.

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

Andrea's RPL checksum series is not yet in net. It moves the RPL
segments_left update to the decompressed header and updates skb->csum
in the IFF_LOOPBACK Hop Limit block; its second patch unclones the skb
before editing it. On merge, keep those changes and place this patch's
ipv6_rthdr_dst_input() call after that block in place of the
non-loopback dst_input(skb) call. No RPL checksum hunk is dropped.
Net-next commit 47f89dfc930b updates the SRH IFF_LOOPBACK Hop Limit
checksum; this patch leaves that block untouched.

Tested: W=1 exthdrs.o and bzImage builds on matching base and patched
normal, PREEMPT_RT, and KASAN-inline configs, with zero warnings. The
normal base KVM guest panicked on local and veth 127-segment SRH and
127-segment RPL; the normal patched guest survived all three. The
patched RT guest survived VRF 127-segment SRH/RPL and an eight-segment
control. Concurrent RT traffic sent 40 one-segment and 40 eight-segment
packets with no IPv6 input discards. Normal base/patched INPUT DROP,
NFQUEUE-bypass, and CHECKSUM_COMPLETE probes matched, as did all 12
SRv6 script exits (11 zero, one feature skip); two rpfilter assertions
were unavailable in both guests. KASAN base and patched guests survived
local and veth 127-segment SRH and 127-segment RPL probes. With KASAN,
five local SRH segments passed on both; six passed on base and caused
one Ip6InDiscards increment and a RECURSION_LIMIT drop on patch. A
seg6local End input followed by VRF-local segments passed with six
segments on both; seven passed on base and hit the same limit on patch.

This was found and the fix prepared with AI coding tools (OpenAI Codex
agents, with review by Claude). I went over the analysis, the review
and the patch before signing off.

 include/linux/sched.h |  1 +
 net/ipv6/exthdrs.c    | 33 +++++++++++++++++++++++++++++++--
 2 files changed, 32 insertions(+), 2 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index e4f6323d7855..f59649ef54e5 100644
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
index ccc549de3c8a..9c3d313122c8 100644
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
+	if (skb_dst(skb)->input != ip6_input ||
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
@@ -632,7 +661,7 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 		goto looped_back;
 	}
 
-	dst_input(skb);
+	ipv6_rthdr_dst_input(skb, net, idev);
 
 	return -1;
 }
-- 
2.43.0


