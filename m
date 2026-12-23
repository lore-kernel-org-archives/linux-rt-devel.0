Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026769;
	b=0jIpai04+83t3mmwV/FdFcW2k+TxSbymSK5GjYtfa3FEqzuTeutim0tgwMzS/bSAYnWM
	 IeXWcK1Z/TuPN2Kkvb6jqIgdUepJcDX2biBxNEjyWuAWX7TRxweyfOTitQcjISn0xlq07
	 ApSuygocL4i1WMRabSprz0xc3C5n6gZsfnra29XeHEVvR1qkxncWfALDoEwLP9hzUZhsf
	 qNIsS3dnI5H3DGsIkpQ8ngtbHhBrcNCJVov/pfiC26hsrEc6/gb1vnUUpADjjaDStQDXv
	 vrGIkw0/Wk31+ycRTuHoQzOr3GMofwRUUqUHVxxOW8dz/HsEceiA2mhTs+wcAmAKbtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026769;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qHvRNkS5tR2Ma3Z+enl9+D9K3kY1Tb527zegk+bKiM4=;
	b=xL09s1RFSjDHp2Ib2e4g/jCTyPWZbqyO4SddCLsoXNxzFl+32G8OQhZVzUfpCLEl1f2I
	 wMvUCO4fhRjVn3o+G9/KmXvDVBHKCJ7QSTjMJtGTru0SikskPmk+5sK9+TkByNygHnhz+
	 wB0mCCs9Ae2XdtR4jePzB9V/oshh9S1djvNyBFACCP/10OWPvsvXo7c6htdRXkTBtgs9T
	 TfrzVFDEAUPU6Lj0je0B18O1bvSa+Trxm473Js7FNij8ANMssKoVNaGDSHbEMh6/yBZmy
	 9L+zhIZuUeiFLKR027feXkSKtDk0YZzDdVZxCz6fCYV0Q7OZLviPIuVx7HewX3PO+BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQ562b3k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADE91606A31A;
	Wed, 23 Dec 2026 11:52:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQ562b3k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39B1C1F000D9;
	Wed, 23 Dec 2026 11:52:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798026769;
	bh=qHvRNkS5tR2Ma3Z+enl9+D9K3kY1Tb527zegk+bKiM4=;
	h=From:To:Cc:Subject:Date;
	b=mQ562b3kC0OlWPYpOvWI4xe07oYaDx+UzB6IMuUdCqUkBWVDM395+6kp1GrLVHb+5
	 udAKjKAEBoSpdJOueW3b1t/nrFjON20G/OTc5TRCTa8X7wJZ1Zo8mwO1efQKngrodX
	 J5WsnbaUIzA4QYK6F8wlbJ4UWd0dorJ9t7bESpGH0Y3pZPI09rODNTJyzQ83s+H1H2
	 GSI0qJwplFPokHJI4CFjYHUO6TfVCc4u8HKV60QhQkQTERygD326aQnNBO6K4AFKmg
	 /LD4aUG14nONqDk+J0xWcpxSdYGkjSKSI4F5t7A3qABJ66S9cyv0LUmlAm6f2c/4uN
	 7y9TufJN69RJg==
From: Sasha Levin <sashal@kernel.org>
To: Ioana Ciornei <ioana.ciornei@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Richard Cochran <richardcochran@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	netdev@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH net v2 0/3] dpaa2-eth: fix the one-step PTP Sync Tx path
Date: Wed, 23 Dec 2026 06:52:44 -0500
Message-ID: <20261223115247.1345122-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

The one-step PTP Sync Tx path added by commit c55211892f46 ("dpaa2-eth:
support PTP Sync packet one-step timestamping") has three problems.

Patch 1 releases onestep_tstamp_lock on two Tx error exits that leak
it, after which the next Sync frame blocks the dpaa2_ptp_wq worker for
good. It does not depend on the other two.

Patch 2 makes the lock a semaphore, because it is taken in the worker
and released from Tx confirmation, which a mutex does not allow. This
keeps the existing design. enetc handles the same case with a busy flag
and a re-queued work item.

Patch 3 disables BH around the worker's Tx call, as ndo_start_xmit()
runs with BH disabled.

All three were found with slockdep, a static lock-order checker. Each
was confirmed with a test module that runs the driver's Tx and Tx
confirmation code in an x86_64 VM without DPAA2 hardware. The series
was tested only with that module, not on DPAA2 hardware or with
selftests.

v2:
- Rebased onto net, where commit 666d5b819e2a ("dpaa2-eth: determine
  the needed headroom after skb_unclone_full()") changed the context of
  patch 1; no code change.
- Added the Reviewed-by from Vadim Fedorenko to patch 1.

v1: https://lore.kernel.org/all/20261218164739.3543969-1-sashal@kernel.org/

Sasha Levin (3):
  dpaa2-eth: release the one-step timestamp lock on Tx error paths
  dpaa2-eth: use a semaphore for the one-step timestamp lock
  dpaa2-eth: disable BH around the one-step Sync frame Tx

 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c | 14 ++++++++++----
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.h |  7 ++++---
 2 files changed, 14 insertions(+), 7 deletions(-)

-- 
2.53.0

