Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491776;
	b=DUYzL6FoANHyF5ZvEYh61VVc4/b6qMDz5DnTXc34hqWdskT8ZDpFMVkZ+DQmiUMmuIym
	 aTdjSPXkbeKoPWNBK8g6ZUXO+9AKNa+vb5p8XJr+tjSPnhnmAZBQaJgmKABSLDTtKvEkq
	 fz9tTqBa6+DPZmj5/9caZWMuvGlqrwoHG+PAxbBWwALh9FrNBuy5V6QNi8MAogFQWiHV+
	 WHeMNDg63vsoqpNGaQPuCZOY0d35xDZQA2P8dQmr2+MzczHpHoE37kMJKI+uqHnIhL5l8
	 dGnvKFoIcFL5n8ISlbMsHr1gFAA2qaA4VifP8uv2tSFmoqp2mZIAZEy+X1HyTQ6F/FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jo6DkyFSya8iV2FV3iPQSsIshjVUkZx81V6kGpj+W2I=;
	b=woFYNCluzXcmyNKkW7WnfSfeK/zHbKcuXCqMHwPKWd4+JjejK2C+e2yi6FQ0gs0g8nDl
	 OXD/P+6nIM3bDhkk5UNEbxQIYe42wMEQiXfsst09aIKlheUOdWUoHjP0g3tAaUSMiBWJc
	 fzWBmrM6ZeQ8pVE9Jvq05gAn/r5dxiQWRTBcnYwgFeWsgT/U+QUUUu2XSlqVngZIXI7di
	 g5aa31oj3WohHRPcUkVnG8R3B/YRTFhzTo8+PG/U1d+33aXJ9C8WHurCFoXbs5aoKvD+T
	 OxowHAsXLWNJb3+vPk+IWgcF+EGlhRCW090oA0YLU23OATA2hMuLs/URPLMKUXzwQNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hy0XEAaI;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD48606A31D
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 07:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FD48606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hy0XEAaI
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so4252825e9.1
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 23:16:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797491775; x=1798096575; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jo6DkyFSya8iV2FV3iPQSsIshjVUkZx81V6kGpj+W2I=;
        b=hy0XEAaIoBfqAQsHjoMaM21BjEOAmT0pxXGGRL3CiFEultaQH/AUz6gghRcw+r6Qv3
         Wa0xPZ/bHklU3NuR9rrhyJzvgO9Wn0KqL6p2wh1PPNd4oNnmIiM6n0qM/vicKn8EDpBo
         EaXImyRJ71JuLU0kvF7BWIpx/uNxYE3VQMjVgCxT8T1RWqwd9WJjl6c7J6oPDUUuh+8d
         imaSFnuMs00nhb4f6SWshk2dLpevAYnkLYTNL8+IBvjNGMzFBcoIzJ6dv4Omo7P5s6Uu
         ALPC1qgjr5KVojg3ORidnB/kXbDgPqiJcpOBPRXrXFvOUKzuK3zffnAHgoeY3YuCD2+P
         LugQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797491775; x=1798096575;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jo6DkyFSya8iV2FV3iPQSsIshjVUkZx81V6kGpj+W2I=;
        b=fcH55Dei4NDPUuARHoLECYEzioaf0uhzCHJeytu3XotSeTm4/d5IRw8xnUZspbn3AA
         2tMneV3pD/l6g5ecRIXX0Xs/P1zmQZMy0GhySDCAtj/hVCDNLnprB8Of3NZ18hg/cU+p
         lA2BYUPqXOiO4O1qUKBYE/VbVE54tASQT6V52xgoCzoGx0u9f1XWOAWzQLZxLA8w5fB9
         aqW25gE6995Ulk+Rp4JGxKhed8IegOQkW7X+p4hgzJALUY+hrt9588to7OkwJZnq5hi2
         cHeugBZL0feOSmPUIuAggKi3IUR7ns7PDDE4ox6F6rJoyYuP3Znj2sw1Y1yldM0FuzfC
         FxFA==
