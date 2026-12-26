Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798302581;
	b=xcLjxrh+uIt3koJ86zX9IshwsnbEpYf6FBKZBoNMk9+7deyFC4zuggvh6VEZZyqEWTYk
	 IBeU6JUlEs4AB0puukbFD7pijqPKLrzKXugOMZlEMSXMS33WEPojkIBviwasEUYBktV1H
	 kdBTKFWFE3v2HSx6Ke/Ydbb8vt+kDh1Cw5Ou9Q6sdPHifVeQGYZAAKft7uey4/FfSZW+w
	 47pTv43FoFoX+2FoeMKK+xoS7Q8ZswGQzGkXbhAkMql4Lq19GTq3xI+Z0LZRM0eYZCz3p
	 pZyVQvSM4DKu+Cnlkex5yjaSBWO+yW9leIO478goSxnivrIzKlMNT4dOvcAtYiAwl6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798302581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1og5m0ZlUugylfhyGAyLlh1gxZPD+FJV8MSGf1wuOW8=;
	b=fVhFlckIDSy7oKp/H5CVmb7wSUGUnMJ4OQtJjCuKKP6AJ1/DHezXMqc4sLJ9N+LgtpUE
	 ChzCFCP/Fg7Qdq2S+3IA4a0MQEP1Ql4SJ184VuwpjrDKTvgtIHrW88hhN4zg2r5e6bfN5
	 RYty5YyqcyJyoeW3wz5C2WgTlhcXiIHev2oGsVBRkttd3kMdVJWWb6ET4hzvjW7+4OOZ7
	 H3SpDSfib7eQ9BoMUA4psxth43Og8nsszbrcWKMs/QM37RhgwDjFTSu4v2Ypj1Djn9zDe
	 D58LMKVPdSDeTdwm2q7wxaIu8NApn308kCGW9jc8F9TyP88LFgjpmVa2eN0zCMO57lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HR2UCqV6;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A16606A31A
	for <linux-rt-devel@lists.linux.dev>; Sat, 26 Dec 2026 16:29:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0A16606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HR2UCqV6
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38abd922fc3so6313609eec.0
        for <linux-rt-devel@lists.linux.dev>; Sat, 26 Dec 2026 08:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798302580; x=1798907380; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1og5m0ZlUugylfhyGAyLlh1gxZPD+FJV8MSGf1wuOW8=;
        b=HR2UCqV6VuUhRuMMIFShk+YDJb2Z7fPv2QDoGIOTTeE0Ri/dMuSCh5FbyfhjvWrVi3
         7AgppXybyQm4RVc24m1tXcPkYzSO610Mo1ReTMuu8399JUECRFz5SnErWZAbgq3CGrIA
         6QGGo/iBluXxPgi05X+cOJxSrV4hokqauavuFvk1JnLeTL92ysbyWc5c3X3vR+vwFbTs
         8Bu6KkqxRqF8uCnVn3VncB7YG0RArjrXmhAjC1H3yzEx/p/c9k8ZbEtIxhj+PUXAhiaE
         +e9wflM0FT/xhG+DJSE7ZyMDmBkabFH4KZoTk2UIxphQGz4/MyPEday8yKbcw8tCHkla
         s1rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798302580; x=1798907380;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1og5m0ZlUugylfhyGAyLlh1gxZPD+FJV8MSGf1wuOW8=;
        b=hRi46QnUI2psOp+4eRbYJHdFIMHEhceHvckEecyZzuN/b5wFI5XHfmkPNFplPfxsZS
         L1RfZr3A3xpfVziPqjHA8fNAew8fetnPYdB4j3xuQrDmybzoDcUTOGi36h6ra1S/NHpO
         26cMUWUJkU9HSdUJM/ZM7i9nx/c+4xK2mEXgXtD+XNN/iKXrgk18G1pPe0+MA5Yi5ovJ
         HwbCT6CzBSnox/9syCEGUYArimZQoxk/LQW0VXPZydluyTMoGUFcTrC3PfNGXq0SKsBT
         godqcL29Z43m6f7d1ZP9QPrRvY9baP2TfdEhTzgYcV/kz+J3z7UTDj8Y/NkdB1ej7Gqv
         232w==
X-Forwarded-Encrypted: i=1; AL+hErE1hVPjdTqnjP+BqbqnwvfUSYNgLOp7d5LUvpDUo1u94HEutBAYCIsan/Y4wGO6uT5XIWPc9HRVrJR4QA0Mdw==@lists.linux.dev
X-Gm-Message-State: AB4q+uElzVxZBirgDTtbg21P9qWf1IPKN6V+dDHk50Jj8aTe8opviyFo
	SSMJSVYdtLgbhNRTc3CpR4f+e23RnwMgGy9c6nbX27u13iaKj+ZLmowExTbDPA==
