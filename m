Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.37.255.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633332;
	b=mf9km0HSCvCzKaw/38PyMhTgSqzyvOvMSmF+UjpYrzj9Z4aVdc3OTqs7iUncA2Yj1LO7
	 nXkCFr+ITE7gPzyb7DjDLeJbCYB1DMWHHtrQLbpgx/Z935Eqmd2eiXA8e5FXFufjb8RxK
	 4eEcxzXkK/FYcGJhhHR/LITUOQvhksi5IxumRZmPL8cOb941DoOUPoERlHdJq691mh2i8
	 ge6ciS3ogP72DCwe6Iz9RiCW7WWy2B4itU9n6Pk0GOrvc0KRnzFrXJtkBjoAnxoJAp9EU
	 yIIbHPxfCfQIKQNwV1/ncUKXUEXGqONujQJZG7PUsGzJ02iJUAAltZLUGs82t2XHrWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633332;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 Received:From:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Spam-Status:
	 X-Spam-Checker-Version:X-purgate:X-purgate-type:X-purgate-ID;
	bh=i4J+m+H4i2sb444NGvpwV3iQ4fJN4JibMiKWeVN+vuU=;
	b=GA8rdVQ96Axi0lVynnazPFg/437jxSbINhxsK+ifI/vOJTod8RIsRz0q/jmIrtZSv2RO
	 xtOzIvGmH8S6OWYArV/YG3/4gS1EjRkRShHbKcqdIzUF2KyeNZ09pgv+MpYSpNSvLMtrJ
	 k5kSOXj97aA+jlOlcsOPmd/k2LcO0RzcjSH9+MsF6zcr/S9JeUnJsmq7xBDnG8Lwrn8F5
	 GQCTtgN1RSbZM7vFHNFQqG/ORBUyq6QkbnUwbt/xqSYv9dZfSy7+0fhgBVn9eilwXnxb5
	 gNNWNiVla77+ty/hDVArfoSDinTPwJLW43c1ZMZbphfut97fznYqTdhl3dsGKRQA/bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dev.tdt.de;
	spf=pass smtp.mailfrom=dev.tdt.de;
	dkim=pass header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=h54jMS6w;
	arc=none smtp.remote-ip=194.37.255.70
Received: from mxout70.expurgate.net (mxout70.expurgate.net [194.37.255.70])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFE7A606A31F;
	Mon,  7 Dec 2026 08:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFE7A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=h54jMS6w
Received: from [194.37.255.9] (helo=mxout.expurgate.net)
	by relay.expurgate.net with smtp (Exim 4.92)
	(envelope-from <prvs=6815da45b7=ms@dev.tdt.de>)
	id 1xaUOs-0000eu-8f; Mon, 07 Dec 2026 09:48:46 +0100
Received: from [195.243.126.94] (helo=securemail.tdt.de)
	by relay.expurgate.net with esmtps (TLS1.3:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.92)
	(envelope-from <ms@dev.tdt.de>)
	id 1xaUOr-0000dE-Dw; Mon, 07 Dec 2026 09:48:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dev.tdt.de;
	s=z1-selector1; t=1796633324;
	bh=i4J+m+H4i2sb444NGvpwV3iQ4fJN4JibMiKWeVN+vuU=;
	h=From:Subject:Date:To:Cc:From;
	b=h54jMS6w2h2oOTL3J1QgL3Lj4BBSx+DPm27BRCDLM4zok1vLDO4VbETN2Ix0uxFfo
	 CARVjSxUEHF5ARlmYh3PheS5cTel347cZLcoitVsuRk3gl+cWPLsdelRWIKUegrXOQ
	 NTa/+JvaJVrRVD3VfpHUaXuoZ/eT1AI6s0TIU0Q74D4Hdfj0Wdhq4dyJyi7NMy7CO5
	 NK50dcvBHAkz5Medhe3xX2BOy1TRQo4Ec6HZkdV5/jq/6ol16X+STm4tz+5nu/1UtA
	 l+ufrEnHX/ahhkr1okC+aqrRwF0g3c0oMuijzuQQ3nFaoVDuy2js26q/Pj8RqwRNNg
	 VA6HXAJelhpAQ==
Received: from securemail.tdt.de (localhost [127.0.0.1])
	by securemail.tdt.de (Postfix) with ESMTP id AD0B8240041;
	Mon,  7 Dec 2026 09:48:44 +0100 (CET)
