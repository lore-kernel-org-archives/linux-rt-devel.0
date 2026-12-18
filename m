Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575028;
	b=KbgUFeDZjyJkQGxnLr+eYHtvqnnz/Kwm3mxLWbcdL11ATHKMwyWCTpzXKTB1cb/AEn76
	 V1CG+lEUuD5W1+N3pGEZAga67ffw7CHiZgzcVIsUdLL8Tfgs1bWHjNLglbUbOjYTNiXCh
	 91BN0TAHJ2n/U61A/+inFkN8ubtOYHnNT1obIsufHin3Zz5OSgKT4dLzVgQA/WHbZgSU2
	 EH288iDYEpxLeSKdrmPcDIWdSwKvchlyTZMBOxbXV4Hvo9omvhi40MenBRZuBdLeHNCMQ
	 Es7qMPcGSmOqkVSnUCmf77QjhMvemKDX5qvNlyPGcxku9C6WoVzSAW0vz8YbmGpde6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575028;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+zP0Ep0Pl1raf9k2302UtHHkg1SMNBAj1qSkBfSHM/U=;
	b=uZyF9wn+VRYW87O9P20pHS8M9vEJMl4wLoErV4eX1MihS0irWC0KriUMrS7Gu7KDdzOP
	 4cBM1FAbwXuxl5JlKg9jBIyU4tYq0ljoui2Uh8S0oeCeyJqrLGve9JLBBRqh7cfxcUHLJ
	 0YM8f3yJIsrdd26+KCGYxm5yHCHEkge7iuRnwO4sOu2gVveEzBy5QseSaSt0Ow6PgWfz0
	 zu+pp/RKEUHlKZoyTGN1gLe/QDVkGA/RWvTn92/tWn0J1lH4kgncXG3NF3Iy8uWC1hGEe
	 9GLFD+KjwoJr82UTwN+v+TtWAgouRmpN+bNMbxmJzL0enmf9IxxQEfKPAQXChxdD1NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SdH9QfmW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B10F5606A32C;
	Fri, 18 Dec 2026 06:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SdH9QfmW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F58D1F000D9;
	Fri, 18 Dec 2026 06:23:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797575028;
	bh=+zP0Ep0Pl1raf9k2302UtHHkg1SMNBAj1qSkBfSHM/U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SdH9QfmW5VI6mNjt4e3CrzYlax3S+QkKiPz69mDmcVtkmS+qhFgGoG0sSdu5St0Zk
	 p9UPvd7UjH8xstPHiCIMCVzHJ4tiK+9lAVwdHy5jhXiyZ5VB6at5u19orVA9W2i9eJ
	 MCdZ3BIkljblu5ZS7zbz4aR3wP/f0sc2zHA+4jg0Pu97dpx+ptlwxrBrtcvk3QHDXZ
	 jgxJY/XX40yQQFAf7cnZ7GcqfH0hOUlFL1wR9cj37PO/eB4GeFsenA2dwdzuYsXob6
	 7VEWv72l0OLHRGMO2c5xKgDisZw7hSmjA5rDaAI19+L0pfRnAUNcLGA8XNFMdpLG74
	 t5HD0sM7lA1Tg==
Date: Fri, 18 Dec 2026 07:23:44 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Nickolay Goppen <setotau@mainlining.org>
Cc: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Vinod Koul <vkoul@kernel.org>, 
	Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Andy Gross <agross@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, Sireesh Kodali <sireeshkodali1@gmail.com>
Subject: Re: [PATCH v3 14/16] dt-bindings: net: qcom,ipa: add support for
 MSM8953, MSM8996 and SDM630
Message-ID: <20261218-maroon-lyrebird-of-gaiety-cdcab9@quoll>
References: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
 <20261213-qcom-ipa2-support-v3-14-1f3397d83fa1@mainlining.org>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213-qcom-ipa2-support-v3-14-1f3397d83fa1@mainlining.org>

On Sun, Dec 13, 2026 at 10:14:25PM +0300, Nickolay Goppen wrote:
> IPA v2.x (qcom,msm8953-ipa and qcom,sdm630-ipa are v2.6L,
> qcom,msm8996-ipa is v2.5) differs from the GSI-based revisions: there
> is no GSI, no SMP2P, and no GSI firmware to load.  The AP talks to the
> BAM DMA controller (a separate qcom,bam-dma node) through
> dmas/dma-names channels, and the IPA node has a single "ipa" interrupt
> (the BAM DMA interrupt belongs to the bam-dma node).
> 
> Update the schema accordingly:

Binding gets way too complicated. You should have dedicated file for
these devices.

Best regards,
Krzysztof

