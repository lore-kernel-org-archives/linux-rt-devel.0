Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512972;
	b=AvuDWFF44OSMo0ETrRgzREJCVPbdFDlb7YptTA8Tme6dZNoChivIPaWUz92oZH43sRN/
	 LDv39j9s2bsFi4AT7ClHF0Gn/b/HLPRivMgwYcAPZmZSXz66Iwb4bWbT7Lb4cPWgjIII0
	 ZxrqC2tS1iMHeDyGqEsxjZ47QRFoi1iyXiz8dMVDbodBWABOioRD+fvFuqG7ziE1XEIOA
	 qxBtUmMEfWlLlMkA8RypFzgUjk5smf4sTEUBRuNT/OnxN3uHD4fH8pl6FryrCV/pQHjJK
	 qWoRjjorTe2fcZruUwWKoBAcu4r7pYwsqeaf5wQQwJ3pqVFjxC/QIcG4PfT0OPZTIiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8HdHt5f3dwudRYRQ6VqkklGnm+n+lMzGNdyW8kQc71o=;
	b=XxLMGJe127ovC1VFEDEqCBEGbqoAUH1d4+Z/qu7gQ5c0namv8GkE6i6+/1eTz6tOXoET
	 SWG4+dmD+wtufghVJ7i50bzSKqc6aCnPtejFbMw25kVGAfu4mBsd26Wmw+LXAV7Xpsy9S
	 GlpS2cjaNhmJq62Cx+Z3vFBVGTI2XGT4+fBesOAbJ+1VQmjq872g177oe47z9ZVKEEPZw
	 hJ76DOf4YeCsoOdNeD3R2IDfaypMs/iNw1/lQ8vKiBUZR9edPEsRwV3uie/myiDSN5W+Y
	 8x9pGC5ACS+IxenYXPS68ufIeLIz32BaiWcLxEzflDUDKwX8YfDWEw/1Y9EIsobRyBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lznh2P9d;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F0E606A322
	for <linux-rt-devel@lists.linux.dev>; Sat,  5 Dec 2026 23:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86F0E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lznh2P9d
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-67dadb25d08so871240d50.0
        for <linux-rt-devel@lists.linux.dev>; Sat, 05 Dec 2026 15:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796512970; x=1797117770; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8HdHt5f3dwudRYRQ6VqkklGnm+n+lMzGNdyW8kQc71o=;
        b=Lznh2P9dCDe2PqaynITQcr9anaG21wFiTpT0ZTb/eE7eZu3SAeEQqLetDbc2r9XaTE
         vFwB3tOMkEDiD2mcTX8GloT65lb6SoX5he/NML0qT1KCyZvm2qmXilmsiy6Hg9CBl61Y
         kP9Cdj30gWv2geTneLNIXmII4mSv0BPnc5om5HstfVdhr9fZorb3okG+Jl7rC4SJ3Kj7
         jt2HyGrw3Tuwbe3XquMTfvH7PgEtaHnhzxebIDEWdol51xAQzczdk+U4O0L9bv6Cjni4
         JeKQtRR2tPBNMSjBJ7TQj2ULZKLHDQa6OiTVXCOmHjR6eNz2v1jLMGFn6VC28bq/fYFG
         xi2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512970; x=1797117770;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8HdHt5f3dwudRYRQ6VqkklGnm+n+lMzGNdyW8kQc71o=;
        b=1E2qNr5xJtxqh2jO5uJy53JLK2NYeU0u/I+Wt9tyPFwduz/9weijIBwwFvFEiFKDY/
         +t/4sDuJKRDW+yN6qu9AZQPC3B4ZO/M+tqdlHG7JRRozuY5NVHJfYr5LtmIExAm267Hy
         fBE+FxF0cOr1HSKXTb9/hzaQ//2pdBPgrEZXxAIh2Tohc1BzDnlA2ylNgUAEeiMIVfER
         lyayyRdUQS6+rE/Lg/VeqGXPfj3EckTVpZx2ZU2O/mEb5K57kNyRcKK/l3WlidOW6Q8J
         DQQvnb0/xRWb8yXmvvFKfVdw55rBBo13eNzn1n8PDRSInOP8IDRstYxHQ8NqxV0wsqFT
         UXVg==
