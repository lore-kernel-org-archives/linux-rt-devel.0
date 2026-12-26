Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798314610;
	b=Q63MFzNR4M/JvsnFVotyqVKFyFn+YR1BqIDEcJkaTkCctdcrvTF4gsBSZh1YQRWKb2o+
	 GMtX5CoT4e7zO3jPWuIVuV7k6nN+sfWSjlh0s2PSjt7QWYUooPnHnvjLazcOi2AqBkzGx
	 Zr+m5FKpF47K2c+wep7FYYMX2jJCWpaKWGwhicTVertoxqVLYZnWj/GYkGXwyO8yCyFTs
	 roGzP8k1NYUakIN7EMC+dRG0RBQ15tEHzwX6b3NWDPSPerZoVNRs87b9YgImoKlFIO405
	 bqRm1o+XPcjO8JQk8CLEV6o+s5rXzK7RDbU0MatRWa6/YPG2wKqaBPeiAuNX7guvXHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798314610;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=KzM3/9hH6GoZDSWRMnzrLXlYx585Q93Wqca98srq6TA=;
	b=VtDukoyco3DmgX9gk5rizyozk8jvSQFs96RqzaMfXc4LEgROh3n1b29qWh4I1yhydEYf
	 il+nWsZnPgimqkKuphC5Sk/DFtBSEKeQALm3PS+4Wtmu0frkSWdg17kXZ7yZg+yM67M0Q
	 8z8e4hG/crJsJtfhTDy21O7Md/kNwMYJlqn81Ef4bIHnfdulmZQfthGnbiwN/7c3imnzN
	 rzxAQojcqkDxa3vyOyefXAFvbVTQDPmMpbCRxMxuAQX2aJ5ophN75SOpUU7AOvY3+hGoo
	 WkC4iy7FYxIsL2A7P3CZ7d4fqmpGPcvBu+nbD2HNc0+2vHyhTEptHfw8vbL+KbulqGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AN0PrFGo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF02D606A333;
	Sat, 26 Dec 2026 19:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AN0PrFGo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 486501F000D9;
	Sat, 26 Dec 2026 19:50:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798314610;
	bh=KzM3/9hH6GoZDSWRMnzrLXlYx585Q93Wqca98srq6TA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=AN0PrFGohFyuDqfJjdYoE1Yudh4Crb4A+3is040T1q9yroRf7w9K/+3sF5Zei+95x
	 j6s94ZJtiA+TyFgj3xy2+GTF+9t2wV4yJrcZMFVMf0o16ADSlNzeTmXduacPWo1Sh/
	 qQy8rBumP+N7RiF5Fvoj/hoE2Re/haecXx2YIzLBpsEeU4VtWm7krFTyINOl6v90PQ
	 VPaGJhMfnlTaQIHy1h+S5h5Atdwh0rrh20C00J1eh+4ueeYnkypzufKRRGDkI9wlps
	 HMit0rW19r2zbobZ2j1H0K42WMmmbMx7fXWSnbiZ9feDawmBUDNFUvcd4ySTKnXIE3
	 0ekGOVN4wq4JA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3D17739253DF;
	Sat, 26 Dec 2026 19:50:10 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH net v7] ipv6: bound routing header recursion
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179831460878.1012555.9034972438178156561.git-patchwork-notify@kernel.org>
Date: Sat, 26 Dec 2026 19:50:08 +0000
References: <20261224-ipv6-rthdr-bound-v7-v7-1-c79b075e5a85@certik.com>
In-Reply-To: <20261224-ipv6-rthdr-bound-v7-v7-1-c79b075e5a85@certik.com>
To: Dickson Wu <dickson.wu@certik.com>
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, andrew+netdev@lunn.ch,
 david.lebrun@uclouvain.be, alex.aring@gmail.com, andrea.mayer@uniroma2.it,
 rostedt@goodmis.org, bigeasy@linutronix.de, clrkwllms@kernel.org,
 linux-rt-devel@lists.linux.dev, sdf.kernel@gmail.com, kuniyu@google.com,
 wang.zhan@smartx.com, mkarsten@uwaterloo.ca

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 24 Dec 2026 21:28:27 +0000 you wrote:
> From: Dickson Wu <dickson.wu@certik.com>
> 
> The SRH and RPL receivers call dst_input() after looking up each next
> segment. A non-loopback local route can re-enter ip6_input() without
> consuming Hop Limit, so a long routing header can exhaust the kernel
> stack.
> 
> [...]

Here is the summary with links:
  - [net,v7] ipv6: bound routing header recursion
    https://git.kernel.org/netdev/net/c/c61150301906

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


