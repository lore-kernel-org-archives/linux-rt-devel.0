Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645914;
	b=ZCxue5Xv//BjOVCyn3IXP8YRkq0w+L7te2bz4FDKP5Rutwjh6le3doZ5D/CNArvh2GCP
	 KkR+Y1a9vvb1qF+pBGeTPXw9H3+DASogJ1QCGFztAe1WNz/MeVwaCCtx5vw1RWS+xlqku
	 KmT9/upzSazyJjIuQdCfLWvRQ6bElRzhUBuCcjKROiEZZ+FpSU6EVaFyGhZW/IDucnLXR
	 32UEXlbNRUHJYYn616tHVMqef8KVTO2O/F3olPOtTbME9T26ZzTbXiRlaibnLx3bWMZfA
	 yu27bNPxfgjdawkg5P7WzsxHeqBcPC/1HexopHAL3I4FOT+wItHxJXM42HP8vQsD7dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645914;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=g4Wh65QbZJAG0b9GDFaDNrkxMcx7Jb3AB1qXEjYif2d+BX1q/P51J5W+a58BuCRUjsZd
	 9SUtZbjZxhXwIfrkp08G0KtOVh+ZXb5O+x37mk+7l39GwKRy/+k8HCyuQM9gNLKQ8IQau
	 8ds2rhZEuUfR+f7u5aIXwxzOmK9Gibjfv0WTUF/JGF84EpaAbMqWt1QkLf1KPm3Opbaj3
	 U4pj3/BsWS3nygMbcN0fYwpqFxKSi1RJS2o296mrxq2HW0WfEVSljlECHZJxB5j71FR1j
	 yWzzrY5vnCevT5AE4g6dKAhyoHHVwpwWDcmm+/e/sBUqbthU5rbTylgaJfhlmcBEBXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUhSuf8s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3478606A31D;
	Mon,  7 Dec 2026 12:18:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUhSuf8s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EBC81F00936;
	Mon,  7 Dec 2026 12:18:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796645913;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bUhSuf8sLuBL8kxef8s2ahCkauHGi8HpYC/TCBctncPxagLCvcB81z+RV7IDL00ZG
	 /pMEqSuM4BQZricy3SUXEhh831yRz6nNrXSjCk82/dCkOQAh7+Pu8Y0nf8YBBwZCni
	 OrUk0XawgLnqVC16RTL3J3M8oUkBJ9WCcTxCpwvvhm8aQwrkP3TAamm9DuAh8Ukt7c
	 gtzO4/Cxk/Wax/6r9XQIfOLaZLE6c/rWfl3qgqA9tDDy53OVJUteooZt940JZ/QgXP
	 WvY/P9lWJ81N0J6Zw7Bit8CD/rtsDyom+I/W7PGczlDVdkAyepE55jKlT6rAX04URw
	 FRpaZUSdHVPOQ==
From: netdev-bot+sinfo@kernel.org
To: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Suraj Jaiswal <quic_jsuraj@quicinc.com>,
 Serge Semin <fancer.lancer@gmail.com>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
 Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Subject: Re: [PATCH net 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
Date: Mon, 07 Dec 2026 12:18:31 +0000
Message-ID: <179664591192.3307.9932457537290365759@kernel.org>
In-Reply-To: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