X-Forwarded-Encrypted: i=1; AL+hErETfiDs4QA4Jo3z4WEt7n2cYpEU+XmvcSLLVPya0MpFaRq+6K3FBXQdQzcZWKXIz0c7VRs/t7g2mM17Izq7nQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHZK/2bzOkygQuEUzHw0xXi/kArZDS1F4HAVsXhmwkitVlsREcp
	7931ZszMcLgLkNCiV6ad9mtDOrH1crJmHuhWpOEgkBrgEKdikFU+uaAO
X-Gm-Gg: AZFdTZet61nG7oW4BMbBNUCsIKpt/72RejE2AGaPTDzmI61oIXtfWg3LpED+6thdFzd
	Jr77B3KeTvLMsEAMaCP1Rydi6tXspnTlUzPp22tOj0x62euUwBp6SnD7ppi3mw+ijesL61JCmSX
	YBpJHXyAowFKWvA2E79Mv2M17Ov0I2mmWAddFHT1r8ZfpCnUDtRZh8Y2DkRB0y9a4meMA7D9xhg
	yGti/uCF4QtizIcOzUMLlvd0B7HBMnFZY/NHJkLBeA/bBNOs7ocAt0bUGcRwT0DVG5AUPinu83x
	7YHJjtka/nM1UyDqEPcYVp+oUbeNd35D3arHjjjIN/aQAXqSm6j02P/gIOFl8vZ3JTB6DY+7IlR
	WyFRn2ZMU84tPufSx5kxdp4+DZide+agYgnP5+EZftbhib7d7MHU+8GpvmzidjtuGXDf5yay4SP
	LB7wa3EJyeZjQ+ZRXW+CXMxks+984j2URt+2WiIgb1eVrD6jQStE5LUh2u71PgK3SAph8jKO6iR
	fXP4gz/sh83Eyufc7VQWU4z2/kk98IvOSEgL4O/50WaZKZ3ZA1Dj9Fr8JfYatl77GVlrjN/q69a
	4sIUZBf2Hc3PqHOvAvOASHIb2tNEO6Rrw7fxKLQfJvr6EUZCY2cwUiGsZZZAIFM=
X-Received: by 2002:a05:600c:1d02:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bd9e0b40b9mr14416865e9.8.1797491774768;
        Wed, 16 Dec 2026 23:16:14 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.158.203])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b5d08sm195157305e9.14.2026.12.16.23.16.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:16:14 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: linusw@kernel.org
Cc: lorenzo@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	lee@kernel.org,
	u.kleine-koenig@baylibre.com,
	ansuelsmth@gmail.com,
	mikhail.kshevetskiy@iopsys.eu,
	benjamin.larsson@genexis.eu,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	soc@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v4] soc: airoha: Add EN7581 GPIO system controller provider
Date: Thu, 17 Dec 2026 15:16:06 +0800
Message-ID: <20261217071606.366715-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261216092244.125599-1-shanshanzhang711@gmail.com>
References: <20261216092244.125599-1-shanshanzhang711@gmail.com>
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

Hi Linus, hi all,

Sorry about my previous replies. I used an AI tool to help me
organize my English, and the replies ended up sounding rather
robotic. I also didn't give enough thought to the architectural
questions you raised.

I'm sorry for sending duplicate emails as well. That was a mistake
on my side.

I've decided to withdraw this patch. Please drop all versions
from your queues.

I originally found this issue with our static checker. I don't
have an EN7581 board, and without hardware to test on, I don't
think I can properly address the probe ordering and device
dependency issues or justify broader changes to syscon or the
driver core.

I'd still like to leave the original finding here in case it is
useful to the Airoha maintainers.

The EN7581 pinctrl driver obtains its regmap from the parent
syscon node through device_node_to_regmap(). If the generic
syscon regmap is used, its spinlock_t becomes a sleeping lock
on PREEMPT_RT. The GPIO irq_chip callbacks can access this
regmap while the raw IRQ descriptor lock is held.

The potential locking issue reported by our checker is:

  raw desc->lock
    -> airoha_irq_unmask() / airoha_irq_mask() / airoha_irq_ack()
      -> regmap access
        -> generic syscon regmap lock (spinlock_t)

This is a static analysis finding only. I haven't reproduced it
on hardware and don't have a runtime stack trace.

Thanks for taking the time to review my patches. I've learned
from your comments, and I'll be more careful with future
submissions.

Best regards,
ShanShanZhang
