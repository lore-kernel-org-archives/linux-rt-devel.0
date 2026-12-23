Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026771;
	b=Rdzjf/5XzUIKmHbQlMfNrO1GhTO8FTHVtwJRXKfFzwYd5aik1P9x+3qWPI/D3SF5UlDV
	 P48mdJWPDij1lP1EGCZmCigtNq0xWoOGuq72phWQsxdwbbo5F8iN0G5C3IHDlQRtHMbOz
	 pNMRvaG+1LGTkseay8rLYeNGNCnKrSSbn0JNGbFWOVZmUCCwWLmzlVcOF2jH3jfCeOe2g
	 zDTINIIFsP+0oqQ22b1hzEwUsoVy48cgkDc+2FIx5+HRl95g9FJSwYa1VIVshMTNaVA3Y
	 YQ2tfTLSWlV0vvYFXUdsTd1O0LSIp964v/J9YEHWa8pQHVahoCxNespcA56h3hahO4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026771;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Vlt3toXRUqBL5wbO6RrZO6UfvEroygxy2dDB1/vnM8M=;
	b=rNl4+y+r//WyhXBlNFDoYkxkGsxMUEW4H/IxJqE6NghvHQ+3rA+iu+5cKxXhn5mQoY5E
	 uZKdiTlQJuZUvNvgr4w23AVPB6ydWiinKMlNbzMnt3Ppa0RA/XgNV0nOuSR+uFlFs3pX3
	 dWN37M0sQZgk8pm35yqpM6CjOgeCuUKG8auBSXCTq5YDfzDFDDh/Y6dxcazkKpE0BHDE/
	 apBUG7pYdAAkKdOqp8p/kcn3ZoReChi6fWkVtXMNDkKg6WwJ8ZgfW57o/+UZbHqPZhSuM
	 5FQEptuJqROrbapakOoOt43kOB2C/mPFexwz2oMbzB4bm8Q6rYiTGFAZXgXBUPRnh8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h++qCWJ3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7343A606A31A;
	Wed, 23 Dec 2026 11:52:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h++qCWJ3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE8F01F000DB;
	Wed, 23 Dec 2026 11:52:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798026771;
	bh=Vlt3toXRUqBL5wbO6RrZO6UfvEroygxy2dDB1/vnM8M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h++qCWJ3QjGhxQInP0p/sqvTocCsOf9kjCGLWSO2AEVcdcBnp3kL3fZ+AI6fwOEk9
	 5nz3ka3pQfKBdaRQkTxz3X7AtiN53ZuVzNd0lED7NM1JKCBYbXH1057K37gaXBaTHX
	 etszoIvfLiz/1O1VYonW6f1aYyfBf0cMbfBLByCA2HI13M71uEgLuX5qdn1KLBx6vq
	 AZBiea/n1CNyUNKfWi5cRIQ/0r7MTXejG5Jx5uNNnCS5lFWwrcMDwWsWo9d/4CO7qz
	 l1ZvD6Hf+nKEkiR6RpJJclUU71+xBxf5pczYOJ+cRdfE+BrX6aiu8HlZg3HptxoIDH
	 2Qvga8x82VOYQ==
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
Subject: [PATCH net v2 1/3] dpaa2-eth: release the one-step timestamp lock on Tx error paths
Date: Wed, 23 Dec 2026 06:52:45 -0500
Message-ID: <20261223115247.1345122-2-sashal@kernel.org>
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

dpaa2_eth_tx_onestep_tstamp() takes onestep_tstamp_lock before it sends
a one-step PTP Sync frame, and only dpaa2_eth_free_tx_fd() releases it.
When skb_unclone_full() or building the frame descriptor fails,
__dpaa2_eth_tx() drops the frame without releasing the lock, and the
next Sync frame blocks the dpaa2_ptp_wq worker forever.

Release the lock on those two exits for one-step Sync frames.

Found with slockdep, a static lock-order checker. The hang was
reproduced in an x86_64 VM with a test module that runs the driver's Tx
and Tx confirmation code without DPAA2 hardware, using failslab. The
fix was tested only with that module, not on DPAA2 hardware or with
selftests.

Fixes: c55211892f46 ("dpaa2-eth: support PTP Sync packet one-step timestamping")
Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
index 7c18de041e904..8520e22c7a34a 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
@@ -1400,6 +1400,7 @@ static int dpaa2_eth_build_gso_fd(struct dpaa2_eth_priv *priv,
 static netdev_tx_t __dpaa2_eth_tx(struct sk_buff *skb,
 				  struct net_device *net_dev)
 {
+	bool onestep = skb->cb[0] == TX_TSTAMP_ONESTEP_SYNC;
 	struct dpaa2_eth_priv *priv = netdev_priv(net_dev);
 	int total_enqueued = 0, retries = 0, enqueued;
 	struct dpaa2_eth_drv_stats *percpu_extras;
@@ -1426,7 +1427,7 @@ static netdev_tx_t __dpaa2_eth_tx(struct sk_buff *skb,
 	if (unlikely(!skb)) {
 		/* skb_unclone_full() has already freed the skb */
 		percpu_stats->tx_dropped++;
-		return NETDEV_TX_OK;
+		goto err_unclone;
 	}
 
 	needed_headroom = dpaa2_eth_needed_headroom(skb);
@@ -1521,6 +1522,9 @@ static netdev_tx_t __dpaa2_eth_tx(struct sk_buff *skb,
 
 err_build_fd:
 	dev_kfree_skb(skb);
+err_unclone:
+	if (onestep)
+		mutex_unlock(&priv->onestep_tstamp_lock);
 
 	return NETDEV_TX_OK;
 }
-- 
2.53.0

