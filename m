Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612465;
	b=xbj3yv3jCB3lgaZKruK940XZsnAZkQ5TWzMECXQtJncUPiz6LWxQs52qA+3XIXMCln49
	 MGztyO8a2jDwC692oE2TJiPx1rEkMzOhNiBLDMdvZHpKnDvB6IMKRhVe81TtTQyclPnx+
	 4YjN/yEMm6b+G6N2YMb+FxaCifUS7+/uIeAaJ79ZzFp/lKQ8wzl+4gQiWxViPYP2CE6ud
	 JU3nUaUu8n+r5rEo2SAuXXZeMWPONtGv6+gZz3G5fwg9BSFHJTjKt1JdzdLCCkhBTbCKE
	 FsvoSGtFnO+CzyVPMSe3S/+NLaExD/MW9/PLLqdr47avqQyjROuTNmIrqKLh8BlTgrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612465;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qZL1LDwGyGx/sI+SLY/tyMKMyrO4tQIQAo3FYAqDk98=;
	b=SwZqaFrgvSSpaWxTttSJAGrC2AkjCEHGfyiMS9jiqwYYIWxfCqAr/zGgCUcDFRh1D3WG
	 O6IPDwOM++J+BWfjyO30tex+HeJzP34aYeqvh3L4RnhKGrMeho6vDmYknGOu1Lb4Wz4R1
	 HVRXgLSQZSgwoE6QBfS7fzoZXTiRThLek+LkOuX1L9o8fmFFCuvgaj/2AIoJGk5hjJhOe
	 IzJbQwiQJ0Utycp5eiiNm12+d+kLR4RNcZkkjaDru5+I27u9QsNqAqRw4hCwUNyUzSRyc
	 b+58FGuO1CbDePnKPmFbRZQH2RzvHY8BWs/rtaAXISJKZ2eUfV9srYYim7L3qg0+kvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kp0ZjSqU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D69E960A260F;
	Fri, 18 Dec 2026 16:47:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kp0ZjSqU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 778011F000E4;
	Fri, 18 Dec 2026 16:47:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612465;
	bh=qZL1LDwGyGx/sI+SLY/tyMKMyrO4tQIQAo3FYAqDk98=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kp0ZjSqURN+KWOa7GWuIP2Ko7GPoO/xIO8tFZZ5imTSqUtPIFGTtM9TzW8xFffgHr
	 Mo2WyifYuhEeaCLUY6vfT0NDN6avBqZc6yaCp0E2JS49Ct7nHOahNNPkqpgZtE1StN
	 zdOwnC9f4SsrM6KVmT/ZNnNra03kYxjuyuyZMLdkbAxa0deqohKqPD9Erf1eu6Ypi2
	 fKPcG8jT6xw09Oa1etUTVjLQgG4ORYvWZGeXN1HwpmlFVDzq43cLuxk4jMjnKPS7ul
	 4JXNUgg6SmZLKNNb2pP0Mq37N+Vq0Olf9Uoy0jHWMXJjMYYwlP+IslQbHL1gUJSvNA
	 cDzvnNxmPP+WA==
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
	netdev@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH net 3/3] dpaa2-eth: disable BH around the one-step Sync frame Tx
Date: Fri, 18 Dec 2026 11:47:38 -0500
Message-ID: <20261218164739.3543969-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218164739.3543969-1-sashal@kernel.org>
References: <20261218164739.3543969-1-sashal@kernel.org>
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

dpaa2_eth_tx_onestep_tstamp() calls __dpaa2_eth_tx() from a workqueue
worker with BH enabled, while ndo_start_xmit() runs with BH disabled. A
Tx from softirq on the same CPU can interrupt it, overwrite the per-CPU
frame descriptor array and SGT cache, or deadlock on the software
portal's spinlock with QMan before 5.0. The worker also calls
napi_alloc_frag_align() outside softirq and ptp_classify_raw() with
migration enabled, which lockdep and cant_migrate() report.

Disable BH around the call, after the lock is taken.

Found with slockdep, a static lock-order checker, while analysing its
report on this function. The lockdep and cant_migrate() reports came
from a test module that runs the driver's Tx code in an x86_64 VM
without DPAA2 hardware. The fix was tested only with that module, not
on DPAA2 hardware or with selftests.

Fixes: c55211892f46 ("dpaa2-eth: support PTP Sync packet one-step timestamping")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
index 6c773ee1b9f39..1e06969b9df2b 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
@@ -1540,7 +1540,9 @@ static void dpaa2_eth_tx_onestep_tstamp(struct work_struct *work)
 		 * when clean up during transmit failure.
 		 */
 		down(&priv->onestep_tstamp_lock);
+		local_bh_disable();
 		__dpaa2_eth_tx(skb, priv->net_dev);
+		local_bh_enable();
 	}
 }
 
-- 
2.53.0

