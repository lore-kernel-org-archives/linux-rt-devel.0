Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820442;
	b=M7yW7qPDMUXOeIlsKyJcWNzwdgDHWHfrLxooXEAIAdEhceY4WEC5Ir2ArBymC1nB4PlR
	 MEYeOFoMCoh/dMvgV77hYupAI9jooIzbretC7vSFcs8MgRXWuLUEBPgUzcWe0LHs66dqr
	 w6unUOxg8DpQskXbIyZIZaQjzNtgzIYk7HAvWDDDfDgSBzY66An9U0XCJytKDLxrevdI4
	 8HyzIdKveDLZMQDIIPz1sHKtwHQWUM7xATaUPEtAnQ3KjeWAh9Ja8zBBeuidq7LDJ8Sos
	 06k+UXn6UtYnJ/3jWv9AY3JKaT4YhjU/RqrSEjlDeQIGjHyE+B9RUKZjIy0133sFKiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820442;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	b=wNZWx0mKkE5sVP0FLuVgv20REHxmJKteAbgbZNWChF6AVBgQkblD3KEMScqgIbSr1P6o
	 yKkbbeZr+dSpimqrwLNGfjDzhmmb/DanV19XB+JCgu+7zVCV/rxQ9c7amXben8XVMQSLd
	 X4l+P7+JmuhBzx5UaEBKEDb2exnPRPrBiZrpdTEEArTQOytlBfRRGtgY6984Lo1j87zDN
	 9DAAyMdn1B85SKbAtts/kQUx3X/SBabvZ8vimwCxOf2n3l0QGaT5ITsYvz7NBCMlAdVus
	 LWCD8XzPfQ0twetTHWf64D2jKxmcNwVBQ7kkwzS7XtJJR4tjEikTz//H7sJoFQJdYtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5DxWUVb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0804D606A32F;
	Wed,  9 Dec 2026 12:47:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5DxWUVb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 851051F00A04;
	Wed,  9 Dec 2026 12:47:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796820441;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m5DxWUVb2uL5WPQ+JUted0Ww21v/fhi2hQjlf+Rck7SA4F3srfCsnAUXIaId2Nutb
	 v+NZLvHIi9C/gGkxNC+Tali0H0Cz8RGnRsLSXTDqWr889EZAzRWY27HUPxIqOTvceH
	 mCgtbtoj16qY6IoXN63K8M2cgmYJkuf9a8MPpQ8GozFGEYpgAzyLE2LWD6XUg55KBa
	 HtiL8Cmf9wdw00Xr3t27Hm6nUMyApyi2DJP7aWtirINLoiRWAiOF2hXa2GTisxAv9v
	 XsasQfJR8LMnZamCTaMrZjM0hAM4dvBm0sv6hBTigWct1k8zLCO/U00eo019t4c6RA
	 3cwALNaNUKoRw==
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
Subject: Re: [PATCH net v2 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
Date: Wed, 09 Dec 2026 12:47:20 +0000
Message-ID: <179682044002.3307.1803714194895910268@kernel.org>
In-Reply-To: <20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com>
References: <20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com>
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

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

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
