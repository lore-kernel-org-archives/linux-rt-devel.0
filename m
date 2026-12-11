Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977104;
	b=hgBcMS5Q/VYh3psssmwcdqdlD2NJn53rHdJzdaRos9cW1c1yukoKjCQu8olWtr66s94J
	 Y9Ke8QBIo5p7yjc2Fw6ayvoNOM9Vgc7cD/XpXmdvR3wDNbXOsAaMQ8PbhT4UmkH2p8eLm
	 xqtMKyYfQWRb94EVm/Gs0yb13Yj2/4N67dldtBvcmSV6Cxk7kbZJGlpWe7kQ0WM4uvdmv
	 39FaN74M1hygTrhvRE7037st0o+GpXMAaWG/0tmlaqABGuda6KaLXGrPXahPKEicY5CGB
	 iB1lZaXgj0Ar6Zt9f702lGcJFQDryzzqKBnbZhhvaY8+Igwjy09gAUDislBlBzMrX9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zWr/cZMNnT2zHZ46p7HAJAFZK6xw+LlZTDKFKzHogdg=;
	b=mn51aW80a6uwzEBhmja4DcznRkq73kkErLuHSOXfD1orYOELB9py/Ju48abI/uHIaH22
	 PwTfSyx3b28ZkamyAD29ljm7TETwGJ+p7znsQliatKV3UNP2DVGOSHlWX8TGi2WYy6z9s
	 uwVaLkhtcabR/IWlwJLhhMHqNc00zqQcd1RNhkBF6XRdfTUO3neLiJdqrRFojYbXxnZ9i
	 nFPBzipt20M/+uxWiIz2hQ7i0L8Li6ixjBNlsTSwkqhdRKeAhL7CbVGOv7TerkzJwyudm
	 3iV8/gZGelKoXHGZg6DNLYsaxcBvd3M5qTgs6Ww0LGT6u7jWkTUPI8eUy54ki4jXOHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0ggP4ZZ;
	arc=none smtp.remote-ip=74.125.227.129
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19DE6606A31A
	for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 08:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19DE6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0ggP4ZZ
Received: by mail-pj2-f1.google.com with SMTP id d9443c01a7336-2f1a3901066so1975695ad.1
        for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 00:18:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796977102; x=1797581902; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zWr/cZMNnT2zHZ46p7HAJAFZK6xw+LlZTDKFKzHogdg=;
        b=P0ggP4ZZVPYdcvHxosc3R+kldnZDEJKekdgRpWiQpt68TNMCFY5LX03pqqgXWUUByc
         DMA9MokdBj3VTWi8dn6fTx7j2fBbIIw1V+cPdc+hunyVL9pca72VBh2j6pdfLK1yZNIV
         C1phy7BBZkuqWgIWRHilAsDlk8U1YOvncj1mtwGSOtZUkcGPuKOUQBmvMiQ9VJ7fgkux
         imOm0vVgdKYj/AC8BCWMfplcxQf2UKsxtsrwFa+6ONbzDdCFCbY24kFdrl2PaWJxaEW6
         2r8IPgtM3EZpWMXwMrIf/WwCFy0afehIXVTwAIx3HY1tbsHTLardJv3H7yeGRvNt0OrE
         r20Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977102; x=1797581902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zWr/cZMNnT2zHZ46p7HAJAFZK6xw+LlZTDKFKzHogdg=;
        b=fZ+YM1j54B0MTQ62crxLyUVotMlpANIHxYJKU9xkqn3h2Xcf6NdSYBgVGPWJs6BG1z
         3W7wrkc4d+zmcC/H7diuckZYLzOrodDHtrWY2ZcNxh8Om/5rvqjoGlZJfaXYXdbpoief
         gYbQOvzCvmSjL54+ohKuvwvQxAPKhO8yf+keRdk71bG2FdQ0KTKFIiktqOIfb2c8c/LB
         Db4vilYBikKNhdAKheLLcN6Rj0zB9+HOr1d3myjh1D3C3b3v/CG6b6m18OiaBPPWqIsA
         fMKk3zufrTQzeiF+xZ1U/1dhOX5mSduYeRkkCZItJPgG21cQlMt86oS6EI/9z5f5ZW4b
         Patw==
X-Forwarded-Encrypted: i=1; AL+hErF70nGaxVHMUtdsASSSLpH71aGnNalRaf/ZtPxQLXFbhsBpr62B+8xldNeujJaL07THb8+x0f7XZPqbrPkI+A==@lists.linux.dev
X-Gm-Message-State: AB4q+uEVmmXJ+9wkF7gVJQ8tco4ni6qIBSjGFTy1SJPy/dLMNN8pYhEH
	K2BjjPvtUbyQaWX6VdFYp63TtvJ2FcBZPzNDATktN1QuC7HNjUVB6sCzWI5RgMDh7bFH6QfKphg
	=
