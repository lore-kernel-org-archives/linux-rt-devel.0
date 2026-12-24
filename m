Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133776;
	b=2cbX2RN6UJFSSuLFZME8LUzCVm1slSb36fJDv92UYvt9xnN0KeEih5fi79sluyD3sQ1S
	 ZZGyinoika6FG8KQ+7zkpNXuceNs9Re0Y2dQp3uxvz1cdIK5klaTSgUCI0jQNu6scHCIN
	 hHSxfAhvXIFchUSazX+9hibhT+mf2B3pcSYhQFSSyiLEfZTTNKSXLEdopwNPznlYNy/bx
	 3yqfWPz8CMJepzXGil727ak29H00XTrRxuk65J93EMX00jUcbN56mUI9HuvA5pvwfP9Rg
	 /GEQZpGe0pXCiRyU/GEBtyX2220eKVCROpCijNlaVhmIpkk3dRnhloxd/l3RhVRdgMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JaGhmWP0EqLrxqKyO+5nSsLl2UcvnUNAxTujhfIuvOI=;
	b=q9EmRX4jXghN83T7htFL55vOJHxMbloY6uUARvxVsFWVozklAWUJK+9wJYVC+/5wHRFp
	 xeLcV49eJ984rkdoZQjI8D0ZxbxLc+xs63gvpHcAGFhRpgTmMtNPsMpKx43k766jjnHR9
	 cSPPFWxqegU4uyMeBC9KH9l8vSfDnRlXDpzjq4BkMWp1/fS4rtmtaE8Ofh7GEEqrMNJp0
	 fYt6u63LJsii+ZfJGHDT8JIIC4MlmskYqt7pSTKIUo1fHaarTd6YW3GeabseDVAiFfjOQ
	 Byy43PIKPRofDJRCqE12yADyqsqNj+o59NoIyC6RW4E7vf3yOaIlvUIgTmQWvnBDQRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KkvobwfG;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF408606A320
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 17:36:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF408606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KkvobwfG
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so20963185e9.0
        for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 09:36:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133774; x=1798738574; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JaGhmWP0EqLrxqKyO+5nSsLl2UcvnUNAxTujhfIuvOI=;
        b=KkvobwfGGPqvy2/JmY3V5sbSMwIZaQv8y+3mVIpTm9rXbdGJ6T0zwurq0kk1Nm5Afn
         NTpXhf1jP4vsMmSa/lYsByMsExqhNImArmfEK5afgl4U8T83HQtegk1qhByrpNdajs99
         hqQOtR3MJqUuEIcxWrcOf/tzCZG5omvZIGmpcKl4O8EsxkPumkLsN4IFasdZ0YKrq2WQ
         oBer4bwnAU+lUVhYRGP3vFg5EbtatySmd6HxU0m8Cci1xTzpgZKtLmtiao2pNnPxmZlp
         xAWeAYsDpINAFv973lTMCz9OOVPdOc67+J6LENS9OnlsQVhzNGzBdyxHGnSOfnaUH0aR
         eWXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133774; x=1798738574;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JaGhmWP0EqLrxqKyO+5nSsLl2UcvnUNAxTujhfIuvOI=;
        b=QsDfBIJdfnf1zeyLyTeskoEVvfF/Rts/f8nUGf1VJKDNBVkbZ17PUuSD2zZQ6syncq
         xZoBUq6eCr29n0gMuxmjytuztfbQG9YWHVHf4nR788n1ZnL9zQufb9sDzzA77nCUbUld
         P7vwRzaUbNtsXY7sROIwJrFKzzc5SAvq2JVwaUjJipWy2k89jYixzpJFbyHF3VocMR8p
         LYGB6+ohSaCjmtUIIELbscvMDFIY7k5Zde1oeM227twKpykMQbkqRqZ8hMlrTYNRLM7j
         vzTP7fRyAtUjtotcMIo5nMbjFUjwToz96Ys5RJmftAMdc6mch0EhVfyXXOCbU2QbIrSa
         EsSA==
X-Forwarded-Encrypted: i=1; AL+hErFjlCHs8DleTZ4MGNtKE/bmOXtp68iu8lK5TACLc1qhJUCSpeSBd+A4JqY6xf+utTBqYCoA5XUsUC4QuTJVBg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHS4ytl3GJIod7DNQpViphg83XMVADsV94w8lEhtUG0H8EeTZe8
	kZFSz+nijRHESrdM2d83B3nC3MIKfCBvxCXcv79TXnV+DMO9yTJNkxg=
X-Gm-Gg: AZFdTZdpLCirzwe4ZKap2v2LbSAgBGyviFPY7bqMWzOE7reltcWUcIn9g1l3qw6beJr
	DNvB8uMkcTAzHf0oqOzlQKO06f3juVJkxFBzxpqcuJTDs9KnYmvJFmKZzIS7h88++4m64JE/ORo
	EwQ+B1PXKqXGFCSTW6+aT/0kBXsOkqIQ1pqHcvECxG6QYoQfHbC6dKT+5khJoDy6zhH0wT4dcIY
	0BKpCgadFDfZEiPsRgwfobQG8bhz7ZfZCf8KsXxIO2j9JUSfoFFDFtld5MEiSis4+nqC4YJyjq0
	WzImjSweZR0i7q4vHUyaJIDGdvu1ouTiUgvQHLAOpvmMRwGemrbpMVzzt/GVjOREqYeZwkEANDN
	s6AECK7b4dQ8tPB8+XfGpCbTeVkaNaPQ0tiKdEdYNF4YcQsPQRqbPvgnHAZJf5EC0nrY8lxI2C2
	r5zGfDT4y/TDKmnLEuj1oGUiGjSwVzGuKpus63cdrrvd2g8LJgbeV/J5C71D4VH/M2oqAuUFhDf
	BpcC0hY0xpf14eIUpEA4mvpgDP/rKUzjtzX5CpDxjKLvbJ2ZSLPQDGGE/KH/vSX4dabN38FNGV3
	CADefs65wWQXFVxfOtoH5z+GaUFVn9rfxQ98
