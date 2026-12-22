Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950623;
	b=5QDl976sIdhvVG3wzHm17nxlqKITh8C7ElpwyNYYbaKEIbrTaQX6No61Bs9SWZIpIweR
	 mm7jPRfPHWLbpDaxGPG7b0M5a4SCFGakGo8MHFPtfki0l6YgmHY7hcKpEFzL9Al29ZWBO
	 DSG5yt7KT63rrEsFJafjsyNFDAcGXeizlxHOqDzhbm3XVXMFSZY8tAdj5jzam41q3DnGC
	 v6INSNGi1nUK9STVQCOSgYwDrZ/ex5f9WzH/4Hr7XlDd/54i+5ZPgARwVxOG+VMEkNioD
	 3/bCD80c8ecpuKE9gEJddYgh9PAzAeWIMwcXU4cTJMXHcCGkdG1xZ64LXgxXgmWcDRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950623;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=o0Lnpysz5dwmPmnTTHfXlJFTW7pU+5dfM1rkYq2qq3g=;
	b=NiXnFFMtkypmhHWkNKafv3oOCzD/wDVxZXfv/cCxYlTD6/MeSOUc9tPECOS1RQ7khTZs
	 Dd/9VVa5Puke2hyFfl5j93yvG2LyEuxIwhUWl8ZDSo8JQv4MRCcX1bAOT17R5G/eKn2Cp
	 lqxqWpbPY0TD2BupPslaooExH6yR0yMgjrt2qTyVDXVkjIj+3nVus3nDTW4LYCxdpyCbG
	 QRqkvs5lfBfy8+GS0NQjaFLyE6mZuwJUwgJK47RllUB2oPPDTG5lqrZGUdUoyJZq1UEH9
	 3fQudyOoSBE6ynl8PybeyJ6SU9F9Q8W8pQJi401XNoA2hw1+sYQSBMNhS+omihG9Qlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=OUJEQ+sl;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=Hf+B2X8b;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C16E606A6B4
	for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 14:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C16E606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=OUJEQ+sl;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=Hf+B2X8b
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950600; bh=o0Lnpysz5dwmPmnTTHfXlJF
	TW7pU+5dfM1rkYq2qq3g=; b=OUJEQ+slcDSLLS4ca7bPd+J8OwqpRTg8WwrfIr3mAEbPofj83q
	wl17oqbRt2tWfdNb6SzuaTbVXhu1RKwHVeCA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950600; bh=o0Lnpysz5dwmPmnTTHfXlJF
	TW7pU+5dfM1rkYq2qq3g=; b=Hf+B2X8bGW/JUdbZtnZY/OAjIuqLWfnfE2EopfYxEekkgf62T4
	i4bv5vpEYrsSlQc5RC3xRmMrJuq5+YWs8q6YSKejzR02tJciQNFdPYn6SBqVXxWImmklfX1tJwZ
	6mKVpwv86spM5tndM5QH4syaW4OuvTEmfu4tDRkKuzJoNDR+7IghuikDAwoWsVgphDfSw8TGXwh
	dnUmUmU6DJDH0OAB1IWLqDIt07MBiY2CAcHNuGZvWwLevUlsbjFAqzg9H+AFfkuEXWxHAdZhKTw
	L2W7z5w7muf0qN+8xlu5fzl7W8Au+oa8yby+Gj8onY4tKxDeZOd2Hkb0T6o3gAmFH6g==;
Message-Instance: m=1; h=sha256:u5SOK1m2BI96Lg8wrBUDA+QB3s9sRDEnY4kJCYqr
	xA0=:0z8pC4mK96vNh8MOVXPhPbP4S3KlvzpFRGXUNoxlxRQ=;
DKIM2-Signature: i=1; m=1; t=1797950600; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PHZsYWRpbWlyLmx5cGFrQGdtYWlsLmNvbT4=,PHJvc3RlZHRAZ29vZG1p
	cy5vcmc+,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,PGFuZGVy
	c3NvbkBrZXJuZWwub3JnPg==,PGNscmt3bGxtc0BrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtl
	cm5lbC5vcmc+,PGVkdW1hemV0QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5r
	LkxpQGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVs
	Lm9yZz4=,PGt1YmFAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5l
	bC5vcmc+,PGJpZ2Vhc3lAbGludXRyb25peC5kZT4=,PGxpbnV4LXJ0LWRldmVsQGxpc3RzLmxp
	bnV4LmRldj4=,PGFuZHJldytuZXRkZXZAbHVubi5jaD4=,PHNldG90YXVAbWFpbmxpbmluZy5v
	cmc+,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,
	PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwu
	b3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2Z2VyLmtlcm5l
	bC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:wFPflk9rAdfAiEziX2mW6fxOFloX
	CSy+JIYeix0z7X8mq8YH2pO2J1dvxUhd/pBMkrlPNm0jPzWtOmmofmSwDg==|
	v2-mldsa44-20261206:mldsa44:fJjW5c1Q/ZkqAr3aHLS2jtMVAmaAsKcb5E9OQy7Y83Ec
	bJwelbhlZLXIa2971fg+aGSG7Dx1ydy5E8jhfmGL0Rd3WaWvSqtSZmqjve390ypdwZe9WpIv
	z+SPMKcr/FPtg34Eag35keUDchGMavsv3qYFhsPs+He0dTqiLlWSHBG6JiwNLjo369MH1TZG
	Z7taL34Y0zsm3op4PVc3rDZ5BL0fweOKc3cojqDfugm3KVRj3cbKOeVd0Dk0y7InTPX6vIg7
	nBEBhH4vlxdi7QPr8sS6xKtrHti5lYFr0H/nGQOFAvhCrtOdOrlT+jqvuNddk4ioVBQIysKA
	FEKupYZT/ZSMAjfUYrow2deywgwcK3rrBGMbRLqt8bPmS174Tymxudhr6iHan9LIbwsvYJDA
	mfISfxk/JJfHTdUsDB+ZO4/5T2tus4WjLWZygBMLM5OVwu5DsmJWUZ8WVQ6I70gPl9qOwpUN
	AKJAbeamrK5JVCUH5LHK2qhI33m5t4wlLYLtzvque+vf7vW4nld6jVvYDntieb647Tm3ZAuf
	ax418EX47Pr8GVPTVzjP0MVaph1ZVMOmYfzluxTI4OPX3RgkaqjtuYFExHOT/VCJ9HuVSaLE
	tIpz2CJ+Qza0rl4PYAJOq4jb12UNwVuyga3XLB85fozou/UkvwAV1/eWkwG5XIJKHblZyHuz
	tfdpaum5pXx6aco8TlG10C3Sdteu6lVRqV4mKuRodzgjbcZyZqDeWy/eCTP6Hg6cQsEt0P39
	1ds+OFJZav+Q4oU6oXLYurGl7E6CzlYU7UOMtXbaFqX20yEiKHNjoUwgRcSYfEu4h7RaKi7M
	heOxL4p4GbOV1xgCRpvnesK9aiAoCF59HY25UXMltGMd2DRDJT8V/oUvJqQkPY4N5iPzqN51
	aL6EgD3jvzQL0ZVW25EdpYpblCl7Jwe+qu6ojA0OPgiewoet8saaJO8CPfFU3uSD4TJDJYLg
	niqHop4BNmXlETP7FgTocQUVyldQ95i5N5Z+vsLG1lRy4UJERgfzBrpkl/YMBaCHkM6+ifJs
	U/i8upaWUxrwe6IHmRN01JXGwN4RgeCJd4THHbcYr7OYUK1ec4YSz6adTobFwNIwHUoU4wGs
	QJ9HgwwEQW4CmNJSxJ/8fPRhnuXd4WI+LEWkcnF2ZUJxhpx7njMh7WTN9RD5X2EXu+aGoO/u
	tKXGLGWJ3LwU/nysg883RC21dcW/4qzPuHY3kRKw160S1os0dYfBrmNG6u7zvjf5ADP2UeM2
	yC1E5C20bxZ2C3qHgHzIpwdwykHZcpVJFgmXt/DGycSL6Bx+e6/WxGEzUwuLkBcZIH+Wc7Oo
	xenUfVpxTQfQH8cu6eJQDgSBWKx9UQRKK2cMFPovCLf0c79Pafu+0UZ+nQ+RRxC+CI58pci5
	zfbOLLRe6Oj04hqcCyjOw/mA7h/iaz4JxuP7kbZoZ698FcmJ6OKzaN7ulo5bbFKpjWVVgDk7
	6ZxkU3W3gv+CIFBvwpwIMq89KMW9K7wpDgVAdkZGjNOByIhkLK4+ySOvNFgqJhREbbmAPhrd
	+osgkoZrZuHOpzM/YNXB/9vXO0DvL/Z0ODIVZ9FnlG8nb34vNgigd5+jbsmc4HM7R0spfY08
	z77NL6AA/xto1QdD+peNK7cEZ0gcLURA1zncQTHkwFzQkMlR9ttqtIcx9wAl4kq7TxUVbkiK
	8qRZaLQ4Q25sDjlSlDOkVD1l9uhoAH8exc0Q1eDNunC5eXlqfrSBG0LTxr4ABC+ocYZ+/uIO
	BpEY0NeJY7nQg92xU2z/dCYsWjkwEuJIkO2u/cOOtiiq6tojRw0zk5kst/UopU/ecnZOvwiw
	K0BrVrMKelBsH4IhjzyA2Zmw/Q1RaiDBtw+05xZ9QS2rKsDIlUskfsUin0gVZSUTZsofb5zY
	tLqRQi8AX88ufFNzAqB3/3jfxiLIQgTWk0+SU4986HjO/KLEfiiTw086B+d9+XBzzvKei0cw
	OmRQVkKuBp/jhe6hnAfYoB9wPipOQ5QNgybzknKGbFHk0u0ao3PVsRy5SMHF4OhyxTEwGiZC
	ExVnPwC15uV1blwJgpqzFAI91Tiz+RbJ7BEf2VE4IrM03oFOemHj1tokXR436OVMDTDqyfRP
	wELYoxW2nqWIce2PY0rU/n44n3AmmAlDx0rdnv3p/UbVw3vjsz8MmjaRM1r7+2xNK0xJOime
	gRWcDfBQJG4tZSF5piIdyZmcR5N4s6QqtJh4UyNGulETyea1AKM8tv959BvYdTAtFS/SSir9
	FCv150IAAWBjIIGUqimjVF0hlYxbuTj6SWK5YXNXQxg3ZqvS3gO3ALRzMpMS154FaOGUmiNB
	OSBJJdByfiIJhmTqEaRmflQS58vW5L5GEYwl8r+Q9SGBQoLanw6xQh+/ZPP+0Wk8GIYqncye
	ytIojptbSWYCbYjCwr8+kWOZjkeZYj6LroG23FfG1+/Tuu23dUvm7Sv7fXNVI3pkXd6IwzLN
	Qslx9Bz3u8n1mCXh2QLJQkwOz6Y6P3uzfbjJfogrFkI6K6r/BBGEj2M+WIRoiHfaTGQNmNCh
	SJFxku1T1x1cVV0syynvYV6GgoOyrzBYfBX/d1Rhqr3FxnM9Fet7oudfkbraWaW+VQga8l65
	FNTQJBY6L5Unl45hsrH1+9qWT40zwnKPKmdfkxwkJfsPIAs+8yWWWbc83Dz7Bd9Pjh3ly4em
	7hDDBlZE43yj/8sZxrq2u0Ul6yn84KoTZiwtBJbXfTMNlacTUqBWCh4f6qNrh+2rZR0Tj42H
	mT+co5sGGb3ET8zj+K0wn3NHVx2HVWRWjdpcJrt1Ft8BkQD7809z/Lv7OovULR4+rtTwPCMk
	WDtjicOioeKvzUEiDWQyjgozzXvG6l67ExtgX+jZXY7LTJU5jNltnVGf8ZUr6fImUfXAO1ew
	dYWGlFmDHkNtGl4KeiaH1pBg91ttAvIj1RucfgziMn6j2H6it1b428P19gAjc0EWmtTMItof
	/9ey5bZNHWA/R09zKlxEWYbS+ZPF8tFPv5gxPtykmgxzEQFAWPmzKjB4cnI8C8h6Bfwme3xg
	vrjjH/+6BmeCnlZcvhX3NZm9v4103jbsetdwTtDooBAOAmEhKENMUmehrNPsBRkdNVRpb3B0
	eX6RqL2/0+bn7f0LOmNxcomNl62utcPa4+XqFxpBdXuqrLDh5u0AAAAAAAAAAAAAAAAAAAAA
	AAAAAAAAAAoeLjk=|v2-rsa-20261206:rsa-sha256:nOlVjjh0GPN6BOO99LmF0/PB46A9
	E2kktqkYOoY56snXecmSCPE3FTBK9IbNCYXuRRKHxtVRKawFVnPnKnmn9yfRQXhMAGerQwOs
	X3XC4PunnR70QEXI7SqbUyQAYv6rGo/NQhtZxj1pM/tJkRaf6la/HZr3D0edUDNjEHkEAy0Q
	GygkCTETL94tWn8reandiEuClOZasP3V9KSUcVQwaY3sTqrYpF1+6LWwPLnpxqDVS+4Yz78R
	6eMZ6vr7KD8duAPqbD/2Zq7rYxnuhO2WJISDkheT/JajAK/my9Q2rPmrKl+iEt4ucZ4y5ZVW
	DnyeFpqZTlQA4uqVkGQoYSfWpA==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Tue, 22 Dec 2026 17:43:16 +0300
Subject: [PATCH v4 02/16] net: ipa: refactor GSI code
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-qcom-ipa2-support-v4-2-ac7b6601260d@mainlining.org>
References: <20261222-qcom-ipa2-support-v4-0-ac7b6601260d@mainlining.org>
In-Reply-To: <20261222-qcom-ipa2-support-v4-0-ac7b6601260d@mainlining.org>
To: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, 
 devicetree@vger.kernel.org, Nickolay Goppen <setotau@mainlining.org>, 
 linux-rt-devel@lists.linux.dev, Vladimir Lypak <vladimir.lypak@gmail.com>, 
 Sireesh Kodali <sireeshkodali1@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797950597; l=143856;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=0z8pC4mK96vNh8MOVXPhPbP4S3KlvzpFRGXUNoxlxRQ=;
 b=x1jhlQSerKin9IZ8YzkggJZbd+K/oXkIwvIrehppWr/gP8EU1EEsXt1LK8I296yLCHBDqh77f
 2iTcnVPAFDRC6PcmmqVlQ/p0ZGfZXZwcS4Rsg1ccoq32wRv93NYX1SG
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

IPA v2.x hardware uses BAM rather than GSI as its DMA transport, but
the transaction, channel, and command handling code is mostly not
GSI-specific.  Introduce struct ipa_dma to hold the state common to
both transports, and move the transport-specific operations into a
constant struct ipa_dma_ops table that struct ipa_dma points to, so
that a BAM backend can be plugged in without duplicating the common
logic.  Add the provisions a BAM backend needs: a poll_work hook for
transports that retire transactions by polling instead of interrupts,
BAM_CHANNEL_COUNT_MAX, ipa_trans_move_pending(), a dma_chan pointer and
completion cookie recorded on channels and transactions, and a
bam_init() hook for transport setup.  This is preparation for the IPA
v2.x support that follows in this series.

Rename gsi.h to ipa_dma.h, gsi_private.h to ipa_dma_private.h, and
gsi_trans.c/h to ipa_trans.c/h, and rename the functions and
structures that are not GSI-specific from gsi_* to ipa_* (e.g.,
struct gsi_channel to struct ipa_channel, gsi_channel_trans_alloc()
to ipa_channel_trans_alloc()).

Also give ipa_trans_commit_wait() a 100 ms timeout instead of waiting
indefinitely: during BAM bring-up, a command transaction that never
completes would otherwise hang the caller with no diagnostic.  On
timeout the transaction is reported and -ETIMEDOUT is returned, so
callers can react instead of assuming the commands completed.
The timeout can leave a transaction in flight at channel teardown
time, so the GSI quiesce wait is bounded as well (one second, then
a warning), and the quiesce path takes the transaction reference
with refcount_inc_not_zero(): a transaction that was concurrently
retired and released must not be resurrected, as that would
double-free its TREs.

A quiesce timeout on the suspend path needs special handling: before
IPA v4.0 the channel is not stopped during suspend, so proceeding to
gate the clocks and interconnects after a timeout would power down
hardware with DMA still active.  Make the quiesce report whether it
completed, propagate the failure through ipa_endpoint_suspend() and
ipa_runtime_suspend(), and abort the suspend - undoing the partial
suspend - instead.  Also publish newly allocated transactions with a
release store on free_id and snapshot it with an acquire load when
scanning for the last transaction, so a concurrent scanner cannot
observe the incremented free_id before the transaction is fully
initialized.

Two limitations of the bounded waits are accepted for now.  First, a
transaction that times out during quiesce is left in flight: its
completion event never arrives once the channel is stopped, and
ipa_channel_trans_cancel_pending() only covers transactions that
were committed but not yet issued, so its buffers and DMA mapping
leak.  This is bounded to the wedged-modem teardown path, hardware
no longer bus-masters after a successful channel stop, and the
alternative - waiting indefinitely - stalls teardown.  Second, if a
command times out during ipa_setup() and the channel stop fails as
well, the unwind reprograms and frees the rings of a channel that
was never stopped.  That hazard predates these timeouts - any setup
failure with a failing channel stop follows the same path - but the
command timeout makes it reachable in practice; addressing it would
require tracking stop failures and leaking the rings of channels
that could not be stopped, which is deferred.

Co-developed-by: Vladimir Lypak <vladimir.lypak@gmail.com>
Signed-off-by: Vladimir Lypak <vladimir.lypak@gmail.com>
Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/net/ipa/Makefile                           |   2 +-
 drivers/net/ipa/gsi.c                              | 374 ++++++++++++---------
 drivers/net/ipa/gsi_reg.c                          |  12 +-
 drivers/net/ipa/gsi_reg.h                          |   8 +-
 drivers/net/ipa/ipa.h                              |   6 +-
 drivers/net/ipa/ipa_cmd.c                          |  78 ++---
 drivers/net/ipa/ipa_cmd.h                          |  20 +-
 drivers/net/ipa/{gsi.h => ipa_dma.h}               | 197 ++++++++---
 .../net/ipa/{gsi_private.h => ipa_dma_private.h}   |  70 ++--
 drivers/net/ipa/ipa_endpoint.c                     | 110 +++---
 drivers/net/ipa/ipa_endpoint.h                     |  10 +-
 drivers/net/ipa/ipa_gsi.c                          |  18 +-
 drivers/net/ipa/ipa_gsi.h                          |  12 +-
 drivers/net/ipa/ipa_main.c                         |  16 +-
 drivers/net/ipa/ipa_mem.c                          |  19 +-
 drivers/net/ipa/ipa_modem.c                        |  13 +-
 drivers/net/ipa/ipa_modem.h                        |   2 +-
 drivers/net/ipa/ipa_power.c                        |  17 +-
 drivers/net/ipa/ipa_table.c                        |  36 +-
 drivers/net/ipa/{gsi_trans.c => ipa_trans.c}       | 198 ++++++-----
 drivers/net/ipa/{gsi_trans.h => ipa_trans.h}       |  98 +++---
 21 files changed, 761 insertions(+), 555 deletions(-)

diff --git a/drivers/net/ipa/Makefile b/drivers/net/ipa/Makefile
index e148ec3c1a10..7bfab02b27b9 100644
--- a/drivers/net/ipa/Makefile
+++ b/drivers/net/ipa/Makefile
@@ -13,7 +13,7 @@ obj-$(CONFIG_QCOM_IPA)	+=	ipa.o
 
 ipa-y			:=	ipa_main.o ipa_power.o ipa_reg.o ipa_mem.o \
 				ipa_table.o ipa_interrupt.o gsi.o gsi_reg.o \
-				gsi_trans.o ipa_gsi.o ipa_smp2p.o ipa_uc.o \
+				ipa_trans.o ipa_gsi.o ipa_smp2p.o ipa_uc.o \
 				ipa_endpoint.o ipa_cmd.o ipa_modem.o \
 				ipa_resource.o ipa_qmi.o ipa_qmi_msg.o \
 				ipa_sysfs.o
diff --git a/drivers/net/ipa/gsi.c b/drivers/net/ipa/gsi.c
index 624649484d62..a17404674de7 100644
--- a/drivers/net/ipa/gsi.c
+++ b/drivers/net/ipa/gsi.c
@@ -13,15 +13,18 @@
 #include <linux/platform_device.h>
 #include <linux/types.h>
 
-#include "gsi.h"
-#include "gsi_private.h"
+#include "ipa_dma.h"
+#include "ipa_dma_private.h"
 #include "gsi_reg.h"
-#include "gsi_trans.h"
+#include "ipa_trans.h"
 #include "ipa_data.h"
 #include "ipa_gsi.h"
 #include "ipa_version.h"
 #include "reg.h"
 
+static u32 gsi_channel_tre_max(struct ipa_dma *gsi, u32 channel_id);
+static void gsi_exit(struct ipa_dma *gsi);
+
 /**
  * DOC: The IPA Generic Software Interface
  *
@@ -164,15 +167,15 @@ static void gsi_validate_build(void)
 }
 
 /* Return the channel id associated with a given channel */
-static u32 gsi_channel_id(struct gsi_channel *channel)
+static u32 gsi_channel_id(struct ipa_channel *channel)
 {
-	return channel - &channel->gsi->channel[0];
+	return channel - &channel->dma_subsys->channel[0];
 }
 
 /* An initialized channel has a non-null GSI pointer */
-static bool gsi_channel_initialized(struct gsi_channel *channel)
+static bool gsi_channel_initialized(struct ipa_channel *channel)
 {
-	return !!channel->gsi;
+	return !!channel->dma_subsys;
 }
 
 /* Encode the channel protocol for the CH_C_CNTXT_0 register */
@@ -192,7 +195,7 @@ static u32 ch_c_cntxt_0_type_encode(enum ipa_version version,
 }
 
 /* Update the GSI IRQ type register with the cached value */
-static void gsi_irq_type_update(struct gsi *gsi, u32 val)
+static void gsi_irq_type_update(struct ipa_dma *gsi, u32 val)
 {
 	const struct reg *reg = gsi_reg(gsi, CNTXT_TYPE_IRQ_MSK);
 
@@ -200,12 +203,12 @@ static void gsi_irq_type_update(struct gsi *gsi, u32 val)
 	iowrite32(val, gsi->virt + reg_offset(reg));
 }
 
-static void gsi_irq_type_enable(struct gsi *gsi, enum gsi_irq_type_id type_id)
+static void gsi_irq_type_enable(struct ipa_dma *gsi, enum gsi_irq_type_id type_id)
 {
 	gsi_irq_type_update(gsi, gsi->type_enabled_bitmap | type_id);
 }
 
-static void gsi_irq_type_disable(struct gsi *gsi, enum gsi_irq_type_id type_id)
+static void gsi_irq_type_disable(struct ipa_dma *gsi, enum gsi_irq_type_id type_id)
 {
 	gsi_irq_type_update(gsi, gsi->type_enabled_bitmap & ~type_id);
 }
@@ -215,7 +218,7 @@ static void gsi_irq_type_disable(struct gsi *gsi, enum gsi_irq_type_id type_id)
  * only enabled when we issue an event ring command.  Only the event
  * ring being operated on has this interrupt enabled.
  */
-static void gsi_irq_ev_ctrl_enable(struct gsi *gsi, u32 evt_ring_id)
+static void gsi_irq_ev_ctrl_enable(struct ipa_dma *gsi, u32 evt_ring_id)
 {
 	u32 val = BIT(evt_ring_id);
 	const struct reg *reg;
@@ -233,7 +236,7 @@ static void gsi_irq_ev_ctrl_enable(struct gsi *gsi, u32 evt_ring_id)
 }
 
 /* Disable event ring control interrupts */