Received: from mail.dev.tdt.de (unknown [10.2.4.42])
	by securemail.tdt.de (Postfix) with ESMTP id 95CEA240036;
	Mon,  7 Dec 2026 09:48:44 +0100 (CET)
Received: from [127.0.1.1] (unknown [10.2.3.19])
	by mail.dev.tdt.de (Postfix) with ESMTPSA id 4E1B62B513;
	Mon,  7 Dec 2026 09:48:44 +0100 (CET)
From: Martin Schiller <ms@dev.tdt.de>
Subject: [PATCH net v4 0/2] net/x25: don't call lock_sock() from softirq in
 x25_kill_by_neigh()
Date: Mon, 7 Dec 2026 09:48:37 +0100 (CET)
Message-ID: <20261207-x25-kill-by-neigh-v4-0-88eea241a0cb@dev.tdt.de>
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
X-B4-Tracking: v=1; b=H4sIAOVyFmsC/23NTQrDIBAF4KsE1zXo5EfSVe9Ruqg6JtJgiookh
 Ny9IoVSyPLNY763k4DeYiDXaicekw12cTm0l4qo6elGpFbnTIBBzzm0dIWOvuw8U7lRh3acKEj
 BTK/5MPSc5L+3R2PXYt6Jw0ge+TjZEBe/lZ0EpfqS4oRMQBlVQmmlBsMbYDeNqY461hoLl5ofA
 YyfEU0mhGGd1MbwTvI/4jiOD9V14sr7AAAA
X-Change-ID: 20261124-x25-kill-by-neigh-2b70f6d19961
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796633324; l=6326;
 i=ms@dev.tdt.de; s=20260220; h=from:subject:message-id;
 bh=GFRtDbRC6cdYmiLeurZCn12ay6ELzqcPYI8vbq+WjVM=;
 b=d6MQ4b1aAID9oiNc677sshcTvyB4qaX8BWBds9oLoEYKe0F2Enh61kEMZHY1CV4UEGsMIfR5R
 8dUZ3+W+fCNDmF4FPIX3A4Rmwae7yAUVDj7W1lukV2Fn4UWh5ep46qe
X-Developer-Key: i=ms@dev.tdt.de; a=ed25519;
 pk=MAojd7D5IafMnqCYSFC7hY/u/jppX58CLIEhsEsSOYE=
X-purgate: clean
X-purgate-type: clean
X-purgate-ID: 151534::1796633326-72FFB326-27A39921/0/0

x25_kill_by_neigh() takes lock_sock() on all sockets of a neighbour,
but it also runs in softirq context when the link layer reports a
disconnect or the peer restarts the link. syzbot hits this on mainline,
net, net-next and the LTS trees. A plain "ip link set lapb0 down" with a
connected peer is enough: LAPB sends a DISC, and the peer clears its
calls from softirq.

Patch 1 fixes a pre-existing NULL pointer dereference in x25_sendmsg(),
x25_output() and x25_recvmsg() after they retake the socket lock. The
AI review of v1 [2] pointed out the first two, Krystian Kaniewski found
the x25_recvmsg() case and reproduced all three at runtime [7]. Since
v4 it comes first, because patch 2 adds another way into the same
windows. The AI review of v2 also notes [8] that a reconnect on the
same socket while x25_output() waits would pass the new check; that is
a separate, pre-existing issue that this series does not address.

Patch 2 is based on Nguyen Ngoc Thang's fix [1]. Sockets that are not
owned are cleared right away under the socket spinlock, owned sockets
are flagged and cleared from a new release_cb, and NETDEV_DOWN still
waits for owners. A flagged socket no longer matches incoming frames and
no longer transmits, so a new call on its LCI after a restart reaches
the listener, and child sockets do not inherit the flag. The flag is
cleared under x25_list_lock once the socket's LCI has been reset, and
transmissions in process context and the backlog processing take the
socket spinlock, so that an owner cannot send frames of the old call
after the restart has been confirmed.

The AI review of v3 [9] notes that the NETDEV_DOWN sweep does not cover
a socket that x25_connect() attaches to the neighbour just before
x25_route_device_down() removes the route. That is pre-existing as
well: x25_link_device_down() drops the neighbour's device reference on
NETDEV_UNREGISTER, even if sockets still hold the neighbour. I'll fix
that separately; v4 only changes the comment and the commit message so
that they claim no more than the sweep does.

Deferring the whole cleanup to a workqueue [3][4] also avoids the
splat, but the restart is then confirmed while the old calls are still
bound to their LCIs. [5] had the same design as v1. Both have been
withdrawn in favour of this series. [4] and [5] are still pending in
patchwork, which is why netdev/contest failed for v2 and v3; they can be
dropped.

