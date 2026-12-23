Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026774;
	b=jlA1FxyKmp0Lhot9GMNTxWD/qMA6KckX00TyV6Jny1yQPA8L7wA9qdeOQ4p02Rzvl0IP
	 yJ0mUeIr9iT8M0JkAcdJD9DGWwEswOxU0mcKqyy4GB9FDNCJMp1hwTzsTEeFmYdv5jKUq
	 e/A/oYRHj1gzi7Gcb5tmd1NeqTFXcshmf3WN+mQD2+zYO1siz1HhaP43QsOE8erzmIuxe
	 xjWG2ITXLO8LWi/PGHai6qLtNqpn733dxc7kYE4v5h/Y0w7bU5Aet4KjcfTjOPOx2+7vP
	 6ZXKJnZ3xbVr0E+HtM1fS+ZWwqmzZv1v/A7i798jUCK9ZMXhDWss7eROfQXHVrSslUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026774;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=oPOOg+G5/UUlZj9v7KQV+Eos3X208mISYKo551e5kys=;
	b=Wnpb9ERSG9R5Gep97Fe7kiyPjvOzgKeOkbTy6qHGq7KmBGZnHuOObEvoKd2Z9QyvrV1V
	 J5WAaCgyZu6mUOuW54vCzc7mM4Z8j657GPJR7kgR6VlqSKG1m/C95YtHsroWB7F8CAVxV
	 Nq1ka6IWJCHa+olGJm/A/Z8E6IyBBOhGEJg0GeiZ6KhtnpYr77M7YdWu4lhtu4eorbJ0a
	 TNUGcDFY5ypy+vPDJ08GCz2XQCzghUSVfpTt89xle8F8i3I07BA7tS0mZ3tLeHDtFbhcd
	 mJ6PBGKmgT6+1YvwPjvwL36vxUon5EFO1o42HJf/cEXmdlU+sGPJk21QZDykVf7MXkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l63H4jLv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B423606A333;
	Wed, 23 Dec 2026 11:52:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l63H4jLv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D206C1F000DA;
	Wed, 23 Dec 2026 11:52:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798026774;
	bh=oPOOg+G5/UUlZj9v7KQV+Eos3X208mISYKo551e5kys=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l63H4jLvLhKHXVMAzMp/ASDap+bVSv3YbbOYkcPhNhfeMLbAFbvo1Td7KnuGPzk5k
	 tDVfnSjFazF9JsFKXFvDZhbH7G2tK4p24rRbc34eIoH5W3ApA3fji8wQocRyK7PKtB
	 IXps4BGKmx8YaJ/d48L+0eSBh4al2Ne1YmP/StvIvPZc9DdrKyom2myzPB/eSKnM/7
	 1ZyYcCJOvWyjqFu9MfR2TE3gQgJxrpcRDPgupDjo5zhkKSKjmuMy0wXSLV/AXXinqs
	 RClOGplzuq5KHn8LSy2OckgYBZC5GG5F3h7DH3Z5MZxuwPAb8cNvymImhYF2k8dm1l
	 /HAnDJKO35fjQ==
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
Subject: [PATCH net v2 3/3] dpaa2-eth: disable BH around the one-step Sync frame Tx
Date: Wed, 23 Dec 2026 06:52:47 -0500
Message-ID: <20261223115247.1345122-4-sashal@kernel.org>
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
index a0d644365c7f6..440a1541730a1 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
@@ -1546,7 +1546,9 @@ static void dpaa2_eth_tx_onestep_tstamp(struct work_struct *work)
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

