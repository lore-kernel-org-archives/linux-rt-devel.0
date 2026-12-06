Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549040;
	b=u3TUZ0BgPbIbycOrqbgwAlAKsjuzD5VG+8DCcWWdxgdFNqWpEulG0EwMbn4KMrkEOs/M
	 hMAY9r4mxoLolHwVcX1AxfpqvU6no0aEowBF5UdGPuPQG3faBCR6bSgHEjLRFueFcBQpI
	 dZIyk8oiergfidVF6ycyvRUPs9HLC86NKWNkPsI5BZbDZjpAzzcTdHmJpzBRmzTdWPSCq
	 QjbNiewt6VYb7qmMk2qxW6EPotlbWMs1s5iaTIf4KLa6QE1Clv1c6U3ycnyG5yuc7bFxR
	 qTw4f5qtlHsn5KpjRPrvqykMaZt/utfVLj3ZXorrx58AuRDcPd6U4X0skPgGHmn8tzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j7G6e8xkTtqfjAiKk4grv4oz2IhtoDu9JMRIe5kg5bs=;
	b=r3j45Ll09R4PVDnrDXF81eaBIm1aYUQsCLeJZ1JciKL7cuB8jnLLWkC9j2cQ1QTgeH5R
	 yG2DOo6QaUE2tVhNxncaFZzl2G7aR38qlbCqxuw2MeEfVlbKEBNL6TuwC4Wn2O5djJwGz
	 j29ZFDRGX8JdLHd9GB7vGIeuVl9Orz/IUhcH6mbOamSNDGijfTOgY2FENLKQW2YT4dugf
	 9NTDMsdNRdK53EdSS3vPd1Kq5a/kMzHCXvktsQYrHNnIVnW2kd8mhScOnW+VFq0mZBSLT
	 6sUDDK+ru5fVWBeBkvgoOfAO2utIZusw8QGMtaC5aqe5i/CKhk+tdMVLclLmxzxDqvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+ZZObqy;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76129606A33F
	for <linux-rt-devel@lists.linux.dev>; Sun,  6 Dec 2026 09:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76129606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+ZZObqy
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cdb2893531bso1222357a12.1
        for <linux-rt-devel@lists.linux.dev>; Sun, 06 Dec 2026 01:23:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796549036; x=1797153836; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j7G6e8xkTtqfjAiKk4grv4oz2IhtoDu9JMRIe5kg5bs=;
        b=Q+ZZObqystWp1zgT4jFOFTLdA+4Oxv+fs22fL4QkjG0uFYFp8DhNRpX3o4mXDh/QBL
         YWbq1P0q3eoeg60pBi4G3QlzwnAGfeaaE8bK8o1mxoSlaAmRG5Pm5+fE8M1LzuT8awGZ
         VHfmSbHXnjM31vs9cX1Qm7gtARxpSBX05wotF+UMS09vvXdruddlWXwKpS6aZYs4yaiL
         D72SEXluBFV1/sDGgNibz58NilWXkQXkrhfGNU+Yh5ZMTxVVP2dFGH7MKFyFAcSs9Vfi
         AwOJxcie/+x7aSnylSYb0MYvzndRSv35fbB+OzmxPT21oShXk8uL9NM+oKn4cSnfrzWf
         YJpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549036; x=1797153836;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j7G6e8xkTtqfjAiKk4grv4oz2IhtoDu9JMRIe5kg5bs=;
        b=aTpJ2gejUH2axA3DB7gGw0cmE02/vqA5DjwiOWK17hw+SE4Nzzp0EElylWMgvk1pXi
         O0eoYPrVGhQ6ngM2vFB0Ezbi6tuQlSSOViEdm4EMlZi4KfZqxbcANWQSAC6koQVf0YYf
         XP0bn5jUehWD4xxMQBOKRW6RnDswtf7CusECw7LAaFJXz8wEu26ObDWlWt2w+MDsjFYH
         0FMydPS17CBWzFfPWyE/tlaBfzVy6sKmHqZz6ftOwrJHwNj3w3x3v/Q0MNvFTpqE6ZaK
         KOgZzmAiQ9mnV8kkpu3amCJoWeJsPODdTB2uUEVri5DA5o/MJCQI/t0oH+flUSKNzCr9
         tp7w==
X-Forwarded-Encrypted: i=1; AL+hErFWH121ZhaMibmFUe+5QSYhTon6EOI/K0oVKnX4YSt7aZH8vVRC0x505CA4fIe+A8UygQGjflmQsfJI2cizOQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHizUju+k4ZQe1I37miWRw0/cabJmAyeAOIY/klLw9Twh6xPnPN
	9K66YI24s4nDZpawhDo68UCQ4VKfitCRMo42Jg7XJ3TH1F0VzCtjFYN2