Tested in QEMU (single CPU) with lockdep and DEBUG_ATOMIC_SLEEP, using
two lapbether devices on a veth pair. A sender stalled in x25_sendmsg()
via userfaultfd keeps the calling socket owned during the link event:

                                       unpatched  v1    v4    wq [4]
  1  link loss, calls idle             splat      ok    ok    ok
  2  link loss, caller owned           -          FAIL  ok    FAIL
  3  restart, caller owned, then a
     CALL REQUEST on the caller's LCI  -          FAIL  ok    FAIL
  4  ip link set lapb0 down            splat      ok    ok    ok

In test 2, the old call brings the link back up (SABM) before it is
cleared. In test 3, the new call does not reach the listener, and the
old call sends a DATA packet on the reused LCI.

Tests 2 and 3 were not run unpatched, as that kernel would sleep in
softirq. With v4, lockdep reports nothing in these tests, including the
new uses of the socket spinlock and x25_list_lock. Krystian tested v2
with the syzbot reproducers of both reports, also with the PREEMPT_RT
config of the second one [7], and Shuai Liu tested and reviewed v2;
their tags are kept for patch 1 only, whose code has not changed since
v2. The races fixed in v3 and v4 are not covered by a test.

Changes in v4:
- put the re-check fix first, so that the deferred disconnect does not
  open windows that only a later patch closes [9]
- clear X25_KILL_FLAG under x25_list_lock [9]
- describe what the NETDEV_DOWN sweep does without claiming more [9]
- Link to v3: https://lore.kernel.org/all/20261201-x25-kill-by-neigh-v3-0-7f05bdff15b1@dev.tdt.de/

Changes in v3:
- clear X25_KILL_FLAG only after x25_disconnect() has reset the LCI [6]
- take the socket spinlock around transmissions in process context and
  around the backlog processing [6]
- update the comments of __x25_find_socket() and x25_new_lci()
- re-check fix: describe the runtime reproduction, add Tested-by and
  Reviewed-by
- Link to v2: https://lore.kernel.org/all/20261127-x25-kill-by-neigh-v2-0-c7cdcc9f1320@dev.tdt.de/

Changes in v2:
- skip flagged sockets in __x25_find_socket()
- no transmission from flagged sockets in x25_kick() and
  x25_write_internal()
- clear the flag in x25_make_new()
- add the current syzbot report
- new re-check fix

The changes on top of v1, the re-check fix and the tests were prepared
with the help of an AI assistant (Claude, Anthropic).

[1] https://lore.kernel.org/all/20261001150118.128470-1-ngocthang2710.1999@gmail.com/
[2] https://lore.kernel.org/all/179121364205.434549.10310203820251738113@kernel.org/
[3] https://lore.kernel.org/all/tencent_F7C2DC0FA42B5866E5C39A9E70D3C52C2609@qq.com/
[4] https://lore.kernel.org/all/tencent_8BA4FF587EE5579AB67149C5062618DC7109@qq.com/
[5] https://lore.kernel.org/all/00f667e3-a158-4fb5-84a3-9ecda4718ce8@mail.kernel.org/
[6] https://lore.kernel.org/all/179585053119.3135.1065383095936227619@kernel.org/
[7] https://lore.kernel.org/all/5ad2c46b-4ed9-4689-950f-93753fa1586e@gmail.com/
[8] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261127-x25-kill-by-neigh-v2-0-c7cdcc9f1320%40dev.tdt.de
[9] https://lore.kernel.org/all/179645102314.3146.15283327188436489540@kernel.org/

---
Martin Schiller (1):
      net/x25: re-check x25->neighbour after re-acquiring the socket lock

Nguyen Ngoc Thang (1):
      net/x25: don't call lock_sock() from softirq in x25_kill_by_neigh()

 include/net/x25.h  |   1 +
 net/x25/af_x25.c   | 130 +++++++++++++++++++++++++++++++++++++++++++++++------
 net/x25/x25_in.c   |   7 ++-
 net/x25/x25_out.c  |   9 +++-
 net/x25/x25_subr.c |   4 ++
 5 files changed, 136 insertions(+), 15 deletions(-)
---
base-commit: 229a3df3965f65d673a40b89433518812091eee5
change-id: 20261124-x25-kill-by-neigh-2b70f6d19961

Best regards,
-- 
Martin Schiller <ms@dev.tdt.de>

