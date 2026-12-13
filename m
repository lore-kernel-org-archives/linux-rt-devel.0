Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168413;
	b=PKZBGpifNY+tPmD+tySExhFTliUp5+CRIKstdN14i+SIfK2hQ0AR/zjfcN+ObolJk+sg
	 BPcUX93fJg2MWuchwNnxjdh6pM5CK4BKpyhmFcB9T7q/PWnPDhXO647FX6vvYn67oObQ+
	 WKrlWkgUdptnZkG6jhunRjbDTZJBmwhqJz71SQrOZHPaaW5b0bJmKZK5mAaBfl/axpwvD
	 eO/2u9h2ijOjbP4XMgt2m7sW2jKlYTkSrECRmpyrTfdd5urNSmHJi/XNZRZDOJRVmYXtD
	 aVCWO+4xjhucmOvvu0HHKRMlXgooVdJ8R99xDIhvowf8FePoAKNyBIewG38detzb5Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ukPtWEL20bvJEfGuf/J82uCyaBVKh+HZm1NwjKO1K2Y=;
	b=Js8CZheZ9J6L12MJiH09eh0kZ7PprDteTiJha/aHV/5fTzL/TCB/WUHpPWpWHPTv35Ck
	 NRIHI1mC4V6d75gdwKrl7/5pJh4THq5IvncvtlrwGUhK/gtzRqvecs/smIMIb3PMZDT3O
	 sUxXXKjwBCTq6W9o6QmoYkBZiQgZ6k4rejwaePSKbYm/e5gmOC9CNuYSCUlBetdmEvJr8
	 Sp8I+Qf5JFsZyusAMDSjtykFMFQCjKQ2PkNIe3g5RtdCxHqaDvs56nNvopqQxMe2mWqF2
	 rbf/5trZVbRr19GYriuYvaEuXnHXHwuuO6y0rgav0qTt0SAfPWDKgg3eNF/lViIOM6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F2e88FEI;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA036606A327
	for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 13:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA036606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F2e88FEI
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f08b80a840so15513765ad.1
        for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 05:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797168412; x=1797773212; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ukPtWEL20bvJEfGuf/J82uCyaBVKh+HZm1NwjKO1K2Y=;
        b=F2e88FEIAHjnBBbqSwSpf8usaIz4biLpYIBq8eHbeM88qDBYsXx4TmZWm/hoPx/6Ow
         EEqlOd29uI4iTEBqmSZl237RQO47OGKAuVwoMVFCNqrB4/C92jPhtkm/qY7JqikChcfZ
         OkfA/qmA60AaYGwGp5jFypVG0r5Ul8C6hSPnfaPWkciWyZGrTUxUGQFy1d6tysyyBrfw
         aYEgOYEaabG+E8WKzIKiP+88lAZ69vzNW1lX281z+wsbuU/cfo+7jietV5RVoCavfD7G
         c+zMLuSMLUA1DCdH553gAAQsQd3EMRTkNhNvHUvFuQ8P0e21FlVooc5FXlBtsiMBl4aS
         A+ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797168412; x=1797773212;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ukPtWEL20bvJEfGuf/J82uCyaBVKh+HZm1NwjKO1K2Y=;
        b=uTn/ssdyNTpENdOyZkk1AJnrXd3ecarvLPYpOB04WX12OZ53cZAEJubPFgUl8TXiaC
         mWKZgJ71Su9sk4u6ydtdULlF3GZw6/uTfrYu3lYSSRB/99JKVU37AFd7ogU3zgWEdKkS
         I7VnUjCJQOyuha+iIYIJaOjBGT4/Rwa0UasrZGczJ30V6V5nxa0HaZW+mlufwhv/YSQy
         1mDP3Wcg67ybeQo1iljJSKqmfRi+dzTFDLiAz99yc2mCqmjJAQyskuSCekvzOkLMP4B+
         yK4+uuRFmOgmaSb2gpbPXgQQ8nZPJtyXzeiDfji4uT1p0nkZZsZzCzzug1kYlg80L23c
         COZQ==
X-Forwarded-Encrypted: i=1; AL+hErEKD+7r+cFI/aGaVpfH1qOWxuTTu5mrJtTmR/0Up3sD1cxWzoJLdkcKyA0MwpLDpIzeJzdR07odzi/dIIC6DA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/xujB1IQMh0wP/c2zV6HYTKmyFoxr2LBI3g/IIuoB0LgQsGD6T
	DCemlh50hiVAbgGWXdQ6c01b/mUbsCYQ8tZFLi6AEO3jHfIDjIYT8NXM