X-Gm-Gg: AZFdTZcDD53Y5gkY9su/5TJfhLkSwsodffz8PksUtAbpoavGUKNX2usGL7stCAyn6Z6
	3Rw3f8XYnQ/JdGRiCv6pIHc4YOzrUxH2IGAWr7BwVIMuDLGExJuUfWK7RWqzG1aLj0ZRkgW+Xm3
	2QlY4egSfjBMBWTrIBTDJj7rJmppCiaaVoFttULp3kKvH1N+PcafD5DJ9QDB8N3ZzxPalPFd8Fv
	sxsD8xX7lh0UAYGyZcfg+N73hQJN3TcBtssn7BVtyf/zwv3Mjr2IxR9gsvFSwwUVPqWygj6BNgj
	TZBbHDs6PUGywvNJgWd4ceQMy4FDZF4KGjdMsLA9IVRPNpI92jgTyxHNexLOduSscAg9Gdwh1ng
	EnQg1ZOII3pAJmD5nXCz+SeV1l2wtbMPQb4y1hZIY2zneJM2rnO1Vsrm2XRbLZ83J1Auf3+64M5
	GEaFjJXVRHrrHE8HsnTU9ADF4tuAK3+7/WXUXlvyAqs4dzTd7UR08T1izeU98c++Mhds4acFHu1
	VaC7AyxW9nbJNvHx0HLjRmkc5VhSuzZRUmhjMJYOqg3h2erR+vdXsS05XEX1iPzYJH64S7pvEr6
	kRLEma1wRMYUExAF3jcf5gsNxsPMxTfjw6KRd7CQAb+4OO98ZohsPHGd5ioI4pWHb7+A+Iumoxf
	PXsj7q5pnYuQbv5olOeipTT/NqWKtUoKi/4Kbxkf2CJBy+SooEeQ=
X-Received: by 2002:a17:902:fd90:b0:2e8:e17d:c8c3 with SMTP id d9443c01a7336-2f47bb300dfmr18905165ad.62.1796977102294;
        Fri, 11 Dec 2026 00:18:22 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-46-137-213-216.ap-southeast-1.compute.amazonaws.com. [46.137.213.216])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9910f5sm11370715ad.37.2026.12.11.00.18.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:18:21 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Paul Cercueil <paul@crapouillou.net>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-mips@vger.kernel.org,
	linux-gpio@vger.kernel.org
Cc: bartosz.golaszewski@oss.qualcomm.com,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodms.org>,
	stable@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v3] pinctrl: ingenic: Use raw spinlock for regmap
Date: Fri, 11 Dec 2026 16:18:04 +0800
Message-ID: <20261211081804.560878-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211024602.514080-1-shanshanzhang711@gmail.com>
References: <20261211024602.514080-1-shanshanzhang711@gmail.com>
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

The Ingenic GPIO irqchip callbacks run in atomic context: irq_mask(),
irq_unmask(), irq_enable(), irq_disable(), irq_ack() and irq_set_type()
are invoked by genirq with the raw interrupt descriptor lock held, and
the chained parent handler enters the same raw context before calling
the GPIO domain.

These callbacks reach the MMIO regmap through ingenic_gpio_set_bit()
and ingenic_gpio_read_reg().  On PREEMPT_RT, the default regmap
spinlock_t is sleeping, so regmap_write(), regmap_update_bits() and
regmap_read() can sleep in this raw atomic context.

Because the MMIO bus uses fast I/O, setting .use_raw_spinlock makes
regmap use a raw spinlock.  The protected sections only perform short
MMIO accesses; behavior on non-RT builds is unchanged.

Fixes: e72394e2ea19 ("pinctrl: ingenic: Merge GPIO functionality")
Cc: <stable@vger.kernel.org> # v5.15+
Reviewed-by: Paul Cercueil <paul@crapouillou.net>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- Add Cc: stable because the fixed commit is present since v4.20.

Changes in v3:
- Change the stable tag to v5.15+ because regmap_config.use_raw_spinlock
  was introduced by commit 67021f25d952 ("regmap: teach regmap to use raw
  spinlocks if requested in the config") in v5.15.

Link: https://lore.kernel.org/all/20261211024602.514080-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/sashiko-outbox-262402@kernel.org/
---
 drivers/pinctrl/pinctrl-ingenic.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/pinctrl-ingenic.c b/drivers/pinctrl/pinctrl-ingenic.c
index f4ad9bda92f2..37adf3e126fa 100644
--- a/drivers/pinctrl/pinctrl-ingenic.c
+++ b/drivers/pinctrl/pinctrl-ingenic.c
@@ -4394,6 +4394,7 @@ static const struct regmap_config ingenic_pinctrl_regmap_config = {
 	.reg_bits = 32,
 	.val_bits = 32,
 	.reg_stride = 4,
+	.use_raw_spinlock = true,
 };
 
 static const struct of_device_id ingenic_gpio_of_matches[] __initconst = {
-- 
2.43.0

