Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565312;
	b=oCSs5XRqnnR9FwrM43i/uLGa/WJBNFAhVdoPkolIzyL7yAPWgY4spOWUvE8N0dxHirfi
	 tW1U0WseyqOEDRbb2ymdNG/OcPY9QMbzYnqKdE/h9058abf9AofXaXWu6gkYey6p7Odee
	 T8PwS38OIHo39TgL85qoA6jp86quA1rcxwtl7+GpeXbs9t0Zp1Jjr8QvS65vRMVkJBSBe
	 Y/ApwSa6ol8/hErRa73+dRSogR+iSiTiyg3rQQCthIYC9qa8B1ngZvXa8FQIcwS2fx979
	 bEMriVItP64yAdYeF62e7PjaISsqGmPK0uf3WCug2Bk1Ag/a5eFRylvPxnU3LJx3dZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+9pkk25Tg98CDF6GuxDVNqj4DDtZbxOepiDzx5eEMoU=;
	b=A5mvIa/pmX1JEM0hgVxjgkd//rbhf1ZeSDquXg8YTqX/Ca1rRyo4PsfhBjpGghV3FNuq
	 /i/AGbJrmJqRe5ziW/BxzilzyX79XbkKfl8g4/hI2m66eGpiOFwZYy5T25ZGyNCbViVNT
	 XuEDbLaT7eCb1Gqf2SxonaMnHWMETrb07y99c+7PHsBklGrj7A6w16y4WbyCuaNPjoQrr
	 9pD4e34QIKbujKnqBFYx9HKPySlrSq/+vlUXnPKu0KYT/xrjAI2zX8j4rP472b3CR8MfT
	 2BDtM1vJWYDD9HczllJKEI/PQnr9Hv4WFjHI9Afi5ZuK+hOnErf0lml+7LNXdMiLSUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IYjBqk+C;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E722606A32C
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 03:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E722606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IYjBqk+C
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94d593e82e8so134676685a.1
        for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 19:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797565311; x=1798170111; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+9pkk25Tg98CDF6GuxDVNqj4DDtZbxOepiDzx5eEMoU=;
        b=IYjBqk+C+Jvxr6SIPn2YTCyxEFEi235a/sb8HUp7ibmZqMp7L9SXzFuB4dOr8o7spN
         EWeTAolQGIDsFfQ+4ivX+5rIFNi34+ZskO+NvvvLnjYPVfiyE0rDHzTYQ2WzgBz6XYdG
         TxTGuXK2TTiDAzcaZiRtKI4j8SR9BhbAUrj2bhfSbn4pXBIJHdjhrlL/d7tbNtv/UQ2A
         aeecTdOnZNHneUSuzFJn2TocnKGX3N5R52nR1yvVGWk4ri3uQBN2Ld4TWNXS4nnB8abM
         l9YDAsF0OyVEQmhk7NNVwnqfXCPfauatfZ4bY7g3Tlr0q8c/GBPJdsV9AaZaQ9OcIF5P
         Lr7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797565311; x=1798170111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+9pkk25Tg98CDF6GuxDVNqj4DDtZbxOepiDzx5eEMoU=;
        b=PfNZva/HIdZgprfVXAicEFXsTX72og+kAI+j7UxVxgT5XbGFcNEcB/FiJ1M+xcvURT
         ROrX0z/SEUm7J5N/+Rmg+mI2R1pjsdU141E2AKN8kiokIn4uGRfk3QI7ysv3/n9tE5nC
         mjgowfzZzIFZJAydMBZ8xf1SLf1ShvPHDFixgTyK8Zg/Nd0QR1jBKSLJEnQMkCRN/jSC
         4fKMmpFV+6+4nM4xTGZhomovRuOTrGomB25SUwuGVlKGdotBvJ0/biuhv0Sluxk828YV
         L6k0vz21soXdGfW/b2atC9kzbFF3UzaKsikypTbzKEUAOvqmYMGVGgQfat5XYDbI1S+H
         iWtw==
X-Forwarded-Encrypted: i=1; AL+hErEXBTw770kqANmtUglXpURqP4jrJDg0y07UiR0WhBp5Sv/4EQXGxRY1XR029WIo1SyfINOyHLhqAj5gVvKVUw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEDo5I9cF32YMAhuzFJLiSXubFtwA7T3pwN+6j/ZG3xuoYj7s9z
	XxtaVNCoR0DFJUJ04Pm/2eeu0CxzaYw4neu681K4qBz3V/NWBjWyqpJj
