Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415150;
	b=g90FiaFglQXKIYiy+wjWFWjdVnHWxyf77YZdAyLW5PGueJS/h7zaDE1iuMe5DO4J3NdT
	 T/njJR5Msg1z/dquNkcneF8zMsHJ+uaxCGuFP50zhGlWN27knDBZHSX4D+usG5iHFu1O1
	 HpmYrqaiUVdQHHNrSRTA7iuOS+GgNVqnv1/IosIBsP141w+DLTTdO/gEXjkJBzb1igq/F
	 1izzkzm02B9VjsfF514bBB6VljIDi1C1gXF0ckgSUmEwjUYcAXZ3pvw0xQEsgshk23WnO
	 6v+twoyUpNQ4ZDxqFjO0NT+mko40dY8aS/yRSCNCJ0QSdhf3O0JLKZz+OOiSlA2hvdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415150;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=MqF9BbO99Po4d6YtHmqdu5y9cOMnolnQXZV+wKRQqg0=;
	b=xnk+5d3bDJ1mXszOdgeRpQMEmsL9F/vezjQJmyIaXPFJQf/fKxXQ+EYXG0o2ohinL52N
	 6gA5udd1497vbiVOoDorj4FZt4KuAWmQmDhq+2CaePqj/y4cwjkg0CZ0KidnkJDtdY+ul
	 bRTJf1IUy5l92MytjoFzwJ0Sx9k5sk1XTntPYW4KhPGPQC8q4iJxPuHYqL94m6gc8yqb5
	 wArU1UfoilbJghzbGeo83XwT1cVWGPL5mWfmDYyklDbLtVrRNJnkc44995FramRB8LQF9
	 oewUcI0r/RB/cAAMtoAO6dhwHJjN89RUt/x3dG70D1KFPCCfIDoXG4/gvDZEvScbGQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=pnjIeapd;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=dm0Lem4X;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F127E606A32D
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 09:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F127E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=pnjIeapd;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=dm0Lem4X
Date: Wed, 16 Dec 2026 10:59:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415148;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MqF9BbO99Po4d6YtHmqdu5y9cOMnolnQXZV+wKRQqg0=;
	b=pnjIeapdygfQGhbd3xuht8m7BK4WgCPjdEsgqyz9gwNoAE3E00o6ESxyh435ceCMYHHm2n
	3W7he2MIgf5RqKQhJ5XaAaSBt5j0R4ej+jr4Nsd4AEBXDFdCj7B8CfsgQ4N+rZNq1s+Uvi
	eA8PVYSRTMhjfMVzaZ10Luw86sIPp7Wzhf6xZsPJCLBmo1odQ+2OO5nN3FH5so3LAOqWk5
	zHxK3ucQ/XVvHoaZqA2FLWPTSh/h5rTQ14R37TTc7Ed62+BDGa6WLB5H491irr+X20Esn2
	bE09RL1Iyxt00i2MTJ4lhusVVX3J5D+Ue9RRxyBfQ1o8r3LBxR0z0ytm5leoBA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415148;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MqF9BbO99Po4d6YtHmqdu5y9cOMnolnQXZV+wKRQqg0=;
	b=dm0Lem4X6fOc17DfeGcDakQN0dsuoO0NB5D9+xMmwkOrBzNX0N7QCBX7PmBpZjZIPnJDwV
	mhd1cTyalEE5rWAw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-mmc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	Jerome Brunet <jbrunet@baylibre.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH v2] mmc: meson-mx-sdio: Use raw locking for IRQ context
Message-ID: <20261216095906.F5Gj0r-y@linutronix.de>
References: <20261212055706.33695-1-shanshanzhang711@gmail.com>
 <CAFBinCAO+3t2DkNV8qXNybfcG-uQarLW=y32e_+a2jmg0AKCFw@mail.gmail.com>
 <20261213123222.218791-1-shanshanzhang711@gmail.com>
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
In-Reply-To: <20261213123222.218791-1-shanshanzhang711@gmail.com>

On 2026-12-13 20:32:22 [+0800], ShanShanZhang wrote:
> meson_mx_mmc_irq() is the primary handler of a threaded IRQ, so it runs
> in hardirq context.  It reads the IRQ status and command state, reads the
> command response if a command has completed, and acks the pending
> interrupts through the MMIO regmap.

Would you mind merging the two irq handler as previously?

Sebastian