X-Forwarded-Encrypted: i=1; AL+hErG4PeIJ99Q7XcLYy4s+xa6s2RrRWTA24dFDqWGxd4wOttsx9P8JQnn4ljp+xhFMU34v/mjRy2hyJvauaYjWuQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFXqPtMFqzZD91KyRFwuo74DxSmBfXRiDa0NjiLxx9tru4e2sz1
	p93a9IdCg1kaNpQjxiyjY4wJ3rU1H9vvZuspnDBz4JEbdHvRAgfM9Pdd
X-Gm-Gg: AZFdTZdrhUmzQKGXKqMndpnU9maU8UiH2/H+ce7V7NvLav6iujNn5OACm27mL/SCC9P
	xbsW6Q4BjM0jmsIc/GF3Az3pWzcrEH+2l+V604MFNtdL+6zMxGl5kV3NAEYPINFNKtRnAGKc6PI
	wgQ+Gct2EtYihTFEaVm3V/32RdDcuAWMMNtENji0r8MG7Hi3UxdX+b2YY/gSur7wZYc5VH/yDDW
	Dc0Sd1rtNAWgf6BAPa7kmyajeQvwc3jSauB5K401c8HNSTAGSwZafLDUo3P+YUNDqpeTkZMvFZA
	9biX0VS7vV9u+NfBQpYDIkMvhOtzck4NKCySy2wZ3YdjMcxayfbb20zFCreJb5tUB2d32OXnZaH
	Ou7tGLrNHr9qZfL5pyJipkoi9JxwHEg3x0FNLzqgap6xB8HoeF4uMIPCvh9pbqGbsebUFEcUn9u
	TZctInKaeEVEE9Arp9G1TJ7gSaB3FQAM9sOSFvDAlVJMs71D2tjElHcBJDoc9umMLKQ/k0w0TrL
	owHhKzKLpGZ5TYgCq7LQF0YttmUspYG7zBkaLc3vfx9z7XrXn3UFGdJ3mMGviafnpeGrxuqJFAB
	i/xcyB/+z1nMH7nzg7vdtg33laFJyBUlA2JfyWniMOwTdxu4x9FSVtkN/Wfat/VBiNC/gQtlPaV
	KmNX3Dfw=
X-Received: by 2002:a05:690c:60c6:b0:8b3:38f3:8644 with SMTP id 00721157ae682-8b659da7a0emr22870407b3.11.1796512970476;
        Sat, 05 Dec 2026 15:22:50 -0800 (PST)
Received: from Xinshengs-MBP.attlocal.net ([2600:1702:7d20:7d20:9cee:247c:b219:2f5e])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c08875bsm2681699d50.5.2026.12.05.15.22.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 15:22:49 -0800 (PST)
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
Subject: [PATCH usb-next v4] usb: gadget: pxa27x_udc: fix request completion locking on PREEMPT_RT
Date: Sat,  5 Dec 2026 18:22:47 -0500
Message-ID: <20261205232247.38270-1-xinsheng.zhu.ny@gmail.com>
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

Require ep->lock to be held when calling req_done(),
ep_end_in_req() and ep_end_out_req(). Acquire the lock in the
previously unlocked EP0 completion paths to protect both request
removal and endpoint statistics updates.

pxa_ep_dequeue() drops ep->lock after finding the request but
before removing it from the queue. A concurrent completion may
retire and free the request in this window. Keep ep->lock held
across the request lookup and removal.

Remove the now unnecessary pflags parameter from the completion
helpers, update their kernel-doc and add lockdep_assert_held()
to req_done() to check its locking contract.

Fixes: 5e23e90f3388 ("USB: pxa27x_udc: Fix deadlocks on request queueing")
Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
---
Changes in v4:
- Require ep->lock to be held on entry to req_done(),
  ep_end_in_req() and ep_end_out_req().
- Move lock acquisition to the previously unlocked EP0 completion
  paths to also protect endpoint statistics updates.
