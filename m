Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796440396;
	b=fKaVEoUot7WHhM5wlBixl4LzVFVumBghY031hsFZLUhXG7Z5WBypsYOzNYhTuwQwWbXQ
	 b+bw27my6TLJKy5SjOKFK8kGO/D1CX+NsmDJkaO2K0xdm/4zIFnjIk+Zh2tnQvG9Gmkhk
	 /N4u3BNpr4WZp4WrrMW6EPfBHYSgsRToTW1R9L2C8h7X+6r6p7qgPvbQRBkyjvrGLw3+Y
	 BsDjvvZoMRLEMNefpu4ivAkhYo+51PAISjVG0LIpI/2EJfQ/Ev1nNdeSENvfICPrlcqQB
	 lpP/4TEYPUh2Ir/M1qb2fWn/+84OBLi5Gb1Q31cgPSOWm7sKFs8jGSUzP2vDg2XDBug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796440396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=klSkzabcs0pn+YJoD2YV48LrIVb56/8fkER82bembRY=;
	b=Pwe7PlgaM680DZqW9HsJdBZDtFYqHMo5ivDpsSwXVCMvy2tCPPaRGGYXpo/1FL1MBNf4
	 ERuyPLBLz7PsSHLwaz73sd/jWG8yWHkzVBkBjlRyT2nPkVTVJ9AWblBEVFhQq5z3Z+igT
	 bSr6lxZidoVMXMT/LXessJvcDnw1z49yvYXUXAaj1RoXCsSir3xQcdZhk0fD8FIXq8Eq+
	 6AymvutU6dsm/cdbVWfZocqH97JwvujumasdvDm8oNFeCvp2ep3jJvd3GRT4x1puHXHII
	 h9xFqCUfjCyVoaVFTzNn9CwyN4jEg58k+GV/GyNmkBvBDCFLnfbEHg5/L3b8Caub/zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fQg7GDeA;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD17606A32D
	for <linux-rt-devel@lists.linux.dev>; Sat,  5 Dec 2026 03:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAD17606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fQg7GDeA
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b4f02b34f5so3633727b3.1
        for <linux-rt-devel@lists.linux.dev>; Fri, 04 Dec 2026 19:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796440395; x=1797045195; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=klSkzabcs0pn+YJoD2YV48LrIVb56/8fkER82bembRY=;
        b=fQg7GDeAMnxahwN1LBpL9PhNujObwUV1bZXLR8hbV/QMkL1/JvYdHICK/sjxDobet3
         ctFpMoRloK6qD1NhXkV0rjtAudKDgJYOk7AZQ/UHZyTzI+lhp+sZyv5udGMGqvpN6mZ6
         mL6N5bnO5FIvdLGG1ilNVtZ0dm5V3G4cqlunk86MQe7Q8qJigAtY/yRDW3W9pDx1zBd7
         uWMm5t8A+fzt+tlOEJmTJ3hPwcKsUzrEhZjWvgwobG7vYK0TfLBxxm73Nz06kaKP49RN
         XJlIaDykTtWLkrENQw9PHNSJ1+lxiqC6F+5RQ3GaRELyBUyTSrQYrd+xDVzgVWnb4xRc
         bKMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796440395; x=1797045195;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=klSkzabcs0pn+YJoD2YV48LrIVb56/8fkER82bembRY=;
        b=b055aMpX77qcsr+u4oq4ucrFooNXIBVqNoy/2zzHxmd9It2yp2DvjN1P6Qs28z83T5
         3E3Xu8tEOPq51H9PzZ2UiQLCuIcAhLGZ/aC0Oonm6H/QCow7lhaOItHBzfc/9pKiNNNR
         LB8yqBESyyTW9ySASAdJz4sFvaWHgfLk/HXy88bdhN3lbtu0EZ/irer1+aNqvHrieKMc
         ZDREMUZNirzbQT0+UpciyZ3Frbr+A7z93/rsiWNLxavtHKfnFOHJbd2pI9VJmGBUM6b5
         KEyYQL7YFlCQcMg7Q1HJJmeJijTE/eXNoopWLAN1dEfQuKy7ACy/sr6lg7kPPjK6VdGI
         nHvA==
X-Forwarded-Encrypted: i=1; AL+hErHA1i4Ob94yu7tPxNAYcKZJ6YVHJcBONlz1Hk4m+oGBRgmcB8G0Qx0joGZDQVY96oRmpJ9/Bjj96hV6KVeVkQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFZUQkUSkIuiq220268itrtYfMAraal1IEeJvrdFS2hjShXb5cX
	X4WSVaNCVgDZg5YNsjAxLNfEOKnRJx3H38lgIGreR1lJsiX8RTsiAjVK
