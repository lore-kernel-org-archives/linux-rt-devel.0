Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452212;
	b=eBR+dbtu5gMIQAJ0BAn2bVfsFxDYWFPsRQUztkj2uF5m/JYW+vk7PDvBuSdr6wL8nzCk
	 /tKFzQaoBWupzvGzt34n1HIaAeEmgpk40AUBTG10bEggh3GIINV18yGoE6XzGjCPuFJW7
	 e2k/EzQ3DsqCkMVUZQcRdXSBLM++hYgye1fVM5o88SbeDli9SMR/+wgMGBpHjwDlsavOS
	 cgBLX2bKYWbzoKa6+dh0biqdDMc1OfH8fSUQchMCfM4ucfj+qMASuV5lim6SrC+DAmGKv
	 YEWXv+t3CPuNtYgjtq6qeZqo8naTz8OM/UiXB3c5Tsr40s4RBtEEMUUR0/klTqxBzog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SOYkCZqSs4wzWNsibPvCsyJUGYjpo8QdjSGkbEP6H1U=;
	b=Niy58Pn2mW+04/+bPgqUQyQ6i6Gwih3jq8fq9OuiGQFxwd9WgFMWRVEXESUZOY84m2/g
	 EwBAZnlB0nbYgnvz5it9Le/KQtlYrru9Ba4D1yIOJZ98ytuwI5bcrO4U9/Ua75d0cLDwa
	 Y5K/LcdDtX5ZsJdFEgP5oAN3tQuRRGoYiGAw/T8tN15oWA4BKX/rYQ9iwzzN50Ks0y7NT
	 CoIUA1SVXQrThvhLUKdis3l5XKdwEYKEjNG7ZarufyO6xnyVrHbgqlZ6j3SCSVKTo+6MN
	 celw4KKE1OrnUIBIsyBWdyYO7LdGtmpQYOklkxXt2UMFlOhH6lWxCew9dPoGccSr8Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UQxWks1J;
	arc=none smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 083D8606A322
	for <linux-rt-devel@lists.linux.dev>; Sat,  5 Dec 2026 06:30:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 083D8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UQxWks1J
Received: by mail-yx2-f2.google.com with SMTP id 956f58d0204a3-67ec6215f4bso649159d50.0
        for <linux-rt-devel@lists.linux.dev>; Fri, 04 Dec 2026 22:30:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452211; x=1797057011; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SOYkCZqSs4wzWNsibPvCsyJUGYjpo8QdjSGkbEP6H1U=;
        b=UQxWks1JI+GDLJBnK8c8U0efI3+cgh/430XQowqd26Ym1W+9EYFG/z7RZ8YPb2Wrni
         C1YjDj5f81gR8DQ8jCNWclIQdblWKcQpcu9pGaYlHX1H1TMxlRqAORmPw33IAs3+xxu9
         PJzZh62T/Dz5TwjnAzNMGiGK5mOLiulBYbIASLd8lDJOqCpVn08D1lnNUOEDi7GKsGU4
         ZNJKF5HuqrhP4ayE/ulcEVLdLAmDHC/Ljy8XpuV6ldAs7ZkhIBdWnytorIA9nsbJWZcP
         9i1WXG00h/6GsrFJ5V2LXKLhDq+ETPc7VziipnTTcx8QODoro8bXduAbUWs4dj20VAo+
         X0Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452211; x=1797057011;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SOYkCZqSs4wzWNsibPvCsyJUGYjpo8QdjSGkbEP6H1U=;
        b=hZdkLgS6AjX+25HRnaOUeaOWmUTVcc8bceAN67FLvnB7KSq3M8QyA7F3s0+IFqgOkK
         kfWv1SeBaWOpRQrx0TOHbhodzZKQyYfsFEiFYHw438zTJaJcvZ8aff2cjzAnzUZqULu/
         9N0nu/98+s8ua3vaVDHI/5FjVDa0JfaC/EpfrI1dO1M3sFoVCJfZJ+hyztsCbb2wLK8B
         ENOd++N3FnclL5krESUdskDYimBei6ay09fphWU1e+u8dqcOwKoplaZRFe5PoAkZbV+E
         sDRSB+6hpX5kZYcEKcbi0tB9uFM1JicnlSze9oFf6jFZwdSwDV0RcLRorL9dZ/Pyg1TR
         olxw==
X-Forwarded-Encrypted: i=1; AL+hErGR/t1ewc4LaCbqKbn6BaSx010KAoPViNwVLxYVjtmGdx0Z/XEHNqsV0/fiYV6Ly8inlYothNZt5o+6xzfUUQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGjP97fSqUcpdDHBu6cXoHAfyIDArEiWI0BlilLpNFZtI7wCPCe
	C/QdjHrwMwxpyRv3JPvgnYhTC6bFhPPMUO3I1KgUlFfsA871ED88/WQp
X-Gm-Gg: AZFdTZd2qSbOA+EsDc3etfjvP/abNI5GC62dU5t6DekD98yr9MeAksMznTAjgZ7sK3i
	HGI3CKl9rE1jrgEAfc6pBtCFIcJq9+TmtBBsWAFJMF09wZcyZoY6pMaYtjHm4R+57Q8D46OmG//
	w0LvNFv8sLxfAC5nk4q40X4+8V0ZpZxUnxk88xbP7nItXoVG3PZ5Lq0TzzXcL7pMt9CUebalVdE
	n0oY5PHgQPtGG75aRgYFCW8yRHv9DmHgljeNZW4XY5KeMJkiSoUqIW9pgMFYxh0SqYYuWk7hKZs
	e0Nevt+JeLm3jul5A6/PEePhn71O2qin6aRBdp1AaLq1tX3AUOHI0BkA6Cen2uCjWTz9j9WrZv3
	HngwsUrpSfVT70mrBA9pv0xxkMPv/rEJCxEKKqOz9dN17cVImpV9QBBwE0qqUNfTu/3IzXjjZ7h
	rjnA5xgUxa5b+uhkQt5pSR21f6T5WZSvG0fmwtYj6V/GnheoRj3lLKMrMa+q9Yru0T1OWb9eG76
	nAK6o2otvdJ7zk9lBboPTDJ4L5u9Gizlu4+8pM5UrmmtWzxJLnFjX/Unw+0+YXeUmC6Kvk6oqpt
	r2QyeJ53qRD5Q+LeE47xWZFPI052sW3MRQ6BYzGiF/JQA6e5BFbipx7Jmg6ZS3WfrXMV3nkVNRi
	yPX+gZizcVu+og+dXbzKgCSypCQZp