X-Gm-Gg: AZFdTZeo6aJw6HaP+LomXChJ0xyK9suEi8G2oNyD7u4tbBqCy0K+i6Hu21Ag4O3rQ2c
	XYomz5Gd130DUOi6O4gqB+0QisSw95k3EvcRQejoUAw+HWV+3S0DG/rvDOa/hMdd7r+5sf4c6V3
	Ar4WbLuZ23ecJOSFoA0lEKADLwZ4K0dNRKaFav+5n7MNoKwJqOtuq9k8ouMS6mj4zMZhK23SAxP
	v5Ak/QAwwqQMRwU3uifjdj1uqzCSxgBt73+ckzFOt9cvhFA58D9AoL7Q6GCM6Qk3eoXiefig0P4
	aS5bhYVI4D6IYaZ8847WCeVcHrays2FyyxYchbkB8tyKTp7nv6Csdy5Mxb46+4wkcHJQSoIYZi6
	xNGa01FTG9aTZ7A+DBNhxw+DE3z6WTFFi5EypveZV+n4ksTrZ+1JAZy933ZYWcoPnQZfXwvxYxG
	H7oTMDUSJdwXmNwQuaUkK9ngf8RzQD+uOVkbY3KdxEbeha0/Z49jfKTBmdozbuH1wn40T9mdBCK
	TlBtN6jYUXtF+ip79eTHRp0vA273KVY6MvLT/Tls7AkhPSzkdo08x+bIggad9nhkIPnsjqB0QVU
	0xj9/DSXt1Y3nlc4//PNTA/NSvzkcElseTECczYryN5hpuTq8lyfXj7jEerNQLo02iaUhsft+I2
	WauU3jGVehsBrpD1SzP5ODGPCjXJEdqgUPHph+t35
X-Received: by 2002:a05:6a20:94c7:b0:400:d0ef:1d3a with SMTP id adf61e73a8af0-423426f29famr2817899637.32.1797168412221;
        Sun, 13 Dec 2026 05:26:52 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-106-84-210.ap-east-1.compute.amazonaws.com. [16.106.84.210])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bb6f98edsm1006532a12.0.2026.12.13.05.26.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 05:26:51 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Cristian Birsan <cristian.birsan@microchip.com>,
	Joshua Henderson <joshua.henderson@microchip.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Kees Cook <kees+treewide@kernel.org>,
	Brian Masney <bmasney@redhat.com>,
	Andrei Pistirica <andrei.pistirica@microchip.com>,
	Alan Cox <alan@linux.intel.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v2 2/3] serial: pic32: Free IRQs before disabling clock
Date: Sun, 13 Dec 2026 21:26:04 +0800
Message-ID: <5c1bdf0e0e00ba6ef1a651e307bb86ddaf529591.1797168239.git.shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <0a79dd708e4e86c789f5bbabf88d5819c46f9df7.1797168239.git.shanshanzhang711@gmail.com>
References: <sashiko-outbox-266387@kernel.org> <cover.1797168239.git.shanshanzhang711@gmail.com> <0a79dd708e4e86c789f5bbabf88d5819c46f9df7.1797168239.git.shanshanzhang711@gmail.com>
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

pic32_uart_shutdown() masks and disables the UART, then disables the
peripheral clock, and only afterwards calls free_irq().  free_irq()
synchronizes outstanding IRQ handlers, but by that time the port clock is
already disabled.  An already-running or newly queued RX/TX handler can
therefore access PIC32_UART_STA or PIC32_UART_TX without an enabled
peripheral clock.

Move all free_irq() calls before clk_disable_unprepare().  This ensures
that any outstanding handler has completed before the clock is turned
off.  Keep the existing fault/TX/RX freeing order.

Fixes: 157b9394709e ("serial: pic32_uart: Add PIC32 UART driver")
Link: https://lore.kernel.org/all/sashiko-outbox-266387@kernel.org/
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/tty/serial/pic32_uart.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/pic32_uart.c b/drivers/tty/serial/pic32_uart.c
index a645b646bf8d..b210224e1c14 100644
--- a/drivers/tty/serial/pic32_uart.c
+++ b/drivers/tty/serial/pic32_uart.c
@@ -581,7 +581,6 @@ static void pic32_uart_shutdown(struct uart_port *port)
 	uart_port_lock_irqsave(port, &flags);
 	pic32_uart_dsbl_and_mask(port);
 	uart_port_unlock_irqrestore(port, flags);
-	clk_disable_unprepare(sport->clk);
 
 	/* free all 3 interrupts for this UART */
 	free_irq(sport->irq_fault, port);
@@ -590,6 +589,8 @@ static void pic32_uart_shutdown(struct uart_port *port)
 	kfree(sport->irq_tx_name);
 	free_irq(sport->irq_rx, port);
 	kfree(sport->irq_rx_name);
+
+	clk_disable_unprepare(sport->clk);
 }
 
 /* serial core request to change current uart setting */
-- 
2.43.0

