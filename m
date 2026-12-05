Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796440286;
	b=iSLk6PcCDtwpEMW5AqI0QaggZeCEMJN7DV4RuyC9S7tjTGcKwVecSf4gV7f7qS/04Vcf
	 M578yokVtmDtE2062upRGPdTSSysNDDG4TYS/oZ43qcay2dldtc3g+m0dVh/nwfm3E8Zy
	 pL+MfJBWwSLq2HWNHhgpslY0haQTeNcAkGQ79dwyzABeii7MIckSCAS3AHm59uP0bk2t2
	 HQa8CgRMibzc5Jz79dZWn99KVKzYvgOVt0JLbc3qHNHMq2JtwYBa02LU9noFRZauL+GGA
	 Frpv7uHqIdQb0h/I6bxPBrTfa9gNP/8hfFClwMdfoDpTZBCjeVbYvw6g12N6mQMPzEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796440286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qcGDK9S8F8zwPEVuLze+P3MlrhL6N/rOCMcgC+UNLtI=;
	b=JrUj4g6sQHJmXP0LQch+UPNxYBJvba7LiHpwaC5JiD0jl9R6p9Zn2gnc6NdPqFcYmeBs
	 Q96o5rjEcltFGxGoMCnM0pw+oS7aNUjgviDeWcN4L88QBI55+UUhf2J91r6vZrAo25PoO
	 4GMtO4MvK89kIKrrF18HU0mAALHPD4Yb9hrL4sa/8krmKo8dUKD3A2wxfVwty0d0DYcUF
	 0nsWc3udlmyQ5w1LOIQXL3pKwZ+RHn/yojSPJw6riE78C9E9hRSwKRo8vNauLk2hqjTID
	 omk1NAhKympWDzw6JLkqY4vDot57+N0Lep1vRkTQryuHDFidPeoI6HW0scbDCTCD5rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNaUH8s8;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53ACA606A332
	for <linux-rt-devel@lists.linux.dev>; Sat,  5 Dec 2026 03:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53ACA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNaUH8s8
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3ae691283ecso918898a91.0
        for <linux-rt-devel@lists.linux.dev>; Fri, 04 Dec 2026 19:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796440285; x=1797045085; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qcGDK9S8F8zwPEVuLze+P3MlrhL6N/rOCMcgC+UNLtI=;
        b=TNaUH8s8V9bXK6+0Dj4/BDQFXZJzB/CpRPSXPSz9ZJW6NJIymdjaJYamIfOCD2c6JF
         8ds8eAIbDdATKYjwOGeyE31XpepNo/hGQqQM5Hdfi71UmpWtd4C8JEUYZrmaCal6PupI
         KKk5V5sNKztontDeygX6mNBrAu1C75FTkzsMuvX40oRgpQPlV6hbj4URglAxvZCfsuS4
         gO+M/OY49ftcYQIdKipDlZHaVNCgv2UELvG7LDz/oIn8L05xTGLV6arMxVKrcBdXcH6d
         7GrTUUB8cUJCbGKtEhcLqNvYIRTNNC3XhvaH/WSgcaHnMy8wsRcoZMxo4BZ1JFOI6lEP
         kn5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796440285; x=1797045085;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qcGDK9S8F8zwPEVuLze+P3MlrhL6N/rOCMcgC+UNLtI=;
        b=p9wKX20T11xsF5Q6N/fFGt3RO0YiBYpyEdwS2CxA4xZLP58kaItVqIVWJ1HYCRa5Id
         /hv3tqEW/QvcWOIQm2hiMT7JkytkzleRAhnh/hpWbuG2agC3rF+tiITlRzq1ZIJhy/pG
         Y/VJ00go8FWIrzscYDNtK0NgwNdpjpN+tYs+EpjNsORLfdjjZae4THva1wijg6gW3CKm
         ilu1rr2aGtmj5V0CxVFszLKdNggQ+CZLsM+hgW+F9PG1xqQEI6SSftRPsWvXiMPAgjPb
         XCTC3MZuN/hiyvfjIkmK0s7YBeptZAlIVhdtm2R97UmRnDpnqT5prVEGoytZPsAGDTUo
         8A2g==