X-Gm-Gg: AZFdTZdqnn2XYHszz4V2VGIThcP47WFWwhKkjYqzrWOnaP9QfoaVxtBi35WReagVbKP
	iPkp9yGeSwAtx7OJrYTzYKOMR8iVD9z+3LK/1PIdKhdNX4QM8ZPw5MvVGY/FEQ8iBDiYEL0bKuE
	aTFszqCGRbz9CRrl4bZzSkNdLsS881TwcTJYAdpU3+JfuSkE0PB/YPIkwh+Ukx5N7koQxh4sVmJ
	rT+lfhtxZLS4UrZLoLBEytez/eJDT+HI0Rsz9uX3ysrHRSWB8+8W/4AEfZY7EscvpnTEkysdY64
	v+JfolEvrkvL0kW13YYE/j6irzMd9sHnrel7A+rOXK1Sun+ROVYqqZmE1DBeJp5mJAHN8bt2w01
	2Jt7Q5DD1OIguIIYpuzsnm6hlZG+C5flESsKJDfddw3kpy489K++dFolo1I+eu2ZHaGk2fIUhNz
	RFlN1W13hTuW1OY+6XlVpSiOnfSdo3Z/YxP0AK9acDUJWbW3lJhpSjiq0ypKHpFYeoLoPgszrEI
	Gp0zvp3FNsO5Fp9PWv0TNXc8HLlUsIu+fjXhuUX7yMPiMU81AGT+aruZV+T956J9zAsWeKOBlCX
	6UEKVP+cHL1hov7ZfB7Pj4sHBIaBeq3wM5Z1isLh1zOg9MVGFeL5jr4b28278nKhxVsCkp+HH/n
	i0N0k3I927HJG64U/sB7RqG58c/87
X-Received: by 2002:a05:690c:740a:b0:8b0:acc6:8e5c with SMTP id 00721157ae682-8b659dcd00dmr22577077b3.9.1796440394913;
        Fri, 04 Dec 2026 19:13:14 -0800 (PST)
Received: from Xinshengs-MBP.attlocal.net ([2600:1702:7d20:7d20:9cee:247c:b219:2f5e])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e10f01sm17833757b3.41.2026.12.04.19.13.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 19:13:14 -0800 (PST)
From: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
To: linux-usb@vger.kernel.org
Cc: nkapron@google.com,
	gregkh@linuxfoundation.org,
	daniel@zonque.org,
	haojian.zhuang@gmail.com,
	robert.jarzmik@free.fr,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH usb-next] usb: gadget: pxa27x_udc: fix locking in req_done() on PREEMPT_RT
Date: Fri,  4 Dec 2026 22:13:06 -0500
Message-ID: <20261205031306.25065-1-xinsheng.zhu.ny@gmail.com>
X-Mailer: git-send-email 2.54.0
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

req_done() explicitly disables local interrupts around
usb_gadget_giveback_request(). The completion callback may acquire
spinlock_t locks, which become sleeping locks on PREEMPT_RT. Acquiring
such locks with interrupts disabled can result in a sleeping function
being called from an invalid context.

Follow the locking pattern introduced by commit 8d63c83d8eb9
("USB: gadget: dummy-hcd: Fix locking bug in RT-enabled kernels")
by using spin_unlock() and spin_lock() around the giveback. This
keeps interrupts disabled on non-RT kernels without explicitly
disabling them on PREEMPT_RT.

When pflags is NULL, establish the same interrupt state using
spin_lock_irqsave() and spin_unlock_irqrestore(). Otherwise,
reuse the caller's lock and saved interrupt state.

This preserves the original locking contract of req_done() and
leaves the endpoint queue locking unchanged.

Fixes: 5e23e90f3388 ("USB: pxa27x_udc: Fix deadlocks on request queueing")
Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
---
 drivers/usb/gadget/udc/pxa27x_udc.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/gadget/udc/pxa27x_udc.c b/drivers/usb/gadget/udc/pxa27x_udc.c
index 9fd079cb65c6..774e50d00d09 100644
--- a/drivers/usb/gadget/udc/pxa27x_udc.c
+++ b/drivers/usb/gadget/udc/pxa27x_udc.c
@@ -672,13 +672,15 @@ static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
 			&req->req, status,
 			req->req.actual, req->req.length);
 
-	if (pflags)
-		spin_unlock_irqrestore(&ep->lock, *pflags);
-	local_irq_save(flags);
+	if (!pflags)
+		spin_lock_irqsave(&ep->lock, flags);
+
+	spin_unlock(&ep->lock);
 	usb_gadget_giveback_request(&req->udc_usb_ep->usb_ep, &req->req);
-	local_irq_restore(flags);
-	if (pflags)
-		spin_lock_irqsave(&ep->lock, *pflags);
+	spin_lock(&ep->lock);
+
+	if (!pflags)
+		spin_unlock_irqrestore(&ep->lock, flags);
 }
 
 /**

base-commit: 9357829ac604c28510b71b154cb6630af81226ff
-- 
2.54.0 (Apple Git-157)

