Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612464;
	b=RuOVVLyaEaigfRTwUtXMCBILvgqXfiSWyXVeYf22YPH+LWAs97iaagj16ik9vqjoGQ8j
	 TcPuPXxDjwm1v7l15/bEJP3f3tCVDoDDTE9cY1R2AbnxklNGafNwpM2ZHHiFFIoLqoCYU
	 NRFIR25vChel9cUC972fBmMrnc73ufFWS6a2z0WU0d/poYP1BEYhfXWZI9cJuUjEaTr48
	 li3AjZzYbjJ6JaPt3MccRYLa9WRqkEKYoxdyDQb3t6Rfl9dRxpPyR4qWVyh7daonolLIY
	 YFiVG2nngtt/eB4XGgM880Yap7OgPWuvdIjXhKLxfb9jhK1jgPKqN/gegP9GOdRsiWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612464;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MLhjVYQeTfGUfnl+P8ftasE6lLjnj1gclJooiOtS6jY=;
	b=35gAeJPKsfvc4XJQFpIKHrRtUXvHatFUNLS2hq1ojrGUIZH+2bJEhfGq/9duaPRRegL7
	 3KUNV1boQSbqzX0Rq4ifrJnUpTInqQHp9BSvTfCYJl1KUDbTK87K7rPW6W10F/u0dzpvO
	 m8eG2RNdTtWQui9OT+hsi3M1xOFYrUxsMuxf1STvsbIyfUT6Zm62Y1XkkxXzSsIxFLkuj
	 yb+rV7HSniUlydFoZlgc3zcTUfbXROwfi6NhIC/0s6GlNm+UFVaJmyHSWZ1xLQ1REF+lt
	 /IwEibY8hfTeYDB86XQwm8ijDMLv8e5t9XMz4XTAI//zp1PwGBRJCX/c4rUi2kIdK9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7drBJyJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A8360A2614;
	Fri, 18 Dec 2026 16:47:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7drBJyJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 012771F008B4;
	Fri, 18 Dec 2026 16:47:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612464;
	bh=MLhjVYQeTfGUfnl+P8ftasE6lLjnj1gclJooiOtS6jY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H7drBJyJc0rnacKIMZYVaJxNljeZpvyh28ZbwMH09u5oUUFArjCgQVwwpaXExzF5l
	 x0kyqLpsgq203+Phc/nz5359VisfAzhdg+VGfGMSKQGHraBLfJEBt3W8cUZYLjdcPI
	 Wvf3Bzkfw1k50Ny0poB/MaAnUX450sdAeDqDBvIjOAhIC+Q7mR/5zWN+AxaR56IuUP
	 YrJagq1t4OIE59EgtEvh91fV+GH4ZzDBD3BRAoWV5BxZrvy2zpS07MfHHW35+4KPVC
	 de2x3dvcL+Z66fkrqjcyHNKrdpShKgZwKSKlKzCvqyu7c1b6uzeFujRawUlUxdPYRd
	 /76GKQJSbYNpA==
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
Subject: [PATCH net 2/3] dpaa2-eth: use a semaphore for the one-step timestamp lock
Date: Fri, 18 Dec 2026 11:47:37 -0500
Message-ID: <20261218164739.3543969-3-sashal@kernel.org>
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
index bada62a994a83..6c773ee1b9f39 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
@@ -1235,7 +1235,7 @@ void dpaa2_eth_free_tx_fd(struct dpaa2_eth_priv *priv,
 			shhwtstamps.hwtstamp = ns_to_ktime(ns);
 			skb_tstamp_tx(skb, &shhwtstamps);
 		} else if (skb->cb[0] == TX_TSTAMP_ONESTEP_SYNC) {
-			mutex_unlock(&priv->onestep_tstamp_lock);
+			up(&priv->onestep_tstamp_lock);
 		}
 	}
 
@@ -1518,7 +1518,7 @@ static netdev_tx_t __dpaa2_eth_tx(struct sk_buff *skb,
 	dev_kfree_skb(skb);
 err_unclone:
 	if (onestep)
-		mutex_unlock(&priv->onestep_tstamp_lock);
+		up(&priv->onestep_tstamp_lock);
 
 	return NETDEV_TX_OK;
 }
@@ -1539,7 +1539,7 @@ static void dpaa2_eth_tx_onestep_tstamp(struct work_struct *work)
 		 * confirm the packet has been sent on hardware, or
 		 * when clean up during transmit failure.
 		 */
-		mutex_lock(&priv->onestep_tstamp_lock);
+		down(&priv->onestep_tstamp_lock);
 		__dpaa2_eth_tx(skb, priv->net_dev);
 	}
 }
@@ -4894,7 +4894,7 @@ static int dpaa2_eth_probe(struct fsl_mc_device *dpni_dev)
 	}
 
 	INIT_WORK(&priv->tx_onestep_tstamp, dpaa2_eth_tx_onestep_tstamp);
-	mutex_init(&priv->onestep_tstamp_lock);
+	sema_init(&priv->onestep_tstamp_lock, 1);
 	skb_queue_head_init(&priv->tx_skbs);
 
 	priv->rx_copybreak = DPAA2_ETH_DEFAULT_COPYBREAK;
diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.h b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.h
index 3e0acd15549e9..72c7eb77afa59 100644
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