-static void gsi_irq_ev_ctrl_disable(struct gsi *gsi)
+static void gsi_irq_ev_ctrl_disable(struct ipa_dma *gsi)
 {
 	const struct reg *reg;
 
@@ -248,7 +251,7 @@ static void gsi_irq_ev_ctrl_disable(struct gsi *gsi)
  * enabled when we issue a channel command.  Only the channel being
  * operated on has this interrupt enabled.
  */
-static void gsi_irq_ch_ctrl_enable(struct gsi *gsi, u32 channel_id)
+static void gsi_irq_ch_ctrl_enable(struct ipa_dma *gsi, u32 channel_id)
 {
 	u32 val = BIT(channel_id);
 	const struct reg *reg;
@@ -267,7 +270,7 @@ static void gsi_irq_ch_ctrl_enable(struct gsi *gsi, u32 channel_id)
 }
 
 /* Disable channel control interrupts */
-static void gsi_irq_ch_ctrl_disable(struct gsi *gsi)
+static void gsi_irq_ch_ctrl_disable(struct ipa_dma *gsi)
 {
 	const struct reg *reg;
 
@@ -277,7 +280,7 @@ static void gsi_irq_ch_ctrl_disable(struct gsi *gsi)
 	iowrite32(0, gsi->virt + reg_offset(reg));
 }
 
-static void gsi_irq_ieob_enable_one(struct gsi *gsi, u32 evt_ring_id)
+static void gsi_irq_ieob_enable_one(struct ipa_dma *gsi, u32 evt_ring_id)
 {
 	bool enable_ieob = !gsi->ieob_enabled_bitmap;
 	const struct reg *reg;
@@ -294,7 +297,7 @@ static void gsi_irq_ieob_enable_one(struct gsi *gsi, u32 evt_ring_id)
 		gsi_irq_type_enable(gsi, GSI_IEOB);
 }
 
-static void gsi_irq_ieob_disable(struct gsi *gsi, u32 event_mask)
+static void gsi_irq_ieob_disable(struct ipa_dma *gsi, u32 event_mask)
 {
 	const struct reg *reg;
 	u32 val;
@@ -310,13 +313,13 @@ static void gsi_irq_ieob_disable(struct gsi *gsi, u32 event_mask)
 	iowrite32(val, gsi->virt + reg_offset(reg));
 }
 
-static void gsi_irq_ieob_disable_one(struct gsi *gsi, u32 evt_ring_id)
+static void gsi_irq_ieob_disable_one(struct ipa_dma *gsi, u32 evt_ring_id)
 {
 	gsi_irq_ieob_disable(gsi, BIT(evt_ring_id));
 }
 
 /* Enable all GSI_interrupt types */
-static void gsi_irq_enable(struct gsi *gsi)
+static void gsi_irq_enable(struct ipa_dma *gsi)
 {
 	const struct reg *reg;
 	u32 val;
@@ -344,7 +347,7 @@ static void gsi_irq_enable(struct gsi *gsi)
 }
 
 /* Disable all GSI interrupt types */
-static void gsi_irq_disable(struct gsi *gsi)
+static void gsi_irq_disable(struct ipa_dma *gsi)
 {
 	const struct reg *reg;
 
@@ -381,7 +384,7 @@ static u32 gsi_ring_index(struct gsi_ring *ring, u32 offset)
  * completion to be signaled.  Returns true if the command completes
  * or false if it times out.
  */
-static bool gsi_command(struct gsi *gsi, u32 reg, u32 val)
+static bool gsi_command(struct ipa_dma *gsi, u32 reg, u32 val)
 {
 	unsigned long timeout = msecs_to_jiffies(GSI_CMD_TIMEOUT);
 	struct completion *completion = &gsi->completion;
@@ -395,7 +398,7 @@ static bool gsi_command(struct gsi *gsi, u32 reg, u32 val)
 
 /* Return the hardware's notion of the current state of an event ring */
 static enum gsi_evt_ring_state
-gsi_evt_ring_state(struct gsi *gsi, u32 evt_ring_id)
+gsi_evt_ring_state(struct ipa_dma *gsi, u32 evt_ring_id)
 {
 	const struct reg *reg = gsi_reg(gsi, EV_CH_E_CNTXT_0);
 	u32 val;
@@ -406,7 +409,7 @@ gsi_evt_ring_state(struct gsi *gsi, u32 evt_ring_id)
 }
 
 /* Issue an event ring command and wait for it to complete */
-static void gsi_evt_ring_command(struct gsi *gsi, u32 evt_ring_id,
+static void gsi_evt_ring_command(struct ipa_dma *gsi, u32 evt_ring_id,
 				 enum gsi_evt_cmd_opcode opcode)
 {
 	struct device *dev = gsi->dev;
@@ -433,7 +436,7 @@ static void gsi_evt_ring_command(struct gsi *gsi, u32 evt_ring_id,
 }
 
 /* Allocate an event ring in NOT_ALLOCATED state */
-static int gsi_evt_ring_alloc_command(struct gsi *gsi, u32 evt_ring_id)
+static int gsi_evt_ring_alloc_command(struct ipa_dma *gsi, u32 evt_ring_id)
 {
 	enum gsi_evt_ring_state state;
 
@@ -459,7 +462,7 @@ static int gsi_evt_ring_alloc_command(struct gsi *gsi, u32 evt_ring_id)
 }
 
 /* Reset a GSI event ring in ALLOCATED or ERROR state. */
-static void gsi_evt_ring_reset_command(struct gsi *gsi, u32 evt_ring_id)
+static void gsi_evt_ring_reset_command(struct ipa_dma *gsi, u32 evt_ring_id)
 {
 	enum gsi_evt_ring_state state;
 
@@ -483,7 +486,7 @@ static void gsi_evt_ring_reset_command(struct gsi *gsi, u32 evt_ring_id)
 }
 
 /* Issue a hardware de-allocation request for an allocated event ring */
-static void gsi_evt_ring_de_alloc_command(struct gsi *gsi, u32 evt_ring_id)
+static void gsi_evt_ring_de_alloc_command(struct ipa_dma *gsi, u32 evt_ring_id)
 {
 	enum gsi_evt_ring_state state;
 
@@ -506,11 +509,11 @@ static void gsi_evt_ring_de_alloc_command(struct gsi *gsi, u32 evt_ring_id)
 }
 
 /* Fetch the current state of a channel from hardware */
-static enum gsi_channel_state gsi_channel_state(struct gsi_channel *channel)
+static enum gsi_channel_state gsi_channel_state(struct ipa_channel *channel)
 {
-	const struct reg *reg = gsi_reg(channel->gsi, CH_C_CNTXT_0);
+	const struct reg *reg = gsi_reg(channel->dma_subsys, CH_C_CNTXT_0);
 	u32 channel_id = gsi_channel_id(channel);
-	struct gsi *gsi = channel->gsi;
+	struct ipa_dma *gsi = channel->dma_subsys;
 	void __iomem *virt = gsi->virt;
 	u32 val;
 
@@ -522,10 +525,10 @@ static enum gsi_channel_state gsi_channel_state(struct gsi_channel *channel)
 
 /* Issue a channel command and wait for it to complete */
 static void
-gsi_channel_command(struct gsi_channel *channel, enum gsi_ch_cmd_opcode opcode)
+gsi_channel_command(struct ipa_channel *channel, enum gsi_ch_cmd_opcode opcode)
 {
 	u32 channel_id = gsi_channel_id(channel);
-	struct gsi *gsi = channel->gsi;
+	struct ipa_dma *gsi = channel->dma_subsys;
 	struct device *dev = gsi->dev;
 	const struct reg *reg;
 	bool timeout;
@@ -550,9 +553,9 @@ gsi_channel_command(struct gsi_channel *channel, enum gsi_ch_cmd_opcode opcode)
 }
 
 /* Allocate GSI channel in NOT_ALLOCATED state */
-static int gsi_channel_alloc_command(struct gsi *gsi, u32 channel_id)
+static int gsi_channel_alloc_command(struct ipa_dma *gsi, u32 channel_id)
 {
-	struct gsi_channel *channel = &gsi->channel[channel_id];
+	struct ipa_channel *channel = &gsi->channel[channel_id];
 	struct device *dev = gsi->dev;
 	enum gsi_channel_state state;
 
@@ -578,9 +581,9 @@ static int gsi_channel_alloc_command(struct gsi *gsi, u32 channel_id)
 }
 
 /* Start an ALLOCATED channel */
-static int gsi_channel_start_command(struct gsi_channel *channel)
+static int gsi_channel_start_command(struct ipa_channel *channel)
 {
-	struct device *dev = channel->gsi->dev;
+	struct device *dev = channel->dma_subsys->dev;
 	enum gsi_channel_state state;
 
 	state = gsi_channel_state(channel);
@@ -605,9 +608,9 @@ static int gsi_channel_start_command(struct gsi_channel *channel)
 }
 
 /* Stop a GSI channel in STARTED state */
-static int gsi_channel_stop_command(struct gsi_channel *channel)
+static int gsi_channel_stop_command(struct ipa_channel *channel)
 {
-	struct device *dev = channel->gsi->dev;
+	struct device *dev = channel->dma_subsys->dev;
 	enum gsi_channel_state state;
 
 	state = gsi_channel_state(channel);
@@ -643,9 +646,9 @@ static int gsi_channel_stop_command(struct gsi_channel *channel)
 }
 
 /* Reset a GSI channel in ALLOCATED or ERROR state. */
-static void gsi_channel_reset_command(struct gsi_channel *channel)
+static void gsi_channel_reset_command(struct ipa_channel *channel)
 {
-	struct device *dev = channel->gsi->dev;
+	struct device *dev = channel->dma_subsys->dev;
 	enum gsi_channel_state state;
 
 	/* A short delay is required before a RESET command */
@@ -671,9 +674,9 @@ static void gsi_channel_reset_command(struct gsi_channel *channel)
 }
 
 /* Deallocate an ALLOCATED GSI channel */
-static void gsi_channel_de_alloc_command(struct gsi *gsi, u32 channel_id)
+static void gsi_channel_de_alloc_command(struct ipa_dma *gsi, u32 channel_id)
 {
-	struct gsi_channel *channel = &gsi->channel[channel_id];
+	struct ipa_channel *channel = &gsi->channel[channel_id];
 	struct device *dev = gsi->dev;
 	enum gsi_channel_state state;
 
@@ -699,7 +702,7 @@ static void gsi_channel_de_alloc_command(struct gsi *gsi, u32 channel_id)
  * we supply one less than that with the doorbell.  Update the event ring
  * index field with the value provided.
  */
-static void gsi_evt_ring_doorbell(struct gsi *gsi, u32 evt_ring_id, u32 index)
+static void gsi_evt_ring_doorbell(struct ipa_dma *gsi, u32 evt_ring_id, u32 index)
 {
 	const struct reg *reg = gsi_reg(gsi, EV_CH_E_DOORBELL_0);
 	struct gsi_ring *ring = &gsi->evt_ring[evt_ring_id].ring;
@@ -713,7 +716,7 @@ static void gsi_evt_ring_doorbell(struct gsi *gsi, u32 evt_ring_id, u32 index)
 }
 
 /* Program an event ring for use */
-static void gsi_evt_ring_program(struct gsi *gsi, u32 evt_ring_id)
+static void gsi_evt_ring_program(struct ipa_dma *gsi, u32 evt_ring_id)
 {
 	struct gsi_evt_ring *evt_ring = &gsi->evt_ring[evt_ring_id];
 	struct gsi_ring *ring = &evt_ring->ring;
@@ -773,20 +776,24 @@ static void gsi_evt_ring_program(struct gsi *gsi, u32 evt_ring_id)
 }
 
 /* Find the transaction whose completion indicates a channel is quiesced */
-static struct gsi_trans *gsi_channel_trans_last(struct gsi_channel *channel)
+static struct ipa_trans *gsi_channel_trans_last(struct ipa_channel *channel)
 {
-	struct gsi_trans_info *trans_info = &channel->trans_info;
+	struct ipa_trans_info *trans_info = &channel->trans_info;
 	u32 pending_id = trans_info->pending_id;
-	struct gsi_trans *trans;
+	/* Acquire pairs with the release store in
+	 * ipa_channel_trans_alloc(); take one consistent snapshot.
+	 */
+	u32 free_id = smp_load_acquire(&trans_info->free_id);
+	struct ipa_trans *trans;
 	u16 trans_id;
 
-	if (channel->toward_ipa && pending_id != trans_info->free_id) {
+	if (channel->toward_ipa && pending_id != free_id) {
 		/* There is a small chance a TX transaction got allocated
 		 * just before we disabled transmits, so check for that.
 		 * The last allocated, committed, or pending transaction
 		 * precedes the first free transaction.
 		 */
-		trans_id = trans_info->free_id - 1;
+		trans_id = free_id - 1;
 	} else if (trans_info->polled_id != pending_id) {
 		/* Otherwise (TX or RX) we want to wait for anything that
 		 * has completed, or has been polled but not released yet.
@@ -799,34 +806,55 @@ static struct gsi_trans *gsi_channel_trans_last(struct gsi_channel *channel)
 		return NULL;
 	}
 
-	/* Caller will wait for this, so take a reference */
+	/* Caller will wait for this, so take a reference - unless the
+	 * transaction was concurrently retired and released (a timed-out
+	 * commit_wait() can leave one in flight); taking a reference on
+	 * a released transaction would resurrect it and double-free its
+	 * TREs.
+	 */
 	trans = &trans_info->trans[trans_id % channel->tre_count];
-	refcount_inc(&trans->refcount);
+	if (!refcount_inc_not_zero(&trans->refcount))
+		return NULL;
 
 	return trans;
 }
 
-/* Wait for transaction activity on a channel to complete */
-static void gsi_channel_trans_quiesce(struct gsi_channel *channel)
+/* Wait for transaction activity on a channel to complete.  The wait is
+ * bounded: a transaction that never completes - e.g. a command that
+ * already timed out - must not stall channel teardown; the caller
+ * stops the channel regardless.  Returns -ETIMEDOUT if the wait ran
+ * out, which callers on the suspend path must act on.
+ */
+static int gsi_channel_trans_quiesce(struct ipa_channel *channel)
 {
-	struct gsi_trans *trans;
+	struct ipa_trans *trans;
+	int ret = 0;
 
 	/* Get the last transaction, and wait for it to complete */
 	trans = gsi_channel_trans_last(channel);
 	if (trans) {
-		wait_for_completion(&trans->completion);
-		gsi_trans_free(trans);
+		if (!wait_for_completion_timeout(&trans->completion,
+						 msecs_to_jiffies(1000))) {
+			dev_warn(channel->dma_subsys->dev,
+				 "channel %u transaction not completed\n",
+				 trans->channel_id);
+			ret = -ETIMEDOUT;
+		}
+
+		ipa_trans_free(trans);
 	}
+
+	return ret;
 }
 
 /* Program a channel for use; there is no gsi_channel_deprogram() */
-static void gsi_channel_program(struct gsi_channel *channel, bool doorbell)
+static void gsi_channel_program(struct ipa_channel *channel, bool doorbell)
 {
 	size_t size = channel->tre_ring.count * GSI_RING_ELEMENT_SIZE;
 	u32 channel_id = gsi_channel_id(channel);
 	union gsi_channel_scratch scr = { };
 	struct gsi_channel_scratch_gpi *gpi;
-	struct gsi *gsi = channel->gsi;
+	struct ipa_dma *gsi = channel->dma_subsys;
 	const struct reg *reg;
 	u32 wrr_weight = 0;
 	u32 offset;
@@ -921,9 +949,9 @@ static void gsi_channel_program(struct gsi_channel *channel, bool doorbell)
 	/* All done! */
 }
 
-static int __gsi_channel_start(struct gsi_channel *channel, bool resume)
+static int __gsi_channel_start(struct ipa_channel *channel, bool resume)
 {
-	struct gsi *gsi = channel->gsi;
+	struct ipa_dma *gsi = channel->dma_subsys;
 	int ret;
 
 	/* Prior to IPA v4.0 suspend/resume is not implemented by GSI */
@@ -940,9 +968,9 @@ static int __gsi_channel_start(struct gsi_channel *channel, bool resume)
 }
 
 /* Start an allocated GSI channel */
-int gsi_channel_start(struct gsi *gsi, u32 channel_id)
+static int gsi_channel_start(struct ipa_dma *gsi, u32 channel_id)
 {
-	struct gsi_channel *channel = &gsi->channel[channel_id];
+	struct ipa_channel *channel = &gsi->channel[channel_id];
 	int ret;
 
 	/* Enable NAPI and the completion interrupt */
@@ -958,7 +986,7 @@ int gsi_channel_start(struct gsi *gsi, u32 channel_id)
 	return ret;
 }
 
-static int gsi_channel_stop_retry(struct gsi_channel *channel)
+static int gsi_channel_stop_retry(struct ipa_channel *channel)
 {
 	u32 retries = GSI_CHANNEL_STOP_RETRIES;
 	int ret;
@@ -973,17 +1001,22 @@ static int gsi_channel_stop_retry(struct gsi_channel *channel)
 	return ret;
 }
 
-static int __gsi_channel_stop(struct gsi_channel *channel, bool suspend)
+static int __gsi_channel_stop(struct ipa_channel *channel, bool suspend)
 {
-	struct gsi *gsi = channel->gsi;
+	struct ipa_dma *gsi = channel->dma_subsys;
 	int ret;
 
 	/* Wait for any underway transactions to complete before stopping. */
-	gsi_channel_trans_quiesce(channel);
+	ret = gsi_channel_trans_quiesce(channel);
 
 	/* Prior to IPA v4.0 suspend/resume is not implemented by GSI */
 	if (suspend && gsi->version < IPA_VERSION_4_0)
-		return 0;
+		/* No GSI_CH_STOP follows, so the channel would keep
+		 * running: a quiesce timeout means DMA is still active
+		 * and the suspend must fail rather than gate the clocks
+		 * and interconnects.
+		 */
+		return ret;
 
 	mutex_lock(&gsi->mutex);
 
@@ -995,9 +1028,9 @@ static int __gsi_channel_stop(struct gsi_channel *channel, bool suspend)
 }
 
 /* Stop a started channel */
-int gsi_channel_stop(struct gsi *gsi, u32 channel_id)
+static int gsi_channel_stop(struct ipa_dma *gsi, u32 channel_id)
 {
-	struct gsi_channel *channel = &gsi->channel[channel_id];
+	struct ipa_channel *channel = &gsi->channel[channel_id];
 	int ret;
 
 	ret = __gsi_channel_stop(channel, false);
@@ -1012,9 +1045,9 @@ int gsi_channel_stop(struct gsi *gsi, u32 channel_id)
 }
 
 /* Reset and reconfigure a channel, (possibly) enabling the doorbell engine */
-void gsi_channel_reset(struct gsi *gsi, u32 channel_id, bool doorbell)
+static void gsi_channel_reset(struct ipa_dma *gsi, u32 channel_id, bool doorbell)
 {
-	struct gsi_channel *channel = &gsi->channel[channel_id];
+	struct ipa_channel *channel = &gsi->channel[channel_id];
 
 	mutex_lock(&gsi->mutex);
 
@@ -1026,15 +1059,15 @@ void gsi_channel_reset(struct gsi *gsi, u32 channel_id, bool doorbell)
 	/* Hardware assumes this is 0 following reset */
 	channel->tre_ring.index = 0;
 	gsi_channel_program(channel, doorbell);
-	gsi_channel_trans_cancel_pending(channel);
+	ipa_channel_trans_cancel_pending(channel);
 
 	mutex_unlock(&gsi->mutex);
 }
 
 /* Stop a started channel for suspend */
-int gsi_channel_suspend(struct gsi *gsi, u32 channel_id)
+static int gsi_channel_suspend(struct ipa_dma *gsi, u32 channel_id)
 {
-	struct gsi_channel *channel = &gsi->channel[channel_id];
+	struct ipa_channel *channel = &gsi->channel[channel_id];
 	int ret;
 
 	ret = __gsi_channel_stop(channel, true);
@@ -1048,28 +1081,28 @@ int gsi_channel_suspend(struct gsi *gsi, u32 channel_id)
 }
 
 /* Resume a suspended channel (starting if stopped) */
-int gsi_channel_resume(struct gsi *gsi, u32 channel_id)
+static int gsi_channel_resume(struct ipa_dma *gsi, u32 channel_id)
 {
-	struct gsi_channel *channel = &gsi->channel[channel_id];
+	struct ipa_channel *channel = &gsi->channel[channel_id];
 
 	return __gsi_channel_start(channel, true);
 }
 
 /* Prevent all GSI interrupts while suspended */
-void gsi_suspend(struct gsi *gsi)
+static void gsi_suspend(struct ipa_dma *gsi)
 {
 	disable_irq(gsi->irq);
 }
 
 /* Allow all GSI interrupts again when resuming */
-void gsi_resume(struct gsi *gsi)
+static void gsi_resume(struct ipa_dma *gsi)
 {
 	enable_irq(gsi->irq);
 }
 
-void gsi_trans_tx_committed(struct gsi_trans *trans)
+void gsi_trans_tx_committed(struct ipa_trans *trans)
 {
-	struct gsi_channel *channel = &trans->gsi->channel[trans->channel_id];
+	struct ipa_channel *channel = &trans->dma_subsys->channel[trans->channel_id];
 
 	channel->trans_count++;
 	channel->byte_count += trans->len;
@@ -1078,11 +1111,11 @@ void gsi_trans_tx_committed(struct gsi_trans *trans)
 	trans->byte_count = channel->byte_count;
 }
 
-void gsi_trans_tx_queued(struct gsi_trans *trans)
+void gsi_trans_tx_queued(struct ipa_trans *trans)
 {
 	u32 channel_id = trans->channel_id;
-	struct gsi *gsi = trans->gsi;
-	struct gsi_channel *channel;
+	struct ipa_dma *gsi = trans->dma_subsys;
+	struct ipa_channel *channel;
 	u32 trans_count;
 	u32 byte_count;
 
@@ -1111,11 +1144,11 @@ void gsi_trans_tx_queued(struct gsi_trans *trans)
  * We report this information to the network stack, which uses it to manage
  * the rate at which data is sent to hardware.
  */
-static void gsi_trans_tx_completed(struct gsi_trans *trans)
+void gsi_trans_tx_completed(struct ipa_trans *trans)
 {
 	u32 channel_id = trans->channel_id;
-	struct gsi *gsi = trans->gsi;
-	struct gsi_channel *channel;
+	struct ipa_dma *gsi = trans->dma_subsys;
+	struct ipa_channel *channel;
 	u32 trans_count;
 	u32 byte_count;
 
@@ -1130,7 +1163,7 @@ static void gsi_trans_tx_completed(struct gsi_trans *trans)
 }
 
 /* Channel control interrupt handler */
-static void gsi_isr_chan_ctrl(struct gsi *gsi)
+static void gsi_isr_chan_ctrl(struct ipa_dma *gsi)
 {
 	const struct reg *reg;
 	u32 channel_mask;
@@ -1151,7 +1184,7 @@ static void gsi_isr_chan_ctrl(struct gsi *gsi)
 }
 
 /* Event ring control interrupt handler */
-static void gsi_isr_evt_ctrl(struct gsi *gsi)
+static void gsi_isr_evt_ctrl(struct ipa_dma *gsi)
 {
 	const struct reg *reg;
 	u32 event_mask;
@@ -1173,7 +1206,7 @@ static void gsi_isr_evt_ctrl(struct gsi *gsi)
 
 /* Global channel error interrupt handler */
 static void
-gsi_isr_glob_chan_err(struct gsi *gsi, u32 err_ee, u32 channel_id, u32 code)
+gsi_isr_glob_chan_err(struct ipa_dma *gsi, u32 err_ee, u32 channel_id, u32 code)
 {
 	if (code == GSI_OUT_OF_RESOURCES) {
 		dev_err(gsi->dev, "channel %u out of resources\n", channel_id);
@@ -1188,7 +1221,7 @@ gsi_isr_glob_chan_err(struct gsi *gsi, u32 err_ee, u32 channel_id, u32 code)
 
 /* Global event error interrupt handler */
 static void
-gsi_isr_glob_evt_err(struct gsi *gsi, u32 err_ee, u32 evt_ring_id, u32 code)
+gsi_isr_glob_evt_err(struct ipa_dma *gsi, u32 err_ee, u32 evt_ring_id, u32 code)
 {
 	if (code == GSI_OUT_OF_RESOURCES) {
 		struct gsi_evt_ring *evt_ring = &gsi->evt_ring[evt_ring_id];
@@ -1206,7 +1239,7 @@ gsi_isr_glob_evt_err(struct gsi *gsi, u32 err_ee, u32 evt_ring_id, u32 code)
 }
 
 /* Global error interrupt handler */
-static void gsi_isr_glob_err(struct gsi *gsi)
+static void gsi_isr_glob_err(struct ipa_dma *gsi)
 {
 	const struct reg *log_reg;
 	const struct reg *clr_reg;
@@ -1241,7 +1274,7 @@ static void gsi_isr_glob_err(struct gsi *gsi)
 }
 
 /* Generic EE interrupt handler */
-static void gsi_isr_gp_int1(struct gsi *gsi)
+static void gsi_isr_gp_int1(struct ipa_dma *gsi)
 {
 	const struct reg *reg;
 	u32 result;
@@ -1290,7 +1323,7 @@ static void gsi_isr_gp_int1(struct gsi *gsi)
 }
 
 /* Inter-EE interrupt handler */
-static void gsi_isr_glob_ee(struct gsi *gsi)
+static void gsi_isr_glob_ee(struct ipa_dma *gsi)
 {
 	const struct reg *reg;
 	u32 val;
@@ -1316,7 +1349,7 @@ static void gsi_isr_glob_ee(struct gsi *gsi)
 }
 
 /* I/O completion interrupt event */
-static void gsi_isr_ieob(struct gsi *gsi)
+static void gsi_isr_ieob(struct ipa_dma *gsi)
 {
 	const struct reg *reg;
 	u32 event_mask;
@@ -1339,7 +1372,7 @@ static void gsi_isr_ieob(struct gsi *gsi)
 }
 
 /* General event interrupts represent serious problems, so report them */
-static void gsi_isr_general(struct gsi *gsi)
+static void gsi_isr_general(struct ipa_dma *gsi)
 {
 	struct device *dev = gsi->dev;
 	const struct reg *reg;
@@ -1364,7 +1397,7 @@ static void gsi_isr_general(struct gsi *gsi)
  */
 static irqreturn_t gsi_isr(int irq, void *dev_id)
 {
-	struct gsi *gsi = dev_id;
+	struct ipa_dma *gsi = dev_id;
 	const struct reg *reg;
 	u32 intr_mask;
 	u32 cnt = 0;
@@ -1418,7 +1451,7 @@ static irqreturn_t gsi_isr(int irq, void *dev_id)
 }
 
 /* Init function for GSI IRQ lookup; there is no gsi_irq_exit() */
-static int gsi_irq_init(struct gsi *gsi, struct platform_device *pdev)
+static int gsi_irq_init(struct ipa_dma *gsi, struct platform_device *pdev)
 {
 	int ret;
 
@@ -1432,17 +1465,17 @@ static int gsi_irq_init(struct gsi *gsi, struct platform_device *pdev)
 }
 
 /* Return the transaction associated with a transfer completion event */
-static struct gsi_trans *
-gsi_event_trans(struct gsi *gsi, struct gsi_event *event)
+static struct ipa_trans *
+gsi_event_trans(struct ipa_dma *gsi, struct gsi_event *event)
 {
 	u32 channel_id = event->chid;
-	struct gsi_channel *channel;
-	struct gsi_trans *trans;
+	struct ipa_channel *channel;
+	struct ipa_trans *trans;
 	u32 tre_offset;
 	u32 tre_index;
 
 	channel = &gsi->channel[channel_id];
-	if (WARN(!channel->gsi, "event has bad channel %u\n", channel_id))
+	if (WARN(!channel->dma_subsys, "event has bad channel %u\n", channel_id))
 		return NULL;
 
 	/* Event xfer_ptr records the TRE it's associated with */
@@ -1481,7 +1514,7 @@ gsi_event_trans(struct gsi *gsi, struct gsi_event *event)
  *
  * Note that @index always refers to an element *within* the event ring.
  */
-static void gsi_evt_ring_update(struct gsi *gsi, u32 evt_ring_id, u32 index)
+static void gsi_evt_ring_update(struct ipa_dma *gsi, u32 evt_ring_id, u32 index)
 {
 	struct gsi_evt_ring *evt_ring = &gsi->evt_ring[evt_ring_id];
 	struct gsi_ring *ring = &evt_ring->ring;
@@ -1506,7 +1539,7 @@ static void gsi_evt_ring_update(struct gsi *gsi, u32 evt_ring_id, u32 index)
 	event_avail = ring->count - old_index % ring->count;
 	event_done = gsi_ring_virt(ring, index);
 	do {
-		struct gsi_trans *trans;
+		struct ipa_trans *trans;
 
 		trans = gsi_event_trans(gsi, event);
 		if (!trans)
@@ -1517,7 +1550,7 @@ static void gsi_evt_ring_update(struct gsi *gsi, u32 evt_ring_id, u32 index)
 		else
 			gsi_trans_tx_completed(trans);
 
-		gsi_trans_move_complete(trans);
+		ipa_trans_move_complete(trans);
 
 		/* Move on to the next event and transaction */
 		if (--event_avail)
@@ -1531,7 +1564,7 @@ static void gsi_evt_ring_update(struct gsi *gsi, u32 evt_ring_id, u32 index)
 }
 
 /* Initialize a ring, including allocating DMA memory for its entries */
-static int gsi_ring_alloc(struct gsi *gsi, struct gsi_ring *ring, u32 count)
+static int gsi_ring_alloc(struct ipa_dma *gsi, struct gsi_ring *ring, u32 count)
 {
 	u32 size = count * GSI_RING_ELEMENT_SIZE;
 	struct device *dev = gsi->dev;
@@ -1553,7 +1586,7 @@ static int gsi_ring_alloc(struct gsi *gsi, struct gsi_ring *ring, u32 count)
 }
 
 /* Free a previously-allocated ring */
-static void gsi_ring_free(struct gsi *gsi, struct gsi_ring *ring)
+static void gsi_ring_free(struct ipa_dma *gsi, struct gsi_ring *ring)
 {
 	size_t size = ring->count * GSI_RING_ELEMENT_SIZE;
 
@@ -1561,7 +1594,7 @@ static void gsi_ring_free(struct gsi *gsi, struct gsi_ring *ring)
 }
 
 /* Allocate an available event ring id */
-static int gsi_evt_ring_id_alloc(struct gsi *gsi)
+static int gsi_evt_ring_id_alloc(struct ipa_dma *gsi)
 {
 	u32 evt_ring_id;
 
@@ -1577,17 +1610,17 @@ static int gsi_evt_ring_id_alloc(struct gsi *gsi)
 }
 
 /* Free a previously-allocated event ring id */
-static void gsi_evt_ring_id_free(struct gsi *gsi, u32 evt_ring_id)
+static void gsi_evt_ring_id_free(struct ipa_dma *gsi, u32 evt_ring_id)
 {
 	gsi->event_bitmap &= ~BIT(evt_ring_id);
 }
 
 /* Ring a channel doorbell, reporting the first un-filled entry */
-void gsi_channel_doorbell(struct gsi_channel *channel)
+void gsi_channel_doorbell(struct ipa_channel *channel)
 {
 	struct gsi_ring *tre_ring = &channel->tre_ring;
 	u32 channel_id = gsi_channel_id(channel);
-	struct gsi *gsi = channel->gsi;
+	struct ipa_dma *gsi = channel->dma_subsys;
 	const struct reg *reg;
 	u32 val;
 
@@ -1598,12 +1631,12 @@ void gsi_channel_doorbell(struct gsi_channel *channel)
 }
 
 /* Consult hardware, move newly completed transactions to completed state */
-void gsi_channel_update(struct gsi_channel *channel)
+static void gsi_channel_update(struct ipa_channel *channel)
 {
 	u32 evt_ring_id = channel->evt_ring_id;
-	struct gsi *gsi = channel->gsi;
+	struct ipa_dma *gsi = channel->dma_subsys;
 	struct gsi_evt_ring *evt_ring;
-	struct gsi_trans *trans;
+	struct ipa_trans *trans;
 	struct gsi_ring *ring;
 	const struct reg *reg;
 	u32 offset;
@@ -1646,14 +1679,14 @@ void gsi_channel_update(struct gsi_channel *channel)
  * moved to completed state and the first such transaction is returned.
  * If there are no more completed transactions, a null pointer is returned.
  */
-static struct gsi_trans *gsi_channel_poll_one(struct gsi_channel *channel)
+static struct ipa_trans *gsi_channel_poll_one(struct ipa_channel *channel)
 {
-	struct gsi_trans *trans;
+	struct ipa_trans *trans;
 
 	/* Get the first completed transaction */
-	trans = gsi_channel_trans_complete(channel);
+	trans = ipa_channel_trans_complete(channel);
 	if (trans)
-		gsi_trans_move_polled(trans);
+		ipa_trans_move_polled(trans);
 
 	return trans;
 }
@@ -1667,26 +1700,26 @@ static struct gsi_trans *gsi_channel_poll_one(struct gsi_channel *channel)
  *
  * Single transactions completed by hardware are polled until either
  * the budget is exhausted, or there are no more.  Each transaction
- * polled is passed to gsi_trans_complete(), to perform remaining
+ * polled is passed to ipa_trans_complete(), to perform remaining
  * completion processing and retire/free the transaction.
  */
 static int gsi_channel_poll(struct napi_struct *napi, int budget)
 {
-	struct gsi_channel *channel;
+	struct ipa_channel *channel;
 	int count;
 
-	channel = container_of(napi, struct gsi_channel, napi);
+	channel = container_of(napi, struct ipa_channel, napi);
 	for (count = 0; count < budget; count++) {
-		struct gsi_trans *trans;
+		struct ipa_trans *trans;
 
 		trans = gsi_channel_poll_one(channel);
 		if (!trans)
 			break;
-		gsi_trans_complete(trans);
+		ipa_trans_complete(trans);
 	}
 
 	if (count < budget && napi_complete(napi))
-		gsi_irq_ieob_enable_one(channel->gsi, channel->evt_ring_id);
+		gsi_irq_ieob_enable_one(channel->dma_subsys, channel->evt_ring_id);
 
 	return count;
 }
@@ -1706,9 +1739,9 @@ static u32 gsi_event_bitmap_init(u32 evt_ring_max)
 }
 
 /* Setup function for a single channel */
-static int gsi_channel_setup_one(struct gsi *gsi, u32 channel_id)
+static int gsi_channel_setup_one(struct ipa_dma *gsi, u32 channel_id)
 {
-	struct gsi_channel *channel = &gsi->channel[channel_id];
+	struct ipa_channel *channel = &gsi->channel[channel_id];
 	u32 evt_ring_id = channel->evt_ring_id;
 	int ret;
 
@@ -1744,9 +1777,9 @@ static int gsi_channel_setup_one(struct gsi *gsi, u32 channel_id)
 }
 
 /* Inverse of gsi_channel_setup_one() */
-static void gsi_channel_teardown_one(struct gsi *gsi, u32 channel_id)
+static void gsi_channel_teardown_one(struct ipa_dma *gsi, u32 channel_id)
 {
-	struct gsi_channel *channel = &gsi->channel[channel_id];
+	struct ipa_channel *channel = &gsi->channel[channel_id];
 	u32 evt_ring_id = channel->evt_ring_id;
 
 	if (!gsi_channel_initialized(channel))
@@ -1763,7 +1796,7 @@ static void gsi_channel_teardown_one(struct gsi *gsi, u32 channel_id)
  * the ability to determine channel state for a modem channel, so we simply
  * issue the command and wait for it to complete.
  */
-static int gsi_generic_command(struct gsi *gsi, u32 channel_id,
+static int gsi_generic_command(struct ipa_dma *gsi, u32 channel_id,
 			       enum gsi_generic_cmd_opcode opcode,
 			       u8 params)
 {
@@ -1816,13 +1849,13 @@ static int gsi_generic_command(struct gsi *gsi, u32 channel_id,
 	return -ETIMEDOUT;
 }
 
-static int gsi_modem_channel_alloc(struct gsi *gsi, u32 channel_id)
+static int gsi_modem_channel_alloc(struct ipa_dma *gsi, u32 channel_id)
 {
 	return gsi_generic_command(gsi, channel_id,
 				   GSI_GENERIC_ALLOCATE_CHANNEL, 0);
 }
 
-static void gsi_modem_channel_halt(struct gsi *gsi, u32 channel_id)
+static void gsi_modem_channel_halt(struct ipa_dma *gsi, u32 channel_id)
 {
 	u32 retries = GSI_CHANNEL_MODEM_HALT_RETRIES;
 	int ret;
@@ -1839,7 +1872,7 @@ static void gsi_modem_channel_halt(struct gsi *gsi, u32 channel_id)
 
 /* Enable or disable flow control for a modem GSI TX channel (IPA v4.2+) */
 void
-gsi_modem_channel_flow_control(struct gsi *gsi, u32 channel_id, bool enable)
+gsi_modem_channel_flow_control(struct ipa_dma *gsi, u32 channel_id, bool enable)
 {
 	u32 retries = 0;
 	u32 command;
@@ -1864,7 +1897,7 @@ gsi_modem_channel_flow_control(struct gsi *gsi, u32 channel_id, bool enable)
 }
 
 /* Setup function for channels */
-static int gsi_channel_setup(struct gsi *gsi)
+static int gsi_channel_setup(struct ipa_dma *gsi)
 {
 	u32 channel_id = 0;
 	u32 mask;
@@ -1882,7 +1915,7 @@ static int gsi_channel_setup(struct gsi *gsi)
 
 	/* Make sure no channels were defined that hardware does not support */
 	while (channel_id < GSI_CHANNEL_COUNT_MAX) {
-		struct gsi_channel *channel = &gsi->channel[channel_id++];
+		struct ipa_channel *channel = &gsi->channel[channel_id++];
 
 		if (!gsi_channel_initialized(channel))
 			continue;
@@ -1934,7 +1967,7 @@ static int gsi_channel_setup(struct gsi *gsi)
 }
 
 /* Inverse of gsi_channel_setup() */
-static void gsi_channel_teardown(struct gsi *gsi)
+static void gsi_channel_teardown(struct ipa_dma *gsi)
 {
 	u32 mask = gsi->modem_channel_bitmap;
 	u32 channel_id;
@@ -1960,7 +1993,7 @@ static void gsi_channel_teardown(struct gsi *gsi)
 }
 
 /* Turn off all GSI interrupts initially */
-static int gsi_irq_setup(struct gsi *gsi)
+static int gsi_irq_setup(struct ipa_dma *gsi)
 {
 	const struct reg *reg;
 	int ret;
@@ -2004,13 +2037,13 @@ static int gsi_irq_setup(struct gsi *gsi)
 	return ret;
 }
 
-static void gsi_irq_teardown(struct gsi *gsi)
+static void gsi_irq_teardown(struct ipa_dma *gsi)
 {
 	free_irq(gsi->irq, gsi);
 }
 
 /* Get # supported channel and event rings; there is no gsi_ring_teardown() */
-static int gsi_ring_setup(struct gsi *gsi)
+static int gsi_ring_setup(struct ipa_dma *gsi)
 {
 	struct device *dev = gsi->dev;
 	const struct reg *reg;
@@ -2063,7 +2096,7 @@ static int gsi_ring_setup(struct gsi *gsi)
 }
 
 /* Setup function for GSI.  GSI firmware must be loaded and initialized */
-int gsi_setup(struct gsi *gsi)
+static int gsi_setup(struct ipa_dma *gsi)
 {
 	const struct reg *reg;
 	u32 val;
@@ -2102,16 +2135,16 @@ int gsi_setup(struct gsi *gsi)
 }
 
 /* Inverse of gsi_setup() */
-void gsi_teardown(struct gsi *gsi)
+static void gsi_teardown(struct ipa_dma *gsi)
 {
 	gsi_channel_teardown(gsi);
 	gsi_irq_teardown(gsi);
 }
 
 /* Initialize a channel's event ring */
-static int gsi_channel_evt_ring_init(struct gsi_channel *channel)
+static int gsi_channel_evt_ring_init(struct ipa_channel *channel)
 {
-	struct gsi *gsi = channel->gsi;
+	struct ipa_dma *gsi = channel->dma_subsys;
 	struct gsi_evt_ring *evt_ring;
 	int ret;
 
@@ -2136,10 +2169,10 @@ static int gsi_channel_evt_ring_init(struct gsi_channel *channel)
 }
 
 /* Inverse of gsi_channel_evt_ring_init() */
-static void gsi_channel_evt_ring_exit(struct gsi_channel *channel)
+static void gsi_channel_evt_ring_exit(struct ipa_channel *channel)
 {
 	u32 evt_ring_id = channel->evt_ring_id;
-	struct gsi *gsi = channel->gsi;
+	struct ipa_dma *gsi = channel->dma_subsys;
 	struct gsi_evt_ring *evt_ring;
 
 	evt_ring = &gsi->evt_ring[evt_ring_id];
@@ -2147,7 +2180,7 @@ static void gsi_channel_evt_ring_exit(struct gsi_channel *channel)
 	gsi_evt_ring_id_free(gsi, evt_ring_id);
 }
 
-static bool gsi_channel_data_valid(struct gsi *gsi, bool command,
+static bool gsi_channel_data_valid(struct ipa_dma *gsi, bool command,
 				   const struct ipa_gsi_endpoint_data *data)
 {
 	const struct gsi_channel_data *channel_data;
@@ -2215,11 +2248,11 @@ static bool gsi_channel_data_valid(struct gsi *gsi, bool command,
 }
 
 /* Init function for a single channel */
-static int gsi_channel_init_one(struct gsi *gsi,
+static int gsi_channel_init_one(struct ipa_dma *gsi,
 				const struct ipa_gsi_endpoint_data *data,
 				bool command)
 {
-	struct gsi_channel *channel;
+	struct ipa_channel *channel;
 	u32 tre_count;
 	int ret;
 
@@ -2238,7 +2271,7 @@ static int gsi_channel_init_one(struct gsi *gsi,
 	channel = &gsi->channel[data->channel_id];
 	memset(channel, 0, sizeof(*channel));
 
-	channel->gsi = gsi;
+	channel->dma_subsys = gsi;
 	channel->toward_ipa = data->toward_ipa;
 	channel->command = command;
 	channel->trans_tre_max = data->channel.tlv_count;
@@ -2256,7 +2289,7 @@ static int gsi_channel_init_one(struct gsi *gsi,
 		goto err_channel_evt_ring_exit;
 	}
 
-	ret = gsi_channel_trans_init(gsi, data->channel_id);
+	ret = ipa_channel_trans_init(gsi, data->channel_id);
 	if (ret)
 		goto err_ring_free;
 
@@ -2268,32 +2301,32 @@ static int gsi_channel_init_one(struct gsi *gsi,
 	if (!ret)
 		return 0;	/* Success! */
 
-	gsi_channel_trans_exit(channel);
+	ipa_channel_trans_exit(channel);
 err_ring_free:
 	gsi_ring_free(gsi, &channel->tre_ring);
 err_channel_evt_ring_exit:
 	gsi_channel_evt_ring_exit(channel);
 err_clear_gsi:
-	channel->gsi = NULL;	/* Mark it not (fully) initialized */
+	channel->dma_subsys = NULL;	/* Mark it not (fully) initialized */
 
 	return ret;
 }
 
 /* Inverse of gsi_channel_init_one() */
-static void gsi_channel_exit_one(struct gsi_channel *channel)
+static void gsi_channel_exit_one(struct ipa_channel *channel)
 {
 	if (!gsi_channel_initialized(channel))
 		return;
 
 	if (channel->command)
 		ipa_cmd_pool_exit(channel);
-	gsi_channel_trans_exit(channel);
-	gsi_ring_free(channel->gsi, &channel->tre_ring);
+	ipa_channel_trans_exit(channel);
+	gsi_ring_free(channel->dma_subsys, &channel->tre_ring);
 	gsi_channel_evt_ring_exit(channel);
 }
 
 /* Init function for channels */
-static int gsi_channel_init(struct gsi *gsi, u32 count,
+static int gsi_channel_init(struct ipa_dma *gsi, u32 count,
 			    const struct ipa_gsi_endpoint_data *data)
 {
 	bool modem_alloc;
@@ -2343,7 +2376,7 @@ static int gsi_channel_init(struct gsi *gsi, u32 count,
 }
 
 /* Inverse of gsi_channel_init() */
-static void gsi_channel_exit(struct gsi *gsi)
+static void gsi_channel_exit(struct ipa_dma *gsi)
 {
 	u32 channel_id = GSI_CHANNEL_COUNT_MAX - 1;
 
@@ -2353,8 +2386,25 @@ static void gsi_channel_exit(struct gsi *gsi)
 	gsi->modem_channel_bitmap = 0;
 }
 
+/* GSI transport operations */
+static const struct ipa_dma_ops gsi_dma_ops = {
+	.setup			= gsi_setup,
+	.teardown		= gsi_teardown,
+	.exit			= gsi_exit,
+	.suspend		= gsi_suspend,
+	.resume			= gsi_resume,
+	.channel_tre_max	= gsi_channel_tre_max,
+	.channel_start		= gsi_channel_start,
+	.channel_stop		= gsi_channel_stop,
+	.channel_reset		= gsi_channel_reset,
+	.channel_suspend	= gsi_channel_suspend,
+	.channel_resume	= gsi_channel_resume,
+	.channel_update		= gsi_channel_update,
+	.trans_commit		= gsi_trans_commit,
+};
+
 /* Init function for GSI.  GSI hardware does not need to be "ready" */
-int gsi_init(struct gsi *gsi, struct platform_device *pdev,
+int gsi_init(struct ipa_dma *gsi, struct platform_device *pdev,
 	     enum ipa_version version, u32 count,
 	     const struct ipa_gsi_endpoint_data *data)
 {
@@ -2365,6 +2415,12 @@ int gsi_init(struct gsi *gsi, struct platform_device *pdev,
 	gsi->dev = &pdev->dev;
 	gsi->version = version;
 
+	/* Assign the operations before anything can dispatch through
+	 * them: gsi_channel_init() below reaches gsi_channel_tre_max()
+	 * via ipa_channel_trans_init().
+	 */
+	gsi->ops = &gsi_dma_ops;
+
 	/* GSI uses NAPI on all channels.  Create a dummy network device
 	 * for the channel NAPI contexts to be associated with.
 	 */
@@ -2397,7 +2453,7 @@ int gsi_init(struct gsi *gsi, struct platform_device *pdev,
 }
 
 /* Inverse of gsi_init() */
-void gsi_exit(struct gsi *gsi)
+static void gsi_exit(struct ipa_dma *gsi)
 {
 	mutex_destroy(&gsi->mutex);
 	gsi_channel_exit(gsi);
@@ -2423,11 +2479,11 @@ void gsi_exit(struct gsi *gsi)
  * maximum number of outstanding TREs allows the number of entries in
  * a pool to avoid crossing that power-of-2 boundary, and this can
  * substantially reduce pool memory requirements.  The number we
- * reduce it by matches the number added in gsi_trans_pool_init().
+ * reduce it by matches the number added in ipa_trans_pool_init().
  */
-u32 gsi_channel_tre_max(struct gsi *gsi, u32 channel_id)
+static u32 gsi_channel_tre_max(struct ipa_dma *gsi, u32 channel_id)
 {
-	struct gsi_channel *channel = &gsi->channel[channel_id];
+	struct ipa_channel *channel = &gsi->channel[channel_id];
 
 	/* Hardware limit is channel->tre_count - 1 */
 	return channel->tre_count - (channel->trans_tre_max - 1);
diff --git a/drivers/net/ipa/gsi_reg.c b/drivers/net/ipa/gsi_reg.c
index e13cf835a013..b9ff022ce938 100644
--- a/drivers/net/ipa/gsi_reg.c
+++ b/drivers/net/ipa/gsi_reg.c
@@ -5,12 +5,12 @@
 #include <linux/io.h>
 #include <linux/platform_device.h>
 
-#include "gsi.h"
+#include "ipa_dma.h"
 #include "gsi_reg.h"
 #include "reg.h"
 
 /* Is this register ID valid for the current GSI version? */
-static bool gsi_reg_id_valid(struct gsi *gsi, enum gsi_reg_id reg_id)
+static bool gsi_reg_id_valid(struct ipa_dma *gsi, enum gsi_reg_id reg_id)
 {
 	switch (reg_id) {
 	case INTER_EE_SRC_CH_IRQ_MSK:
@@ -79,7 +79,7 @@ static bool gsi_reg_id_valid(struct gsi *gsi, enum gsi_reg_id reg_id)
 	}
 }
 
-const struct reg *gsi_reg(struct gsi *gsi, enum gsi_reg_id reg_id)
+const struct reg *gsi_reg(struct ipa_dma *gsi, enum gsi_reg_id reg_id)
 {
 	if (WARN(!gsi_reg_id_valid(gsi, reg_id), "invalid reg %u\n", reg_id))
 		return NULL;
@@ -87,7 +87,7 @@ const struct reg *gsi_reg(struct gsi *gsi, enum gsi_reg_id reg_id)
 	return reg(gsi->regs, reg_id);
 }
 
-static const struct regs *gsi_regs(struct gsi *gsi)
+static const struct regs *gsi_regs(struct ipa_dma *gsi)
 {
 	switch (gsi->version) {
 	case IPA_VERSION_3_1:
@@ -120,7 +120,7 @@ static const struct regs *gsi_regs(struct gsi *gsi)
 }
 
 /* Sets gsi->virt and I/O maps the "gsi" memory range for registers */
-int gsi_reg_init(struct gsi *gsi, struct platform_device *pdev)
+int gsi_reg_init(struct ipa_dma *gsi, struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct resource *res;
@@ -155,7 +155,7 @@ int gsi_reg_init(struct gsi *gsi, struct platform_device *pdev)
 }
 
 /* Inverse of gsi_reg_init() */
-void gsi_reg_exit(struct gsi *gsi)
+void gsi_reg_exit(struct ipa_dma *gsi)
 {
 	iounmap(gsi->virt);
 	gsi->virt = NULL;
diff --git a/drivers/net/ipa/gsi_reg.h b/drivers/net/ipa/gsi_reg.h
index cf046567f3fe..dccb699afdc7 100644
--- a/drivers/net/ipa/gsi_reg.h
+++ b/drivers/net/ipa/gsi_reg.h
@@ -12,7 +12,7 @@
 
 struct platform_device;
 
-struct gsi;
+struct ipa_dma;
 
 /**
  * DOC: GSI Registers
@@ -362,7 +362,7 @@ extern const struct regs gsi_regs_v5_0;
  * @gsi:	GSI pointer
  * @reg_id:	GSI register ID
  */
-const struct reg *gsi_reg(struct gsi *gsi, enum gsi_reg_id reg_id);
+const struct reg *gsi_reg(struct ipa_dma *gsi, enum gsi_reg_id reg_id);
 
 /**
  * gsi_reg_init() - Perform GSI register initialization
@@ -372,12 +372,12 @@ const struct reg *gsi_reg(struct gsi *gsi, enum gsi_reg_id reg_id);
  * Initialize GSI registers, including looking up and I/O mapping
  * the "gsi" memory space.
  */
-int gsi_reg_init(struct gsi *gsi, struct platform_device *pdev);
+int gsi_reg_init(struct ipa_dma *gsi, struct platform_device *pdev);
 
 /**
  * gsi_reg_exit() - Inverse of gsi_reg_init()
  * @gsi:	GSI pointer
  */
-void gsi_reg_exit(struct gsi *gsi);
+void gsi_reg_exit(struct ipa_dma *gsi);
 
 #endif	/* _GSI_REG_H_ */
diff --git a/drivers/net/ipa/ipa.h b/drivers/net/ipa/ipa.h
index 2cdba687dcb1..f65ca52dbb89 100644
--- a/drivers/net/ipa/ipa.h
+++ b/drivers/net/ipa/ipa.h
@@ -9,7 +9,7 @@
 #include <linux/notifier.h>
 #include <linux/types.h>
 
-#include "gsi.h"
+#include "ipa_dma.h"
 #include "ipa_endpoint.h"
 #include "ipa_mem.h"
 #include "ipa_qmi.h"
@@ -23,7 +23,7 @@ struct ipa_smp2p;
 
 /**
  * struct ipa - IPA information
- * @gsi:		Embedded GSI structure
+ * @dma_subsys:		Embedded DMA subsystem structure
  * @version:		IPA hardware version
  * @dev:		IPA device pointer
  * @completion:		Used to signal pipeline clear transfer complete
@@ -110,7 +110,7 @@ struct ipa_smp2p;
  * @qmi:		QMI information
  */
 struct ipa {
-	struct gsi gsi;
+	struct ipa_dma dma_subsys;
 	enum ipa_version version;
 	struct device *dev;
 	struct completion completion;
diff --git a/drivers/net/ipa/ipa_cmd.c b/drivers/net/ipa/ipa_cmd.c
index 984311a9a5f2..920676953acf 100644
--- a/drivers/net/ipa/ipa_cmd.c
+++ b/drivers/net/ipa/ipa_cmd.c
@@ -10,8 +10,8 @@
 #include <linux/dma-direction.h>
 #include <linux/types.h>
 
-#include "gsi.h"
-#include "gsi_trans.h"
+#include "ipa_dma.h"
+#include "ipa_trans.h"
 #include "ipa.h"
 #include "ipa_cmd.h"
 #include "ipa_endpoint.h"
@@ -33,7 +33,7 @@
  * immediate command's opcode.  The payload for a command resides in AP
  * memory and is described by a single scatterlist entry in its transaction.
  * Commands do not require a transaction completion callback, and are
- * always issued using gsi_trans_commit_wait().
+ * always issued using ipa_trans_commit_wait().
  */
 
 /* Some commands can wait until indicated pipeline stages are clear */
@@ -323,47 +323,47 @@ static bool ipa_cmd_register_write_valid(struct ipa *ipa)
 	return true;
 }
 
-int ipa_cmd_pool_init(struct gsi_channel *channel, u32 tre_max)
+int ipa_cmd_pool_init(struct ipa_channel *channel, u32 tre_max)
 {
-	struct gsi_trans_info *trans_info = &channel->trans_info;
-	struct device *dev = channel->gsi->dev;
+	struct ipa_trans_info *trans_info = &channel->trans_info;
+	struct device *dev = channel->dma_subsys->dev;
 
 	/* Command payloads are allocated one at a time, but a single
 	 * transaction can require up to the maximum supported by the
 	 * channel; treat them as if they were allocated all at once.
 	 */
-	return gsi_trans_pool_init_dma(dev, &trans_info->cmd_pool,
+	return ipa_trans_pool_init_dma(dev, &trans_info->cmd_pool,
 				       sizeof(union ipa_cmd_payload),
 				       tre_max, channel->trans_tre_max);
 }
 
-void ipa_cmd_pool_exit(struct gsi_channel *channel)
+void ipa_cmd_pool_exit(struct ipa_channel *channel)
 {
-	struct gsi_trans_info *trans_info = &channel->trans_info;
-	struct device *dev = channel->gsi->dev;
+	struct ipa_trans_info *trans_info = &channel->trans_info;
+	struct device *dev = channel->dma_subsys->dev;
 
-	gsi_trans_pool_exit_dma(dev, &trans_info->cmd_pool);
+	ipa_trans_pool_exit_dma(dev, &trans_info->cmd_pool);
 }
 
 static union ipa_cmd_payload *
 ipa_cmd_payload_alloc(struct ipa *ipa, dma_addr_t *addr)
 {
-	struct gsi_trans_info *trans_info;
+	struct ipa_trans_info *trans_info;
 	struct ipa_endpoint *endpoint;
 
 	endpoint = ipa->name_map[IPA_ENDPOINT_AP_COMMAND_TX];
-	trans_info = &ipa->gsi.channel[endpoint->channel_id].trans_info;
+	trans_info = &ipa->dma_subsys.channel[endpoint->channel_id].trans_info;
 
-	return gsi_trans_pool_alloc_dma(&trans_info->cmd_pool, addr);
+	return ipa_trans_pool_alloc_dma(&trans_info->cmd_pool, addr);
 }
 
 /* If hash_size is 0, hash_offset and hash_addr ignored. */
-void ipa_cmd_table_init_add(struct gsi_trans *trans,
+void ipa_cmd_table_init_add(struct ipa_trans *trans,
 			    enum ipa_cmd_opcode opcode, u16 size, u32 offset,
 			    dma_addr_t addr, u16 hash_size, u32 hash_offset,
 			    dma_addr_t hash_addr)
 {
-	struct ipa *ipa = container_of(trans->gsi, struct ipa, gsi);
+	struct ipa *ipa = container_of(trans->dma_subsys, struct ipa, dma_subsys);
 	struct ipa_cmd_hw_ip_fltrt_init *payload;
 	union ipa_cmd_payload *cmd_payload;
 	dma_addr_t payload_addr;
@@ -393,15 +393,15 @@ void ipa_cmd_table_init_add(struct gsi_trans *trans,
 	payload->flags = cpu_to_le64(val);
 	payload->nhash_rules_addr = cpu_to_le64(addr);
 
-	gsi_trans_cmd_add(trans, payload, sizeof(*payload), payload_addr,
+	ipa_trans_cmd_add(trans, payload, sizeof(*payload), payload_addr,
 			  opcode);
 }
 
 /* Initialize header space in IPA-local memory */
-void ipa_cmd_hdr_init_local_add(struct gsi_trans *trans, u32 offset, u16 size,
+void ipa_cmd_hdr_init_local_add(struct ipa_trans *trans, u32 offset, u16 size,
 				dma_addr_t addr)
 {
-	struct ipa *ipa = container_of(trans->gsi, struct ipa, gsi);
+	struct ipa *ipa = container_of(trans->dma_subsys, struct ipa, dma_subsys);
 	enum ipa_cmd_opcode opcode = IPA_CMD_HDR_INIT_LOCAL;
 	struct ipa_cmd_hw_hdr_init_local *payload;
 	union ipa_cmd_payload *cmd_payload;
@@ -423,14 +423,14 @@ void ipa_cmd_hdr_init_local_add(struct gsi_trans *trans, u32 offset, u16 size,
 	flags |= u32_encode_bits(offset, HDR_INIT_LOCAL_FLAGS_HDR_ADDR_FMASK);
 	payload->flags = cpu_to_le32(flags);
 
-	gsi_trans_cmd_add(trans, payload, sizeof(*payload), payload_addr,
+	ipa_trans_cmd_add(trans, payload, sizeof(*payload), payload_addr,
 			  opcode);
 }
 
-void ipa_cmd_register_write_add(struct gsi_trans *trans, u32 offset, u32 value,
+void ipa_cmd_register_write_add(struct ipa_trans *trans, u32 offset, u32 value,
 				u32 mask, bool clear_full)
 {
-	struct ipa *ipa = container_of(trans->gsi, struct ipa, gsi);
+	struct ipa *ipa = container_of(trans->dma_subsys, struct ipa, dma_subsys);
 	struct ipa_cmd_register_write *payload;
 	union ipa_cmd_payload *cmd_payload;
 	u32 opcode = IPA_CMD_REGISTER_WRITE;
@@ -480,14 +480,14 @@ void ipa_cmd_register_write_add(struct gsi_trans *trans, u32 offset, u32 value,
 	payload->value_mask = cpu_to_le32(mask);
 	payload->clear_options = cpu_to_le32(options);
 
-	gsi_trans_cmd_add(trans, payload, sizeof(*payload), payload_addr,
+	ipa_trans_cmd_add(trans, payload, sizeof(*payload), payload_addr,
 			  opcode);
 }
 
 /* Skip IP packet processing on the next data transfer on a TX channel */
-static void ipa_cmd_ip_packet_init_add(struct gsi_trans *trans, u8 endpoint_id)
+static void ipa_cmd_ip_packet_init_add(struct ipa_trans *trans, u8 endpoint_id)
 {
-	struct ipa *ipa = container_of(trans->gsi, struct ipa, gsi);
+	struct ipa *ipa = container_of(trans->dma_subsys, struct ipa, dma_subsys);
 	enum ipa_cmd_opcode opcode = IPA_CMD_IP_PACKET_INIT;
 	struct ipa_cmd_ip_packet_init *payload;
 	union ipa_cmd_payload *cmd_payload;
@@ -504,15 +504,15 @@ static void ipa_cmd_ip_packet_init_add(struct gsi_trans *trans, u8 endpoint_id)
 		payload->dest_endpoint = endpoint_id;
 	}
 
-	gsi_trans_cmd_add(trans, payload, sizeof(*payload), payload_addr,
+	ipa_trans_cmd_add(trans, payload, sizeof(*payload), payload_addr,
 			  opcode);
 }
 
 /* Use a DMA command to read or write a block of IPA-resident memory */
-void ipa_cmd_dma_shared_mem_add(struct gsi_trans *trans, u32 offset, u16 size,
+void ipa_cmd_dma_shared_mem_add(struct ipa_trans *trans, u32 offset, u16 size,
 				dma_addr_t addr, bool toward_ipa)
 {
-	struct ipa *ipa = container_of(trans->gsi, struct ipa, gsi);
+	struct ipa *ipa = container_of(trans->dma_subsys, struct ipa, dma_subsys);
 	enum ipa_cmd_opcode opcode = IPA_CMD_DMA_SHARED_MEM;
 	struct ipa_cmd_hw_dma_mem_mem *payload;
 	union ipa_cmd_payload *cmd_payload;
@@ -546,13 +546,13 @@ void ipa_cmd_dma_shared_mem_add(struct gsi_trans *trans, u32 offset, u16 size,
 	payload->flags = cpu_to_le16(flags);
 	payload->system_addr = cpu_to_le64(addr);
 
-	gsi_trans_cmd_add(trans, payload, sizeof(*payload), payload_addr,
+	ipa_trans_cmd_add(trans, payload, sizeof(*payload), payload_addr,
 			  opcode);
 }
 
-static void ipa_cmd_ip_tag_status_add(struct gsi_trans *trans)
+static void ipa_cmd_ip_tag_status_add(struct ipa_trans *trans)
 {
-	struct ipa *ipa = container_of(trans->gsi, struct ipa, gsi);
+	struct ipa *ipa = container_of(trans->dma_subsys, struct ipa, dma_subsys);
 	enum ipa_cmd_opcode opcode = IPA_CMD_IP_PACKET_TAG_STATUS;
 	struct ipa_cmd_ip_packet_tag_status *payload;
 	union ipa_cmd_payload *cmd_payload;
@@ -563,14 +563,14 @@ static void ipa_cmd_ip_tag_status_add(struct gsi_trans *trans)
 
 	payload->tag = le64_encode_bits(0, IP_PACKET_TAG_STATUS_TAG_FMASK);
 
-	gsi_trans_cmd_add(trans, payload, sizeof(*payload), payload_addr,
+	ipa_trans_cmd_add(trans, payload, sizeof(*payload), payload_addr,
 			  opcode);
 }
 
 /* Issue a small command TX data transfer */
-static void ipa_cmd_transfer_add(struct gsi_trans *trans)
+static void ipa_cmd_transfer_add(struct ipa_trans *trans)
 {
-	struct ipa *ipa = container_of(trans->gsi, struct ipa, gsi);
+	struct ipa *ipa = container_of(trans->dma_subsys, struct ipa, dma_subsys);
 	enum ipa_cmd_opcode opcode = IPA_CMD_NONE;
 	union ipa_cmd_payload *payload;
 	dma_addr_t payload_addr;
@@ -578,14 +578,14 @@ static void ipa_cmd_transfer_add(struct gsi_trans *trans)
 	/* Just transfer a zero-filled payload structure */
 	payload = ipa_cmd_payload_alloc(ipa, &payload_addr);
 
-	gsi_trans_cmd_add(trans, payload, sizeof(*payload), payload_addr,
+	ipa_trans_cmd_add(trans, payload, sizeof(*payload), payload_addr,
 			  opcode);
 }
 
 /* Add immediate commands to a transaction to clear the hardware pipeline */
-void ipa_cmd_pipeline_clear_add(struct gsi_trans *trans)
+void ipa_cmd_pipeline_clear_add(struct ipa_trans *trans)
 {
-	struct ipa *ipa = container_of(trans->gsi, struct ipa, gsi);
+	struct ipa *ipa = container_of(trans->dma_subsys, struct ipa, dma_subsys);
 	struct ipa_endpoint *endpoint;
 
 	/* This will complete when the transfer is received */
@@ -620,7 +620,7 @@ void ipa_cmd_pipeline_clear_wait(struct ipa *ipa)
 }
 
 /* Allocate a transaction for the command TX endpoint */
-struct gsi_trans *ipa_cmd_trans_alloc(struct ipa *ipa, u32 tre_count)
+struct ipa_trans *ipa_cmd_trans_alloc(struct ipa *ipa, u32 tre_count)
 {
 	struct ipa_endpoint *endpoint;
 
@@ -629,7 +629,7 @@ struct gsi_trans *ipa_cmd_trans_alloc(struct ipa *ipa, u32 tre_count)
 
 	endpoint = ipa->name_map[IPA_ENDPOINT_AP_COMMAND_TX];
 
-	return gsi_channel_trans_alloc(&ipa->gsi, endpoint->channel_id,
+	return ipa_channel_trans_alloc(&ipa->dma_subsys, endpoint->channel_id,
 				       tre_count, DMA_NONE);
 }
 
diff --git a/drivers/net/ipa/ipa_cmd.h b/drivers/net/ipa/ipa_cmd.h
index 2077fdbade99..39675129d003 100644
--- a/drivers/net/ipa/ipa_cmd.h
+++ b/drivers/net/ipa/ipa_cmd.h
@@ -8,8 +8,8 @@
 
 #include <linux/types.h>
 
-struct gsi_channel;
-struct gsi_trans;
+struct ipa_channel;
+struct ipa_trans;
 struct ipa;
 struct ipa_mem;
 
@@ -60,13 +60,13 @@ bool ipa_cmd_table_init_valid(struct ipa *ipa, const struct ipa_mem *mem,
  *
  * Return:	0 if successful, or a negative error code
  */
-int ipa_cmd_pool_init(struct gsi_channel *channel, u32 tre_count);
+int ipa_cmd_pool_init(struct ipa_channel *channel, u32 tre_count);
 
 /**
  * ipa_cmd_pool_exit() - Inverse of ipa_cmd_pool_init()
  * @channel:	AP->IPA command TX GSI channel pointer
  */
-void ipa_cmd_pool_exit(struct gsi_channel *channel);
+void ipa_cmd_pool_exit(struct ipa_channel *channel);
 
 /**
  * ipa_cmd_table_init_add() - Add table init command to a transaction
@@ -81,7 +81,7 @@ void ipa_cmd_pool_exit(struct gsi_channel *channel);
  *
  * If hash_size is 0, hash_offset and hash_addr are ignored.
  */
-void ipa_cmd_table_init_add(struct gsi_trans *trans, enum ipa_cmd_opcode opcode,
+void ipa_cmd_table_init_add(struct ipa_trans *trans, enum ipa_cmd_opcode opcode,
 			    u16 size, u32 offset, dma_addr_t addr,
 			    u16 hash_size, u32 hash_offset,
 			    dma_addr_t hash_addr);
@@ -95,7 +95,7 @@ void ipa_cmd_table_init_add(struct gsi_trans *trans, enum ipa_cmd_opcode opcode,
  *
  * Defines and fills the location in IPA memory to use for headers.
  */
-void ipa_cmd_hdr_init_local_add(struct gsi_trans *trans, u32 offset, u16 size,
+void ipa_cmd_hdr_init_local_add(struct ipa_trans *trans, u32 offset, u16 size,
 				dma_addr_t addr);
 
 /**
@@ -106,7 +106,7 @@ void ipa_cmd_hdr_init_local_add(struct gsi_trans *trans, u32 offset, u16 size,
  * @mask:	Mask of bits in register to update with bits from value
  * @clear_full: Pipeline clear option; true means full pipeline clear
  */
-void ipa_cmd_register_write_add(struct gsi_trans *trans, u32 offset, u32 value,
+void ipa_cmd_register_write_add(struct ipa_trans *trans, u32 offset, u32 value,
 				u32 mask, bool clear_full);
 
 /**
@@ -117,14 +117,14 @@ void ipa_cmd_register_write_add(struct gsi_trans *trans, u32 offset, u32 value,
  * @addr:	DMA address of buffer to be read into or written from
  * @toward_ipa:	true means write to IPA memory; false means read
  */
-void ipa_cmd_dma_shared_mem_add(struct gsi_trans *trans, u32 offset,
+void ipa_cmd_dma_shared_mem_add(struct ipa_trans *trans, u32 offset,
 				u16 size, dma_addr_t addr, bool toward_ipa);
 
 /**
  * ipa_cmd_pipeline_clear_add() - Add pipeline clear commands to a transaction
  * @trans:	GSI transaction
  */
-void ipa_cmd_pipeline_clear_add(struct gsi_trans *trans);
+void ipa_cmd_pipeline_clear_add(struct ipa_trans *trans);
 
 /**
  * ipa_cmd_pipeline_clear_count() - # commands required to clear pipeline
@@ -148,7 +148,7 @@ void ipa_cmd_pipeline_clear_wait(struct ipa *ipa);
  * Return:	A GSI transaction structure, or a null pointer if all
  *		available transactions are in use
  */
-struct gsi_trans *ipa_cmd_trans_alloc(struct ipa *ipa, u32 tre_count);
+struct ipa_trans *ipa_cmd_trans_alloc(struct ipa *ipa, u32 tre_count);
 
 /**
  * ipa_cmd_init() - Initialize IPA immediate commands
diff --git a/drivers/net/ipa/gsi.h b/drivers/net/ipa/ipa_dma.h
similarity index 53%
rename from drivers/net/ipa/gsi.h
rename to drivers/net/ipa/ipa_dma.h
index 9d8e05d950e3..9772dcaad38d 100644
--- a/drivers/net/ipa/gsi.h
+++ b/drivers/net/ipa/ipa_dma.h
@@ -3,8 +3,8 @@
 /* Copyright (c) 2015-2018, The Linux Foundation. All rights reserved.
  * Copyright (C) 2018-2024 Linaro Ltd.
  */
-#ifndef _GSI_H_
-#define _GSI_H_
+#ifndef _IPA_DMA_H_
+#define _IPA_DMA_H_
 
 #include <linux/completion.h>
 #include <linux/mutex.h>
@@ -16,15 +16,17 @@
 /* Maximum number of channels and event rings supported by the driver */
 #define GSI_CHANNEL_COUNT_MAX	28
 #define GSI_EVT_RING_COUNT_MAX	28
+#define BAM_CHANNEL_COUNT_MAX	20
 
 /* Maximum TLV FIFO size for a channel; 64 here is arbitrary (and high) */
 #define GSI_TLV_MAX		64
 
 struct device;
 struct platform_device;
+struct dma_chan;
 
-struct gsi;
-struct gsi_trans;
+struct ipa_dma;
+struct ipa_trans;
 struct ipa_gsi_endpoint_data;
 
 struct gsi_ring {
@@ -59,7 +61,7 @@ struct gsi_ring {
  * The result of a pool allocation of multiple elements is always
  * contiguous.
  */
-struct gsi_trans_pool {
+struct ipa_trans_pool {
 	void *base;			/* base address of element pool */
 	u32 count;			/* # elements in the pool */
 	u32 free;			/* next free element in pool (modulo) */
@@ -68,7 +70,7 @@ struct gsi_trans_pool {
 	dma_addr_t addr;		/* DMA address if DMA pool (or 0) */
 };
 
-struct gsi_trans_info {
+struct ipa_trans_info {
 	atomic_t tre_avail;		/* TREs available for allocation */
 
 	u16 free_id;			/* first free trans in array */
@@ -77,11 +79,11 @@ struct gsi_trans_info {
 	u16 pending_id;			/* first pending transaction */
 	u16 completed_id;		/* first completed transaction */
 	u16 polled_id;			/* first polled transaction */
-	struct gsi_trans *trans;	/* transaction array */
-	struct gsi_trans **map;		/* TRE -> transaction map */
+	struct ipa_trans *trans;	/* transaction array */
+	struct ipa_trans **map;		/* TRE -> transaction map */
 
-	struct gsi_trans_pool sg_pool;	/* scatterlist pool */
-	struct gsi_trans_pool cmd_pool;	/* command payload DMA pool */
+	struct ipa_trans_pool sg_pool;	/* scatterlist pool */
+	struct ipa_trans_pool cmd_pool;	/* command payload DMA pool */
 };
 
 /* Hardware values signifying the state of a channel */
@@ -96,8 +98,8 @@ enum gsi_channel_state {
 };
 
 /* We only care about channels between IPA and AP */
-struct gsi_channel {
-	struct gsi *gsi;
+struct ipa_channel {
+	struct ipa_dma *dma_subsys;
 	bool toward_ipa;
 	bool command;			/* AP command TX channel or not */
 
@@ -108,6 +110,8 @@ struct gsi_channel {
 	struct gsi_ring tre_ring;
 	u32 evt_ring_id;
 
+	struct dma_chan *dma_chan;
+
 	/* The following counts are used only for TX endpoints */
 	u64 byte_count;			/* total # bytes transferred */
 	u64 trans_count;		/* total # transactions */
@@ -116,7 +120,7 @@ struct gsi_channel {
 	u64 compl_byte_count;		/* last reported completed byte count */
 	u64 compl_trans_count;		/* ...and completed trans count */
 
-	struct gsi_trans_info trans_info;
+	struct ipa_trans_info trans_info;
 
 	struct napi_struct napi;
 };
@@ -129,11 +133,32 @@ enum gsi_evt_ring_state {
 };
 
 struct gsi_evt_ring {
-	struct gsi_channel *channel;
+	struct ipa_channel *channel;
 	struct gsi_ring ring;
 };
 
-struct gsi {
+/* Transport operations that a DMA backend (GSI or BAM) must provide.
+ * The table itself is constant; each backend supplies a single
+ * instance, and struct ipa_dma holds a pointer to it.
+ */
+struct ipa_dma_ops {
+	int (*setup)(struct ipa_dma *dma_subsys);
+	void (*teardown)(struct ipa_dma *dma_subsys);
+	void (*exit)(struct ipa_dma *dma_subsys);
+	void (*suspend)(struct ipa_dma *dma_subsys);
+	void (*resume)(struct ipa_dma *dma_subsys);
+	u32 (*channel_tre_max)(struct ipa_dma *dma_subsys, u32 channel_id);
+	int (*channel_start)(struct ipa_dma *dma_subsys, u32 channel_id);
+	int (*channel_stop)(struct ipa_dma *dma_subsys, u32 channel_id);
+	void (*channel_reset)(struct ipa_dma *dma_subsys, u32 channel_id,
+			      bool doorbell);
+	int (*channel_suspend)(struct ipa_dma *dma_subsys, u32 channel_id);
+	int (*channel_resume)(struct ipa_dma *dma_subsys, u32 channel_id);
+	void (*channel_update)(struct ipa_channel *channel);
+	void (*trans_commit)(struct ipa_trans *trans, bool ring_db);
+};
+
+struct ipa_dma {
 	struct device *dev;		/* Same as IPA device */
 	enum ipa_version version;
 	void __iomem *virt;		/* I/O mapped registers */
@@ -149,67 +174,89 @@ struct gsi {
 	int result;			/* Negative errno (generic commands) */
 	struct completion completion;	/* Signals GSI command completion */
 	struct mutex mutex;		/* protects commands, programming */
-	struct gsi_channel channel[GSI_CHANNEL_COUNT_MAX];
+
+	const struct ipa_dma_ops *ops;	/* Transport operations */
+
+	struct ipa_channel channel[GSI_CHANNEL_COUNT_MAX];
 	struct gsi_evt_ring evt_ring[GSI_EVT_RING_COUNT_MAX];
 	struct net_device *dummy_dev;	/* needed for NAPI */
+
+	/* BAM channels may not deliver their completion interrupt; poll */
+	struct delayed_work poll_work;
 };
 
 /**
- * gsi_setup() - Set up the GSI subsystem
- * @gsi:	Address of GSI structure embedded in an IPA structure
+ * ipa_dma_setup() - Set up the DMA subsystem
+ * @dma_subsys:	Address of ipa_dma structure embedded in an IPA structure
  *
  * Return:	0 if successful, or a negative error code
  *
- * Performs initialization that must wait until the GSI hardware is
+ * Performs initialization that must wait until the GSI/BAM hardware is
  * ready (including firmware loaded).
  */
-int gsi_setup(struct gsi *gsi);
+static inline int ipa_dma_setup(struct ipa_dma *dma_subsys)
+{
+	return dma_subsys->ops->setup(dma_subsys);
+}
 
 /**
- * gsi_teardown() - Tear down GSI subsystem
- * @gsi:	GSI address previously passed to a successful gsi_setup() call
+ * ipa_dma_teardown() - Tear down DMA subsystem
+ * @dma_subsys:	ipa_dma address previously passed to a successful
+ *		ipa_dma_setup() call
  */
-void gsi_teardown(struct gsi *gsi);
+static inline void ipa_dma_teardown(struct ipa_dma *dma_subsys)
+{
+	dma_subsys->ops->teardown(dma_subsys);
+}
 
 /**
- * gsi_channel_tre_max() - Channel maximum number of in-flight TREs
- * @gsi:	GSI pointer
+ * ipa_channel_tre_max() - Channel maximum number of in-flight TREs
+ * @dma_subsys:	Pointer to ipa_dma structure
  * @channel_id:	Channel whose limit is to be returned
  *
  * Return:	 The maximum number of TREs outstanding on the channel
  */
-u32 gsi_channel_tre_max(struct gsi *gsi, u32 channel_id);
+static inline u32 ipa_channel_tre_max(struct ipa_dma *dma_subsys, u32 channel_id)
+{
+	return dma_subsys->ops->channel_tre_max(dma_subsys, channel_id);
+}
 
 /**
- * gsi_channel_start() - Start an allocated GSI channel
- * @gsi:	GSI pointer
+ * ipa_channel_start() - Start an allocated DMA channel
+ * @dma_subsys:	Pointer to ipa_dma structure
  * @channel_id:	Channel to start
  *
  * Return:	0 if successful, or a negative error code
  */
-int gsi_channel_start(struct gsi *gsi, u32 channel_id);
+static inline int ipa_channel_start(struct ipa_dma *dma_subsys, u32 channel_id)
+{
+	return dma_subsys->ops->channel_start(dma_subsys, channel_id);
+}
 
 /**
- * gsi_channel_stop() - Stop a started GSI channel
- * @gsi:	GSI pointer returned by gsi_setup()
+ * ipa_channel_stop() - Stop a started DMA channel
+ * @dma_subsys:	Pointer to ipa_dma structure returned by ipa_dma_setup()
  * @channel_id:	Channel to stop
  *
  * Return:	0 if successful, or a negative error code
  */
-int gsi_channel_stop(struct gsi *gsi, u32 channel_id);
+static inline int ipa_channel_stop(struct ipa_dma *dma_subsys, u32 channel_id)
+{
+	return dma_subsys->ops->channel_stop(dma_subsys, channel_id);
+}
 
 /**
  * gsi_modem_channel_flow_control() - Set channel flow control state (IPA v4.2+)
- * @gsi:	GSI pointer returned by gsi_setup()
+ * @dma_subsys:	Pointer to ipa_dma structure returned by ipa_dma_setup()
  * @channel_id:	Modem TX channel to control
  * @enable:	Whether to enable flow control (i.e., prevent flow)
  */
-void gsi_modem_channel_flow_control(struct gsi *gsi, u32 channel_id,
+void gsi_modem_channel_flow_control(struct ipa_dma *dma_subsys, u32 channel_id,
 				    bool enable);
 
 /**
- * gsi_channel_reset() - Reset an allocated GSI channel
- * @gsi:	GSI pointer
+ * ipa_channel_reset() - Reset an allocated DMA channel
+ * @dma_subsys:	Pointer to ipa_dma structure
  * @channel_id:	Channel to be reset
  * @doorbell:	Whether to (possibly) enable the doorbell engine
  *
@@ -219,41 +266,59 @@ void gsi_modem_channel_flow_control(struct gsi *gsi, u32 channel_id,
  * GSI hardware relinquishes ownership of all pending receive buffer
  * transactions and they will complete with their cancelled flag set.
  */
-void gsi_channel_reset(struct gsi *gsi, u32 channel_id, bool doorbell);
+static inline void ipa_channel_reset(struct ipa_dma *dma_subsys, u32 channel_id,
+				     bool doorbell)
+{
+	dma_subsys->ops->channel_reset(dma_subsys, channel_id, doorbell);
+}
 
 /**
- * gsi_suspend() - Prepare the GSI subsystem for suspend
- * @gsi:	GSI pointer
+ * ipa_dma_suspend() - Prepare the DMA subsystem for suspend
+ * @dma_subsys:	Pointer to ipa_dma structure
  */
-void gsi_suspend(struct gsi *gsi);
+static inline void ipa_dma_suspend(struct ipa_dma *dma_subsys)
+{
+	dma_subsys->ops->suspend(dma_subsys);
+}
 
 /**
- * gsi_resume() - Resume the GSI subsystem following suspend
- * @gsi:	GSI pointer
+ * ipa_dma_resume() - Resume the DMA subsystem following suspend
+ * @dma_subsys:	Pointer to ipa_dma structure
  */
-void gsi_resume(struct gsi *gsi);
+static inline void ipa_dma_resume(struct ipa_dma *dma_subsys)
+{
+	dma_subsys->ops->resume(dma_subsys);
+}
 
 /**
- * gsi_channel_suspend() - Suspend a GSI channel
- * @gsi:	GSI pointer
+ * ipa_channel_suspend() - Suspend a DMA channel
+ * @dma_subsys:	Pointer to ipa_dma structure
  * @channel_id:	Channel to suspend
  *
  * For IPA v4.0+, suspend is implemented by stopping the channel.
  */
-int gsi_channel_suspend(struct gsi *gsi, u32 channel_id);
+static inline int ipa_channel_suspend(struct ipa_dma *dma_subsys,
+				      u32 channel_id)
+{
+	return dma_subsys->ops->channel_suspend(dma_subsys, channel_id);
+}
 
 /**
- * gsi_channel_resume() - Resume a suspended GSI channel
- * @gsi:	GSI pointer
+ * ipa_channel_resume() - Resume a suspended DMA channel
+ * @dma_subsys:	Pointer to ipa_dma structure
  * @channel_id:	Channel to resume
  *
  * For IPA v4.0+, the stopped channel is started again.
  */
-int gsi_channel_resume(struct gsi *gsi, u32 channel_id);
+static inline int ipa_channel_resume(struct ipa_dma *dma_subsys,
+				     u32 channel_id)
+{
+	return dma_subsys->ops->channel_resume(dma_subsys, channel_id);
+}
 
 /**
  * gsi_init() - Initialize the GSI subsystem
- * @gsi:	Address of GSI structure embedded in an IPA structure
+ * @dma_subsys:	Address of ipa_dma structure embedded in an IPA structure
  * @pdev:	IPA platform device
  * @version:	IPA hardware version (implies GSI version)
  * @count:	Number of entries in the configuration data array
@@ -264,14 +329,36 @@ int gsi_channel_resume(struct gsi *gsi, u32 channel_id);
  * Early stage initialization of the GSI subsystem, performing tasks
  * that can be done before the GSI hardware is ready to use.
  */
-int gsi_init(struct gsi *gsi, struct platform_device *pdev,
+int gsi_init(struct ipa_dma *dma_subsys, struct platform_device *pdev,
+	     enum ipa_version version, u32 count,
+	     const struct ipa_gsi_endpoint_data *data);
+
+/**
+ * bam_init() - Initialize the BAM subsystem
+ * @dma_subsys:	Address of ipa_dma structure embedded in an IPA structure
+ * @pdev:	IPA platform device
+ * @version:	IPA hardware version (implies BAM version)
+ * @count:	Number of entries in the configuration data array
+ * @data:	Endpoint and channel configuration data
+ *
+ * Return:	0 if successful, or a negative error code
+ *
+ * Early stage initialization of the BAM subsystem, performing tasks
+ * that can be done before the BAM hardware is ready to use.
+ */
+int bam_init(struct ipa_dma *dma_subsys, struct platform_device *pdev,
 	     enum ipa_version version, u32 count,
 	     const struct ipa_gsi_endpoint_data *data);
 
 /**
- * gsi_exit() - Exit the GSI subsystem
- * @gsi:	GSI address previously passed to a successful gsi_init() call
+ * ipa_dma_exit() - Exit the DMA subsystem
+ * @dma_subsys:	ipa_dma address previously passed to a successful gsi_init()
+ *		or bam_init() call
  */
-void gsi_exit(struct gsi *gsi);
+static inline void ipa_dma_exit(struct ipa_dma *dma_subsys)
+{
+	if (dma_subsys)
+		dma_subsys->ops->exit(dma_subsys);
+}
 
-#endif /* _GSI_H_ */
+#endif /* _IPA_DMA_H_ */
diff --git a/drivers/net/ipa/gsi_private.h b/drivers/net/ipa/ipa_dma_private.h
similarity index 60%
rename from drivers/net/ipa/gsi_private.h
rename to drivers/net/ipa/ipa_dma_private.h
index 968ab1e596e8..368652337411 100644
--- a/drivers/net/ipa/gsi_private.h
+++ b/drivers/net/ipa/ipa_dma_private.h
@@ -3,39 +3,42 @@
 /* Copyright (c) 2015-2018, The Linux Foundation. All rights reserved.
  * Copyright (C) 2018-2024 Linaro Ltd.
  */
-#ifndef _GSI_PRIVATE_H_
-#define _GSI_PRIVATE_H_
+#ifndef _IPA_DMA_PRIVATE_H_
+#define _IPA_DMA_PRIVATE_H_
 
-/* === Only "gsi.c" and "gsi_trans.c" should include this file === */
+/* === Only "gsi.c" and "ipa_trans.c" should include this file === */
 
 #include <linux/types.h>
 
-struct gsi;
-struct gsi_channel;
+struct ipa_dma;
+struct ipa_channel;
 struct gsi_ring;
-struct gsi_trans;
+struct ipa_trans;
 
 #define GSI_RING_ELEMENT_SIZE	16	/* bytes; must be a power of 2 */
 
+/* GSI-specific transaction commit, dispatched by ipa_trans_commit() */
+void gsi_trans_commit(struct ipa_trans *trans, bool ring_db);
+
 /**
- * gsi_trans_move_complete() - Mark a GSI transaction completed
+ * ipa_trans_move_complete() - Mark a GSI transaction completed
  * @trans:	Transaction whose state is to be updated
  */
-void gsi_trans_move_complete(struct gsi_trans *trans);
+void ipa_trans_move_complete(struct ipa_trans *trans);
 
 /**
- * gsi_trans_move_polled() - Mark a transaction polled
+ * ipa_trans_move_polled() - Mark a transaction polled
  * @trans:	Transaction whose state is to be updated
  */
-void gsi_trans_move_polled(struct gsi_trans *trans);
+void ipa_trans_move_polled(struct ipa_trans *trans);
 
 /**
- * gsi_trans_complete() - Complete a GSI transaction
+ * ipa_trans_complete() - Complete a GSI transaction
  * @trans:	Transaction to complete
  *
  * Marks a transaction complete (including freeing it).
  */
-void gsi_trans_complete(struct gsi_trans *trans);
+void ipa_trans_complete(struct ipa_trans *trans);
 
 /**
  * gsi_channel_trans_mapped() - Return a transaction mapped to a TRE index
@@ -44,19 +47,19 @@ void gsi_trans_complete(struct gsi_trans *trans);
  *
  * Return:	The GSI transaction pointer associated with the TRE index
  */
-struct gsi_trans *gsi_channel_trans_mapped(struct gsi_channel *channel,
+struct ipa_trans *gsi_channel_trans_mapped(struct ipa_channel *channel,
 					   u32 index);
 
 /**
- * gsi_channel_trans_complete() - Return a channel's next completed transaction
+ * ipa_channel_trans_complete() - Return a channel's next completed transaction
  * @channel:	Channel whose next transaction is to be returned
  *
  * Return:	The next completed transaction, or NULL if nothing new
  */
-struct gsi_trans *gsi_channel_trans_complete(struct gsi_channel *channel);
+struct ipa_trans *ipa_channel_trans_complete(struct ipa_channel *channel);
 
 /**
- * gsi_channel_trans_cancel_pending() - Cancel pending transactions
+ * ipa_channel_trans_cancel_pending() - Cancel pending transactions
  * @channel:	Channel whose pending transactions should be cancelled
  *
  * Cancel all pending transactions on a channel.  These are transactions
@@ -67,10 +70,10 @@ struct gsi_trans *gsi_channel_trans_complete(struct gsi_channel *channel);
  * NOTE:  Transactions already complete at the time of this call are
  *	  unaffected.
  */
-void gsi_channel_trans_cancel_pending(struct gsi_channel *channel);
+void ipa_channel_trans_cancel_pending(struct ipa_channel *channel);
 
 /**
- * gsi_channel_trans_init() - Initialize a channel's GSI transaction info
+ * ipa_channel_trans_init() - Initialize a channel's GSI transaction info
  * @gsi:	GSI pointer
  * @channel_id:	Channel number
  *
@@ -78,13 +81,13 @@ void gsi_channel_trans_cancel_pending(struct gsi_channel *channel);
  *
  * Creates and sets up information for managing transactions on a channel
  */
-int gsi_channel_trans_init(struct gsi *gsi, u32 channel_id);
+int ipa_channel_trans_init(struct ipa_dma *gsi, u32 channel_id);
 
 /**
- * gsi_channel_trans_exit() - Inverse of gsi_channel_trans_init()
+ * ipa_channel_trans_exit() - Inverse of ipa_channel_trans_init()
  * @channel:	Channel whose transaction information is to be cleaned up
  */
-void gsi_channel_trans_exit(struct gsi_channel *channel);
+void ipa_channel_trans_exit(struct ipa_channel *channel);
 
 /**
  * gsi_channel_doorbell() - Ring a channel's doorbell
@@ -93,15 +96,7 @@ void gsi_channel_trans_exit(struct gsi_channel *channel);
  * Rings a channel's doorbell to inform the GSI hardware that new
  * transactions (TREs, really) are available for it to process.
  */
-void gsi_channel_doorbell(struct gsi_channel *channel);
-
-/* gsi_channel_update() - Update knowledge of channel hardware state
- * @channel:	Channel to be updated
- *
- * Consult hardware, change the state of any newly-completed transactions
- * on a channel.
- */
-void gsi_channel_update(struct gsi_channel *channel);
+void gsi_channel_doorbell(struct ipa_channel *channel);
 
 /**
  * gsi_ring_virt() - Return virtual address for a ring entry
@@ -117,7 +112,7 @@ void *gsi_ring_virt(struct gsi_ring *ring, u32 index);
  * Report that a TX transaction has been committed.  It updates some
  * statistics used to manage transmit rates.
  */
-void gsi_trans_tx_committed(struct gsi_trans *trans);
+void gsi_trans_tx_committed(struct ipa_trans *trans);
 
 /**
  * gsi_trans_tx_queued() - Report a queued TX channel transaction
@@ -126,6 +121,15 @@ void gsi_trans_tx_committed(struct gsi_trans *trans);
  * Report to the network stack that a TX transaction is being supplied
  * to the hardware.
  */
-void gsi_trans_tx_queued(struct gsi_trans *trans);
+void gsi_trans_tx_queued(struct ipa_trans *trans);
+
+/**
+ * gsi_trans_tx_completed() - Report completed TX transactions
+ * @trans:	TX channel transaction that has completed
+ *
+ * Report to the network stack that a TX transaction has completed,
+ * used to manage transmit rates.
+ */
+void gsi_trans_tx_completed(struct ipa_trans *trans);
 
-#endif /* _GSI_PRIVATE_H_ */
+#endif /* _IPA_DMA_PRIVATE_H_ */
diff --git a/drivers/net/ipa/ipa_endpoint.c b/drivers/net/ipa/ipa_endpoint.c
index 0bd9b9fbbf56..09cfe169c199 100644
--- a/drivers/net/ipa/ipa_endpoint.c
+++ b/drivers/net/ipa/ipa_endpoint.c
@@ -11,8 +11,8 @@
 #include <linux/if_rmnet.h>
 #include <linux/types.h>
 
-#include "gsi.h"
-#include "gsi_trans.h"
+#include "ipa_dma.h"
+#include "ipa_trans.h"
 #include "ipa.h"
 #include "ipa_cmd.h"
 #include "ipa_data.h"
@@ -430,16 +430,16 @@ static u32 ipa_endpoint_max(struct ipa *ipa, u32 count,
 }
 
 /* Allocate a transaction to use on a non-command endpoint */
-static struct gsi_trans *ipa_endpoint_trans_alloc(struct ipa_endpoint *endpoint,
+static struct ipa_trans *ipa_endpoint_trans_alloc(struct ipa_endpoint *endpoint,
 						  u32 tre_count)
 {
-	struct gsi *gsi = &endpoint->ipa->gsi;
+	struct ipa_dma *gsi = &endpoint->ipa->dma_subsys;
 	u32 channel_id = endpoint->channel_id;
 	enum dma_data_direction direction;
 
 	direction = endpoint->toward_ipa ? DMA_TO_DEVICE : DMA_FROM_DEVICE;
 
-	return gsi_channel_trans_alloc(gsi, channel_id, tre_count, direction);
+	return ipa_channel_trans_alloc(gsi, channel_id, tre_count, direction);
 }
 
 /* suspend_delay represents suspend for RX, delay for TX endpoints.
@@ -590,7 +590,7 @@ void ipa_endpoint_modem_pause_all(struct ipa *ipa, bool enable)
 		else if (ipa->version < IPA_VERSION_4_2)
 			ipa_endpoint_program_delay(endpoint, enable);
 		else
-			gsi_modem_channel_flow_control(&ipa->gsi,
+			gsi_modem_channel_flow_control(&ipa->dma_subsys,
 						       endpoint->channel_id,
 						       enable);
 	}
@@ -599,9 +599,10 @@ void ipa_endpoint_modem_pause_all(struct ipa *ipa, bool enable)
 /* Reset all modem endpoints to use the default exception endpoint */
 int ipa_endpoint_modem_exception_reset_all(struct ipa *ipa)
 {
-	struct gsi_trans *trans;
+	struct ipa_trans *trans;
 	u32 endpoint_id;
 	u32 count;
+	int ret;
 
 	/* We need one command per modem TX endpoint, plus the commands
 	 * that clear the pipeline.
@@ -636,7 +637,9 @@ int ipa_endpoint_modem_exception_reset_all(struct ipa *ipa)
 
 	ipa_cmd_pipeline_clear_add(trans);
 
-	gsi_trans_commit_wait(trans);
+	ret = ipa_trans_commit_wait(trans);
+	if (ret)
+		return ret;
 
 	ipa_cmd_pipeline_clear_wait(ipa);
 
@@ -1235,7 +1238,7 @@ static void ipa_endpoint_init_seq(struct ipa_endpoint *endpoint)
  */
 int ipa_endpoint_skb_tx(struct ipa_endpoint *endpoint, struct sk_buff *skb)
 {
-	struct gsi_trans *trans;
+	struct ipa_trans *trans;
 	u32 nr_frags;
 	int ret;
 
@@ -1254,17 +1257,17 @@ int ipa_endpoint_skb_tx(struct ipa_endpoint *endpoint, struct sk_buff *skb)
 	if (!trans)
 		return -EBUSY;
 
-	ret = gsi_trans_skb_add(trans, skb);
+	ret = ipa_trans_skb_add(trans, skb);
 	if (ret)
 		goto err_trans_free;
 	trans->data = skb;	/* transaction owns skb now */
 
-	gsi_trans_commit(trans, !netdev_xmit_more());
+	ipa_trans_commit(trans, !netdev_xmit_more());
 
 	return 0;
 
 err_trans_free:
-	gsi_trans_free(trans);
+	ipa_trans_free(trans);
 
 	return -ENOMEM;
 }
@@ -1298,7 +1301,7 @@ static void ipa_endpoint_status(struct ipa_endpoint *endpoint)
 }
 
 static int ipa_endpoint_replenish_one(struct ipa_endpoint *endpoint,
-				      struct gsi_trans *trans)
+				      struct ipa_trans *trans)
 {
 	struct page *page;
 	u32 buffer_size;
@@ -1315,7 +1318,7 @@ static int ipa_endpoint_replenish_one(struct ipa_endpoint *endpoint,
 	offset = NET_SKB_PAD;
 	len = buffer_size - offset;
 
-	ret = gsi_trans_page_add(trans, page, len, offset);
+	ret = ipa_trans_page_add(trans, page, len, offset);
 	if (ret)
 		put_page(page);
 	else
@@ -1337,7 +1340,7 @@ static int ipa_endpoint_replenish_one(struct ipa_endpoint *endpoint,
  */
 static void ipa_endpoint_replenish(struct ipa_endpoint *endpoint)
 {
-	struct gsi_trans *trans;
+	struct ipa_trans *trans;
 
 	if (!test_bit(IPA_REPLENISH_ENABLED, endpoint->replenish_flags))
 		return;
@@ -1355,7 +1358,7 @@ static void ipa_endpoint_replenish(struct ipa_endpoint *endpoint)
 
 		/* Ring the doorbell if we've got a full batch */
 		doorbell = !(++endpoint->replenish_count % IPA_REPLENISH_BATCH);
-		gsi_trans_commit(trans, doorbell);
+		ipa_trans_commit(trans, doorbell);
 	}
 
 	clear_bit(IPA_REPLENISH_ACTIVE, endpoint->replenish_flags);
@@ -1363,7 +1366,7 @@ static void ipa_endpoint_replenish(struct ipa_endpoint *endpoint)
 	return;
 
 try_again_later:
-	gsi_trans_free(trans);
+	ipa_trans_free(trans);
 	clear_bit(IPA_REPLENISH_ACTIVE, endpoint->replenish_flags);
 
 	/* Whenever a receive buffer transaction completes we'll try to
@@ -1372,7 +1375,7 @@ static void ipa_endpoint_replenish(struct ipa_endpoint *endpoint)
 	 * If the hardware has no receive buffers queued, schedule work to
 	 * try replenishing again.
 	 */
-	if (gsi_channel_trans_idle(&endpoint->ipa->gsi, endpoint->channel_id))
+	if (gsi_channel_trans_idle(&endpoint->ipa->dma_subsys, endpoint->channel_id))
 		schedule_delayed_work(&endpoint->replenish_work,
 				      msecs_to_jiffies(1));
 }
@@ -1382,7 +1385,7 @@ static void ipa_endpoint_replenish_enable(struct ipa_endpoint *endpoint)
 	set_bit(IPA_REPLENISH_ENABLED, endpoint->replenish_flags);
 
 	/* Start replenishing if hardware currently has no buffers */
-	if (gsi_channel_trans_idle(&endpoint->ipa->gsi, endpoint->channel_id))
+	if (gsi_channel_trans_idle(&endpoint->ipa->dma_subsys, endpoint->channel_id))
 		ipa_endpoint_replenish(endpoint);
 }
 
@@ -1595,7 +1598,7 @@ static void ipa_endpoint_status_parse(struct ipa_endpoint *endpoint,
 }
 
 void ipa_endpoint_trans_complete(struct ipa_endpoint *endpoint,
-				 struct gsi_trans *trans)
+				 struct ipa_trans *trans)
 {
 	struct page *page;
 
@@ -1616,7 +1619,7 @@ void ipa_endpoint_trans_complete(struct ipa_endpoint *endpoint,
 }
 
 void ipa_endpoint_trans_release(struct ipa_endpoint *endpoint,
-				struct gsi_trans *trans)
+				struct ipa_trans *trans)
 {
 	if (endpoint->toward_ipa) {
 		struct ipa *ipa = endpoint->ipa;
@@ -1671,7 +1674,7 @@ static int ipa_endpoint_reset_rx_aggr(struct ipa_endpoint *endpoint)
 {
 	struct ipa *ipa = endpoint->ipa;
 	struct device *dev = ipa->dev;
-	struct gsi *gsi = &ipa->gsi;
+	struct ipa_dma *gsi = &ipa->dma_subsys;
 	bool suspended = false;
 	dma_addr_t addr;
 	u32 retries;
@@ -1697,13 +1700,13 @@ static int ipa_endpoint_reset_rx_aggr(struct ipa_endpoint *endpoint)
 	 * active.  We'll re-enable the doorbell (if appropriate) when
 	 * we reset again below.
 	 */
-	gsi_channel_reset(gsi, endpoint->channel_id, false);
+	ipa_channel_reset(gsi, endpoint->channel_id, false);
 
 	/* Make sure the channel isn't suspended */
 	suspended = ipa_endpoint_program_suspend(endpoint, false);
 
 	/* Start channel and do a 1 byte read */
-	ret = gsi_channel_start(gsi, endpoint->channel_id);
+	ret = ipa_channel_start(gsi, endpoint->channel_id);
 	if (ret)
 		goto out_suspend_again;
 
@@ -1726,7 +1729,7 @@ static int ipa_endpoint_reset_rx_aggr(struct ipa_endpoint *endpoint)
 
 	gsi_trans_read_byte_done(gsi, endpoint->channel_id);
 
-	ret = gsi_channel_stop(gsi, endpoint->channel_id);
+	ret = ipa_channel_stop(gsi, endpoint->channel_id);
 	if (ret)
 		goto out_suspend_again;
 
@@ -1735,14 +1738,14 @@ static int ipa_endpoint_reset_rx_aggr(struct ipa_endpoint *endpoint)
 	 * complete the channel reset sequence.  Finish by suspending the
 	 * channel again (if necessary).
 	 */
-	gsi_channel_reset(gsi, endpoint->channel_id, true);
+	ipa_channel_reset(gsi, endpoint->channel_id, true);
 
 	usleep_range(USEC_PER_MSEC, 2 * USEC_PER_MSEC);
 
 	goto out_suspend_again;
 
 err_endpoint_stop:
-	(void)gsi_channel_stop(gsi, endpoint->channel_id);
+	(void)ipa_channel_stop(gsi, endpoint->channel_id);
 out_suspend_again:
 	if (suspended)
 		(void)ipa_endpoint_program_suspend(endpoint, true);
@@ -1769,7 +1772,7 @@ static void ipa_endpoint_reset(struct ipa_endpoint *endpoint)
 	if (special && ipa_endpoint_aggr_active(endpoint))
 		ret = ipa_endpoint_reset_rx_aggr(endpoint);
 	else
-		gsi_channel_reset(&ipa->gsi, channel_id, true);
+		ipa_channel_reset(&ipa->dma_subsys, channel_id, true);
 
 	if (ret)
 		dev_err(ipa->dev,
@@ -1815,10 +1818,10 @@ int ipa_endpoint_enable_one(struct ipa_endpoint *endpoint)
 {
 	u32 endpoint_id = endpoint->endpoint_id;
 	struct ipa *ipa = endpoint->ipa;
-	struct gsi *gsi = &ipa->gsi;
+	struct ipa_dma *gsi = &ipa->dma_subsys;
 	int ret;
 
-	ret = gsi_channel_start(gsi, endpoint->channel_id);
+	ret = ipa_channel_start(gsi, endpoint->channel_id);
 	if (ret) {
 		dev_err(ipa->dev,
 			"error %d starting %cX channel %u for endpoint %u\n",
@@ -1841,7 +1844,7 @@ void ipa_endpoint_disable_one(struct ipa_endpoint *endpoint)
 {
 	u32 endpoint_id = endpoint->endpoint_id;
 	struct ipa *ipa = endpoint->ipa;
-	struct gsi *gsi = &ipa->gsi;
+	struct ipa_dma *gsi = &ipa->dma_subsys;
 	int ret;
 
 	if (!test_bit(endpoint_id, ipa->enabled))
@@ -1855,36 +1858,38 @@ void ipa_endpoint_disable_one(struct ipa_endpoint *endpoint)
 	}
 
 	/* Note that if stop fails, the channel's state is not well-defined */
-	ret = gsi_channel_stop(gsi, endpoint->channel_id);
+	ret = ipa_channel_stop(gsi, endpoint->channel_id);
 	if (ret)
 		dev_err(ipa->dev, "error %d attempting to stop endpoint %u\n",
 			ret, endpoint_id);
 }
 
-void ipa_endpoint_suspend_one(struct ipa_endpoint *endpoint)
+int ipa_endpoint_suspend_one(struct ipa_endpoint *endpoint)
 {
 	struct device *dev = endpoint->ipa->dev;
-	struct gsi *gsi = &endpoint->ipa->gsi;
+	struct ipa_dma *gsi = &endpoint->ipa->dma_subsys;
 	int ret;
 
 	if (!test_bit(endpoint->endpoint_id, endpoint->ipa->enabled))
-		return;
+		return 0;
 
 	if (!endpoint->toward_ipa) {
 		ipa_endpoint_replenish_disable(endpoint);
 		(void)ipa_endpoint_program_suspend(endpoint, true);
 	}
 
-	ret = gsi_channel_suspend(gsi, endpoint->channel_id);
+	ret = ipa_channel_suspend(gsi, endpoint->channel_id);
 	if (ret)
 		dev_err(dev, "error %d suspending channel %u\n", ret,
 			endpoint->channel_id);
+
+	return ret;
 }
 
 void ipa_endpoint_resume_one(struct ipa_endpoint *endpoint)
 {
 	struct device *dev = endpoint->ipa->dev;
-	struct gsi *gsi = &endpoint->ipa->gsi;
+	struct ipa_dma *gsi = &endpoint->ipa->dma_subsys;
 	int ret;
 
 	if (!test_bit(endpoint->endpoint_id, endpoint->ipa->enabled))
@@ -1893,7 +1898,7 @@ void ipa_endpoint_resume_one(struct ipa_endpoint *endpoint)
 	if (!endpoint->toward_ipa)
 		(void)ipa_endpoint_program_suspend(endpoint, false);
 
-	ret = gsi_channel_resume(gsi, endpoint->channel_id);
+	ret = ipa_channel_resume(gsi, endpoint->channel_id);
 	if (ret)
 		dev_err(dev, "error %d resuming channel %u\n", ret,
 			endpoint->channel_id);
@@ -1901,16 +1906,31 @@ void ipa_endpoint_resume_one(struct ipa_endpoint *endpoint)
 		ipa_endpoint_replenish_enable(endpoint);
 }
 
-void ipa_endpoint_suspend(struct ipa *ipa)
+int ipa_endpoint_suspend(struct ipa *ipa)
 {
+	int ret;
+
 	if (!ipa->setup_complete)
-		return;
+		return 0;
 
-	if (ipa->modem_netdev)
-		ipa_modem_suspend(ipa->modem_netdev);
+	if (ipa->modem_netdev) {
+		ret = ipa_modem_suspend(ipa->modem_netdev);
+		if (ret)
+			return ret;
+	}
 
-	ipa_endpoint_suspend_one(ipa->name_map[IPA_ENDPOINT_AP_LAN_RX]);
-	ipa_endpoint_suspend_one(ipa->name_map[IPA_ENDPOINT_AP_COMMAND_TX]);
+	/* Fail fast: once something fails to quiesce, suspending the
+	 * rest would only add delay and noise.  The caller undoes the
+	 * partial suspend and keeps the device powered.
+	 */
+	ret = ipa_endpoint_suspend_one(ipa->name_map[IPA_ENDPOINT_AP_LAN_RX]);
+	if (ret)
+		return ret;
+
+	ret = ipa_endpoint_suspend_one(
+		ipa->name_map[IPA_ENDPOINT_AP_COMMAND_TX]);
+
+	return ret;
 }
 
 void ipa_endpoint_resume(struct ipa *ipa)
@@ -1927,7 +1947,7 @@ void ipa_endpoint_resume(struct ipa *ipa)
 
 static void ipa_endpoint_setup_one(struct ipa_endpoint *endpoint)
 {
-	struct gsi *gsi = &endpoint->ipa->gsi;
+	struct ipa_dma *gsi = &endpoint->ipa->dma_subsys;
 	u32 channel_id = endpoint->channel_id;
 
 	/* Only AP endpoints get set up */
diff --git a/drivers/net/ipa/ipa_endpoint.h b/drivers/net/ipa/ipa_endpoint.h
index e7d8ae6c6f6a..446334d26c6a 100644
--- a/drivers/net/ipa/ipa_endpoint.h
+++ b/drivers/net/ipa/ipa_endpoint.h
@@ -15,7 +15,7 @@
 struct net_device;
 struct sk_buff;
 
-struct gsi_trans;
+struct ipa_trans;
 struct ipa;
 struct ipa_gsi_endpoint_data;
 
@@ -180,10 +180,10 @@ int ipa_endpoint_skb_tx(struct ipa_endpoint *endpoint, struct sk_buff *skb);
 int ipa_endpoint_enable_one(struct ipa_endpoint *endpoint);
 void ipa_endpoint_disable_one(struct ipa_endpoint *endpoint);
 
-void ipa_endpoint_suspend_one(struct ipa_endpoint *endpoint);
+int ipa_endpoint_suspend_one(struct ipa_endpoint *endpoint);
 void ipa_endpoint_resume_one(struct ipa_endpoint *endpoint);
 
-void ipa_endpoint_suspend(struct ipa *ipa);
+int ipa_endpoint_suspend(struct ipa *ipa);
 void ipa_endpoint_resume(struct ipa *ipa);
 
 void ipa_endpoint_setup(struct ipa *ipa);
@@ -200,8 +200,8 @@ int ipa_endpoint_init(struct ipa *ipa, u32 count,
 void ipa_endpoint_exit(struct ipa *ipa);
 
 void ipa_endpoint_trans_complete(struct ipa_endpoint *endpoint,
-				 struct gsi_trans *trans);
+				 struct ipa_trans *trans);
 void ipa_endpoint_trans_release(struct ipa_endpoint *endpoint,
-				struct gsi_trans *trans);
+				struct ipa_trans *trans);
 
 #endif /* _IPA_ENDPOINT_H_ */
diff --git a/drivers/net/ipa/ipa_gsi.c b/drivers/net/ipa/ipa_gsi.c
index cb654c7b5498..5f75f5e92197 100644
--- a/drivers/net/ipa/ipa_gsi.c
+++ b/drivers/net/ipa/ipa_gsi.c
@@ -6,31 +6,31 @@
 
 #include <linux/types.h>
 
-#include "gsi_trans.h"
+#include "ipa_trans.h"
 #include "ipa.h"
 #include "ipa_data.h"
 #include "ipa_endpoint.h"
 #include "ipa_gsi.h"
 #include "ipa_version.h"
 
-void ipa_gsi_trans_complete(struct gsi_trans *trans)
+void ipa_gsi_trans_complete(struct ipa_trans *trans)
 {
-	struct ipa *ipa = container_of(trans->gsi, struct ipa, gsi);
+	struct ipa *ipa = container_of(trans->dma_subsys, struct ipa, dma_subsys);
 
 	ipa_endpoint_trans_complete(ipa->channel_map[trans->channel_id], trans);
 }
 
-void ipa_gsi_trans_release(struct gsi_trans *trans)
+void ipa_gsi_trans_release(struct ipa_trans *trans)
 {
-	struct ipa *ipa = container_of(trans->gsi, struct ipa, gsi);
+	struct ipa *ipa = container_of(trans->dma_subsys, struct ipa, dma_subsys);
 
 	ipa_endpoint_trans_release(ipa->channel_map[trans->channel_id], trans);
 }
 
-void ipa_gsi_channel_tx_queued(struct gsi *gsi, u32 channel_id, u32 count,
+void ipa_gsi_channel_tx_queued(struct ipa_dma *gsi, u32 channel_id, u32 count,
 			       u32 byte_count)
 {
-	struct ipa *ipa = container_of(gsi, struct ipa, gsi);
+	struct ipa *ipa = container_of(gsi, struct ipa, dma_subsys);
 	struct ipa_endpoint *endpoint;
 
 	endpoint = ipa->channel_map[channel_id];
@@ -38,10 +38,10 @@ void ipa_gsi_channel_tx_queued(struct gsi *gsi, u32 channel_id, u32 count,
 		netdev_sent_queue(endpoint->netdev, byte_count);
 }
 
-void ipa_gsi_channel_tx_completed(struct gsi *gsi, u32 channel_id, u32 count,
+void ipa_gsi_channel_tx_completed(struct ipa_dma *gsi, u32 channel_id, u32 count,
 				  u32 byte_count)
 {
-	struct ipa *ipa = container_of(gsi, struct ipa, gsi);
+	struct ipa *ipa = container_of(gsi, struct ipa, dma_subsys);
 	struct ipa_endpoint *endpoint;
 
 	endpoint = ipa->channel_map[channel_id];
diff --git a/drivers/net/ipa/ipa_gsi.h b/drivers/net/ipa/ipa_gsi.h
index c02cb6f3a2e1..85df59177c34 100644
--- a/drivers/net/ipa/ipa_gsi.h
+++ b/drivers/net/ipa/ipa_gsi.h
@@ -8,8 +8,8 @@
 
 #include <linux/types.h>
 
-struct gsi;
-struct gsi_trans;
+struct ipa_dma;
+struct ipa_trans;
 struct ipa_gsi_endpoint_data;
 
 /**
@@ -19,7 +19,7 @@ struct ipa_gsi_endpoint_data;
  * This called from the GSI layer to notify the IPA layer that a
  * transaction has completed.
  */
-void ipa_gsi_trans_complete(struct gsi_trans *trans);
+void ipa_gsi_trans_complete(struct ipa_trans *trans);
 
 /**
  * ipa_gsi_trans_release() - GSI transaction release callback
@@ -29,7 +29,7 @@ void ipa_gsi_trans_complete(struct gsi_trans *trans);
  * transaction is about to be freed, so any resources associated
  * with it should be released.
  */
-void ipa_gsi_trans_release(struct gsi_trans *trans);
+void ipa_gsi_trans_release(struct ipa_trans *trans);
 
 /**
  * ipa_gsi_channel_tx_queued() - GSI queued to hardware notification
@@ -41,7 +41,7 @@ void ipa_gsi_trans_release(struct gsi_trans *trans);
  * This called from the GSI layer to notify the IPA layer that some
  * number of transactions have been queued to hardware for execution.
  */
-void ipa_gsi_channel_tx_queued(struct gsi *gsi, u32 channel_id, u32 count,
+void ipa_gsi_channel_tx_queued(struct ipa_dma *gsi, u32 channel_id, u32 count,
 			       u32 byte_count);
 
 /**
@@ -54,7 +54,7 @@ void ipa_gsi_channel_tx_queued(struct gsi *gsi, u32 channel_id, u32 count,
  * This called from the GSI layer to notify the IPA layer that the hardware
  * has reported the completion of some number of transactions.
  */
-void ipa_gsi_channel_tx_completed(struct gsi *gsi, u32 channel_id, u32 count,
+void ipa_gsi_channel_tx_completed(struct ipa_dma *gsi, u32 channel_id, u32 count,
 				  u32 byte_count);
 
 /* ipa_gsi_endpoint_data_empty() - Empty endpoint config data test
diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
index 14ac2d2faf7c..1b74943353b6 100644
--- a/drivers/net/ipa/ipa_main.c
+++ b/drivers/net/ipa/ipa_main.c
@@ -115,7 +115,7 @@ int ipa_setup(struct ipa *ipa)
 	struct device *dev = ipa->dev;
 	int ret;
 
-	ret = gsi_setup(&ipa->gsi);
+	ret = ipa_dma_setup(&ipa->dma_subsys);
 	if (ret)
 		return ret;
 
@@ -165,7 +165,7 @@ int ipa_setup(struct ipa *ipa)
 	ipa_endpoint_disable_one(command_endpoint);
 err_endpoint_teardown:
 	ipa_endpoint_teardown(ipa);
-	gsi_teardown(&ipa->gsi);
+	ipa_dma_teardown(&ipa->dma_subsys);
 
 	return ret;
 }
@@ -189,7 +189,7 @@ static void ipa_teardown(struct ipa *ipa)
 	command_endpoint = ipa->name_map[IPA_ENDPOINT_AP_COMMAND_TX];
 	ipa_endpoint_disable_one(command_endpoint);
 	ipa_endpoint_teardown(ipa);
-	gsi_teardown(&ipa->gsi);
+	ipa_dma_teardown(&ipa->dma_subsys);
 }
 
 static void
@@ -863,7 +863,7 @@ static int ipa_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_mem_exit;
 
-	ret = gsi_init(&ipa->gsi, pdev, ipa->version, data->endpoint_count,
+	ret = gsi_init(&ipa->dma_subsys, pdev, ipa->version, data->endpoint_count,
 		       data->endpoint_data);
 	if (ret)
 		goto err_mem_exit;
@@ -871,7 +871,7 @@ static int ipa_probe(struct platform_device *pdev)
 	/* Result is a non-zero mask of endpoints that support filtering */
 	ret = ipa_endpoint_init(ipa, data->endpoint_count, data->endpoint_data);
 	if (ret)
-		goto err_gsi_exit;
+		goto err_dma_exit;
 
 	ret = ipa_table_init(ipa);
 	if (ret)
@@ -923,8 +923,8 @@ static int ipa_probe(struct platform_device *pdev)
 	ipa_table_exit(ipa);
 err_endpoint_exit:
 	ipa_endpoint_exit(ipa);
-err_gsi_exit:
-	gsi_exit(&ipa->gsi);
+err_dma_exit:
+	ipa_dma_exit(&ipa->dma_subsys);
 err_mem_exit:
 	ipa_mem_exit(ipa);
 err_reg_exit:
@@ -990,7 +990,7 @@ static void ipa_remove(struct platform_device *pdev)
 	ipa_smp2p_exit(ipa);
 	ipa_table_exit(ipa);
 	ipa_endpoint_exit(ipa);
-	gsi_exit(&ipa->gsi);
+	ipa_dma_exit(&ipa->dma_subsys);
 	ipa_mem_exit(ipa);
 	ipa_reg_exit(ipa);
 	kfree(ipa);
diff --git a/drivers/net/ipa/ipa_mem.c b/drivers/net/ipa/ipa_mem.c
index 078d32a18dbf..d09d5f6be343 100644
--- a/drivers/net/ipa/ipa_mem.c
+++ b/drivers/net/ipa/ipa_mem.c
@@ -13,7 +13,7 @@
 
 #include <linux/soc/qcom/smem.h>
 
-#include "gsi_trans.h"
+#include "ipa_trans.h"
 #include "ipa.h"
 #include "ipa_cmd.h"
 #include "ipa_data.h"
@@ -45,9 +45,9 @@ const struct ipa_mem *ipa_mem_find(struct ipa *ipa, enum ipa_mem_id mem_id)
 
 /* Add an immediate command to a transaction that zeroes a memory region */
 static void
-ipa_mem_zero_region_add(struct gsi_trans *trans, enum ipa_mem_id mem_id)
+ipa_mem_zero_region_add(struct ipa_trans *trans, enum ipa_mem_id mem_id)
 {
-	struct ipa *ipa = container_of(trans->gsi, struct ipa, gsi);
+	struct ipa *ipa = container_of(trans->dma_subsys, struct ipa, dma_subsys);
 	const struct ipa_mem *mem = ipa_mem_find(ipa, mem_id);
 	dma_addr_t addr = ipa->zero_addr;
 
@@ -79,11 +79,12 @@ int ipa_mem_setup(struct ipa *ipa)
 {
 	dma_addr_t addr = ipa->zero_addr;
 	const struct ipa_mem *mem;
-	struct gsi_trans *trans;
+	struct ipa_trans *trans;
 	const struct reg *reg;
 	u32 offset;
 	u16 size;
 	u32 val;
+	int ret;
 
 	/* Get a transaction to define the header memory region and to zero
 	 * the processing context and modem memory regions.
@@ -111,7 +112,9 @@ int ipa_mem_setup(struct ipa *ipa)
 	ipa_mem_zero_region_add(trans, IPA_MEM_AP_PROC_CTX);
 	ipa_mem_zero_region_add(trans, IPA_MEM_MODEM);
 
-	gsi_trans_commit_wait(trans);
+	ret = ipa_trans_commit_wait(trans);
+	if (ret)
+		return ret;
 
 	/* Tell the hardware where the processing context area is located */
 	mem = ipa_mem_find(ipa, IPA_MEM_MODEM_PROC_CTX);
@@ -416,7 +419,7 @@ void ipa_mem_deconfig(struct ipa *ipa)
  */
 int ipa_mem_zero_modem(struct ipa *ipa)
 {
-	struct gsi_trans *trans;
+	struct ipa_trans *trans;
 
 	/* Get a transaction to zero the modem memory, modem header,
 	 * and modem processing context regions.
@@ -431,9 +434,7 @@ int ipa_mem_zero_modem(struct ipa *ipa)
 	ipa_mem_zero_region_add(trans, IPA_MEM_MODEM_PROC_CTX);
 	ipa_mem_zero_region_add(trans, IPA_MEM_MODEM);
 
-	gsi_trans_commit_wait(trans);
-
-	return 0;
+	return ipa_trans_commit_wait(trans);
 }
 
 /**
diff --git a/drivers/net/ipa/ipa_modem.c b/drivers/net/ipa/ipa_modem.c
index d84c1dbd3b1a..7c92ed8c1299 100644
--- a/drivers/net/ipa/ipa_modem.c
+++ b/drivers/net/ipa/ipa_modem.c
@@ -245,16 +245,21 @@ static void ipa_modem_netdev_setup(struct net_device *netdev)
  *
  * Suspend the modem's endpoints.
  */
-void ipa_modem_suspend(struct net_device *netdev)
+int ipa_modem_suspend(struct net_device *netdev)
 {
 	struct ipa_priv *priv;
+	int ret;
 
 	if (!(netdev->flags & IFF_UP))
-		return;
+		return 0;
 
 	priv = netdev_priv(netdev);
-	ipa_endpoint_suspend_one(priv->rx);
-	ipa_endpoint_suspend_one(priv->tx);
+
+	ret = ipa_endpoint_suspend_one(priv->rx);
+	if (ret)
+		return ret;
+
+	return ipa_endpoint_suspend_one(priv->tx);
 }
 
 /**
diff --git a/drivers/net/ipa/ipa_modem.h b/drivers/net/ipa/ipa_modem.h
index b1d2c80ed096..781641b9306c 100644
--- a/drivers/net/ipa/ipa_modem.h
+++ b/drivers/net/ipa/ipa_modem.h
@@ -16,7 +16,7 @@ int ipa_modem_stop(struct ipa *ipa);
 
 void ipa_modem_skb_rx(struct net_device *netdev, struct sk_buff *skb);
 
-void ipa_modem_suspend(struct net_device *netdev);
+int ipa_modem_suspend(struct net_device *netdev);
 void ipa_modem_resume(struct net_device *netdev);
 
 int ipa_modem_config(struct ipa *ipa);
diff --git a/drivers/net/ipa/ipa_power.c b/drivers/net/ipa/ipa_power.c
index c572da9e9bc4..55278ecffcba 100644
--- a/drivers/net/ipa/ipa_power.c
+++ b/drivers/net/ipa/ipa_power.c
@@ -124,11 +124,22 @@ static void ipa_power_disable(struct ipa *ipa)
 static int ipa_runtime_suspend(struct device *dev)
 {
 	struct ipa *ipa = dev_get_drvdata(dev);
+	int ret;
 
 	/* Endpoints aren't usable until setup is complete */
 	if (ipa->setup_complete) {
-		ipa_endpoint_suspend(ipa);
-		gsi_suspend(&ipa->gsi);
+		ret = ipa_endpoint_suspend(ipa);
+		if (ret) {
+			/* A channel failed to quiesce: undo the
+			 * partial suspend and keep the device active;
+			 * powering down now would gate the clocks and
+			 * interconnects while DMA is still in flight.
+			 */
+			ipa_endpoint_resume(ipa);
+			return ret;
+		}
+
+		ipa_dma_suspend(&ipa->dma_subsys);
 	}
 
 	ipa_power_disable(ipa);
@@ -147,7 +158,7 @@ static int ipa_runtime_resume(struct device *dev)
 
 	/* Endpoints aren't usable until setup is complete */
 	if (ipa->setup_complete) {
-		gsi_resume(&ipa->gsi);
+		ipa_dma_resume(&ipa->dma_subsys);
 		ipa_endpoint_resume(ipa);
 	}
 
diff --git a/drivers/net/ipa/ipa_table.c b/drivers/net/ipa/ipa_table.c
index 4e4a3f8aa8e8..bed0304d71ec 100644
--- a/drivers/net/ipa/ipa_table.c
+++ b/drivers/net/ipa/ipa_table.c
@@ -11,8 +11,8 @@
 #include <linux/io.h>
 #include <linux/types.h>
 
-#include "gsi.h"
-#include "gsi_trans.h"
+#include "ipa_dma.h"
+#include "ipa_trans.h"
 #include "ipa.h"
 #include "ipa_cmd.h"
 #include "ipa_endpoint.h"
@@ -202,10 +202,10 @@ static dma_addr_t ipa_table_addr(struct ipa *ipa, bool filter_mask, u16 count)
 	return ipa->table_addr + skip * sizeof(*ipa->table_virt);
 }
 
-static void ipa_table_reset_add(struct gsi_trans *trans, bool filter,
+static void ipa_table_reset_add(struct ipa_trans *trans, bool filter,
 				bool hashed, bool ipv6, u16 first, u16 count)
 {
-	struct ipa *ipa = container_of(trans->gsi, struct ipa, gsi);
+	struct ipa *ipa = container_of(trans->dma_subsys, struct ipa, dma_subsys);
 	const struct ipa_mem *mem;
 	dma_addr_t addr;
 	u32 offset;
@@ -234,7 +234,7 @@ static int
 ipa_filter_reset_table(struct ipa *ipa, bool hashed, bool ipv6, bool modem)
 {
 	u64 ep_mask = ipa->filtered;
-	struct gsi_trans *trans;
+	struct ipa_trans *trans;
 	enum gsi_ee_id ee_id;
 
 	trans = ipa_cmd_trans_alloc(ipa, hweight64(ep_mask));
@@ -258,9 +258,7 @@ ipa_filter_reset_table(struct ipa *ipa, bool hashed, bool ipv6, bool modem)
 		ipa_table_reset_add(trans, true, hashed, ipv6, endpoint_id, 1);
 	}
 
-	gsi_trans_commit_wait(trans);
-
-	return 0;
+	return ipa_trans_commit_wait(trans);
 }
 
 /* Theoretically, each filter table could have more filter slots to
@@ -294,7 +292,7 @@ static int ipa_route_reset(struct ipa *ipa, bool modem)
 {
 	bool hash_support = ipa_table_hash_support(ipa);
 	u32 modem_route_count = ipa->modem_route_count;
-	struct gsi_trans *trans;
+	struct ipa_trans *trans;
 	u16 first;
 	u16 count;
 
@@ -321,9 +319,7 @@ static int ipa_route_reset(struct ipa *ipa, bool modem)
 		ipa_table_reset_add(trans, false, true, true, first, count);
 	}
 
-	gsi_trans_commit_wait(trans);
-
-	return 0;
+	return ipa_trans_commit_wait(trans);
 }
 
 void ipa_table_reset(struct ipa *ipa, bool modem)
@@ -348,7 +344,7 @@ void ipa_table_reset(struct ipa *ipa, bool modem)
 
 int ipa_table_hash_flush(struct ipa *ipa)
 {
-	struct gsi_trans *trans;
+	struct ipa_trans *trans;
 	const struct reg *reg;
 	u32 val;
 
@@ -378,14 +374,12 @@ int ipa_table_hash_flush(struct ipa *ipa)
 
 	ipa_cmd_register_write_add(trans, reg_offset(reg), val, val, false);
 
-	gsi_trans_commit_wait(trans);
-
-	return 0;
+	return ipa_trans_commit_wait(trans);
 }
 
-static void ipa_table_init_add(struct gsi_trans *trans, bool filter, bool ipv6)
+static void ipa_table_init_add(struct ipa_trans *trans, bool filter, bool ipv6)
 {
-	struct ipa *ipa = container_of(trans->gsi, struct ipa, gsi);
+	struct ipa *ipa = container_of(trans->dma_subsys, struct ipa, dma_subsys);
 	const struct ipa_mem *hash_mem;
 	enum ipa_cmd_opcode opcode;
 	const struct ipa_mem *mem;
@@ -453,7 +447,7 @@ static void ipa_table_init_add(struct gsi_trans *trans, bool filter, bool ipv6)
 
 int ipa_table_setup(struct ipa *ipa)
 {
-	struct gsi_trans *trans;
+	struct ipa_trans *trans;
 
 	/* We will need at most 8 TREs:
 	 * - IPv4:
@@ -479,9 +473,7 @@ int ipa_table_setup(struct ipa *ipa)
 	ipa_table_init_add(trans, true, false);
 	ipa_table_init_add(trans, true, true);
 
-	gsi_trans_commit_wait(trans);
-
-	return 0;
+	return ipa_trans_commit_wait(trans);
 }
 
 /**
diff --git a/drivers/net/ipa/gsi_trans.c b/drivers/net/ipa/ipa_trans.c
similarity index 78%
rename from drivers/net/ipa/gsi_trans.c
rename to drivers/net/ipa/ipa_trans.c
index ecd9a3b8754f..7be1eb3eb060 100644
--- a/drivers/net/ipa/gsi_trans.c
+++ b/drivers/net/ipa/ipa_trans.c
@@ -6,14 +6,15 @@
 
 #include <linux/bitfield.h>
 #include <linux/bits.h>
+#include <linux/device.h>
 #include <linux/dma-direction.h>
 #include <linux/refcount.h>
 #include <linux/scatterlist.h>
 #include <linux/types.h>
 
-#include "gsi.h"
-#include "gsi_private.h"
-#include "gsi_trans.h"
+#include "ipa_dma.h"
+#include "ipa_dma_private.h"
+#include "ipa_trans.h"
 #include "ipa_cmd.h"
 #include "ipa_data.h"
 #include "ipa_gsi.h"
@@ -84,7 +85,7 @@ struct gsi_tre {
 #define TRE_FLAGS_BEI_FMASK	GENMASK(10, 10)
 #define TRE_FLAGS_TYPE_FMASK	GENMASK(23, 16)
 
-int gsi_trans_pool_init(struct gsi_trans_pool *pool, size_t size, u32 count,
+int ipa_trans_pool_init(struct ipa_trans_pool *pool, size_t size, u32 count,
 			u32 max_alloc)
 {
 	size_t alloc_size;
@@ -121,7 +122,7 @@ int gsi_trans_pool_init(struct gsi_trans_pool *pool, size_t size, u32 count,
 	return 0;
 }
 
-void gsi_trans_pool_exit(struct gsi_trans_pool *pool)
+void ipa_trans_pool_exit(struct ipa_trans_pool *pool)
 {
 	kfree(pool->base);
 	memset(pool, 0, sizeof(*pool));
@@ -132,7 +133,7 @@ void gsi_trans_pool_exit(struct gsi_trans_pool *pool)
  * require up to max_alloc elements from the pool.  But we only allow
  * allocation of a single element from a DMA pool at a time.
  */
-int gsi_trans_pool_init_dma(struct device *dev, struct gsi_trans_pool *pool,
+int ipa_trans_pool_init_dma(struct device *dev, struct ipa_trans_pool *pool,
 			    size_t size, u32 count, u32 max_alloc)
 {
 	size_t total_size;
@@ -153,7 +154,7 @@ int gsi_trans_pool_init_dma(struct device *dev, struct gsi_trans_pool *pool,
 	/* The allocator will give us a power-of-2 number of pages
 	 * sufficient to satisfy our request.  Round up our requested
 	 * size to avoid any unused space in the allocation.  This way
-	 * gsi_trans_pool_exit_dma() can assume the total allocated
+	 * ipa_trans_pool_exit_dma() can assume the total allocated
 	 * size is exactly (count * size).
 	 */
 	total_size = PAGE_SIZE << get_order(total_size);
@@ -172,7 +173,7 @@ int gsi_trans_pool_init_dma(struct device *dev, struct gsi_trans_pool *pool,
 	return 0;
 }
 
-void gsi_trans_pool_exit_dma(struct device *dev, struct gsi_trans_pool *pool)
+void ipa_trans_pool_exit_dma(struct device *dev, struct ipa_trans_pool *pool)
 {
 	size_t total_size = pool->count * pool->size;
 
@@ -181,7 +182,7 @@ void gsi_trans_pool_exit_dma(struct device *dev, struct gsi_trans_pool *pool)
 }
 
 /* Return the byte offset of the next free entry in the pool */
-static u32 gsi_trans_pool_alloc_common(struct gsi_trans_pool *pool, u32 count)
+static u32 ipa_trans_pool_alloc_common(struct ipa_trans_pool *pool, u32 count)
 {
 	u32 offset;
 
@@ -200,15 +201,15 @@ static u32 gsi_trans_pool_alloc_common(struct gsi_trans_pool *pool, u32 count)
 }
 
 /* Allocate a contiguous block of zeroed entries from a pool */
-void *gsi_trans_pool_alloc(struct gsi_trans_pool *pool, u32 count)
+void *ipa_trans_pool_alloc(struct ipa_trans_pool *pool, u32 count)
 {
-	return pool->base + gsi_trans_pool_alloc_common(pool, count);
+	return pool->base + ipa_trans_pool_alloc_common(pool, count);
 }
 
 /* Allocate a single zeroed entry from a DMA pool */
-void *gsi_trans_pool_alloc_dma(struct gsi_trans_pool *pool, dma_addr_t *addr)
+void *ipa_trans_pool_alloc_dma(struct ipa_trans_pool *pool, dma_addr_t *addr)
 {
-	u32 offset = gsi_trans_pool_alloc_common(pool, 1);
+	u32 offset = ipa_trans_pool_alloc_common(pool, 1);
 
 	*addr = pool->addr + offset;
 
@@ -216,9 +217,9 @@ void *gsi_trans_pool_alloc_dma(struct gsi_trans_pool *pool, dma_addr_t *addr)
 }
 
 /* Map a TRE ring entry index to the transaction it is associated with */
-static void gsi_trans_map(struct gsi_trans *trans, u32 index)
+static void gsi_trans_map(struct ipa_trans *trans, u32 index)
 {
-	struct gsi_channel *channel = &trans->gsi->channel[trans->channel_id];
+	struct ipa_channel *channel = &trans->dma_subsys->channel[trans->channel_id];
 
 	/* The completion event will indicate the last TRE used */
 	index += trans->used_count - 1;
@@ -228,21 +229,21 @@ static void gsi_trans_map(struct gsi_trans *trans, u32 index)
 }
 
 /* Return the transaction mapped to a given ring entry */
-struct gsi_trans *
-gsi_channel_trans_mapped(struct gsi_channel *channel, u32 index)
+struct ipa_trans *
+gsi_channel_trans_mapped(struct ipa_channel *channel, u32 index)
 {
 	/* Note: index *must* be used modulo the ring count here */
 	return channel->trans_info.map[index % channel->tre_ring.count];
 }
 
 /* Return the oldest completed transaction for a channel (or null) */
-struct gsi_trans *gsi_channel_trans_complete(struct gsi_channel *channel)
+struct ipa_trans *ipa_channel_trans_complete(struct ipa_channel *channel)
 {
-	struct gsi_trans_info *trans_info = &channel->trans_info;
+	struct ipa_trans_info *trans_info = &channel->trans_info;
 	u16 trans_id = trans_info->completed_id;
 
 	if (trans_id == trans_info->pending_id) {
-		gsi_channel_update(channel);
+		channel->dma_subsys->ops->channel_update(channel);
 		if (trans_id == trans_info->pending_id)
 			return NULL;
 	}
@@ -251,20 +252,20 @@ struct gsi_trans *gsi_channel_trans_complete(struct gsi_channel *channel)
 }
 
 /* Move a transaction from allocated to committed state */
-static void gsi_trans_move_committed(struct gsi_trans *trans)
+static void gsi_trans_move_committed(struct ipa_trans *trans)
 {
-	struct gsi_channel *channel = &trans->gsi->channel[trans->channel_id];
-	struct gsi_trans_info *trans_info = &channel->trans_info;
+	struct ipa_channel *channel = &trans->dma_subsys->channel[trans->channel_id];
+	struct ipa_trans_info *trans_info = &channel->trans_info;
 
 	/* This allocated transaction is now committed */
 	trans_info->allocated_id++;
 }
 
 /* Move committed transactions to pending state */
-static void gsi_trans_move_pending(struct gsi_trans *trans)
+void ipa_trans_move_pending(struct ipa_trans *trans)
 {
-	struct gsi_channel *channel = &trans->gsi->channel[trans->channel_id];
-	struct gsi_trans_info *trans_info = &channel->trans_info;
+	struct ipa_channel *channel = &trans->dma_subsys->channel[trans->channel_id];
+	struct ipa_trans_info *trans_info = &channel->trans_info;
 	u16 trans_index = trans - &trans_info->trans[0];
 	u16 delta;
 
@@ -274,10 +275,10 @@ static void gsi_trans_move_pending(struct gsi_trans *trans)
 }
 
 /* Move pending transactions to completed state */
-void gsi_trans_move_complete(struct gsi_trans *trans)
+void ipa_trans_move_complete(struct ipa_trans *trans)
 {
-	struct gsi_channel *channel = &trans->gsi->channel[trans->channel_id];
-	struct gsi_trans_info *trans_info = &channel->trans_info;
+	struct ipa_channel *channel = &trans->dma_subsys->channel[trans->channel_id];
+	struct ipa_trans_info *trans_info = &channel->trans_info;
 	u16 trans_index = trans - trans_info->trans;
 	u16 delta;
 
@@ -288,10 +289,10 @@ void gsi_trans_move_complete(struct gsi_trans *trans)
 }
 
 /* Move a transaction from completed to polled state */
-void gsi_trans_move_polled(struct gsi_trans *trans)
+void ipa_trans_move_polled(struct ipa_trans *trans)
 {
-	struct gsi_channel *channel = &trans->gsi->channel[trans->channel_id];
-	struct gsi_trans_info *trans_info = &channel->trans_info;
+	struct ipa_channel *channel = &trans->dma_subsys->channel[trans->channel_id];
+	struct ipa_trans_info *trans_info = &channel->trans_info;
 
 	/* This completed transaction is now polled */
 	trans_info->completed_id++;
@@ -299,7 +300,7 @@ void gsi_trans_move_polled(struct gsi_trans *trans)
 
 /* Reserve some number of TREs on a channel.  Returns true if successful */
 static bool
-gsi_trans_tre_reserve(struct gsi_trans_info *trans_info, u32 tre_count)
+ipa_trans_tre_reserve(struct ipa_trans_info *trans_info, u32 tre_count)
 {
 	int avail = atomic_read(&trans_info->tre_avail);
 	int new;
@@ -315,16 +316,16 @@ gsi_trans_tre_reserve(struct gsi_trans_info *trans_info, u32 tre_count)
 
 /* Release previously-reserved TRE entries to a channel */
 static void
-gsi_trans_tre_release(struct gsi_trans_info *trans_info, u32 tre_count)
+ipa_trans_tre_release(struct ipa_trans_info *trans_info, u32 tre_count)
 {
 	atomic_add(tre_count, &trans_info->tre_avail);
 }
 
 /* Return true if no transactions are allocated, false otherwise */
-bool gsi_channel_trans_idle(struct gsi *gsi, u32 channel_id)
+bool gsi_channel_trans_idle(struct ipa_dma *gsi, u32 channel_id)
 {
-	u32 tre_max = gsi_channel_tre_max(gsi, channel_id);
-	struct gsi_trans_info *trans_info;
+	u32 tre_max = ipa_channel_tre_max(gsi, channel_id);
+	struct ipa_trans_info *trans_info;
 
 	trans_info = &gsi->channel[channel_id].trans_info;
 
@@ -332,13 +333,13 @@ bool gsi_channel_trans_idle(struct gsi *gsi, u32 channel_id)
 }
 
 /* Allocate a GSI transaction on a channel */
-struct gsi_trans *gsi_channel_trans_alloc(struct gsi *gsi, u32 channel_id,
+struct ipa_trans *ipa_channel_trans_alloc(struct ipa_dma *gsi, u32 channel_id,
 					  u32 tre_count,
 					  enum dma_data_direction direction)
 {
-	struct gsi_channel *channel = &gsi->channel[channel_id];
-	struct gsi_trans_info *trans_info;
-	struct gsi_trans *trans;
+	struct ipa_channel *channel = &gsi->channel[channel_id];
+	struct ipa_trans_info *trans_info;
+	struct ipa_trans *trans;
 	u16 trans_index;
 
 	if (WARN_ON(tre_count > channel->trans_tre_max))
@@ -347,7 +348,7 @@ struct gsi_trans *gsi_channel_trans_alloc(struct gsi *gsi, u32 channel_id,
 	trans_info = &channel->trans_info;
 
 	/* If we can't reserve the TREs for the transaction, we're done */
-	if (!gsi_trans_tre_reserve(trans_info, tre_count))
+	if (!ipa_trans_tre_reserve(trans_info, tre_count))
 		return NULL;
 
 	trans_index = trans_info->free_id % channel->tre_count;
@@ -355,28 +356,32 @@ struct gsi_trans *gsi_channel_trans_alloc(struct gsi *gsi, u32 channel_id,
 	memset(trans, 0, sizeof(*trans));
 
 	/* Initialize non-zero fields in the transaction */
-	trans->gsi = gsi;
+	trans->dma_subsys = gsi;
 	trans->channel_id = channel_id;
 	trans->rsvd_count = tre_count;
 	init_completion(&trans->completion);
 
 	/* Allocate the scatterlist */
-	trans->sgl = gsi_trans_pool_alloc(&trans_info->sg_pool, tre_count);
+	trans->sgl = ipa_trans_pool_alloc(&trans_info->sg_pool, tre_count);
 	sg_init_marker(trans->sgl, tre_count);
 
 	trans->direction = direction;
 	refcount_set(&trans->refcount, 1);
 
-	/* This free transaction is now allocated */
-	trans_info->free_id++;
+	/* This free transaction is now allocated.  The release store
+	 * pairs with the acquire load in the quiesce scan
+	 * (gsi_channel_trans_last()): a scanner that observes the new
+	 * free_id must also observe the initialized transaction.
+	 */
+	smp_store_release(&trans_info->free_id, trans_info->free_id + 1);
 
 	return trans;
 }
 
 /* Free a previously-allocated transaction */
-void gsi_trans_free(struct gsi_trans *trans)
+void ipa_trans_free(struct ipa_trans *trans)
 {
-	struct gsi_trans_info *trans_info;
+	struct ipa_trans_info *trans_info;
 
 	if (!refcount_dec_and_test(&trans->refcount))
 		return;
@@ -384,7 +389,7 @@ void gsi_trans_free(struct gsi_trans *trans)
 	/* Unused transactions are allocated but never committed, pending,
 	 * completed, or polled.
 	 */
-	trans_info = &trans->gsi->channel[trans->channel_id].trans_info;
+	trans_info = &trans->dma_subsys->channel[trans->channel_id].trans_info;
 	if (!trans->used_count) {
 		trans_info->allocated_id++;
 		trans_info->committed_id++;
@@ -400,11 +405,11 @@ void gsi_trans_free(struct gsi_trans *trans)
 	/* Releasing the reserved TREs implicitly frees the sgl[] and
 	 * (if present) info[] arrays, plus the transaction itself.
 	 */
-	gsi_trans_tre_release(trans_info, trans->rsvd_count);
+	ipa_trans_tre_release(trans_info, trans->rsvd_count);
 }
 
 /* Add an immediate command to a transaction */
-void gsi_trans_cmd_add(struct gsi_trans *trans, void *buf, u32 size,
+void ipa_trans_cmd_add(struct ipa_trans *trans, void *buf, u32 size,
 		       dma_addr_t addr, enum ipa_cmd_opcode opcode)
 {
 	u32 which = trans->used_count++;
@@ -419,7 +424,7 @@ void gsi_trans_cmd_add(struct gsi_trans *trans, void *buf, u32 size,
 	 *
 	 * When a transaction completes, the SGL is normally unmapped.
 	 * A command transaction has direction DMA_NONE, which tells
-	 * gsi_trans_complete() to skip the unmapping step.
+	 * ipa_trans_complete() to skip the unmapping step.
 	 *
 	 * The only things we use directly in a command scatter/gather
 	 * entry are the DMA address and length.  We still need the SG
@@ -435,7 +440,7 @@ void gsi_trans_cmd_add(struct gsi_trans *trans, void *buf, u32 size,
 }
 
 /* Add a page transfer to a transaction.  It will fill the only TRE. */
-int gsi_trans_page_add(struct gsi_trans *trans, struct page *page, u32 size,
+int ipa_trans_page_add(struct ipa_trans *trans, struct page *page, u32 size,
 		       u32 offset)
 {
 	struct scatterlist *sg = &trans->sgl[0];
@@ -447,7 +452,7 @@ int gsi_trans_page_add(struct gsi_trans *trans, struct page *page, u32 size,
 		return -EINVAL;
 
 	sg_set_page(sg, page, size, offset);
-	ret = dma_map_sg(trans->gsi->dev, sg, 1, trans->direction);
+	ret = dma_map_sg(trans->dma_subsys->dev, sg, 1, trans->direction);
 	if (!ret)
 		return -ENOMEM;
 
@@ -457,7 +462,7 @@ int gsi_trans_page_add(struct gsi_trans *trans, struct page *page, u32 size,
 }
 
 /* Add an SKB transfer to a transaction.  No other TREs will be used. */
-int gsi_trans_skb_add(struct gsi_trans *trans, struct sk_buff *skb)
+int ipa_trans_skb_add(struct ipa_trans *trans, struct sk_buff *skb)
 {
 	struct scatterlist *sg = &trans->sgl[0];
 	u32 used_count;
@@ -474,7 +479,7 @@ int gsi_trans_skb_add(struct gsi_trans *trans, struct sk_buff *skb)
 		return ret;
 	used_count = ret;
 
-	ret = dma_map_sg(trans->gsi->dev, sg, used_count, trans->direction);
+	ret = dma_map_sg(trans->dma_subsys->dev, sg, used_count, trans->direction);
 	if (!ret)
 		return -ENOMEM;
 
@@ -532,7 +537,7 @@ static void gsi_trans_tre_fill(struct gsi_tre *dest_tre, dma_addr_t addr,
 }
 
 /**
- * __gsi_trans_commit() - Common GSI transaction commit code
+ * gsi_trans_commit() - GSI transaction commit code
  * @trans:	Transaction to commit
  * @ring_db:	Whether to tell the hardware about these queued transfers
  *
@@ -542,9 +547,9 @@ static void gsi_trans_tre_fill(struct gsi_tre *dest_tre, dma_addr_t addr,
  * pending state.  Finally, updates the channel ring pointer and optionally
  * rings the doorbell.
  */
-static void __gsi_trans_commit(struct gsi_trans *trans, bool ring_db)
+void gsi_trans_commit(struct ipa_trans *trans, bool ring_db)
 {
-	struct gsi_channel *channel = &trans->gsi->channel[trans->channel_id];
+	struct ipa_channel *channel = &trans->dma_subsys->channel[trans->channel_id];
 	struct gsi_ring *tre_ring = &channel->tre_ring;
 	enum ipa_cmd_opcode opcode = IPA_CMD_NONE;
 	bool bei = channel->toward_ipa;
@@ -595,58 +600,69 @@ static void __gsi_trans_commit(struct gsi_trans *trans, bool ring_db)
 		/* Report what we're handing off to hardware for TX channels */
 		if (channel->toward_ipa)
 			gsi_trans_tx_queued(trans);
-		gsi_trans_move_pending(trans);
+		ipa_trans_move_pending(trans);
 		gsi_channel_doorbell(channel);
 	}
 }
 
 /* Commit a GSI transaction */
-void gsi_trans_commit(struct gsi_trans *trans, bool ring_db)
+void ipa_trans_commit(struct ipa_trans *trans, bool ring_db)
 {
 	if (trans->used_count)
-		__gsi_trans_commit(trans, ring_db);
+		trans->dma_subsys->ops->trans_commit(trans, ring_db);
 	else
-		gsi_trans_free(trans);
+		ipa_trans_free(trans);
 }
 
 /* Commit a GSI transaction and wait for it to complete */
-void gsi_trans_commit_wait(struct gsi_trans *trans)
+int ipa_trans_commit_wait(struct ipa_trans *trans)
 {
+	struct device *dev = trans->dma_subsys->dev;
+	int ret = 0;
+
 	if (!trans->used_count)
 		goto out_trans_free;
 
 	refcount_inc(&trans->refcount);
 
-	__gsi_trans_commit(trans, true);
+	trans->dma_subsys->ops->trans_commit(trans, true);
 
-	wait_for_completion(&trans->completion);
+	if (!wait_for_completion_timeout(&trans->completion,
+					 msecs_to_jiffies(100))) {
+		dev_err(dev, "transaction timeout (ch%u, %u TREs)\n",
+			trans->channel_id, trans->used_count);
+		ret = -ETIMEDOUT;
+	}
 
 out_trans_free:
-	gsi_trans_free(trans);
+	ipa_trans_free(trans);
+
+	return ret;
 }
 
 /* Process the completion of a transaction; called while polling */
-void gsi_trans_complete(struct gsi_trans *trans)
+void ipa_trans_complete(struct ipa_trans *trans)
 {
 	/* If the entire SGL was mapped when added, unmap it now */
-	if (trans->direction != DMA_NONE)
-		dma_unmap_sg(trans->gsi->dev, trans->sgl, trans->used_count,
+	if (trans->direction != DMA_NONE) {
+		dma_unmap_sg(trans->dma_subsys->dev, trans->sgl, trans->used_count,
 			     trans->direction);
+	}
 
 	ipa_gsi_trans_complete(trans);
 
 	complete(&trans->completion);
 
-	gsi_trans_free(trans);
+	ipa_trans_free(trans);
 }
 
 /* Cancel a channel's pending transactions */
-void gsi_channel_trans_cancel_pending(struct gsi_channel *channel)
+void ipa_channel_trans_cancel_pending(struct ipa_channel *channel)
 {
-	struct gsi_trans_info *trans_info = &channel->trans_info;
+	struct ipa_trans_info *trans_info = &channel->trans_info;
 	u16 trans_id = trans_info->pending_id;
 
-	/* channel->gsi->mutex is held by caller */
+	/* channel->dma_subsys->mutex is held by caller */
 
 	/* If there are no pending transactions, we're done */
 	if (trans_id == trans_info->committed_id)
@@ -654,7 +670,7 @@ void gsi_channel_trans_cancel_pending(struct gsi_channel *channel)
 
 	/* Mark all pending transactions cancelled */
 	do {
-		struct gsi_trans *trans;
+		struct ipa_trans *trans;
 
 		trans = &trans_info->trans[trans_id % channel->tre_count];
 		trans->cancelled = true;
@@ -668,17 +684,17 @@ void gsi_channel_trans_cancel_pending(struct gsi_channel *channel)
 }
 
 /* Issue a command to read a single byte from a channel */
-int gsi_trans_read_byte(struct gsi *gsi, u32 channel_id, dma_addr_t addr)
+int gsi_trans_read_byte(struct ipa_dma *gsi, u32 channel_id, dma_addr_t addr)
 {
-	struct gsi_channel *channel = &gsi->channel[channel_id];
+	struct ipa_channel *channel = &gsi->channel[channel_id];
 	struct gsi_ring *tre_ring = &channel->tre_ring;
-	struct gsi_trans_info *trans_info;
+	struct ipa_trans_info *trans_info;
 	struct gsi_tre *dest_tre;
 
 	trans_info = &channel->trans_info;
 
 	/* First reserve the TRE, if possible */
-	if (!gsi_trans_tre_reserve(trans_info, 1))
+	if (!ipa_trans_tre_reserve(trans_info, 1))
 		return -EBUSY;
 
 	/* Now fill the reserved TRE and tell the hardware */
@@ -693,19 +709,19 @@ int gsi_trans_read_byte(struct gsi *gsi, u32 channel_id, dma_addr_t addr)
 }
 
 /* Mark a gsi_trans_read_byte() request done */
-void gsi_trans_read_byte_done(struct gsi *gsi, u32 channel_id)
+void gsi_trans_read_byte_done(struct ipa_dma *gsi, u32 channel_id)
 {
-	struct gsi_channel *channel = &gsi->channel[channel_id];
+	struct ipa_channel *channel = &gsi->channel[channel_id];
 
-	gsi_trans_tre_release(&channel->trans_info, 1);
+	ipa_trans_tre_release(&channel->trans_info, 1);
 }
 
 /* Initialize a channel's GSI transaction info */
-int gsi_channel_trans_init(struct gsi *gsi, u32 channel_id)
+int ipa_channel_trans_init(struct ipa_dma *gsi, u32 channel_id)
 {
-	struct gsi_channel *channel = &gsi->channel[channel_id];
+	struct ipa_channel *channel = &gsi->channel[channel_id];
 	u32 tre_count = channel->tre_count;
-	struct gsi_trans_info *trans_info;
+	struct ipa_trans_info *trans_info;
 	u32 tre_max;
 	int ret;
 
@@ -719,7 +735,7 @@ int gsi_channel_trans_init(struct gsi *gsi, u32 channel_id)
 	 * allocation succeeds only if the TREs available are sufficient
 	 * for what the transaction might need.
 	 */
-	tre_max = gsi_channel_tre_max(channel->gsi, channel_id);
+	tre_max = ipa_channel_tre_max(channel->dma_subsys, channel_id);
 	atomic_set(&trans_info->tre_avail, tre_max);
 
 	/* We can't use more TREs than the number available in the ring.
@@ -757,7 +773,7 @@ int gsi_channel_trans_init(struct gsi *gsi, u32 channel_id)
 	 * committed.  So we need as many scatterlist elements as the
 	 * maximum number of TREs that can be outstanding.
 	 */
-	ret = gsi_trans_pool_init(&trans_info->sg_pool,
+	ret = ipa_trans_pool_init(&trans_info->sg_pool,
 				  sizeof(struct scatterlist),
 				  tre_max, channel->trans_tre_max);
 	if (ret)
@@ -777,12 +793,12 @@ int gsi_channel_trans_init(struct gsi *gsi, u32 channel_id)
 	return ret;
 }
 
-/* Inverse of gsi_channel_trans_init() */
-void gsi_channel_trans_exit(struct gsi_channel *channel)
+/* Inverse of ipa_channel_trans_init() */
+void ipa_channel_trans_exit(struct ipa_channel *channel)
 {
-	struct gsi_trans_info *trans_info = &channel->trans_info;
+	struct ipa_trans_info *trans_info = &channel->trans_info;
 
-	gsi_trans_pool_exit(&trans_info->sg_pool);
+	ipa_trans_pool_exit(&trans_info->sg_pool);
 	kfree(trans_info->trans);
 	kfree(trans_info->map);
 }
diff --git a/drivers/net/ipa/gsi_trans.h b/drivers/net/ipa/ipa_trans.h
similarity index 66%
rename from drivers/net/ipa/gsi_trans.h
rename to drivers/net/ipa/ipa_trans.h
index c1b3386cbb9d..96a6f12c8eae 100644
--- a/drivers/net/ipa/gsi_trans.h
+++ b/drivers/net/ipa/ipa_trans.h
@@ -3,11 +3,12 @@
 /* Copyright (c) 2012-2018, The Linux Foundation. All rights reserved.
  * Copyright (C) 2019-2024 Linaro Ltd.
  */
-#ifndef _GSI_TRANS_H_
-#define _GSI_TRANS_H_
+#ifndef _IPA_TRANS_H_
+#define _IPA_TRANS_H_
 
 #include <linux/completion.h>
 #include <linux/dma-direction.h>
+#include <linux/dmaengine.h>
 #include <linux/refcount.h>
 #include <linux/types.h>
 
@@ -18,17 +19,17 @@ struct page;
 struct scatterlist;
 struct sk_buff;
 
-struct gsi;
-struct gsi_trans_pool;
+struct ipa_dma;
+struct ipa_trans_pool;
 
 /* Maximum number of TREs in an IPA immediate command transaction */
 #define IPA_COMMAND_TRANS_TRE_MAX	8
 
 /**
- * struct gsi_trans - a GSI transaction
+ * struct ipa_trans - a GSI transaction
  *
  * Most fields in this structure for internal use by the transaction core code:
- * @gsi:	GSI pointer
+ * @dma_subsys: DMA subsystem pointer
  * @channel_id: Channel number transaction is associated with
  * @cancelled:	If set by the core code, transaction was cancelled
  * @rsvd_count:	Number of TREs reserved for this transaction
@@ -38,6 +39,7 @@ struct gsi_trans_pool;
  * @cmd_opcode:	Array of command opcodes (command channel only)
  * @sgl:	An array of scatter/gather entries managed by core code
  * @direction:	DMA transfer direction (DMA_NONE for commands)
+ * @cookie:	DMA cookie for data mapped into the transaction
  * @refcount:	Reference count used for destruction
  * @completion:	Completed when the transaction completes
  * @byte_count:	TX channel byte count recorded when transaction committed
@@ -47,8 +49,8 @@ struct gsi_trans_pool;
  * transactions it is updated later to reflect the actual number of bytes
  * received.
  */
-struct gsi_trans {
-	struct gsi *gsi;
+struct ipa_trans {
+	struct ipa_dma *dma_subsys;
 	u8 channel_id;
 
 	bool cancelled;			/* true if transaction was cancelled */
@@ -63,6 +65,7 @@ struct gsi_trans {
 	};
 	struct scatterlist *sgl;
 	enum dma_data_direction direction;
+	dma_cookie_t cookie;
 
 	refcount_t refcount;
 	struct completion completion;
@@ -72,7 +75,7 @@ struct gsi_trans {
 };
 
 /**
- * gsi_trans_pool_init() - Initialize a pool of structures for transactions
+ * ipa_trans_pool_init() - Initialize a pool of structures for transactions
  * @pool:	GSI transaction pool pointer
  * @size:	Size of elements in the pool
  * @count:	Minimum number of elements in the pool
@@ -80,26 +83,26 @@ struct gsi_trans {
  *
  * Return:	0 if successful, or a negative error code
  */
-int gsi_trans_pool_init(struct gsi_trans_pool *pool, size_t size, u32 count,
+int ipa_trans_pool_init(struct ipa_trans_pool *pool, size_t size, u32 count,
 			u32 max_alloc);
 
 /**
- * gsi_trans_pool_alloc() - Allocate one or more elements from a pool
+ * ipa_trans_pool_alloc() - Allocate one or more elements from a pool
  * @pool:	Pool pointer
  * @count:	Number of elements to allocate from the pool
  *
  * Return:	Virtual address of element(s) allocated from the pool
  */
-void *gsi_trans_pool_alloc(struct gsi_trans_pool *pool, u32 count);
+void *ipa_trans_pool_alloc(struct ipa_trans_pool *pool, u32 count);
 
 /**
- * gsi_trans_pool_exit() - Inverse of gsi_trans_pool_init()
+ * ipa_trans_pool_exit() - Inverse of ipa_trans_pool_init()
  * @pool:	Pool pointer
  */
-void gsi_trans_pool_exit(struct gsi_trans_pool *pool);
+void ipa_trans_pool_exit(struct ipa_trans_pool *pool);
 
 /**
- * gsi_trans_pool_init_dma() - Initialize a pool of DMA-able structures
+ * ipa_trans_pool_init_dma() - Initialize a pool of DMA-able structures
  * @dev:	Device used for DMA
  * @pool:	Pool pointer
  * @size:	Size of elements in the pool
@@ -110,11 +113,11 @@ void gsi_trans_pool_exit(struct gsi_trans_pool *pool);
  *
  * Structures in this pool reside in DMA-coherent memory.
  */
-int gsi_trans_pool_init_dma(struct device *dev, struct gsi_trans_pool *pool,
+int ipa_trans_pool_init_dma(struct device *dev, struct ipa_trans_pool *pool,
 			    size_t size, u32 count, u32 max_alloc);
 
 /**
- * gsi_trans_pool_alloc_dma() - Allocate an element from a DMA pool
+ * ipa_trans_pool_alloc_dma() - Allocate an element from a DMA pool
  * @pool:	DMA pool pointer
  * @addr:	DMA address "handle" associated with the allocation
  *
@@ -122,28 +125,28 @@ int gsi_trans_pool_init_dma(struct device *dev, struct gsi_trans_pool *pool,
  *
  * Only one element at a time may be allocated from a DMA pool.
  */
-void *gsi_trans_pool_alloc_dma(struct gsi_trans_pool *pool, dma_addr_t *addr);
+void *ipa_trans_pool_alloc_dma(struct ipa_trans_pool *pool, dma_addr_t *addr);
 
 /**
- * gsi_trans_pool_exit_dma() - Inverse of gsi_trans_pool_init_dma()
+ * ipa_trans_pool_exit_dma() - Inverse of ipa_trans_pool_init_dma()
  * @dev:	Device used for DMA
  * @pool:	Pool pointer
  */
-void gsi_trans_pool_exit_dma(struct device *dev, struct gsi_trans_pool *pool);
+void ipa_trans_pool_exit_dma(struct device *dev, struct ipa_trans_pool *pool);
 
 /**
  * gsi_channel_trans_idle() - Return whether no transactions are allocated
- * @gsi:	GSI pointer
+ * @dma_subsys: DMA subsystem pointer
  * @channel_id:	Channel the transaction is associated with
  *
  * Return:	True if no transactions are allocated, false otherwise
  *
  */
-bool gsi_channel_trans_idle(struct gsi *gsi, u32 channel_id);
+bool gsi_channel_trans_idle(struct ipa_dma *dma_subsys, u32 channel_id);
 
 /**
- * gsi_channel_trans_alloc() - Allocate a GSI transaction on a channel
- * @gsi:	GSI pointer
+ * ipa_channel_trans_alloc() - Allocate a GSI transaction on a channel
+ * @dma_subsys: DMA subsystem pointer
  * @channel_id:	Channel the transaction is associated with
  * @tre_count:	Number of elements in the transaction
  * @direction:	DMA direction for entire SGL (or DMA_NONE)
@@ -151,79 +154,90 @@ bool gsi_channel_trans_idle(struct gsi *gsi, u32 channel_id);
  * Return:	A GSI transaction structure, or a null pointer if all
  *		available transactions are in use
  */
-struct gsi_trans *gsi_channel_trans_alloc(struct gsi *gsi, u32 channel_id,
+struct ipa_trans *ipa_channel_trans_alloc(struct ipa_dma *dma_subsys, u32 channel_id,
 					  u32 tre_count,
 					  enum dma_data_direction direction);
 
 /**
- * gsi_trans_free() - Free a previously-allocated GSI transaction
+ * ipa_trans_free() - Free a previously-allocated GSI transaction
  * @trans:	Transaction to be freed
  */
-void gsi_trans_free(struct gsi_trans *trans);
+void ipa_trans_free(struct ipa_trans *trans);
 
 /**
- * gsi_trans_cmd_add() - Add an immediate command to a transaction
+ * ipa_trans_move_pending() - Move a transaction to the pending list
+ * @trans:	Transaction to move
+ *
+ * This is provided for use by the DMA transport implementation (BAM).
+ */
+void ipa_trans_move_pending(struct ipa_trans *trans);
+
+/**
+ * ipa_trans_cmd_add() - Add an immediate command to a transaction
  * @trans:	Transaction
  * @buf:	Buffer pointer for command payload
  * @size:	Number of bytes in buffer
  * @addr:	DMA address for payload
  * @opcode:	IPA immediate command opcode
  */
-void gsi_trans_cmd_add(struct gsi_trans *trans, void *buf, u32 size,
+void ipa_trans_cmd_add(struct ipa_trans *trans, void *buf, u32 size,
 		       dma_addr_t addr, enum ipa_cmd_opcode opcode);
 
 /**
- * gsi_trans_page_add() - Add a page transfer to a transaction
+ * ipa_trans_page_add() - Add a page transfer to a transaction
  * @trans:	Transaction
  * @page:	Page pointer
  * @size:	Number of bytes (starting at offset) to transfer
  * @offset:	Offset within page for start of transfer
  */
-int gsi_trans_page_add(struct gsi_trans *trans, struct page *page, u32 size,
+int ipa_trans_page_add(struct ipa_trans *trans, struct page *page, u32 size,
 		       u32 offset);
 
 /**
- * gsi_trans_skb_add() - Add a socket transfer to a transaction
+ * ipa_trans_skb_add() - Add a socket transfer to a transaction
  * @trans:	Transaction
  * @skb:	Socket buffer for transfer (outbound)
  *
  * Return:	0, or -EMSGSIZE if socket data won't fit in transaction.
  */
-int gsi_trans_skb_add(struct gsi_trans *trans, struct sk_buff *skb);
+int ipa_trans_skb_add(struct ipa_trans *trans, struct sk_buff *skb);
 
 /**
- * gsi_trans_commit() - Commit a GSI transaction
+ * ipa_trans_commit() - Commit a GSI transaction
  * @trans:	Transaction to commit
  * @ring_db:	Whether to tell the hardware about these queued transfers
  */
-void gsi_trans_commit(struct gsi_trans *trans, bool ring_db);
+void ipa_trans_commit(struct ipa_trans *trans, bool ring_db);
 
 /**
- * gsi_trans_commit_wait() - Commit a GSI transaction and wait for it
+ * ipa_trans_commit_wait() - Commit a GSI transaction and wait for it
  *			     to complete
  * @trans:	Transaction to commit
+ *
+ * Return:	0 if the transaction completed, or -ETIMEDOUT if it did
+ *		not complete within the timeout window
  */
-void gsi_trans_commit_wait(struct gsi_trans *trans);
+int ipa_trans_commit_wait(struct ipa_trans *trans);
 
 /**
  * gsi_trans_read_byte() - Issue a single byte read TRE on a channel
- * @gsi:	GSI pointer
+ * @dma_subsys: DMA subsystem pointer
  * @channel_id:	Channel on which to read a byte
  * @addr:	DMA address into which to transfer the one byte
  *
  * This is not a transaction operation at all.  It's defined here because
  * it needs to be done in coordination with other transaction activity.
  */
-int gsi_trans_read_byte(struct gsi *gsi, u32 channel_id, dma_addr_t addr);
+int gsi_trans_read_byte(struct ipa_dma *dma_subsys, u32 channel_id, dma_addr_t addr);
 
 /**
  * gsi_trans_read_byte_done() - Clean up after a single byte read TRE
- * @gsi:	GSI pointer
+ * @dma_subsys: DMA subsystem pointer
  * @channel_id:	Channel on which byte was read
  *
  * This function needs to be called to signal that the work related
  * to reading a byte initiated by gsi_trans_read_byte() is complete.
  */
-void gsi_trans_read_byte_done(struct gsi *gsi, u32 channel_id);
+void gsi_trans_read_byte_done(struct ipa_dma *dma_subsys, u32 channel_id);
 
-#endif /* _GSI_TRANS_H_ */
+#endif /* _IPA_TRANS_H_ */

-- 
2.98.0

