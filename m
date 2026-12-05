Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796440285;
	b=cnHem59nnIhBRuXgwf6NbOtet1Ix+ST5u0GgPnM1A2lzl+DeBaZpu/tQnBQg6+eH4FVe
	 mSqKjVDT9ySBGBQzxh4GCeBQOKHHHw/kx/cBijNAKumeDY4rVKM9ijwVYlH0QTUOn2zUk
	 rXd7gx9MqPTVYX8W/9FPi5lo6XGNpxDgmoRGWEG1I8FvFBv7uZUd8GLGBmM0TXdvC38+f
	 Ba0FDw+woVEVbPFyC5rGID1xI/EMF+unzhVIOYkCEa9bm0cSyMsDZaXsL8yd7UBW93sCw
	 O4mx8maodq+D87oTjuGbBjGJni2iRAknhr5mcKRQCdAJLWqti2Ru83OSIfS77UI1qWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796440285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tRy09ixxaioFM9G4SHn+SkiGGMYn6mzEGlvpBFvTM8k=;
	b=RolyseW6dFVmF058KmeZzU42YDA4ahhtrFKz2BrvEv3zXI5GnF705oDVfsAvRTnJvhqf
	 HnQ6jKW0EwIFQxWIDDtySRF1ekxO+fjvx2ixYiCHeJf1Eb4Hc9tJed9mzGwP89Vho5Xlo
	 Dit1gdnHj1/mYQ6pSQuNqme6kFtl9OLrGKYgYzLfa7NgTmIedbmJmP+y5aplXvjZOoq0M
	 r/Lzere0ZuMjuvKJ2LBc7xQnmB4xdw0FdN9DjADYvI7OvMtybuWo54lQrDJl37Il/BUxm
	 6749DaHmsu0Foi1dL1TFG9Ffqb7n+51Z4a6DpKJSbDSjn2j00wFkwnqScubIQ7ElhtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ySKya0VS;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C069F606A32D
	for <linux-rt-devel@lists.linux.dev>; Sat,  5 Dec 2026 03:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C069F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ySKya0VS
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3ae691283ecso918891a91.0
        for <linux-rt-devel@lists.linux.dev>; Fri, 04 Dec 2026 19:11:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796440284; x=1797045084; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tRy09ixxaioFM9G4SHn+SkiGGMYn6mzEGlvpBFvTM8k=;
        b=ySKya0VSXFYY3nFSJ+ku301o63ViaYdchIqlZVXmokUG6iEpX4CGFKYc8xMmDWnDTc
         WC2Dvi1cqViAodJHzL3oxF0uAtnI3nAeWM/rBVjhKEZDrjsI/VcqWEUELc2U0aCzm8MM
         rsqDSBzsGWYehZ4eeXDqRrvqmfGyhC+w8Cc3QoTT0Tp49xkvwnnQfMScV1+ZE3GWY0JG
         GO0xv2krHF7LuhN+7rbp9uS4kbTLXDuFotjfyQrrL+pF6TfWHO72Ur0aEwc/28CvXpiE
         e56b/yE+zmBgjFvCOpoSFRgV5gwzkrV580cyq8JImL//CgqY1YIm4DKEHnXI+0EfzTzg
         iLoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796440284; x=1797045084;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tRy09ixxaioFM9G4SHn+SkiGGMYn6mzEGlvpBFvTM8k=;
        b=uXV7aUrxD9q//+ChHzqPq+iETNKbRPIobaJfnpASwsy93krgEhRe9O4iD05iCZLpV1
         AJkOH5aGoZiLepuWpPoLZOeWprQqKfatHqj5w+YKYYZjc/J4Xp80OByiHJgasygQ8K+A
         sI5j002k+IVJ+7CIyhx7+omIguL08rP68tRSts6OJOdVQRpF3ZEktannJMS1u0hBeCAB
         K0IKF/TVRu7J7yXbfnu83dVhNzq7nr//4FPvv+YkjFgKm7hJZOdlwteZaoOk6iG0HmDC
         G5ZnCjhb/kTBQPNknv5HCm7sKKuIXyJMHz3ytcwKJDLqJkw7a6K+9k7VZeV8w3Ce3uwN
         5cMA==
X-Forwarded-Encrypted: i=1; AL+hErHtDLYQDqYccO/1hmNT6mFm3raZoKOSOjCSIWWhEL9N2k7xRqXEfsGhm2Qe+KHQHMHKIzblAOBUdbFAjgt0PA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGnR0voqGVofgtJMHN54CWnzKjAdblCZA4sb9wwitKaUIAIBJaf
	TQ7wLDBdAODQThWcpANL2rcQvwqYIK941wn19dvgoo2X0SenC6cyP8v6
X-Gm-Gg: AZFdTZcv5+p+hGuAk3KhHy766uejglHW0pXUDbc8J8w/RA8Be5XcHxxmfLmz7zyzYb/
	dAOVjOkV+268wdtP2MVej0c0fPaCa+HDLxxH67A8LiKylffGzyDgwU5SopvJr924r7h8XnG7k6I
	HIEQ35uQbwOirCvOC1LcQQX8oNrlCz8Zlp2ocZ5pOj9G6IcIf5BRmdUeAJzgaKNXR9sr9eV/SYQ
	EmBpjCOpnvOg8Kpem7RAz8u1HeUaD17ohnz8WN6FEmC71rPYvx2XKTr16STP3MmLgq54ot3jIu3
	Nh5uS/By6beA5bDsbaoVv9JgWF86QtvHb9N33j0kUySrYRCVcLwLKmZIORP1l4ItiZgYcBv5pPU
	ChNbW11WnLugn5j/eK07OtyMtlpbg52tTHv4B+ZEuo92XeqQvVqS2FSf+otOP8uMKXhpdzoq+7+
	Dtx8VXEYOkfUn4x/FmJrtnN1/WWTfzp+Yf0gh9QetpuQ6aOIK+atyqATqXINwlbwtpjxjrlyRRO
	cGTvd1wS7+acijRydS30xQKUwIcEAt+e723fhrPoAmJtYflaE52ZxV3046X2xs3qyThaqsuoW3P
	gNWbOD8fhK7UpycIy6PWKNtWZWVrXeEwoMavjREnMNHaLJL4Ftr5DJZqkvhinyeyD7YjDNfyMi0
	RAc157aBogtYtKPVEqPgqG9PqORnIZA+Cjio0RUxaNWL6ZrzLQJzVWZHbWxvQCEnkJuuYXc1v/V
	Scsw==
X-Received: by 2002:a17:90b:534b:b0:3b3:c6b1:2277 with SMTP id 98e67ed59e1d1-3b5e066acf3mr2334072a91.32.1796440284024;
        Fri, 04 Dec 2026 19:11:24 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm12273663a91.6.2026.12.04.19.11.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:11:22 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	Rosen Penev <rosenp@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Thierry Reding <thierry.reding@gmail.com>,
	Ralph Sennhauser <ralph.sennhauser@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v2 4/5] gpio: mvebu: don't request the PWM GPIO under a spinlock
Date: Fri,  4 Dec 2026 19:11:10 -0800
Message-ID: <20261205031111.12306-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205031111.12306-1-rosenp@gmail.com>
References: <20261205031111.12306-1-rosenp@gmail.com>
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