X-Received: by 2002:a05:690c:3510:b0:8b5:5e99:b04f with SMTP id 00721157ae682-8b660d4b699mr17510257b3.37.1796452211007;
        Fri, 04 Dec 2026 22:30:11 -0800 (PST)
Received: from Xinshengs-MBP.attlocal.net ([2600:1702:7d20:7d20:9cee:247c:b219:2f5e])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6608668f9sm19557057b3.9.2026.12.04.22.30.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 22:30:10 -0800 (PST)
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
Subject: [PATCH usb-next v2] usb: gadget: pxa27x_udc: fix locking in req_done() on PREEMPT_RT
Date: Sat,  5 Dec 2026 01:30:00 -0500
Message-ID: <20261205063000.75015-1-xinsheng.zhu.ny@gmail.com>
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

When pflags is NULL, acquire ep->lock before ep_del_request() to
protect the request removal and status update. Release the lock
and restore the interrupt state before returning.

Fixes: 5e23e90f3388 ("USB: pxa27x_udc: Fix deadlocks on request queueing")
Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
---
Changes in v2:
- Acquire ep->lock before ep_del_request().
- Keep ep->lock held across request lookup and removal in
  pxa_ep_dequeue().
- Update the kernel-doc for pflags in req_done() and its wrappers.

v1: https://lore.kernel.org/r/20261205031306.25065-1-xinsheng.zhu.ny@gmail.com

 drivers/usb/gadget/udc/pxa27x_udc.c | 39 ++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 15 deletions(-)

diff --git a/drivers/usb/gadget/udc/pxa27x_udc.c b/drivers/usb/gadget/udc/pxa27x_udc.c
index 9fd079cb65c6..2c4e46533999 100644
--- a/drivers/usb/gadget/udc/pxa27x_udc.c
+++ b/drivers/usb/gadget/udc/pxa27x_udc.c
@@ -650,17 +650,23 @@ static void ep_del_request(struct pxa_ep *ep, struct pxa27x_request *req)
  * @ep: pxa physical endpoint
  * @req: pxa request
  * @status: usb request status sent to gadget API
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @pflags: non-NULL if the caller holds ep->lock with spin_lock_irqsave(),
+ *          NULL otherwise
  *
- * Context: ep->lock held if flags not NULL, else ep->lock released
+ * Context: ep->lock held if @pflags is non-NULL, otherwise unlocked.
  *
- * Retire a pxa27x usb request. Endpoint must be locked.
+ * Retire a pxa27x usb request. Acquire the endpoint lock if needed
+ * and temporarily release it around the completion callback.
+ * Return with the original lock state restored.
  */
 static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
 	unsigned long *pflags)
 {
 	unsigned long	flags;
 
+	if (!pflags)
+		spin_lock_irqsave(&ep->lock, flags);
+
 	ep_del_request(ep, req);
 	if (likely(req->req.status == -EINPROGRESS))
 		req->req.status = status;
@@ -672,20 +678,20 @@ static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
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
+	if (!pflags)
+		spin_unlock_irqrestore(&ep->lock, flags);
 }
 
 /**
  * ep_end_out_req - Ends endpoint OUT request
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @pflags: non-NULL if the caller holds ep->lock with spin_lock_irqsave(),
+ *          NULL otherwise
  *
  * Context: ep->lock held or released (see req_done())
  *
@@ -702,7 +708,8 @@ static void ep_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req,
  * ep0_end_out_req - Ends control endpoint OUT request (ends data stage)
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @pflags: non-NULL if the caller holds ep->lock with spin_lock_irqsave(),
+ *          NULL otherwise
  *
  * Context: ep->lock held or released (see req_done())
  *
@@ -721,7 +728,8 @@ static void ep0_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req,
  * ep_end_in_req - Ends endpoint IN request
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @pflags: non-NULL if the caller holds ep->lock with spin_lock_irqsave(),
+ *          NULL otherwise
  *
  * Context: ep->lock held or released (see req_done())
  *
@@ -738,7 +746,8 @@ static void ep_end_in_req(struct pxa_ep *ep, struct pxa27x_request *req,
  * ep0_end_in_req - Ends control endpoint IN request (ends data stage)
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @pflags: non-NULL if the caller holds ep->lock with spin_lock_irqsave(),
+ *          NULL otherwise
  *
  * Context: ep->lock held or released (see req_done())
  *
@@ -1180,9 +1189,9 @@ static int pxa_ep_dequeue(struct usb_ep *_ep, struct usb_request *_req)
 		break;
 	}
 
-	spin_unlock_irqrestore(&ep->lock, flags);
 	if (!rc)
-		req_done(ep, req, -ECONNRESET, NULL);
+		req_done(ep, req, -ECONNRESET, &flags);
+	spin_unlock_irqrestore(&ep->lock, flags);
 	return rc;
 }
 

base-commit: 9357829ac604c28510b71b154cb6630af81226ff
-- 
2.54.0 (Apple Git-157)