- Remove the locked parameter from the completion helpers.
- Add lockdep_assert_held() to req_done().
- Update the corresponding kernel-doc and call sites.

v3: https://lore.kernel.org/r/20261205214738.93588-1-xinsheng.zhu.ny@gmail.com

 drivers/usb/gadget/udc/pxa27x_udc.c | 84 ++++++++++++++---------------
 1 file changed, 42 insertions(+), 42 deletions(-)

diff --git a/drivers/usb/gadget/udc/pxa27x_udc.c b/drivers/usb/gadget/udc/pxa27x_udc.c
index 9fd079cb65c6..32285d66393e 100644
--- a/drivers/usb/gadget/udc/pxa27x_udc.c
+++ b/drivers/usb/gadget/udc/pxa27x_udc.c
@@ -650,16 +650,15 @@ static void ep_del_request(struct pxa_ep *ep, struct pxa27x_request *req)
  * @ep: pxa physical endpoint
  * @req: pxa request
  * @status: usb request status sent to gadget API
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
  *
- * Context: ep->lock held if flags not NULL, else ep->lock released
+ * Context: ep->lock held with spin_lock_irqsave().
  *
- * Retire a pxa27x usb request. Endpoint must be locked.
+ * Retire a pxa27x usb request. Temporarily release the endpoint
+ * lock around the completion callback and return with it held.
  */
-static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
-	unsigned long *pflags)
+static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status)
 {
-	unsigned long	flags;
+	lockdep_assert_held(&ep->lock);
 
 	ep_del_request(ep, req);
 	if (likely(req->req.status == -EINPROGRESS))
@@ -672,48 +671,46 @@ static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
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
 }
 
 /**
  * ep_end_out_req - Ends endpoint OUT request
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
  *
- * Context: ep->lock held or released (see req_done())
+ * Context: ep->lock held with spin_lock_irqsave().
  *
  * Ends endpoint OUT request (completes usb request).
  */
-static void ep_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req,
-	unsigned long *pflags)
+static void ep_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req)
 {
 	inc_ep_stats_reqs(ep, !USB_DIR_IN);
-	req_done(ep, req, 0, pflags);
+	req_done(ep, req, 0);
 }
 
 /**
  * ep0_end_out_req - Ends control endpoint OUT request (ends data stage)
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
  *
- * Context: ep->lock held or released (see req_done())
+ * Context: ep->lock not held.
  *
  * Ends control endpoint OUT request (completes usb request), and puts
  * control endpoint into idle state
  */
-static void ep0_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req,
-	unsigned long *pflags)
+static void ep0_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req)
 {
+	unsigned long flags;
+
 	set_ep0state(ep->dev, OUT_STATUS_STAGE);
-	ep_end_out_req(ep, req, pflags);
+
+	spin_lock_irqsave(&ep->lock, flags);
+	ep_end_out_req(ep, req);
+	spin_unlock_irqrestore(&ep->lock, flags);
+
 	ep0_idle(ep->dev);
 }
 
@@ -721,35 +718,36 @@ static void ep0_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req,
  * ep_end_in_req - Ends endpoint IN request
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
  *
- * Context: ep->lock held or released (see req_done())
+ * Context: ep->lock held with spin_lock_irqsave().
  *
  * Ends endpoint IN request (completes usb request).
  */
-static void ep_end_in_req(struct pxa_ep *ep, struct pxa27x_request *req,
-	unsigned long *pflags)
+static void ep_end_in_req(struct pxa_ep *ep, struct pxa27x_request *req)
 {
 	inc_ep_stats_reqs(ep, USB_DIR_IN);
-	req_done(ep, req, 0, pflags);
+	req_done(ep, req, 0);
 }
 
 /**
  * ep0_end_in_req - Ends control endpoint IN request (ends data stage)
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
  *
- * Context: ep->lock held or released (see req_done())
+ * Context: ep->lock not held.
  *
  * Ends control endpoint IN request (completes usb request), and puts
  * control endpoint into status state
  */
