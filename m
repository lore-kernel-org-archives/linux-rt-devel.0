Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985630;
	b=y4n4qOh1NoTwmZNasBdpsCkd3ekJLuED+VDmMuL0ddN0SpSQGCVeVMdcRrDpvQpvhNzY
	 eGfGmCPQVsJOflePVOT/ZzJ5fdRKWXA6qxDTewvuD/nq6P3UpiM/yQIVmBJpCg+ZJVMZU
	 8YmZe86XPnyPCd1LAoIKOV4oo2sPtYJgL1BVfKTUesp50NCfDCLKRnRt7ndVEXMXRHfK1
	 TkLUYmJ4RtSKW9tsfqfhfQfQgm3ZBR5zfMwt7B6fFuxwaPPwJOIkLwmOfeankel3LR+Oh
	 in8pJe8YJXs7fdUBm5n7Tund0bxe6tMuqrlK+ZEqG//r1rlbq/YsJnBL033fEbG7FeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985630;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=48/1M+oo2kBqn/+MhJ0Y2GQXCOUhIrBwmEuL4lhkzTk=;
	b=4LndhJwuf4kcNGHBpXGCLrD3xxefslTek5n1G/hknGxMsHolIGpU11pAQoQhqe1K6wxO
	 CP8OqJWqWz5K9NkYFkL8ixqzUtBAlZgTs+EiC8chBTsBIdryBoI9jYCATTHJ8UTmsLDFe
	 G6Hvk4tUqa+DUkw6tCZD/oGjCIhr1KADalYlQkdA5idSak0hdVjBFylAQilRVkwdIxExL
	 nBdK+57AgRLB4LsP01HUMPEv3xIwk7yyj11J5D/xMl9remn4Z03BIgusARH1mOk/Y6kzh
	 zQYStXDGQEH3khVElsBnuIwBYQ4V7gbVssoMZ5CswsuXe21CHBaG4EhY0XlLO3VkF1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O/L+ppDf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3856606A31A;
	Wed, 23 Dec 2026 00:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/L+ppDf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 235791F000D9;
	Wed, 23 Dec 2026 00:27:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985629;
	bh=48/1M+oo2kBqn/+MhJ0Y2GQXCOUhIrBwmEuL4lhkzTk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=O/L+ppDf3HSaaD2y8LxaiUXN/KmLlCGV1acx3wAsxTVznjVxzGeFvq5BQovPBlmse
	 ROf1Xn+njaxEae6WMpiqAZW3TkUQUexEIuNtL7YQW36o+lDL4MN3k6OV4iq7aF/Oc3
	 f0q7GJYQnaNiSaUVmN7nCYuTSswfoiwmkG0bBjxSivxr7omeDRpLql+1xDuxZAIVwp
	 pvBsMnhhg0g/sM6In4yUHHIuiY5RJZWwXnALDp/UfSk23cldCN5eQ9gxtWVAFNx1aM
	 OMcWErmWI8qjIwZMRmHMeJUdLW13C9iY1vhGGxwQaaHUxAvpRBW8O7qdAuia8r74Zv
	 YRD6sNmSY30Bw==
Date: Tue, 22 Dec 2026 16:27:08 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Ioana Ciornei <ioana.ciornei@nxp.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Richard
 Cochran <richardcochran@gmail.com>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, Steven
 Rostedt <rostedt@goodmis.org>, netdev@vger.kernel.org,
 linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH net 0/3] dpaa2-eth: fix the one-step PTP Sync Tx path
Message-ID: <20261222162708.545af641@kernel.org>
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 11:47:35 -0500 Sasha Levin wrote:
> The one-step PTP Sync Tx path added by commit c55211892f46 ("dpaa2-eth:
> support PTP Sync packet one-step timestamping") has three problems.

does not apply please rebase & repost
-- 
pw-bot: cr