X-Gm-Gg: AZFdTZd26Xf+iC3ideRa+TaUob5GMvu6tsj4piU8XuiqeOza3XIAIKia3JMUhbfbmqj
	9jiVOqJoX1A2/z7hvGB9+UqEh3DYxlvdNTUByIYxOqg4G6BFJPJ3/LI/CINQh4WfHX12jrKIv2K
	zNWV8WO6MRhDp/O7nT/Dg9ZeBpuQL8xzJixvPLtEs0pM6hY8LkL5BEM6HitxKi8cD3Ymb7PElrL
	mSLqK//2pKxGUG9KzjSDArmEAuTJHVd+P6gR+icgeOb7rL/osZ+TLWZ5HA+gzz+v2EFYo2FNgAe
	3wXnSNF3wVFkxQByelOwDFkgcJtoDjzv4WEhZRnHy2eZXa0v5og61juLn7cyIntRWG63c4npxZ4
	lWyy70nMv0BgaRxyRq9fZRA/w6TC6N2LUm8Xtx7TBH1vSQQE03PRH1IPGGaF9QcJ16r66NorLAh
	/DDCRl+/fbLrYebtzYkqppt/U3ZAZyzt4hg/4cDJqC5miaOdMLmWHGSQ3h6/VV4Ongt7USm7NFC
	0YLcLN80WS4uwZfoREUcCopXZUCLwS6O1KZ7Js3+rwsRQ1wgqiQovcwrx7O5qse327qkwWUMdAV
	0tlrabc8SHrYIOxqb3cs1JpMptfpvMSdjEGl5l3Zma6Ft+POO55B4NFIAmX/4XlFS3Ov9J3Jhq1
	ph8JPzaib2v8LT/Zq3p6tRHK6uw9Ryq+BOv8oZZGPoQeLtW5kwIKyTBkn4VPrmxguQcuQlHhcYU
	P0PA==
X-Received: by 2002:a17:90a:e7ca:b0:3b5:c67f:1ab3 with SMTP id 98e67ed59e1d1-3b5e0648c9cmr6356227a91.12.1796549035818;
        Sun, 06 Dec 2026 01:23:55 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166c7c72sm4475512a91.3.2026.12.06.01.23.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:23:54 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	Rosen Penev <rosenp@gmail.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Rob Herring <robh@kernel.org>,
	Thierry Reding <thierry.reding@gmail.com>,
	Ralph Sennhauser <ralph.sennhauser@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v3 4/5] gpio: mvebu: don't request the PWM GPIO under a spinlock
Date: Sun,  6 Dec 2026 01:23:40 -0800
Message-ID: <20261206092341.951083-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206092341.951083-1-rosenp@gmail.com>
References: <20261206092341.951083-1-rosenp@gmail.com>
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

mvebu_pwm_request() calls gpiochip_request_own_desc() with mvpwm->lock
held and interrupts disabled, and mvebu_pwm_free() does the same with
gpiochip_free_own_desc().  Both can sleep: requesting the line goes
through gpiochip_generic_request() and sets the direction through
pinctrl, which takes the pinctrl mutex.

The PWM core already calls .request and .free with pwm_lock held, so
the spinlock adds nothing there.  Drop it from both callbacks.

Fixes: 757642f9a584 ("gpio: mvebu: Add limited PWM support")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
 drivers/gpio/gpio-mvebu.c | 36 ++++++++++++++----------------------
 1 file changed, 14 insertions(+), 22 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index eda52cfaa145..0672528e97dc 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -662,39 +662,31 @@ static int mvebu_pwm_request(struct pwm_chip *chip, struct pwm_device *pwm)
 	struct mvebu_pwm *mvpwm = to_mvebu_pwm(chip);
 	struct mvebu_gpio_chip *mvchip = mvpwm->mvchip;
 	struct gpio_desc *desc;
-	unsigned long flags;
-	int ret = 0;
 
-	spin_lock_irqsave(&mvpwm->lock, flags);
+	/*
+	 * The PWM core calls .request and .free with pwm_lock held, which
+	 * serialises them; gpiochip_request_own_desc() may sleep, so it must
+	 * not run under mvpwm->lock.
+	 */
+	if (mvpwm->gpiod)
+		return -EBUSY;
 
-	if (mvpwm->gpiod) {
-		ret = -EBUSY;
-	} else {
-		desc = gpiochip_request_own_desc(&mvchip->chip,
-						 pwm->hwpwm, "mvebu-pwm",
-						 GPIO_ACTIVE_HIGH,
-						 GPIOD_OUT_LOW);
-		if (IS_ERR(desc)) {
-			ret = PTR_ERR(desc);
-			goto out;
-		}
+	desc = gpiochip_request_own_desc(&mvchip->chip, pwm->hwpwm, "mvebu-pwm",
+					 GPIO_ACTIVE_HIGH, GPIOD_OUT_LOW);
+	if (IS_ERR(desc))
+		return PTR_ERR(desc);
 
-		mvpwm->gpiod = desc;
-	}
-out:
-	spin_unlock_irqrestore(&mvpwm->lock, flags);
-	return ret;
+	mvpwm->gpiod = desc;
+
+	return 0;
 }
 
 static void mvebu_pwm_free(struct pwm_chip *chip, struct pwm_device *pwm)
 {
 	struct mvebu_pwm *mvpwm = to_mvebu_pwm(chip);
-	unsigned long flags;
 
-	spin_lock_irqsave(&mvpwm->lock, flags);
 	gpiochip_free_own_desc(mvpwm->gpiod);
 	mvpwm->gpiod = NULL;
-	spin_unlock_irqrestore(&mvpwm->lock, flags);
 }
 
 static int mvebu_pwm_get_state(struct pwm_chip *chip,
-- 
2.56.1