-static void ep0_end_in_req(struct pxa_ep *ep, struct pxa27x_request *req,
-	unsigned long *pflags)
+static void ep0_end_in_req(struct pxa_ep *ep, struct pxa27x_request *req)
 {
+	unsigned long flags;
+
 	set_ep0state(ep->dev, IN_STATUS_STAGE);
-	ep_end_in_req(ep, req, pflags);
+
+	spin_lock_irqsave(&ep->lock, flags);
+	ep_end_in_req(ep, req);
+	spin_unlock_irqrestore(&ep->lock, flags);
 }
 
 /**
@@ -770,7 +768,7 @@ static void nuke(struct pxa_ep *ep, int status)
 	spin_lock_irqsave(&ep->lock, flags);
 	while (!list_empty(&ep->queue)) {
 		req = list_entry(ep->queue.next, struct pxa27x_request, queue);
-		req_done(ep, req, status, &flags);
+		req_done(ep, req, status);
 	}
 	spin_unlock_irqrestore(&ep->lock, flags);
 }
@@ -1108,7 +1106,9 @@ static int pxa_ep_queue(struct usb_ep *_ep, struct usb_request *_req,
 		switch (dev->ep0state) {
 		case WAIT_ACK_SET_CONF_INTERF:
 			if (length == 0) {
-				ep_end_in_req(ep, req, NULL);
+				spin_lock_irqsave(&ep->lock, flags);
+				ep_end_in_req(ep, req);
+				spin_unlock_irqrestore(&ep->lock, flags);
 			} else {
 				ep_err(ep, "got a request of %d bytes while"
 					"in state WAIT_ACK_SET_CONF_INTERF\n",
@@ -1121,12 +1121,12 @@ static int pxa_ep_queue(struct usb_ep *_ep, struct usb_request *_req,
 		case IN_DATA_STAGE:
 			if (!ep_is_full(ep))
 				if (write_ep0_fifo(ep, req))
-					ep0_end_in_req(ep, req, NULL);
+					ep0_end_in_req(ep, req);
 			break;
 		case OUT_DATA_STAGE:
 			if ((length == 0) || !epout_has_pkt(ep))
 				if (read_ep0_fifo(ep, req))
-					ep0_end_out_req(ep, req, NULL);
+					ep0_end_out_req(ep, req);
 			break;
 		default:
 			ep_err(ep, "odd state %s to send me a request\n",
@@ -1180,9 +1180,9 @@ static int pxa_ep_dequeue(struct usb_ep *_ep, struct usb_request *_req)
 		break;
 	}
 
-	spin_unlock_irqrestore(&ep->lock, flags);
 	if (!rc)
-		req_done(ep, req, -ECONNRESET, NULL);
+		req_done(ep, req, -ECONNRESET);
+	spin_unlock_irqrestore(&ep->lock, flags);
 	return rc;
 }
 
@@ -1993,13 +1993,13 @@ static void handle_ep0(struct pxa_udc *udc, int fifo_irq, int opc_irq)
 		if (req && !ep_is_full(ep))
 			completed = write_ep0_fifo(ep, req);
 		if (completed)
-			ep0_end_in_req(ep, req, NULL);
+			ep0_end_in_req(ep, req);
 		break;
 	case OUT_DATA_STAGE:			/* SET_DESCRIPTOR */
 		if (epout_has_pkt(ep) && req)
 			completed = read_ep0_fifo(ep, req);
 		if (completed)
-			ep0_end_out_req(ep, req, NULL);
+			ep0_end_out_req(ep, req);
 		break;
 	case STALL:
 		ep_write_UDCCSR(ep, UDCCSR0_FST);
@@ -2074,9 +2074,9 @@ static void handle_ep(struct pxa_ep *ep)
 
 		if (completed) {
 			if (is_in)
-				ep_end_in_req(ep, req, &flags);
+				ep_end_in_req(ep, req);
 			else
-				ep_end_out_req(ep, req, &flags);
+				ep_end_out_req(ep, req);
 		}
 	} while (completed);
 

base-commit: 9357829ac604c28510b71b154cb6630af81226ff
-- 
2.54.0 (Apple Git-157)

