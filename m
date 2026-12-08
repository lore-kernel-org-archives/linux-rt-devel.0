Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720657;
	b=Z5Uh8iEBdW77AwLAdQXr+xkzJk6X/7En3tSsewdgSR7SC3j2+M6J7u3JcEcioTgqD8Jz
	 /3iXryvwyyBVjKlyfEjx2MM/Eg06a8P6NOy/J82ErMn0fpiUouFF8AS7kwuO5jER4shf/
	 BijDb28R900k1CPR5uP3tW780lO+IENcqmTFx88vGc69+V3VYVJEMeyQMRsKTxaaq1Kfa
	 NB4DabO/Rdc1HiEqrwR9sHhK86TDPSkmvY1Mw7Sbot/pCt3OD+h7O7Vex5leCMQAJHK5r
	 5JD65kPcxiQtSRU/T2oApPARhYAAOZ4scqN3gFoR9q+L6RBQoyZrwvbGjw+1tmT4NHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kq/6zTwKOIVsjTyooTExK2FaGREpMxmCFNkAmUmnrrA=;
	b=LZoOVLrvlFPh0lwtOQ9NeKENrZpCf+ecfYKr1BUuRXM+vwTf5v5502ugBVNrNwj2jFtZ
	 HWH9gcVLNdrtJBVAk+/Gv/mdk8/1weAjQuHItTXMdUOpkZ10VcXcSxddykOp0Q+GkxmVZ
	 TiNLHXGsa1n+I0WRKai9L9Dq4ViTzRlQx1TiI9s9jXD3muMgB80idr3rI3jJUnqwiT3Rq
	 bwi6FAQnLmWSfCAtlQ5ik+Dw8w8JVm6xolQtcuNPuM5Y3Gk3Mbtv5JAPMdomuMwVa8StP
	 PNuqaGzC4Zi+DEyzn2NOvesCEoEG4ERcb0cmSIfe1RXDkrWTVTPZlME/EM6/2RTpwQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ughQdqVO;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE81606A33E
	for <linux-rt-devel@lists.linux.dev>; Tue,  8 Dec 2026 09:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AE81606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ughQdqVO
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3866a784546so982597eec.0
        for <linux-rt-devel@lists.linux.dev>; Tue, 08 Dec 2026 01:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720656; x=1797325456; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kq/6zTwKOIVsjTyooTExK2FaGREpMxmCFNkAmUmnrrA=;
        b=ughQdqVOkzH/szvyEyoiKZSjjh+YlWfSum/JgoS5s/00K016V9kWBS9xFGAMsKapcV
         h30MQgpoAMNwuztOu6nt4WfAKSXO0pZVUbsn5TgS6z10/+UZqrW+kB4SKRVPcX4OjmNs
         Y3i/ccb48HuUuUZr9kR6N8+lvcF50K1OrQspXPLquleHXuad+v6fIfYT5UOCB8XnLyu7
         O5uoCW7bbVuWiAqH91ZwyMAPl025zv36FEMhvDPGNLEIJvigk5axPXs+n3YPNVbOQMcv
         7SFek3SC3gnoo8iW5bhHCUoGUyMpZOHPKEgXI52AL+Gz697p4sw2nvlWZVHMBuXlMZaN
         MBsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720656; x=1797325456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kq/6zTwKOIVsjTyooTExK2FaGREpMxmCFNkAmUmnrrA=;
        b=UuxzKBI2f9p38P7YKka5YwXqtVyzqY9LH66RrsaC0RvRS1NTpxo7UEeSotlBSvh7gW
         Xdz2+7MFKiCKUvvkP032pSoQnd+oidR0oPSSt6Y9T3djIgalX6L/8aoEDbTbKF+b+hrc
         jOeSBX27gxVmMxmI31qm85naF/j9esgqldAuEFer/kD3WxG23QQlM2LILT3UjisS7+NC
         g86nAa//8eTMuivfR1RFc4QJaUDbpgz4/tySlSww/feytYDoklxdwJkTaKQeVHRfYoKH
         +w3+WpeTPluWVg5umUSlJ2i7l77ELQ6jPtJciHoFjbRnqUlNj2IJnrGQoG4UwwsR17m1
         homA==
