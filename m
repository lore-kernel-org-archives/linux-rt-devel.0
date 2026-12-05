Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796507264;
	b=ZSh6F6594M4JLNHYIVmt7Ic52qugulx3vkpQj5aRpKSivSmBvMdKnAWtaYmZrv0as2Mw
	 jUZjTe8HiC6g0sIFM1ov5ILHcG5go2x3S+qcX6CRD+eb19beTiwlUuDZ9JwhKfAUMIkJb
	 Uc3lXfP8nH3Y0Ou0Q9EK+Opt1mKM9ZYI8Ld6y6GYZWDuT8C4KSb+vhA58z2uTLkzDZdYy
	 fgXinLrM/PQeU+mPcGkIGzILeRaWCpu7eYfQF7FkDgH6P2cfaHJhKZe6FDH2jwMJyCKH8
	 iPQpneJdChOyWF8W/DVcoso5Tqdq/qFSS8I3SuxFgfpW6HAP/YGyO8FeycSjlaX0Ojw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796507264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CiDzHcBTvhIBUXd5UNQ9F0EMFh3Q6SV+4z0KibAjz4g=;
	b=ns6cz+Oc0u3Q2QHPm6J/S6dYaCsECwQqFp2ezlcQnI057MDREseeslTLh+a5pI8FYAWW
	 ecVpdVXKCjSf5SFA6FrbeXEqaP8g0xyf0HryIy17PdfJEnQ32TfYArCqOBOqEP3hfkd9P
	 Dt5jzoWIp7LYc9zUsmsxg8EkbKZRNkrltrT3UdW830atkgAND4VFp7+xQ9hk9ooT7e4oW
	 5lolcnTIjfoPa5sFOXpZQt9Ky/qT4MVk/YCNqx3WbvhNkC3hGqLG4svLmdRp7lp8RSeFS
	 8oQWPUCoiV+rqag9/ea4i+AftHsNlw5ZDr2as8MO4b8HbPst59SPz0k8o5ZLb8XYv7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6QwhFwR;
	arc=none smtp.remote-ip=74.125.224.133
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA27A606A322
	for <linux-rt-devel@lists.linux.dev>; Sat,  5 Dec 2026 21:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA27A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6QwhFwR
Received: by mail-yx2-f5.google.com with SMTP id 00721157ae682-8b50788d48eso4973047b3.0
        for <linux-rt-devel@lists.linux.dev>; Sat, 05 Dec 2026 13:47:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796507263; x=1797112063; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CiDzHcBTvhIBUXd5UNQ9F0EMFh3Q6SV+4z0KibAjz4g=;
        b=X6QwhFwR9ycDiHlqdZw5r15NLTHMmwpsMQF/ZdCAEd7kC4Vuuo4BG0xVyzS/lZO/LH
         hrK66eeCLy6lfs03AGontttJe/ChHPygDwwcnqt2eEIAS1pV/Ix6r2bPnsJ6SqAXuBaF
         gOG4+NfzGoxNkTrzO9VU70mJWiC3UsjdEAPVudlMLmjWe1/0g1eeLNfYs8H8c6pm2MMC
         VyONCKAP9lKACG7/T8S1uO1ZyqXwwtGZxN1s5VwSkW5E7dprHRHvZWAeE6xMrvrSyAdT
         tyKLlRxlczwFymY72lRHl5nm/PA5a9Bh+GvApTd59W+YDuxmbH7metdZypHJZ7BSkpx7
         lVLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796507263; x=1797112063;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CiDzHcBTvhIBUXd5UNQ9F0EMFh3Q6SV+4z0KibAjz4g=;
        b=LEAZeD8X9eczc/S54lXhSkQGu+3IjugVN7GY+XIBkJeVjIQ9eKEVVjsJYBKEy2MePS
         J5px/M3ELGbVbVKBrbfDMzwucjoAxVJW1X1xFDSGp8zp/QtDscnifvtORvSaWsDraeHV
         f2NScsg6ROsZrjgEGM+WAZ3HhzU2+a7GoSKqA8cFpGLNvD5qv4cuClEf+EEbVsekkNEJ
         9IvVD0mmRRJsPhMinybfGFCLFrvNokpM8TXYHRPoodrpaCQ9bWroL4FLnPrCj3PUhqug
         6/mvq7bbOEBdWVY4w0sMjoxBT/HAZJUWNAN84ScBErqvH/sY8sajDaWPsbB4QEAfZruB
         7Pxg==
