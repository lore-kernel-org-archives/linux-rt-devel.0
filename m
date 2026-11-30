Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054662;
	b=Ku/JZHGcZLDPFtMurNceccDCFjMrXYtDYQmivAjNBTUlD4oOISfZMLfgiYrz0Q1UaJIr
	 UDmZUAP4vOjbt+78fwOKhBC55wDFkHyLl4BCeH6IJxvMCs/Zd7yy+2UtxJSPdC/zs70sB
	 E3VOLGnIQgftsElEGrHyGMVJMDYVK6pK959bXmC5wsiDr/TNADZj4MjSYcvsznp/aFoPU
	 4tIpIzjUoDZgz5OSm+bfgTLmMVJBSdb0YQPsGKOVIAcRTiJuYn08mnQwiXAibU1dp8iX4
	 NX5R9Uxj3nucmR+9aJSYLPHEMYCF8nbEpTBaSU7BH7mIIAnH7dLthJe0TXsb+GJyHpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=Bb2pym3bBKQeRbVNzF+zsD/n5YguUpy2kpoK31bBF34=;
	b=vchGu1H5Dzo++qXST2umrdXv8SBU0ipEbPMopCkvtxtg0gqgWllU3Hwni2vqwIcNI+Gw
	 yEyGpHCt7GxV5+KJPm2hKj3NxDFqJp7DBALFCfIzSgAUE8Q1YexL2UcZAv2r8Rji93Nzw
	 yOL48YxWRZtenuYI8dtafUGvr8ZivhhMJ9qOjwAe2WSt8CAgCPIjlhSA/A5Ud2pVyLXAP
	 BPp+PCyQMkhW6oUChivyEXozxDuGqAHm2xQ3D+uoehb2WtudZVpGjKdS91Foa9ZA6knTr
	 9wpMY4adM6y4mP4TIOnbW0XhWggj3GGbTj9Y0V2RHvVvu/26IrU+FmJA61DMlaWHI2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=i07dp71a;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F9B606A32F
	for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 16:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1F9B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=i07dp71a
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c513a854320so770060966b.0
        for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 08:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796054660; x=1796659460; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Bb2pym3bBKQeRbVNzF+zsD/n5YguUpy2kpoK31bBF34=;
        b=i07dp71aGkYjo5O6NCaXOjPoWQs+Jq5QOETB4Rs0IdwtYFB9kEHmWfebc4eK7jcyZ7
         m1HyE3y4pr1LwL9vgj8dEgwbi5NNU0oFUDsRRU+V2Lp3aVbZvlD87feBW30jtVaqZwqv
         U9Rv2pl5IFjXggqWA/hYg/sUmPBXg3H0FPbK7QrhrO+it/nqilTVogv4DBiywTxRcNvY
         CS/bFBetcE9hkpSPa1DK5YXjqew0EgrV+zTRFIgFIiIm0HvXgp3QgP3UjxCrGRMscFaM
         6pWzZkdnFEGaVR/iZbk4hmCtNbOMBqEhBxOygasqiW124QRm8YeQa8Fwn5txtLiLQBWM
         ++Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054660; x=1796659460;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Bb2pym3bBKQeRbVNzF+zsD/n5YguUpy2kpoK31bBF34=;
        b=uHAM49X77W58KoKzCcqL8eN898HaHV4hkmPz0c/pLZsmSze/jfhpKV+DP0D75oBJum
         w1CqIRQe2TTXZqQFbetSEFRbqNzVGj5PlqwLXu2I/iIPq1aKqeby0b4jWLnPD6Qsb5G/
         iFZaM31BlTcOj8M2IT/mGd06Fhb6qt54ZI/Woo+LHy8JETllnXH8CCfJW7QXkYL/vb11
         9607mEErAZ4/3uTiOSfKC8xlYv8L/7JlgOeN0qpLzfH0iSviSx84rEgtzUGzZ751ZsWq
         6BMEDjJPk3ufVBjE5uDhNUjZU5z1tTBAzPDH9J49k5kwKhlMEd6hmdiCxt9+QbxoZxXl
         FRLA==
X-Forwarded-Encrypted: i=1; AL+hErEUX99smYyeEYwTRpRq9pDqDNJ9VeyrXZs5BP/o8dQQZKgOZNrFYgNLm85z475A7ls+d3ZreCP86v0i3RoU+A==@lists.linux.dev
X-Gm-Message-State: APuU4Z81AII55HeYIrpunp6VnguWG4tWgvgJqkzIBcv3WVjwwVHQwi1v
	XjkfQZPNLVEeKEQ7+r0O3N2TkiqPbK511kJrsBPIcT5yjy/7axbTYssm7DHI5OKUS4yq7LQI3gq
	aAMnhkQs=