X-Forwarded-Encrypted: i=1; AL+hErEjYAfJcR1ZMfQEEIrGxxNrDCXZDfwcDj66lISnGvY25RzVNBSg0oMikbwNGK8I2ZMjOOEBU5yyPUrQAD70uA==@lists.linux.dev
X-Gm-Message-State: AB4q+uE+xSG4vJe9V9NmCHh/8OG0COA7lh5D+6p0v4wGYBUIpb4/Tbdj
	NPX5Frc9FExxlFkpHMdDiCg6x4D/vuEPxF+2DT6m0th7Y2mACs6AW5dp
X-Gm-Gg: AZFdTZckbR8xwRaL9VOP5QmY0Iasdkzhly0VboFN/NRjO0rGj/axv6WbKxiLduP8S8Q
	g+eOwrbPbY2ftRvXWDR9TCQaGv9bhhh3QXsXp9qbRt+T6rBIpzx8IdNJ3ScUJep5Z8s9l0lzyog
	tW4N3Hkh+KyHRLpX7q9qOa48ViVRRafTbsnEF92S31WpJn0x/lhhTN639c+d8NYPZe6PXv5YyMV
	X+xw2nPlXL2B5ihFyT+ZYLi0ehGhuQ2p3Pl/78Om7JacCW3PNahAZ0X6RsOflFrV3OTRnNJQwOK
	pGrewYVzSX5JhPg50CKKyCWluYG26GWyofpHv5LF+PGWEllwqEOrSo/J9dkYE/Y2C8e5zpdBy7J
	NKhWrIdSndzAHa//SHgAtQvyCvGWsQGVK/JDnURzoI/lGGWeLVtSuML1aLLDJZ6fC4jh+ANqFNz
	dXAAVA6cVtwo0CMgGn+0jEAO/4sZbrJ70JN8k9vQQbb0q5WMjoIVFhzF0pTrtpjp2E7HzHEwWra
	7GZ7Tnlg3bN3epo/i8gKlhStoXzv5UFI550w2ghpK3dObHQeXzCxb2f2tzh3bH/cu7PGxb3hTek
	9UvSehTPeQvclwSRfeR+GN3WkA/b0j5bxJBdwTHZCzhQxybdc8ES6SgmBTihtA==
X-Received: by 2002:a05:7301:9f06:b0:387:3dd4:e79 with SMTP id 5a478bee46e88-3875212fef3mr18437333eec.26.1796720656279;
        Tue, 08 Dec 2026 01:04:16 -0800 (PST)
Received: from shan-YTG-XXX.. ([23.151.104.234])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm55513075eec.14.2026.12.08.01.04.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:04:15 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Markus Elfring <Markus.Elfring@web.de>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	mfd@lists.linux.dev,
	linux-rt-devel@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	Lee Jones <lee@kernel.org>,
	linux-kernel@vger.kernel.org,
	Abhijeet Dharmapurikar <quic_adharmap@quicinc.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Jia-Ju Bai <baijiaju1990@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: Re: [PATCH] mfd: qcom-pm8xxx: use raw spinlock for SSBI regmap
Date: Tue,  8 Dec 2026 17:04:06 +0800
Message-ID: <20261208090406.214377-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <a9a99a20-1a30-48fb-870b-308dc87d4183@web.de>
References: <20261207065439.18991-1-shanshanzhang711@gmail.com> <a9a99a20-1a30-48fb-870b-308dc87d4183@web.de>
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

On 2026-12-07 10:10:13 [+0100], Markus Elfring wrote:
> Under which circumstances would you become interested to apply a statement
> like "guard(raw_spinlock_irqsave)(&ssbi->lock);"?
> https://elixir.bootlin.com/linux/v7.4-rc2/source/include/linux/spinlock.h#L594-L597

I would use it in a separate cleanup patch that converts the whole
file to the guard() API.  This patch is a PREEMPT_RT bug fix and I
want to keep it to the lock-type conversion only, so I have not
applied guard() here.  I'm happy to send a follow-up cleanup if you
think it is worth it.

Regards,
ShanShanZhang