X-Gm-Gg: AZFdTZemfbkJ96KOghKop992NKSIaGPQDS1AKAqu6a0p9uGkUIqoJLFULgWRVUhguY7
	sJbCx/dBpLMhaWC9Xo+Zth7Cbou6OMIU21QCirBRSDVZK2+D6l5S2LKu67J8elOG1sDWDel+N3t
	iCjw3nRc/Wc54nDj8jfTF8bAtCjtHs7kwpAptBDSjZXF5zO4ROBO9Yp9izu9OiJApLOF4iTZawy
	4u2AOFZlV99m5oxuu3CInIYa2hxkM7fGB9IfgOWsPgkQl3AE9mPkk/hJE3WIk0heg4x9zOXmEZa
	As69nLJdJoJ05bw/f91PhDQ3s4vYoUJjnOOZX5z/rEE+nz82H4OxAiunYdZFe7Cu0gaMXEwHviv
	ZIxxm1V4JIjkxBvcC1G04jK13qt3P7gLh1UCJegba7T3LVGPCNM8X+XDW/5cALfpZ760N2/DHOe
	q+rLnhXP3VxSViWV3yIY2lc4GeVXoJW0bQM216DHpHseLppTzOkS51zRQySD3QAOFHbR2Y7aLtl
	7pJsgmQYHPA6AMjWyQl+7p0gn6q1POEPkqplX+f91nL0b7dZjl98SoD0w4T7XqgNgJiP3RRGwyW
	KsUpO8NmNBYf59ZC8ixrci8tmg07d8M=
X-Received: by 2002:a05:7300:238f:b0:386:b526:251e with SMTP id 5a478bee46e88-38b27845c59mr20402222eec.10.1798302579927;
        Sat, 26 Dec 2026 08:29:39 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm23380839eec.22.2026.12.26.08.29.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:29:39 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org
Cc: kaloz@kernel.org,
	theo.lebrun@bootlin.com,
	Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Manuel Lauss <manuel.lauss@gmail.com>,
	linux-kernel@vger.kernel.org (open list),
	linux-rt-devel@lists.linux.dev (open list:Real-time Linux (PREEMPT_RT):Keyword:PREEMPT_RT)
Subject: [PATCH] MIPS: Alchemy: Serialize USB block control with a mutex
Date: Sat, 26 Dec 2026 08:29:32 -0800
Message-ID: <20261226162935.2673378-1-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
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

During OHCI probe on an MTX-1, alchemy_usb_control() takes a
spinlock before calling __au1xx0_ohci_control(). clk_get() then
takes a mutex in clk_find_hw(). The clock prepare and unprepare
operations may sleep too.

Use a mutex to serialize USB block control. The platform power
callbacks run in sleepable context. The syscore suspend and resume
paths access the registers separately and do not take this lock.

OpenAI Codex reproduced the lockdep report with and without
PREEMPT_RT, prepared the change and tested OHCI probe on the MTX-1.

Fixes: 3feae78416ae ("MIPS: Alchemy: usb: use clk framework")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 arch/mips/alchemy/common/usb.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/arch/mips/alchemy/common/usb.c b/arch/mips/alchemy/common/usb.c
index a55f32bf517c..4b74e60619eb 100644
--- a/arch/mips/alchemy/common/usb.c
+++ b/arch/mips/alchemy/common/usb.c
@@ -14,7 +14,7 @@
 #include <linux/export.h>
 #include <linux/init.h>
 #include <linux/io.h>
-#include <linux/spinlock.h>
+#include <linux/mutex.h>
 #include <linux/syscore_ops.h>
 #include <asm/cpu.h>
 #include <asm/mach-au1x00/au1000.h>
@@ -93,7 +93,7 @@
 #define USB_INTEN_OHCI1			0x02
 #define USB_INTEN_OHCI0			0x01
 
-static DEFINE_SPINLOCK(alchemy_usb_lock);
+static DEFINE_MUTEX(alchemy_usb_lock);
 
 static inline void __au1300_usb_phyctl(void __iomem *base, int enable)
 {
@@ -477,10 +477,9 @@ static inline int au1000_usb_control(int block, int enable, unsigned long rb,
  */
 int alchemy_usb_control(int block, int enable)
 {
-	unsigned long flags;
 	int ret;
 
-	spin_lock_irqsave(&alchemy_usb_lock, flags);
+	guard(mutex)(&alchemy_usb_lock);
 	switch (alchemy_get_cputype()) {
 	case ALCHEMY_CPU_AU1000:
 	case ALCHEMY_CPU_AU1500:
@@ -501,7 +500,6 @@ int alchemy_usb_control(int block, int enable)
 	default:
 		ret = -ENODEV;
 	}
-	spin_unlock_irqrestore(&alchemy_usb_lock, flags);
 	return ret;
 }
 EXPORT_SYMBOL_GPL(alchemy_usb_control);
-- 
2.53.0

