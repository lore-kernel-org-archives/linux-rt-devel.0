Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612462;
	b=eeMPcPVFJBcYruFO94ddb6LF9VK7gnpNjZJtbOllHUOGNt2SLwFy6X1EDcW2U1BCm7qQ
	 xWitHhl0rjDonhKfCUC1O9CKrde56mxwiw6wGaA7kPx6XeNquG32rgOp1TSE4bpDDha6J
	 K5BdQAbPPrAoR4zfUcsE97F2gpWZdWbGU3mL1+e/i7AQBcfEIEIxw5Sliq87rt78Hh6VR
	 DwV8KSSnkVXQ6FFT2lLP7iN/DxbgnsTEjdbx3Q067GoyOmJ7sBZCtASzlxBwmvExN1r0I
	 bMJODPgiP6EukVq0A2fVMyig966FfgO4tCiuV7rHersZUuoEbmY38Fuk0nasj4V1oZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612462;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tfrj2DozS01Gr803PY364+qR2T3uTFyq5KH343qQZMY=;
	b=JjvkvbbHMYOKOqdvscT8EE9Pa7OUH0R/mLvWfhQfKm5/bzPiNpsWDizSQqXYlcIA572+
	 Jhnb4V4uMCyyXfkr82S+DNhBlY1ri+9qlKfQQQYp34tV7Jm5dKPdKW05gNrkBc5jWBhpf
	 C5m7ls99jMROK0iHGL7dAzbkXO8eF+ePRuz+PJsQAdnUo+Mo7VRnsFnUdH52okQdme8Rv
	 Oc6UDN9LSATINcRIxxSL8J/1Ee7TgYxpa3PPF8jEsvEDh9FkoOK+CKlsxsjmL8NsBx2f6
	 EgvrhjQUwnaJwK+nhpKJTotfxICaWptsWBHaKnoDQEGK+G+09CX61rcpzdnL0vIyeJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3kUd4Op;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA162606A68E;
	Fri, 18 Dec 2026 16:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3kUd4Op
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 102C11F000E4;
	Fri, 18 Dec 2026 16:47:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612461;
	bh=tfrj2DozS01Gr803PY364+qR2T3uTFyq5KH343qQZMY=;
	h=From:To:Cc:Subject:Date;
	b=A3kUd4Opwb9cbZlbrAuNJ3O3Gj6cTzOmp9v0GS95tO/kUvX/qAQiC3R9P9myT6ajY
	 77P4qD5aBqzGKjRGRUUvyTeypmufT8UmbhOUWreRotHZNvZyfHz9lt3zCaEj1PKk6A
	 tRu/h+Xf2soqhOay5HrSPIjVEIk6A0Ugq3U0YPQkASONobpCakGibyVbMW9R12rohP
	 UcXevDgnd0FFQPbC7y0PowO2wwgODGip+j1wCzDCtpg8jdbqSrqoGwuOzjOlcqB/qU
	 nh/DEPD9U0LbBoP5KK19SF/Kaffctg5gFq9MwEy2J9s2hYXhS2yGOPxYdpzNVLJ0P8
	 nT+XrF201PUqw==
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
Subject: [PATCH net 0/3] dpaa2-eth: fix the one-step PTP Sync Tx path
Date: Fri, 18 Dec 2026 11:47:35 -0500
Message-ID: <20261218164739.3543969-1-sashal@kernel.org>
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

Sasha Levin (3):
  dpaa2-eth: release the one-step timestamp lock on Tx error paths
  dpaa2-eth: use a semaphore for the one-step timestamp lock
  dpaa2-eth: disable BH around the one-step Sync frame Tx

 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c | 14 ++++++++++----
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.h |  7 ++++---
 2 files changed, 14 insertions(+), 7 deletions(-)

-- 
2.53.0