X-Forwarded-Encrypted: i=1; AL+hErGc8e+axLrTrc1IBlfwono4DArTpp72a+dXVW/psfCrXOHjCixIcCJZN0VFCMpXE5+zcQiKObfQa1gN7Hm7AA==@lists.linux.dev
X-Gm-Message-State: AB4q+uERe2r60YDZePe/HjV6gHe9xyZF8DGghX3YezM0aIRO9Aj7T0Al
	4vVZVhygGD2iolhYHRoeC4gvlqgucUDVwFFhZoeWbSJo/IXUi6sc232Fwtx1xIiL
X-Gm-Gg: AZFdTZcTqbZ43vBtwwFhQpZ2R5SElUSzzGfJks96+YjVExc7rlcsSE/kjN4YmYa7GPc
	B444yTkbiWIuJvGcKtgg/SBOTpLqtFiHzbRbvKmjLQJ1oNFGm6rGdE2Wtaur0MNDGdFCPOcnUlM
	xG0yxgAaXe0xFyM3v+3rB20rG3pVxs8aXFJrYPTcrLRoCro0zegP7ofaPTWF9QgvrauE0Ocf+eb
	LTei5bb7uyXOJ16aVwYKTDS5cV/m8EP6XwriAsu0PAOZy1/8I9aegdFoKSkRkl+0DoeMeprqvZh
	MWRM8wDDbyrIyXbka+MnqASZ7LFIpT7m4gvuE36NPJmEbCOXZthiCiSaVekTIKHGU3lDQJJdiYo
	hjUbsXPY1ANnJ7mj4UKHTkQNYIqf1Cz3LANdQHtuRg1fOAqYWxIvXYuma4c4m76rRdESyui9d76
	4laxZMtCD9cwOOpmv2gbfbV4pwF/c3vzPbs6djHYfKr2wOApJsKrz/zs4V46ljzMZz90wqLtRHo
	EXCItZEIKJ7t7wV3MpGrofgRPqqGxYyP+4hQic4vLESByzXbweCsQxJqGBu84SVr6WbXWsNveiv
	/ZSBX2tk9QZZCwzpI7LnhI7YrLyANsjZMOC0rczaTZENZvAftjrC/Q0tWSFxPreuV06PBLKQOmy
	IXMwOfE4=
X-Received: by 2002:a05:690e:80c:10b0:67c:1907:922c with SMTP id 956f58d0204a3-67f72438bc9mr1386467d50.44.1796507262984;
        Sat, 05 Dec 2026 13:47:42 -0800 (PST)
Received: from Xinshengs-MBP.attlocal.net ([2600:1702:7d20:7d20:9cee:247c:b219:2f5e])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd067absm2653740d50.12.2026.12.05.13.47.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 13:47:42 -0800 (PST)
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
Subject: [PATCH usb-next v3] usb: gadget: pxa27x_udc: fix locking in req_done() on PREEMPT_RT
Date: Sat,  5 Dec 2026 16:47:38 -0500
Message-ID: <20261205214738.93588-1-xinsheng.zhu.ny@gmail.com>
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
spinlocks, which become sleeping locks on PREEMPT_RT and cannot be
acquired with interrupts disabled.

Use spin_unlock() and spin_lock() around the giveback, following
the locking pattern introduced in commit 8d63c83d8eb9
("USB: gadget: dummy-hcd: Fix locking bug in RT-enabled kernels")
and commit 09bf21bf5249 ("usbip: Fix locking bug in RT-enabled kernels").
This keeps interrupts disabled during the giveback on non-RT kernels
without explicitly disabling them on PREEMPT_RT.

When the caller does not hold ep->lock, acquire it before
ep_del_request() to protect the request removal and status update.
Release the lock and restore the interrupt state before returning.

pxa_ep_dequeue() drops ep->lock after finding the request but
before removing it from the queue. A concurrent completion may
retire and free the request in this window. Keep ep->lock held
across the request lookup and removal.

Since the caller's saved IRQ flags are no longer needed, replace
pflags with a boolean indicating whether the caller holds ep->lock.
Update the completion helpers and their kernel-doc accordingly.