X-Gm-Gg: AZFdTZflPkJLdtRAG/aOcyDt0DMtRqx99PS7EsSiARR1OOQSOOdnVCJ08/aEBnwt2VD
	9buf5o9KnUIXabhcHoFFyPE16AdoQMEbChN4sIw3+vhiJ12bdjunz8i8hkHltck2uJ164osqk6D
	IcorPTJUCoRh9NV2An6rS9NK63Q+Y72ILH7QAR+L/pbr1X8prEqSdLL1Q/wHzwbChgQxedwznWK
	cpWO3Y/a6u48TXsdXJ5auejFpzJCsGX1et3l5G8/SkdFdm14n4dOBe6jqh6/jMjd60xeKcA4XzA
	yRODWqf5ET6N9rZqU97gROLxXL+D7eKt7jgfYjop9hV77fkQk5oB0/HtrrRoLTyMEfjmG00oRTM
	KDVK2xnbiRuL1ZOB8+zyqhC+pE7Of8xODuYQ4/+ZfWPyih8uvDdBuPM+JW4HY25Bhx9Q3Rb0Uvg
	h1AGREMslGaRFRUqX6n44TZlF4WKI3AcgbL6fZ31F4At6gq9j7qQTfnYI/emz8XC7btlqXT1g7F
	S6NzheULl8JkklWsIgN6ZyzT2O6mOHnu/6wh4Ph27g9QxtLETZj6bL9qzLo18nNxfmc0h6EBDco
	nEn1Fzcm0jA8rjd1hYjAnZn9mFVVrC51pPOhi+WAAyBLK92U07Vrhwa1jAny
X-Received: by 2002:a05:620a:6f07:b0:949:6a4f:bd35 with SMTP id af79cd13be357-94f125ce995mr620433885a.51.1797565311084;
        Thu, 17 Dec 2026 19:41:51 -0800 (PST)
Received: from shan-YTG-XXX.. ([191.40.27.22])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df7249asm577253085a.11.2026.12.17.19.41.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:41:50 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: bigeasy@linutronix.de
Cc: dmitry.torokhov@gmail.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	kees+treewide@kernel.org,
	danilokrummrich@dk-develop.de,
	linusw@kernel.org,
	robh@kernel.org,
	linux-input@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH] Input: ps2-gpio - Defer serio interrupt delivery
Date: Fri, 18 Dec 2026 11:41:44 +0800
Message-ID: <20261218034144.521851-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261216105046.QKt48ym3@linutronix.de>
References: <20261212110917.99844-1-shanshanzhang711@gmail.com> <20261216105046.QKt48ym3@linutronix.de>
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

Hi Sebastian,

On Wed, Dec 16, 2026, Sebastian Andrzej Siewior wrote:
> How about dropping that IRQF_NO_THREAD instead?

Yes, I've dropped IRQF_NO_THREAD as you suggested and kept
IRQF_NO_AUTOEN. This allows the IRQ to be force-threaded on
PREEMPT_RT, so I've also removed the RX FIFO and workqueue
introduced in v1.

My original concern was that the IRQ thread might sample the
data line too late. I built the driver for ARM with and without
PREEMPT_RT, but I don't have the hardware to verify the timing.

> Also not sure why t_irq_now is not a local variable.

Agreed. I've made t_irq_now a local variable in both the RX
and TX handlers.

> That disable_irq_nosync() from outside of the IRQ handler does not look
> right.

You're right. I've changed the external write path to use
disable_irq() and kept disable_irq_nosync() for retries inside
the IRQ handler.

While checking this, I reproduced a possible race in a userspace
test with mocked IRQ and workqueue operations. If an RX error
queues a resend just before an external write, both paths can
disable the IRQ, but tx.work may only run once, leaving the IRQ
disabled.

If a resend is still in progress, I currently return -EBUSY.
Waiting for it here could cause libps2 to accept an earlier ACK
for a command that hasn't been sent yet.

Would returning -EBUSY be reasonable here? Would you prefer me
to send the write synchronization fix as a separate patch?

Thanks for your suggestions.

Best regards,
ShanShanZhang
