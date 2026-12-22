Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965460;
	b=SAirzUxy0dIC57HMHDqQyHp+Xhm3BiEaDt9kNJp8XEjmK/cyzzTJGYEZ79wS/Hx/8X/f
	 oSv/rGtjWZmuFl7zI5iaGkUeiAtYyZX8CeO/9FF3wUZ5VeygYtxzXb0EcuqvRPXFUR2yO
	 0YEwVQQ3A1YjLQ3ZxBGynjWbSwFYnMK3h6a+pMpsha+aWLCJiTnK4dqfRXC3+h4fpk12G
	 VIWeK7EdAgUMCcYI511FIB3zUKkq2ucNcsAaMzBx0z2lcxuQj/1NyyxIty8oGGXhrg0k5
	 xxM8hPyBPLX77vW+VFYaxfxecuHujWOsUd168aL5YX3zPM4m2bZHaRSbkNW1J9ViTKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965460;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=u5hLui92xRguNetGcmE7E+dnAqHGexo9qLBFoDEQbko=;
	b=zMWh/gqlipX8KD3WB/HzfGjwuHexYqac4dnuyBm24Al1x+ahIWixFY4CGTYxZnMGCAc/
	 GPwngNnQyHkyWHI60/DBe+TsZbYUbFucR88g3ByVCZMGt/jJyVeirbNFQmF7JaalDdIsJ
	 iB4ONlWsf1fdOtaJyl5tm0aEnIlkxlfzMt++wRMYl7rxjVsUZ2o2ZIJSgglm0FHGIx+pq
	 LnQ9NtgAsyAHc+kzMBr/5NgBh+4SCyy7IqPBqu8jmTx8FjJjTox0oWXJRx5xb17FH4rAh
	 tHUvRsHW0WKmic7ItcMV4UzegFgSfd4jB70iqtPPgBR05EmmRGKN9TqJSLwRRCm4RRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WXD54gN0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54FD9606A31A;
	Tue, 22 Dec 2026 18:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WXD54gN0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 651A01F000D9;
	Tue, 22 Dec 2026 18:50:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797965460;
	bh=u5hLui92xRguNetGcmE7E+dnAqHGexo9qLBFoDEQbko=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=WXD54gN03VBKDJ/Jwebt+pvcaWWAzGhJuCBBzhFJ1VScP7xSBZtwXXqrYSmoP+dCV
	 K0uqEg2ZX/Yd4/EQzgNfWBJAANorCYfVg7dDSXAmjNIuMoAbcOU1rv7eyoRgtm1Z3K
	 JRMWigKFsQXdfpkS8Upz+vwQRZzZxURlQtD7IF0IPP7IheO43qjjB4ICI5/AtNIwdq
	 6wDkO7cB4JXj9ZY04b84OBcrQE8P/Szdv85WEzFpChi13eFhiJnWvl3fnkx+6vtf4R
	 cT190Q7Dx/Rx/r/N2iPSu3jNZpblJs4Rggn3JP2H8OVO0NHVsUi6lWUq9qsVj7KvZU
	 otq47JZ6LF7oA==
Date: Tue, 22 Dec 2026 10:50:58 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Nickolay Goppen <setotau@mainlining.org>
Cc: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Vinod Koul
 <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>, Bjorn Andersson
 <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa
 <abelvesa@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt
 <rostedt@goodmis.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 dmaengine@vger.kernel.org, devicetree@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, Sireesh Kodali <sireeshkodali1@gmail.com>,
 Vladimir Lypak <vladimir.lypak@gmail.com>
Subject: Re: [PATCH v4 00/16] net: ipa: ipa2 support
Message-ID: <20261222105058.7e79b6ec@kernel.org>
In-Reply-To: <20261222-qcom-ipa2-support-v4-0-ac7b6601260d@mainlining.org>
References: <20261222-qcom-ipa2-support-v4-0-ac7b6601260d@mainlining.org>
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

On Tue, 22 Dec 2026 17:43:14 +0300 Nickolay Goppen wrote:
> This series adds support for ipa2 to the existing ipa driver
> It's a modernized version of this series: 
> https://lore.kernel.org/netdev/09719f6e-a886-68b8-3fb9-cc0a92db41af@ieee.org/T/

## Form letter - net-next-closed

net-next pull request for v7.5 has already been merged, and therefore
the net-next tree is closed for new drivers, features, code refactoring
and optimizations. We are currently accepting bug fixes only.

Please repost when net-next reopens after January 4th.

See: https://www.kernel.org/doc/html/next/process/maintainer-netdev.html#development-cycle
-- 
pw-bot: defer
pv-bot: closed