Fixes: 5e23e90f3388 ("USB: pxa27x_udc: Fix deadlocks on request queueing")
Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
---
Changes in v3:
- Describe the dequeue race in the commit message.
- Replace pflags with bool locked in req_done() and its wrappers.
- Update the corresponding kernel-doc and call sites.

v2: https://lore.kernel.org/r/20261205063000.75015-1-xinsheng.zhu.ny@gmail.com

 drivers/usb/gadget/udc/pxa27x_udc.c | 68 +++++++++++++++--------------
 1 file changed, 36 insertions(+), 32 deletions(-)

diff --git a/drivers/usb/gadget/udc/pxa27x_udc.c b/drivers/usb/gadget/udc/pxa27x_udc.c
index 9fd079cb65c6..219833e68165 100644
--- a/drivers/usb/gadget/udc/pxa27x_udc.c
+++ b/drivers/usb/gadget/udc/pxa27x_udc.c
@@ -650,17 +650,22 @@ static void ep_del_request(struct pxa_ep *ep, struct pxa27x_request *req)
  * @ep: pxa physical endpoint
  * @req: pxa request
  * @status: usb request status sent to gadget API
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @locked: whether the caller holds ep->lock with spin_lock_irqsave()
  *
- * Context: ep->lock held if flags not NULL, else ep->lock released
+ * Context: ep->lock held if @locked is true, otherwise unlocked.
  *
- * Retire a pxa27x usb request. Endpoint must be locked.
+ * Retire a pxa27x usb request. Acquire the endpoint lock if needed
+ * and temporarily release it around the completion callback.
+ * Return with the original lock state restored.
  */
 static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
-	unsigned long *pflags)
+	bool locked)
 {
 	unsigned long	flags;
 
+	if (!locked)
+		spin_lock_irqsave(&ep->lock, flags);
+
 	ep_del_request(ep, req);
 	if (likely(req->req.status == -EINPROGRESS))
 		req->req.status = status;
@@ -672,37 +677,36 @@ static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
 			&req->req, status,
 			req->req.actual, req->req.length);
 
-	if (pflags)
-		spin_unlock_irqrestore(&ep->lock, *pflags);
-	local_irq_save(flags);
+	spin_unlock(&ep->lock);
 	usb_gadget_giveback_request(&req->udc_usb_ep->usb_ep, &req->req);
-	local_irq_restore(flags);
-	if (pflags)
-		spin_lock_irqsave(&ep->lock, *pflags);
+	spin_lock(&ep->lock);
+
+	if (!locked)
+		spin_unlock_irqrestore(&ep->lock, flags);
 }
 
 /**
  * ep_end_out_req - Ends endpoint OUT request
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @locked: whether the caller holds ep->lock with spin_lock_irqsave()
  *
  * Context: ep->lock held or released (see req_done())
  *
  * Ends endpoint OUT request (completes usb request).
  */
 static void ep_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req,
-	unsigned long *pflags)
+	bool locked)
 {
 	inc_ep_stats_reqs(ep, !USB_DIR_IN);
-	req_done(ep, req, 0, pflags);
+	req_done(ep, req, 0, locked);
 }
 
 /**
  * ep0_end_out_req - Ends control endpoint OUT request (ends data stage)
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @locked: whether the caller holds ep->lock with spin_lock_irqsave()
  *
  * Context: ep->lock held or released (see req_done())
  *
@@ -710,10 +714,10 @@ static void ep_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req,
  * control endpoint into idle state
  */
 static void ep0_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req,
-	unsigned long *pflags)
+	bool locked)
 {
 	set_ep0state(ep->dev, OUT_STATUS_STAGE);
-	ep_end_out_req(ep, req, pflags);
+	ep_end_out_req(ep, req, locked);
 	ep0_idle(ep->dev);
 }
 
