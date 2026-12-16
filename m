Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414367;
	b=f/S6+znC6xbpGjc6afqrJUnQeW9IynnxQdErb+/h8516mmTLvbgcKQGgPfNbHACQ+J8x
	 ie6G+Fp54dH4VBdzDOKbRCmsOHI754BtBgsEsSgSPg47lSd4jJNiUneIEki+2tS9odZli
	 VQswY8AJ91M37JN5EFxTDnh/HCMdnl38Fw1pilE6jlNwmrbYeQsuK+zCm1o3WNAr0HMT0
	 DGd47CNEHo0FC7z3uRMzNhn53eNT7paNZQMJMyHFT37Q/AEN4COoWR43q54hGid0/gaXO
	 Z+GinCTgZ9+ub++vh25eputE4lvLGHVB/i/6Mpu41ElnZN24vZHoap5llvxKBgBudnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PhAWtVVdlb0XdfU5IfV6MWcnGUriVh0KCAPGSTFJ+dQ=;
	b=ce/dGm18SLbCw7639EZ9LEFrfPerNB5h1wbuCNPXyyAhDNg8fPsoRVf6k+Crj52RyOJM
	 QCbEB0/c5YEZZNZ78Bl8WTa5dpj8bwHLNDPfdZHN/YscG7xyG1Ce+PG78TNBjXcBinjDw
	 xfnyZFIEmgJqtQkGnzOjMtQUaZC3VEFO8A1WbCT+Kq8qQ5/VyQyzIJ7EUNUBMAtFQSnmm
	 mV+MYLD12TZuDjw73DON3WYbXV7O60fLwwwOCxYxIcB9jDtnuozcS4V+0Ydkmf2GhXPEk
	 CZh4S6Zj3ti2Ffv0Ge41hyguehhUZek7cAd/UYqInNVYKAy0U8amCC6MFm+j4ENS5Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mg8VW62w;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D008606A321
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 09:46:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D008606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mg8VW62w
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so787509a12.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 01:46:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414367; x=1798019167; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PhAWtVVdlb0XdfU5IfV6MWcnGUriVh0KCAPGSTFJ+dQ=;
        b=Mg8VW62w8u46xYMiBIf8j+58oU3hieRykxw1q5pPJlVGMgRvXqdeAFEsp8k19dKP2X
         Nur2qqq+LxrcRCgdIdhsuRCqOdoKRPRkoHIDPoa1qn1X9thiNjNKNd1ThyT/snUPcw8Y
         zji1eQ3MFs8/hvirTSmRYtP6h6e5HlWJyz7ajKNJyuoqi/zgU/eunheuMgnATjUmF6WJ
         FyIdq0cYw3TNvD3Bes101hYLCVoWo6k+fkL6xPaQUdoSOeKEiHDXbSd9oIVzn9TrD0Mn
         X6xm0bbPFuG8HuJdf0v1P5wdfvbumks8PY1uI5qTIpAESVTou94c3Gif5SpjqdZXMdZR
         cSxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414367; x=1798019167;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PhAWtVVdlb0XdfU5IfV6MWcnGUriVh0KCAPGSTFJ+dQ=;
        b=Svh5BCGepmOo87REDadtC2kCs3ss9/RUJelJKGvjRZuJubphCmaojxf/qqAAGyS2yc
         xOsNQeWS3KDFRUcz8SJDuefGSVFRh7+qwA2XWORefxnDVAKoKhkwTI/VOri/cm1z4QAt
         XmH9OIBeOSHVfD+qj0z37HOhJ8c2bCgtczcEhd91QpSd6GDDE+bkAxsagc0ZPgw0Gjab
         ATLtoyPLu6b0pqZPN1Hg1kP5kmrlYBa1tjbkagJw5Krq0OR0A9Zuajki3UGTYXuCnvvY
         BQQ31F7f2hgItof7IktkeLA6RZOI6EoVfDNLDxSpXi+BlzEPVbL59/Cg4WxB4rI+auu3
         By+g==
X-Forwarded-Encrypted: i=1; AL+hErFR0FH31I9Jc/SHUgpyalWORPkUSRpazqWhMBLhJn6pQ7z4NMfd6qjSCFUJN8Xsykzj5oWWby66qEg43IbKJA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHFlO5ABJl/y3l7bEIqnwbpYJRl9lFgYYgo66nZGtovb08eI7WS
	jnFh+sIcdR1bOEtdnJArhs0++LTjjIcF0kYNY3WpMuTfQF9BNU8Jwpb+
X-Gm-Gg: AZFdTZeJWAGebUSUf8qiXt4kFttTqqcTRnspiEvS8h0erCen4WjgNQN1H7zhItd4C7/
	Bqkk1CYsBu8bL1xeMsodk7pBko6ihwmJnFFic/ji9jiJ22gCWdnUVIeeDac3NDfv6xo28dHSl32
	hROMpQwg9kHijDyb1lXr93Z0vPaMZzlJuQi0ulx6VirC8ucPJeeerR9OICl2exXcxnmHWtAJlka
	q7Toe1YHXnEAIBpd1iKIL3VSTpW2A3+n1owYc55r8bvifkaYdabFNiuEAKcGYNkDQj7kJr45lEj
	Mf5Tkh/W50jZ17OBakL7A9jNcevra1Hddxs07tdbuxpQTy0/xwmfZINOH2R7hZUWxHG+KquhJRM
	tikS5ZjVluKXBN/KfVuxEIk8yTI6QKWhk3psj84+bOXktzYw7ZPVC+H7BqfI0I7AG2DFiRocfhx
	SbzbPNkj2f8eO/+qGZiKz7tHitTBBrAyrpLhEAohzVzfM+rR/Z3zRPL2toDjaoR2IDoCFEPmZ6n
	oe1cBzdgUdp8AKCA0J0v9H+2qhruQZY+ai0iDE8JAEDrXQ9nI8zqeo8G9MHuyZnGw5MHxMwy4iC
	XstB7sS9Ub0RhLhAEYawGi8nu7zo9ETML0F/ZqR4GayPgCgE2vcx0J86A+8ZTw==
X-Received: by 2002:a17:903:94e:b0:2e8:c331:fc30 with SMTP id d9443c01a7336-2f51f2f7e21mr16141335ad.69.1797414366668;
        Wed, 16 Dec 2026 01:46:06 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.166.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9f049sm45311485ad.47.2026.12.16.01.45.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:46:06 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	linux-wwan@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net: wwan: iosm: Use raw spinlock for task queue
Date: Wed, 16 Dec 2026 17:45:52 +0800
Message-ID: <20261216094552.138081-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214163824.dlCTbF2I@linutronix.de>
References: <20261212101511.82121-1-shanshanzhang711@gmail.com> <20261213075000.99999-1-shanshanzhang711@gmail.com> <20261214163824.dlCTbF2I@linutronix.de>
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

Understood. I will state explicitly in future patches when a finding comes
from static analysis and no runtime trace is available. I have also added
this requirement to our patch submission checklist so it is not missed.

Thanks for the review.

Best regards,
ShanShanZhang
