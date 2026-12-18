Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612463;
	b=AwKvIymlz2NJufOPK9wQH6FuihPoMGzPnP6Ck0HILX9yizePHzcd340fe1gT0mYIG9I3
	 TXO/AnW1yezwsrGFH8lhVLtDm6KAyk6Bf2nMaCl3smyZ+HAKAJkXrseZNTacf4C6f1SwB
	 EHuQe5gRWS84NVmfAhTn9Sy3vmaOkNIsQNPoz936e38fhaqCHH14HYWT4FClyAsWEsEha
	 nwF7sn+oL5RQqREUhsN+CYhC2Ofoy6S2E2lwXxcCTKX7GKeNI4uw1PduO0DSpY7CL2wJg
	 SF4J8w8IFFOJhJddf7OJE469GuR6yvjOTw0pqu2UYsXfG6VGmFuZ/0G+fDoUIFED0Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612463;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MLmMwHWMCYc/HQkWSCpcqZvFBkD7H5pb8WrTR+ua/Z0=;
	b=qZr4QRlVPB55RJxzrEntu3ZRziKKaczw7aWN4KB6g3LSeQ7g7eYM5eycm5AQHP9f6umF
	 foiiNZt/YC7jbsZfhwnxphehwrYIJvROlnSdqXTNyaeQ0dBbbr0BE0aL4n/CLgyE2GCMX
	 cduTs2axZG/DT9O3jv1FmxypyGT6NIlqPrVfURBI0mj+LgUYhnlHYkiDLoCodYQCijlLc
	 6vujgpTpxvoSpOHJCBXIUC4gcsuGJwxgIwa2Ts16DooC+JnmGM6447knydMZxQDbCooF4
	 TAr56WBi32GXpL5HlvEHu5+9DXdS4qUUYZa9y+l1M49CWhdIjDLIO1BQnVQ+ch4tAng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bPRDC48R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 325F0606A68A;
	Fri, 18 Dec 2026 16:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bPRDC48R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83DB91F000E8;
	Fri, 18 Dec 2026 16:47:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612462;
	bh=MLmMwHWMCYc/HQkWSCpcqZvFBkD7H5pb8WrTR+ua/Z0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bPRDC48RWbsv9u45Zd8oaDSXnH0wzhpoNu/JWcmaoQUupy72Q07HXwfUk07J9uaZR
	 HkeC8ELkEUh0Wxg6haKrtYRIxda1+POmP62334xSs82LoRb/IuonNs59/yrlWWOgL9
	 xgvV8KE4qO4bVaY8PIwxtZgk4XUUD+wZUXUNJK+ll46LYM14fiE71tsB7G9C6Q87i0
	 I8FZwQzv6n6en3TwhR8nfhYYFelF7QpJwIa1b/xkBUx4mA6NWahSfqfwMUSTc2BxWc
	 w4ufAEYqcUODbiJKzxKd1HE2eYGaY5yFZtBGRYylFq3LZTGy+dBUtnqaaXZldwnx10
	 D/7RxI8VVXI1Q==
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
Subject: [PATCH net 1/3] dpaa2-eth: release the one-step timestamp lock on Tx error paths
Date: Fri, 18 Dec 2026 11:47:36 -0500
Message-ID: <20261218164739.3543969-2-sashal@kernel.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
index bb3c55d84d89e..bada62a994a83 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
@@ -1394,6 +1394,7 @@ static int dpaa2_eth_build_gso_fd(struct dpaa2_eth_priv *priv,
 static netdev_tx_t __dpaa2_eth_tx(struct sk_buff *skb,
 				  struct net_device *net_dev)
 {
+	bool onestep = skb->cb[0] == TX_TSTAMP_ONESTEP_SYNC;
 	struct dpaa2_eth_priv *priv = netdev_priv(net_dev);
 	int total_enqueued = 0, retries = 0, enqueued;
 	struct dpaa2_eth_drv_stats *percpu_extras;
@@ -1422,7 +1423,7 @@ static netdev_tx_t __dpaa2_eth_tx(struct sk_buff *skb,
 	if (unlikely(!skb)) {
 		/* skb_unclone_full() has already freed the skb */
 		percpu_stats->tx_dropped++;
-		return NETDEV_TX_OK;
+		goto err_unclone;
 	}
 
 	/* Setup the FD fields */
@@ -1515,6 +1516,9 @@ static netdev_tx_t __dpaa2_eth_tx(struct sk_buff *skb,
 
 err_build_fd:
 	dev_kfree_skb(skb);
+err_unclone:
+	if (onestep)
+		mutex_unlock(&priv->onestep_tstamp_lock);
 
 	return NETDEV_TX_OK;
 }
-- 
2.53.0