@@ -721,24 +725,24 @@ static void ep0_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req,
  * ep_end_in_req - Ends endpoint IN request
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @locked: whether the caller holds ep->lock with spin_lock_irqsave()
  *
  * Context: ep->lock held or released (see req_done())
  *
  * Ends endpoint IN request (completes usb request).
  */
 static void ep_end_in_req(struct pxa_ep *ep, struct pxa27x_request *req,
-	unsigned long *pflags)
+	bool locked)
 {
 	inc_ep_stats_reqs(ep, USB_DIR_IN);
-	req_done(ep, req, 0, pflags);
+	req_done(ep, req, 0, locked);
 }
 
 /**
  * ep0_end_in_req - Ends control endpoint IN request (ends data stage)
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @locked: whether the caller holds ep->lock with spin_lock_irqsave()
  *
  * Context: ep->lock held or released (see req_done())
  *
@@ -746,10 +750,10 @@ static void ep_end_in_req(struct pxa_ep *ep, struct pxa27x_request *req,
  * control endpoint into status state
  */
 static void ep0_end_in_req(struct pxa_ep *ep, struct pxa27x_request *req,
-	unsigned long *pflags)
+	bool locked)
 {
 	set_ep0state(ep->dev, IN_STATUS_STAGE);
-	ep_end_in_req(ep, req, pflags);
+	ep_end_in_req(ep, req, locked);
 }
 
 /**
@@ -770,7 +774,7 @@ static void nuke(struct pxa_ep *ep, int status)
 	spin_lock_irqsave(&ep->lock, flags);
 	while (!list_empty(&ep->queue)) {
 		req = list_entry(ep->queue.next, struct pxa27x_request, queue);
-		req_done(ep, req, status, &flags);
+		req_done(ep, req, status, true);
 	}
 	spin_unlock_irqrestore(&ep->lock, flags);
 }
@@ -1108,7 +1112,7 @@ static int pxa_ep_queue(struct usb_ep *_ep, struct usb_request *_req,
 		switch (dev->ep0state) {
 		case WAIT_ACK_SET_CONF_INTERF:
 			if (length == 0) {
-				ep_end_in_req(ep, req, NULL);
+				ep_end_in_req(ep, req, false);
 			} else {
 				ep_err(ep, "got a request of %d bytes while"
 					"in state WAIT_ACK_SET_CONF_INTERF\n",
@@ -1121,12 +1125,12 @@ static int pxa_ep_queue(struct usb_ep *_ep, struct usb_request *_req,
 		case IN_DATA_STAGE:
 			if (!ep_is_full(ep))
 				if (write_ep0_fifo(ep, req))
-					ep0_end_in_req(ep, req, NULL);
+					ep0_end_in_req(ep, req, false);
 			break;
 		case OUT_DATA_STAGE:
 			if ((length == 0) || !epout_has_pkt(ep))
 				if (read_ep0_fifo(ep, req))
-					ep0_end_out_req(ep, req, NULL);
+					ep0_end_out_req(ep, req, false);
 			break;
 		default:
 			ep_err(ep, "odd state %s to send me a request\n",
@@ -1180,9 +1184,9 @@ static int pxa_ep_dequeue(struct usb_ep *_ep, struct usb_request *_req)
 		break;
 	}
 
-	spin_unlock_irqrestore(&ep->lock, flags);
 	if (!rc)
-		req_done(ep, req, -ECONNRESET, NULL);
+		req_done(ep, req, -ECONNRESET, true);
+	spin_unlock_irqrestore(&ep->lock, flags);
 	return rc;
 }
 
@@ -1993,13 +1997,13 @@ static void handle_ep0(struct pxa_udc *udc, int fifo_irq, int opc_irq)
 		if (req && !ep_is_full(ep))
 			completed = write_ep0_fifo(ep, req);
 		if (completed)
-			ep0_end_in_req(ep, req, NULL);
+			ep0_end_in_req(ep, req, false);
 		break;
 	case OUT_DATA_STAGE:			/* SET_DESCRIPTOR */
 		if (epout_has_pkt(ep) && req)
 			completed = read_ep0_fifo(ep, req);
 		if (completed)
-			ep0_end_out_req(ep, req, NULL);
+			ep0_end_out_req(ep, req, false);
 		break;
 	case STALL:
 		ep_write_UDCCSR(ep, UDCCSR0_FST);
@@ -2074,9 +2078,9 @@ static void handle_ep(struct pxa_ep *ep)
 
 		if (completed) {
 			if (is_in)
-				ep_end_in_req(ep, req, &flags);
+				ep_end_in_req(ep, req, true);
 			else
-				ep_end_out_req(ep, req, &flags);
+				ep_end_out_req(ep, req, true);
 		}
 	} while (completed);
 

base-commit: 9357829ac604c28510b71b154cb6630af81226ff
-- 
2.54.0 (Apple Git-157)

