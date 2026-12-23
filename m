Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026772;
	b=DWwZxz56ASjU7Oxzuf05R0Ya1mdvwTjqy/BfkpXcDgYeN54dJjAV/xOgvxoi8SNhIJ+W
	 GFxcoh37MaMBItLRUXhfdZn9G6jC5xsmb4YB4f8p16YR+SgzXOr4KXvpe+/8MVYTrE+z/
	 aFc6eC01MJGiRjE64Rfpuaqe01HlFc5w5Kb62tlflz3v1H1doJnkgGanhikLwIZGXd+hY
	 3RB1Bk+J4M5rGWW+mkVXCMf8sSwl3lYmKeLsyVEMYu0mHAHqGJb9FYmvzY2ZF0BRocUKP
	 QNrucdeqbbsY11A8kIGSvyWDRVfVVyRCxCWxa/z4xmoOiNM4H+IwpKvPs696+TaI4qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026772;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5JLuo91CUE8ImQjjG347mZt57MGhLPAxokMOr+TI164=;
	b=vnkMmVXUsdoCn9nQES+NoYL0rfW7ACOP7M1A0M4vX0UNHoZuGKHV9QCHiOfrGDwtGDRY
	 zSBEtIVeYJRnHLDj/PBppZn5zgTkjRarvqg1cxCUmzQNwnoK/I/o9FoHbQ6TSiaDMZufH
	 LIBpsUxSdP4GsORGlZytREY+JywxvedjbkkJrY3VLUEYF0YcBL4Gh3RYYUls7gnO9kYlh
	 VvZIPuGq2csBjxepOQnBYKU71TGELQtBVhFCLhlrYsHzqyLBeoT3WbYXS2xce8kWhD2SP
	 oDcMOpKEk1i8MemKWwXJNorVo9Dr5Z6U7Bd/0/sscfaZ2oLbkouLitjzxmA1JIrLHvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6tYfHep;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3BF9606A33C;
	Wed, 23 Dec 2026 11:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6tYfHep
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 500011F000DE;
	Wed, 23 Dec 2026 11:52:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798026772;
	bh=5JLuo91CUE8ImQjjG347mZt57MGhLPAxokMOr+TI164=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a6tYfHep+UNbh1dLQ8wYLMEXw+P/medX0VMp+0jRuDhXyFTK7dFz43YkYXgYRpwR3
	 sdZSoFsL6o3a6T8yKDNZYX8ALxZ2Ku46FneSdTcC4AM1uZv3pX98ksmqVWFGCCk4If
	 xKG/e7/IMt/5/2672o7PTC6uJXh5pQFThMSvxKSVp+UKvfD1M8Gu8UxGrhr3U+yd/t
	 Y4fhh8YOrRu+xOZsYRifcYDCb9bUyaxf0c+a9dAZSYRmRwTsZzg3suryNS8KEwBCDz
	 B+Y4onTgr/hAnhCV8FDDF9YEbRtTEusBye+pZDf0KzFIyQuCSFbi3qLf85jYuBibR/
	 /FRLrGC44wbaA==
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
Subject: [PATCH net v2 2/3] dpaa2-eth: use a semaphore for the one-step timestamp lock
Date: Wed, 23 Dec 2026 06:52:46 -0500
Message-ID: <20261223115247.1345122-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223115247.1345122-1-sashal@kernel.org>
References: <20261223115247.1345122-1-sashal@kernel.org>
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

onestep_tstamp_lock is a mutex, but dpaa2_eth_tx_onestep_tstamp() takes
it in a dpaa2_ptp_wq worker and dpaa2_eth_free_tx_fd() releases it from
the Tx confirmation NAPI poll, usually on another task. A mutex must be
released by its owner. Lockdep reports recursive locking when the work
takes it for a second Sync frame before the first one is confirmed, the
workqueue code reports a lock leaked by the work, the confirmation gets
a bad unlock balance report, and on PREEMPT_RT the rtmutex is released
by a task that doesn't own it.

Make it a semaphore initialized to 1, which may be released from any
context.

Found with slockdep, a static lock-order checker. The lockdep and
workqueue reports came from a test module that runs the driver's Tx and
Tx confirmation code in an x86_64 VM without DPAA2 hardware. The fix was
tested only with that module, not on DPAA2 hardware or with selftests.

Fixes: c55211892f46 ("dpaa2-eth: support PTP Sync packet one-step timestamping")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c | 8 ++++----
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.h | 7 ++++---
 2 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
index 8520e22c7a34a..a0d644365c7f6 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
@@ -1241,7 +1241,7 @@ void dpaa2_eth_free_tx_fd(struct dpaa2_eth_priv *priv,
 			shhwtstamps.hwtstamp = ns_to_ktime(ns);
 			skb_tstamp_tx(skb, &shhwtstamps);
 		} else if (skb->cb[0] == TX_TSTAMP_ONESTEP_SYNC) {
-			mutex_unlock(&priv->onestep_tstamp_lock);
+			up(&priv->onestep_tstamp_lock);
 		}
 	}
 
@@ -1524,7 +1524,7 @@ static netdev_tx_t __dpaa2_eth_tx(struct sk_buff *skb,
 	dev_kfree_skb(skb);
 err_unclone:
 	if (onestep)
-		mutex_unlock(&priv->onestep_tstamp_lock);
+		up(&priv->onestep_tstamp_lock);
 
 	return NETDEV_TX_OK;
 }
@@ -1545,7 +1545,7 @@ static void dpaa2_eth_tx_onestep_tstamp(struct work_struct *work)
 		 * confirm the packet has been sent on hardware, or
 		 * when clean up during transmit failure.
 		 */
-		mutex_lock(&priv->onestep_tstamp_lock);
+		down(&priv->onestep_tstamp_lock);
 		__dpaa2_eth_tx(skb, priv->net_dev);
 	}
 }
@@ -4901,7 +4901,7 @@ static int dpaa2_eth_probe(struct fsl_mc_device *dpni_dev)
 	}
 
 	INIT_WORK(&priv->tx_onestep_tstamp, dpaa2_eth_tx_onestep_tstamp);
-	mutex_init(&priv->onestep_tstamp_lock);
+	sema_init(&priv->onestep_tstamp_lock, 1);
 	skb_queue_head_init(&priv->tx_skbs);
 
 	priv->rx_copybreak = DPAA2_ETH_DEFAULT_COPYBREAK;
diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.h b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.h
index 8f6db8f69d431..978346d2519fa 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.h
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.h
@@ -11,6 +11,7 @@
 #include <linux/if_vlan.h>
 #include <linux/fsl/mc.h>
 #include <linux/net_tstamp.h>
+#include <linux/semaphore.h>
 #include <net/devlink.h>
 #include <net/xdp.h>
 
@@ -623,12 +624,12 @@ struct dpaa2_eth_priv {
 	struct sk_buff_head	tx_skbs;
 	/* The one-step timestamping configuration on hardware
 	 * registers could only be done when no one-step
-	 * timestamping frames are in flight. So we use a mutex
-	 * lock here to make sure the lock is released by last
+	 * timestamping frames are in flight. So we use a semaphore
+	 * here to make sure the lock is released by last
 	 * one-step timestamping packet through TX confirmation
 	 * queue before transmit current packet.
 	 */
-	struct mutex		onestep_tstamp_lock;
+	struct semaphore	onestep_tstamp_lock;
 	struct devlink *devlink;
 	struct dpaa2_eth_trap_data *trap_data;
 	struct devlink_port devlink_port;
-- 
2.53.0