X-Gm-Gg: AZFdTZfO1S/nR9L8rm/wX2LADMOIxfN3+W7H+jNPDQW3veHbKbsT9fHxvvfkHgP581E
	h711vQypkiPe0CsHm4sux6wZVt3eToOr+NupTf+C5ogeF31emDmoPemIEBIUDUSobH/2Uk/4ba/
	EEW7wyhw6PKcQJ0R4VkpvqYxDiJ3CkWNPCYtIqQMSvh7TEYbFtHk/t2yTbU6hYExOuluY/BMaGg
	w4IEG3NBFBFYn2uXJs5TlJFuD5ESzIFQR3l2gzyKeEOuHKrKxLLE1kZLv4Z7Fin1iYTqNpMZ2Yu
	//KnIO16xEzDbHyHPo+V/lc3em8r9a+jz6sZ0/LNzLQk7NVQnVkdLcw18OMZSlCTJC6fpUo3JpW
	4RyePZ31UmfLSNSBS9RWZ+S2Nd8Q7rw4ZPxcUkeN33GYLXkmj//Tc67kw01tXHgn4Hgs7Xzd0Df
	CUinXxm5ECvWyzRenUazCj8MThG0QW00q4r19NaVh7wjmPr09MS6cASwjDFZehRAxah1hG2AKlC
	p5/KjG165RyJkABtwbaxsU9jRVCt+npZKn0k3jpKVaoOhzWxelm1LmTSAzgYNZcb0n47VTdELmb
	7giWEVvUTRLIpGw9OWcCNwlRujUfQGjvwA3432J2gVUr8eY9uf8IfPnNzN8qBdcoqXxBfdFBx9E
	2GAmedqLFBzkwDsyJog==
X-Received: by 2002:a17:906:7b48:b0:c26:1648:a062 with SMTP id a640c23a62f3a-c513a9ae0d9mr2075495866b.29.1796054659715;
        Mon, 30 Nov 2026 08:04:19 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1166455766b.11.2026.11.30.08.04.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:04:18 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v3 0/4] usb: typec: tcpm/tcpci_maxim: lockdep, wakeup and
 vbus regulator fixes
Date: Mon, 30 Nov 2026 16:03:58 +0000
Message-Id: <20261130-max77759-wait-v3-0-1ee9034dd228@linaro.org>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAG6eDWsC/3XM0Q6CIBiG4VtxHEfjR5DoqPtoHYCi/luJA0c25
 72HHlVbh9+3Pe9CogvoIjkXCwkuYUQ/5FEeClL3ZugcxSZvwhmvAHhJH2ZWSklNnwYnCkwr0Yq
 6BN6QbMbgWpz33vWWd49x8uG15xNs779SAspo1RopjJJgrbrccTDBH33oyJZK/JPLX84z1xqE1
 SdZM2a/+Lqub99jvSfqAAAA
X-Change-ID: 20261123-max77759-wait-10974f4c312d
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Badhri Jagan Sridharan <badhri@google.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 Amit Sunil Dhamne <amitsd@google.com>, kernel-team@android.com, 
 linux-usb@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

Hi,

These four patches fix a lockdep invalid wait context splat, a
probe/unbind wakeup-event race, and two vbus regulator lifetime and
logging bugs in the Maxim 77759 TCPCI driver:

- Call pm_wakeup_event() from the threaded IRQ handler instead of the
  hard IRQ handler (the driver uses IRQF_ONESHOT, so the primary handler
  runs in hard IRQ context even on PREEMPT_RT).
- Initialise device wakeup before requesting the IRQ, so a pending alert
  or an interrupt during unbind cannot miss recording a wakeup event.
- Fix a vbus regulator use-after-free on driver unbind.
- Drop an irrelevant error message when VBUS sourcing is not requested.

Tested on Pixel 6 (Oriole) with CONFIG_PROVE_RAW_LOCK_NESTING=y enabled,
including tcpci_maxim module unload and reload cycles.

Cheers
Andre'

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v3:
- collect Heikki's Acked-by on patch 3
- also add Cc: stable@vger.kernel.org to patch 4/4
- Link to v2: https://lore.kernel.org/r/20261125-max77759-wait-v2-0-9914b985c00b@linaro.org

Changes in v2:
- add patches for two more issues, a UAF and a spurious irrelevant
  warning
- collect Heikki's Acked-by on patches 1 and 2.
- rebase onto next-20261123.
- Link to v1: https://lore.kernel.org/r/20261123-max77759-wait-v1-0-6fa54a751bb7@linaro.org

---
André Draszik (4):
      usb: typec: tcpm/tcpci_maxim: fix invalid wait context
      usb: typec: tcpm/tcpci_maxim: init wakeup before irq
      usb: typec: tcpm/tcpci_maxim: fix vbus regulator UAF on unbind
      usb: typec: tcpm/tcpci_maxim: only complain about vbus when sourcing

 drivers/usb/typec/tcpm/tcpci_maxim_core.c | 62 +++++++++++++++++--------------
 1 file changed, 35 insertions(+), 27 deletions(-)
---
base-commit: 3191063649dbf7c0d0b768e1f3655e4c5fc6edb5
change-id: 20261123-max77759-wait-10974f4c312d

Best regards,
-- 
André Draszik <andre.draszik@linaro.org>