X-Received: by 2002:a05:600c:e546:b0:4bd:ad09:abff with SMTP id 5b1f17b1804b1-4bdcf8b0943mr118349655e9.19.1798133773864;
        Thu, 24 Dec 2026 09:36:13 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm39532055f8f.56.2026.12.24.09.36.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:36:13 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: robin@protonic.nl,
	o.rempel@pengutronix.de,
	kernel@pengutronix.de,
	socketcan@hartkopp.net,
	mkl@pengutronix.de
Cc: bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-can@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v4] can: j1939: cancel ECU timers in j1939_ecu_unmap_all()
Date: Thu, 24 Dec 2026 17:36:04 +0000
Message-ID: <20261224173604.2361657-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

j1939_ecu_unmap_all() iterates priv->ents[] to unmap ECUs during
NETDEV_UNREGISTER, but does not cancel the address-claim timers.
ECUs that have started an address claim but whose timer has not yet
fired are only on the priv->ecus list, not in priv->ents[], so they
are missed by the unmap loop.

The pending timer holds a kref on the ECU, keeping the ECU, priv, and
ndev structures pinned until the timer eventually fires.  While the
rx_kref guard in j1939_ecu_map_locked() prevents re-mapping after
teardown, the stale timer still delays resource release.

Cancel the address-claim timers for all ECUs on priv->ecus.  To avoid
an ABBA deadlock with softirq_expiry_lock on PREEMPT_RT, pin each ECU
under the lock with an extra kref, then cancel the timers locklessly.
Use list_for_each_entry_safe() when releasing the extra pins because
j1939_ecu_put() may free and unlink the ECU.  Also reset ecu->addr to
J1939_IDLE_ADDR so the address can be re-claimed cleanly.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v4:
  - Cancel timers outside priv->lock to avoid ABBA deadlock with
    softirq_expiry_lock on PREEMPT_RT [sashiko High]
  - Reset ecu->addr to J1939_IDLE_ADDR under lock [sashiko Medium]
  - Fix commit message: rx_kref guard prevents re-mapping, so the
    issue is delayed resource release, not stale references [sashiko Low]
  - Fix Fixes tag to 9d71dd0c7009 (original J1939 protocol code),
    no stable backport dependency on 32ef7b4de77b since timers are
    now cancelled locklessly [sashiko Low]

Changes in v3:
  - Use list_for_each_entry_safe(): j1939_ecu_timer_cancel() drops
    the timer kref via j1939_ecu_put(), which may free the ECU and
    unlink it from priv->ecus mid-iteration [sashiko Critical]

Changes in v2:
  - Cancel timers for ALL ECUs via priv->ecus list, not just the
    mapped ents[] entries [sashiko High]

 net/can/j1939/bus.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
index b045d5c177e37..b21c504abb50b 100644
--- a/net/can/j1939/bus.c
+++ b/net/can/j1939/bus.c
@@ -109,9 +109,40 @@ void j1939_ecu_unmap(struct j1939_ecu *ecu)
 
 void j1939_ecu_unmap_all(struct j1939_priv *priv)
 {
+	struct j1939_ecu *ecu, *tmp;
 	int i;
 
+	/*
+	 * Pin each ECU and reset its address under the lock.  The extra
+	 * kref prevents j1939_ecu_timer_cancel() -> j1939_ecu_put() from
+	 * freeing or unlinking the ECU while we iterate locklessly below.
+	 */
 	write_lock_bh(&priv->lock);
+	list_for_each_entry(ecu, &priv->ecus, list) {
+		ecu->addr = J1939_IDLE_ADDR;
+		j1939_ecu_get(ecu);
+	}
+	write_unlock_bh(&priv->lock);
+
+	/*
+	 * Cancel address-claim timers without holding priv->lock.
+	 * hrtimer_cancel() may wait for a running callback, and on
+	 * PREEMPT_RT that blocks on softirq_expiry_lock.  If another
+	 * soft hrtimer callback (e.g. j1939_tp_txtimer) tries to
+	 * acquire priv->lock from under the same softirq_expiry_lock,
+	 * holding priv->lock here would cause an ABBA deadlock.
+	 *
+	 * The list is stable during this traversal: rx_kref is zero,
+	 * so no new ECUs can be mapped, and the extra kref above
+	 * prevents any ECU from being freed and unlinked.
+	 */
+	list_for_each_entry(ecu, &priv->ecus, list)
+		j1939_ecu_timer_cancel(ecu);
+
+	write_lock_bh(&priv->lock);
+	list_for_each_entry_safe(ecu, tmp, &priv->ecus, list)
+		j1939_ecu_put(ecu);
+
 	for (i = 0; i < ARRAY_SIZE(priv->ents); i++)
 		if (priv->ents[i].ecu)
 			j1939_ecu_unmap_locked(priv->ents[i].ecu);
-- 
2.47.3