X-Forwarded-Encrypted: i=1; AL+hErGeriO0Bw2T6lO433VJgbBHPBt7Cs8lzxx0xXGpReMlxxh07KXVgFKUhHz5Loey0FKbXfl08dmNNbbIPRzAhA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFlnM7vFdU+844VyfFjTI5/NOt2+4ctQQsbB/3+YW6a85Xh5Ys/
	ps6NRj6M5V+HVBGgWnxXS11nfB2zBu402q8t/EooajeZV3XP4VXF4qm6
X-Gm-Gg: AZFdTZe192x9DTQtB/DHkO3jZe4fHe5jFrRHCJsY6QCscOxlo6KE0uJ3lIpKmyGG0QT
	uPrwoJAOB/wvJln5Q+xwj0u01yxx4wXJYq9Qb2t6LH9Vd0JDTjXwe1MFcG4XSyCT20uRiNYteiL
	SGBiZDAEW/xY5uwpnkx1WGFRkOaaGfkNam2XIwJ46nb1rPTtHP31fSa+KdIUlwVWY6PHEzMloJm
	/74FcGkd7DJpAANxy/ECyTLC9pX5CV3g/Q+ypPLrl1Xw0jQCSOwA0SP8sCkkl1PeNf7SPlGPSm0
	+/G2RJBPR4CeCFEnhhTlZslBCuvZLj3gXbvl67/8aRnznxRyM+H/cMe6wCMuLodpu0VquA0YqJh
	uUMBIBd6x/Ys4Gxl1EdRU69UbOK97EuIqlDHVN6tCH/lf3xDOFRwMnaaW3x0HOoJhOnLtHKJm8t
	MugqnhU89xk/bcqbDERLL8hKlfzHwY0ZzbBIfIZZE6j8/DpCGs1YMtbsLBGjDCdElDx5fQJ21GU
	cYLWFplGyz92ukdb7r8tKFBLrspZZ6MRjKKhkHiGnI6gGl0BUzAQYc17Weg4HlLNUTgAW4QBYfL
	YKCEEgDR3j/WHSfsXpn/7ee4wMJ3aepwdclcb59k47eyObc7tzh3Ox/fa0EJduyo6c3NewFsl7o
	orLxUp+Yo4qmkkUs5rcv8btyd5LNJrVSgerswoyDIbRi93PA+9sg/KRt+JzriYzp2dDUZewjpY2
	lOxw==
X-Received: by 2002:a17:90b:5306:b0:3a4:7195:ecba with SMTP id 98e67ed59e1d1-3b5e063169cmr2164214a91.20.1796440285407;
        Fri, 04 Dec 2026 19:11:25 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm12273663a91.6.2026.12.04.19.11.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:11:24 -0800 (PST)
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
Subject: [PATCH v2 5/5] gpio: mvebu: report the PWM line's own enable bit
Date: Fri,  4 Dec 2026 19:11:11 -0800
Message-ID: <20261205031111.12306-6-rosenp@gmail.com>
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

mvebu_pwm_get_state() reads GPIO_BLINK_EN and reports the PWM as
enabled if any bit in it is set.  The register has one bit per line,
so any blink bit on another line of the bank, for example one left set
by the boot loader, makes a disabled PWM read back as enabled.  The PWM
core uses get_state() to read the initial state of the PWM, so a
consumer then starts from the wrong state.

Check only the bit for this PWM's line.

Fixes: 757642f9a584 ("gpio: mvebu: Add limited PWM support")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpio/gpio-mvebu.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index 0672528e97dc..bfe4721eaa9a 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -720,10 +720,7 @@ static int mvebu_pwm_get_state(struct pwm_chip *chip,
 	state->period = DIV_ROUND_UP_ULL(val * NSEC_PER_SEC, mvpwm->clk_rate);
 
 	regmap_read(mvchip->regs, GPIO_BLINK_EN_OFF + mvchip->offset, &u);
-	if (u)
-		state->enabled = true;
-	else
-		state->enabled = false;
+	state->enabled = !!(u & BIT(pwm->hwpwm));
 
 	spin_unlock_irqrestore(&mvpwm->lock, flags);
 
-- 
2.56.1

