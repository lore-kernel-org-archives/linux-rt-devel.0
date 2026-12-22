Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950617;
	b=ZFgfoshrEv0IoheNWBav8gTOCHwp1au5f9GCoZDqMA9DbaA9RI60CDiYKZSH2EWYWvNi
	 5aVIYKmeyMMJmmnFt2ijK9dRim8ch3BRlabuCsWz5To4cf3Ro42ia+AuJDnKHefUOmVWa
	 uKCRRB0yNUiK+EWHL7+jHAW1u5XufSE3WQL+OorCb2aFbSKQsCqEUUYUp8x+dVmQJBom4
	 4GcpTS73+bDlbkvb+Iier4JDJdqFHi19vAPrSUkNuCz0mXz3N7ONDf63Uq2xy2+nLmd9Y
	 sDI1NXG/ReKk2GfsEUL8ajgl9wmsrgpzID+t8VZyH3U9OlySA9yoRLYNbSGAscLUUag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950617;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=sFTCgptp0BU51NzpdWO3jvOwjAzl7pofwgUUvmpvxbM=;
	b=vuJj7DY5QKjGCajvL0g7lqRvFyn5O6yPOJN3n27v35nAmjholEdfcwjRMSEZNP1vgd/K
	 r6LNLDOI5zrgHgIPI2cS+7WzXco2KGQEs+qxmb00q8PfklbvP9PGvlI+slbWyVJAllkh2
	 BcWKQl9rBxA2AV5QuJrwYJWNtvzWFpsvPIOnuWCs7idTmgUspM2UZ8vzTvfpOGsJvtuqX
	 zDpY6OryWwEkdZZDkFVlffcdUBy/XD9P6xC/69KdJrvbAYbgBsKZAG2Oor7KmCWhDVrcX
	 y9OY+0sXslCuqA1A+YXatzHvTPDzhBYovOi6DApFP2nBFoOrk9BdMDOMyCAqbFaJX2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=DDhmWIkN;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=A831aSMl;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E162606A68A
	for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 14:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E162606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=DDhmWIkN;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=A831aSMl
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950613; bh=sFTCgptp0BU51NzpdWO3jvO
	wjAzl7pofwgUUvmpvxbM=; b=DDhmWIkNijpPcgGrxI8dm/OOy6Qs2YomX49z6eRTuHG8+3Sm/a
	PbQT06BM3ZhpgVrdA+VLq6xc0sR1GgXHeWAQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797950613; bh=sFTCgptp0BU51NzpdWO3jvO
	wjAzl7pofwgUUvmpvxbM=; b=A831aSMl1l2NrP27XUKwLTutsSt9hcy7PGFD6l7t8Kj0+wEOzw
	SiTVy55il6ywQxKAGkut5Y/TdWirbHBc5ei6h5WhD1M79j4m30TMzw4WOc6pb7KPlT+2Cmu/wxD
	BwKRXLEnhGks5ltmZHGawaAHPrAOX5QA6AqO2O7TbqNTuxukah/w9R2nr58k3krI/JkZdCVjF3i
	T0HFc93Fi71dqIbxLkPfNtgIki1526uAQiMp5Fp6PZW6r6M1PrnkVxfSmGGrZoAjbVxmKRfkbOz
	GXU818tyk3Bl33cdHcuJRfkNqsWlATzqyC8XXOBxFCwk/i0EibSHeRBnVpXrFUssBZQ==;
Message-Instance: m=1; h=sha256:QO2W6fktyg+BJoXuGmhTOik1UeoBp1snp05Ezh9S
	qeM=:ZAQB+nsO87qj5HY7plNCakdbOE3LU+6gnWDaNUx9c/c=;
DKIM2-Signature: i=1; m=1; t=1797950613; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PHJvc3RlZHRAZ29vZG1pcy5vcmc+,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,
	PGFncm9zc0BrZXJuZWwub3JnPg==,PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNscmt3bGxt
	c0BrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0QGtlcm5lbC5v
	cmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lv
	QGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVsLm9yZz4=,PHJv
	YmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5lbC5vcmc+,PGJpZ2Vhc3lAbGludXRyb25peC5k
	ZT4=,PGxpbnV4LXJ0LWRldmVsQGxpc3RzLmxpbnV4LmRldj4=,PGFuZHJldytuZXRkZXZAbHVu
	bi5jaD4=,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3Jn
	Pg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdlci5rZXJu
	ZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2Z2VyLmtl
	cm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:971XCjwHMqHqZ5aestBifTt0
	hc/U5MeadjX31MHsxMBcB0h4ZtSTzzf9z5hBxJ/dD3P+CxMzFIGgLjggCmKPCg==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAAAsiMj0=|v2-rsa-20261206:rsa-sha256:iuVhkQ5OVYc9UaRER5OzktXwWo9D
	9INMXLsyLRhV5uw39oGBvf9SuAWYiUeMnxFP6Ba5hykCFSqP2gAw0y8DfmOl5EdJzmSX56xn
	r/cpZHSs0qahC/3yzrwtPVHHe4W4XV7QyWAwGrBxn7hYtD8FRHEnufK0YlSQOPv28QDMTdZZ
	WdKHF7MAnce7OipiX08OkrOcq/JJAlMHfIW/K77wLhLrZkvcJei4iz3vWi1vHIgmQJsIDXwv
	a6IIYPcdb9U3piHZtZ+qaj/HKvgSg7Xcsb9GlS8BN27g2sF5VA7iK98LkPkzFYyp/8pHu3wT
	YyiGU8bieWh0XoKee1moHge+1Q==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Tue, 22 Dec 2026 17:43:26 +0300
Subject: [PATCH v4 12/16] net: ipa: add support for IPA v2 microcontroller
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
Message-Id: <20261222-qcom-ipa2-support-v4-12-ac7b6601260d@mainlining.org>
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
 linux-rt-devel@lists.linux.dev, Sireesh Kodali <sireeshkodali1@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797950597; l=19040;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=ZAQB+nsO87qj5HY7plNCakdbOE3LU+6gnWDaNUx9c/c=;
 b=TEgYWivcG81r+e5tGFg+O/OYHoptzTZQWPlkkkH4Tf0pGWBT3nj2/6GNLm11mhgpXrVJvumfk
 5M9qOawaRe4A6wv54BiuxW7zpp4z/AtTkhr9PnB5mLSVSNaEuRkYois
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

IPA v2.x uses the same AP/microcontroller shared memory block as v3.x.
The v2 layout has no high 32 bits of the command parameter, but has an
extra reserved field after event_param, so response through event_param
sit four bytes lower than in v3 while first_error_address onward are at
the same offsets; the reserved fields are placed differently.  Add a v2
arm to the ipa_uc_mem_area union and access members through the
UC_FIELD() macro, which selects the arm matching the IPA version.

Also signal QMI readiness from the microcontroller response handler.
With IPA v2.x the modem does not send a DRIVER_INIT_COMPLETE request,
so the uC INIT_COMPLETED response is the only source of uc_ready;
without the signal the QMI handshake never completes and the netdev
never comes up.  The response handler changes apply to all versions:
accept an INIT_COMPLETED response even when no SSR "before powerup"
event armed a proxy power reference (the modem can boot and load the
uC before the driver probes), and ignore duplicate responses once the
uC is loaded.  A INIT_COMPLETED that arrived before the interrupt was
enabled is recovered by ipa_uc_check_ready(), called from
ipa_uc_config() while the UC interrupts are still masked: this runs
before the QMI setup, so the INIT_DRIVER request sees the up-to-date
uc_loaded flag, and it keeps the response handler single-threaded so
the proxy power reference cannot be dropped twice; it delegates to
the same response handler.  A uC that
is already loaded is not reloaded on modem SSR (the INIT_DRIVER request
skips the uC load), so ipa_uc_power() does not take the proxy power
reference in that case - nothing would drop it.

This adds the first IPA IRQ-thread -> QMI edge.  On IPA v2.x the UC
response handler is the only source of uc_ready, so quiesce the
microcontroller interrupts (mask them and synchronize_irq()) at the
start of ipa_remove(), before the modem is stopped: a response
interrupt landing later would reach released QMI handles, or restart
the netdev after ipa_remove() has stopped it, leaving it pointing at
the freed IPA structure.  Quiescing before the stop closes that window
as well: an in-flight handler's ipa_modem_start() cannot get past its
state check while the modem is still running, and synchronize_irq()
waits for any handler already running.  ipa_uc_deconfig() quiesces
the interrupts as well, so the error-path teardowns in ipa_config()
and ipa_probe() cannot be raced by an in-flight handler either; the
quiesce here just makes that one a no-op.

Document the two layouts in the kernel-doc for the union, and note in
ipa_qmi_ready() that the handshake flags are updated from several
contexts without a lock, with the setters' stores ordered by
smp_store_mb().

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/net/ipa/ipa_interrupt.c |  14 +++
 drivers/net/ipa/ipa_interrupt.h |  11 +++
 drivers/net/ipa/ipa_main.c      |  13 +++
 drivers/net/ipa/ipa_qmi.c       |  18 ++++
 drivers/net/ipa/ipa_uc.c        | 205 +++++++++++++++++++++++++++++-----------
 5 files changed, 204 insertions(+), 57 deletions(-)

diff --git a/drivers/net/ipa/ipa_interrupt.c b/drivers/net/ipa/ipa_interrupt.c
index 766b094eb069..7a2d94367ec6 100644
--- a/drivers/net/ipa/ipa_interrupt.c
+++ b/drivers/net/ipa/ipa_interrupt.c
@@ -177,6 +177,20 @@ void ipa_interrupt_disable(struct ipa *ipa, enum ipa_irq_id ipa_irq)
 	ipa_interrupt_enabled_update(ipa);
 }
 
+/* Mask the microcontroller interrupts and wait for any in-flight handler
+ * to complete.  The UC response handler signals the QMI layer (on v2.x
+ * the only source of uc_ready), so callers tearing down QMI state must
+ * quiesce the UC interrupts first: masking alone is not enough, because
+ * an already-running ipa_isr_thread() cached the enabled mask at entry
+ * and can still dispatch a UC interrupt.
+ */
+void ipa_interrupt_uc_quiesce(struct ipa *ipa)
+{
+	ipa_interrupt_disable(ipa, IPA_IRQ_UC_1);
+	ipa_interrupt_disable(ipa, IPA_IRQ_UC_0);
+	synchronize_irq(ipa->interrupt->irq);
+}
+
 void ipa_interrupt_irq_disable(struct ipa *ipa)
 {
 	disable_irq(ipa->interrupt->irq);
diff --git a/drivers/net/ipa/ipa_interrupt.h b/drivers/net/ipa/ipa_interrupt.h
index d11c4af14fa2..9ffb6da6001e 100644
--- a/drivers/net/ipa/ipa_interrupt.h
+++ b/drivers/net/ipa/ipa_interrupt.h
@@ -61,6 +61,17 @@ void ipa_interrupt_enable(struct ipa *ipa, enum ipa_irq_id ipa_irq);
  */
 void ipa_interrupt_disable(struct ipa *ipa, enum ipa_irq_id ipa_irq);
 
+/**
+ * ipa_interrupt_uc_quiesce() - Quiesce the microcontroller interrupts
+ * @ipa:	IPA pointer
+ *
+ * Masks the two microcontroller interrupt types and waits for any
+ * in-flight IPA IRQ handler to complete.  The UC response handler
+ * signals the QMI layer, so this must be called before tearing down
+ * the QMI handles.
+ */
+void ipa_interrupt_uc_quiesce(struct ipa *ipa);
+
 /**
  * ipa_interrupt_irq_enable() - Enable IPA interrupts
  * @ipa:	IPA pointer
diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
index 334d49457d21..51487ae6210d 100644
--- a/drivers/net/ipa/ipa_main.c
+++ b/drivers/net/ipa/ipa_main.c
@@ -964,6 +964,19 @@ static void ipa_remove(struct platform_device *pdev)
 	if (WARN_ON(ret < 0))
 		goto out_power_put;
 
+	/* Quiesce the microcontroller interrupts before stopping the modem:
+	 * on v2.x the UC response handler is the only source of uc_ready, and
+	 * a response interrupt landing later would reach the released QMI
+	 * handles - or restart the netdev after ipa_modem_stop() below,
+	 * leaving it pointing at the freed IPA structure.  Masking alone is
+	 * not enough (an already-running ipa_isr_thread() can still dispatch
+	 * a UC interrupt), so quiesce also waits for in-flight handlers;
+	 * with the modem still running, a racing ipa_modem_start() cannot
+	 * get past its state check.  ipa_uc_deconfig() runs later and
+	 * tolerates the interrupts already being masked.
+	 */
+	ipa_interrupt_uc_quiesce(ipa);
+
 	if (ipa->setup_complete) {
 		ret = ipa_modem_stop(ipa);
 		/* If starting or stopping is in progress, try once more */
diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
index 6d0aeaae4a71..44582c76cc2d 100644
--- a/drivers/net/ipa/ipa_qmi.c
+++ b/drivers/net/ipa/ipa_qmi.c
@@ -157,6 +157,24 @@ static void ipa_qmi_indication(struct ipa_qmi *ipa_qmi)
  * with the AP sending the modem an INIT_DRIVER request.  Within
  * that request, the uc_loaded flag will be zero (false) for an
  * initial boot, non-zero (true) for a subsequent (SSR) boot.
+ *
+ * Concurrency: the handshake flags are plain bools updated from
+ * several contexts (the QMI workqueues, init_driver_work, and the UC
+ * interrupt thread) without a lock.  The setters that raise the
+ * gating flags (modem_ready, uc_ready, indication_requested) store
+ * them with smp_store_mb() and the checks read them with
+ * smp_load_acquire(),
+ * so a setter that observes a flag also sees the state the other
+ * setters left it in.  That is ordering, not exclusion: two setters
+ * racing can each load a stale sibling and return early - the flags
+ * are sticky and a later handshake event re-runs the check - and two
+ * callers that both reach the indication can send it twice, since
+ * indication_sent is a plain check-then-act.  Both races are bounded:
+ * ipa_modem_start() guards itself with a state cmpxchg, the
+ * indication is an idempotent notification, and racing the
+ * ipa_server_bye() clears can at worst start the modem after it went
+ * down.  A lock would have to be held across ipa_modem_start() and
+ * the data-format negotiation, which the QMI workqueues also reach.
  */
 static void ipa_qmi_ready(struct ipa_qmi *ipa_qmi)
 {
diff --git a/drivers/net/ipa/ipa_uc.c b/drivers/net/ipa/ipa_uc.c
index dc7e92f2a4fb..c50ec2893a85 100644
--- a/drivers/net/ipa/ipa_uc.c
+++ b/drivers/net/ipa/ipa_uc.c
@@ -42,51 +42,71 @@
 #define IPA_SEND_DELAY		100	/* microseconds */
 
 /**
- * struct ipa_uc_mem_area - AP/microcontroller shared memory area
- * @command:		command code (AP->microcontroller)
- * @reserved0:		reserved bytes; avoid reading or writing
- * @command_param:	low 32 bits of command parameter (AP->microcontroller)
- * @command_param_hi:	high 32 bits of command parameter (AP->microcontroller)
- *
- * @response:		response code (microcontroller->AP)
- * @reserved1:		reserved bytes; avoid reading or writing
- * @response_param:	response parameter (microcontroller->AP)
- *
- * @event:		event code (microcontroller->AP)
- * @reserved2:		reserved bytes; avoid reading or writing
- * @event_param:	event parameter (microcontroller->AP)
- *
- * @first_error_address: address of first error-source on SNOC
- * @hw_state:		state of hardware (including error type information)
- * @warning_counter:	counter of non-fatal hardware errors
- * @reserved3:		reserved bytes; avoid reading or writing
- * @interface_version:	hardware-reported interface version
- * @reserved4:		reserved bytes; avoid reading or writing
+ * union ipa_uc_mem_area - AP/microcontroller shared memory area
+ * @v2:		IPA v2.x layout; no command_param_hi, so response,
+ *		response_param, event and event_param sit four bytes lower
+ *		than in the v3 layout
+ * @v3:		IPA v3.x layout
  *
  * A shared memory area at the base of IPA resident memory is used for
  * communication with the microcontroller.  The region is 128 bytes in
  * size, but only the first 40 bytes (structured this way) are used.
+ *
+ * The v2.x layout has no high 32 bits of command parameter, and
+ * instead has an extra reserved field after event_param: response
+ * through event_param therefore sit four bytes lower than in the
+ * v3.x layout, while first_error_address onward are at the same
+ * offsets in both arms.  The reserved fields are placed differently
+ * in each arm.  Access members only through the UC_FIELD() macro,
+ * which selects the arm matching the IPA version; reserved bytes
+ * must not be read or written.
  */
-struct ipa_uc_mem_area {
-	u8 command;		/* enum ipa_uc_command */
-	u8 reserved0[3];
-	__le32 command_param;
-	__le32 command_param_hi;
-	u8 response;		/* enum ipa_uc_response */
-	u8 reserved1[3];
-	__le32 response_param;
-	u8 event;		/* enum ipa_uc_event */
-	u8 reserved2[3];
-
-	__le32 event_param;
-	__le32 first_error_address;
-	u8 hw_state;
-	u8 warning_counter;
-	__le16 reserved3;
-	__le16 interface_version;
-	__le16 reserved4;
+union ipa_uc_mem_area {
+	struct {
+		u8 command;		/* enum ipa_uc_command */
+		u8 reserved0[3];
+		__le32 command_param;
+		u8 response;		/* enum ipa_uc_response */
+		u8 reserved1[3];
+		__le32 response_param;
+		u8 event;		/* enum ipa_uc_event */
+		u8 reserved2[3];
+
+		__le32 event_param;
+		__le32 reserved3;
+		__le32 first_error_address;
+		u8 hw_state;
+		u8 warning_counter;
+		__le16 reserved4;
+		__le16 interface_version;
+		__le16 reserved5;
+	} v2;
+	struct {
+		u8 command;		/* enum ipa_uc_command */
+		u8 reserved0[3];
+		__le32 command_param;
+		__le32 command_param_hi;
+		u8 response;		/* enum ipa_uc_response */
+		u8 reserved1[3];
+		__le32 response_param;
+		u8 event;		/* enum ipa_uc_event */
+		u8 reserved2[3];
+
+		__le32 event_param;
+		__le32 first_error_address;
+		u8 hw_state;
+		u8 warning_counter;
+		__le16 reserved3;
+		__le16 interface_version;
+		__le16 reserved4;
+	} v3;
 };
 
+#define UC_FIELD(_ipa, _field)					\
+	(*(((_ipa)->version >= IPA_VERSION_3_0) ?		\
+	   &(ipa_uc_shared(_ipa)->v3._field) :			\
+	   &(ipa_uc_shared(_ipa)->v2._field)))
+
 /** enum ipa_uc_command - commands from the AP to the microcontroller */
 enum ipa_uc_command {
 	IPA_UC_COMMAND_NO_OP		= 0x0,
@@ -117,7 +137,7 @@ enum ipa_uc_event {
 	IPA_UC_EVENT_LOG_INFO		= 0x2,
 };
 
-static struct ipa_uc_mem_area *ipa_uc_shared(struct ipa *ipa)
+static union ipa_uc_mem_area *ipa_uc_shared(struct ipa *ipa)
 {
 	const struct ipa_mem *mem = ipa_mem_find(ipa, IPA_MEM_UC_SHARED);
 	u32 offset = ipa->mem_offset + mem->offset;
@@ -128,22 +148,22 @@ static struct ipa_uc_mem_area *ipa_uc_shared(struct ipa *ipa)
 /* Microcontroller event IPA interrupt handler */
 static void ipa_uc_event_handler(struct ipa *ipa)
 {
-	struct ipa_uc_mem_area *shared = ipa_uc_shared(ipa);
 	struct device *dev = ipa->dev;
+	u32 event = UC_FIELD(ipa, event);
 
-	if (shared->event == IPA_UC_EVENT_ERROR)
+	if (event == IPA_UC_EVENT_ERROR)
 		dev_err(dev, "microcontroller error event\n");
-	else if (shared->event != IPA_UC_EVENT_LOG_INFO)
+	else if (event != IPA_UC_EVENT_LOG_INFO)
 		dev_err(dev, "unsupported microcontroller event %u\n",
-			shared->event);
+			event);
 	/* The LOG_INFO event can be safely ignored */
 }
 
 /* Microcontroller response IPA interrupt handler */
 static void ipa_uc_response_hdlr(struct ipa *ipa)
 {
-	struct ipa_uc_mem_area *shared = ipa_uc_shared(ipa);
 	struct device *dev = ipa->dev;
+	u32 response = UC_FIELD(ipa, response);
 
 	/* An INIT_COMPLETED response message is sent to the AP by the
 	 * microcontroller when it is operational.  Other than this, the AP
@@ -153,20 +173,33 @@ static void ipa_uc_response_hdlr(struct ipa *ipa)
 	 * We can drop the power reference taken in ipa_uc_power() once we
 	 * know the microcontroller has finished its initialization.
 	 */
-	switch (shared->response) {
+	switch (response) {
 	case IPA_UC_RESPONSE_INIT_COMPLETED:
+		if (ipa->uc_loaded)
+			break;
+		/* The modem can boot (and load the microcontroller) before
+		 * this driver probes, in which case no SSR "before powerup"
+		 * event has set uc_powered.  The uC-ready signal is what
+		 * completes the IPA QMI handshake on v2.x, so accept it
+		 * regardless.  Drop the power reference and clear
+		 * uc_powered only together: clearing unconditionally could
+		 * overwrite a concurrent ipa_uc_power() store, hiding its
+		 * reference from ipa_uc_deconfig().
+		 */
 		if (ipa->uc_powered) {
-			ipa->uc_loaded = true;
-			ipa_power_retention(ipa, true);
 			(void)pm_runtime_put_autosuspend(dev);
 			ipa->uc_powered = false;
 		} else {
-			dev_warn(dev, "unexpected init_completed response\n");
+			dev_dbg(dev, "uC ready before modem powerup event\n");
 		}
+		ipa->uc_loaded = true;
+		ipa_power_retention(ipa, true);
+		dev_dbg(dev, "microcontroller ready; signalling QMI\n");
+		ipa_qmi_signal_uc_loaded(ipa);
 		break;
 	default:
 		dev_warn(dev, "unsupported microcontroller response %u\n",
-			 shared->response);
+			 response);
 		break;
 	}
 }
@@ -180,11 +213,53 @@ void ipa_uc_interrupt_handler(struct ipa *ipa, enum ipa_irq_id irq_id)
 		ipa_uc_response_hdlr(ipa);
 }
 
+/**
+ * ipa_uc_check_ready() - Recover a missed uC INIT_COMPLETED response
+ * @ipa:	IPA pointer
+ *
+ * If the modem (and its IPA microcontroller) started before this driver
+ * registered its interrupt handler, the INIT_COMPLETED response from the
+ * microcontroller can be missed.  The response remains readable in the
+ * microcontroller shared area until the AP writes a new command, so look
+ * for it here and run the normal response handler.
+ */
+static void ipa_uc_check_ready(struct ipa *ipa)
+{
+	if (UC_FIELD(ipa, response) != IPA_UC_RESPONSE_INIT_COMPLETED)
+		return;
+
+	/* Run the normal response handler, which deals with the power
+	 * reference, the uc_loaded flag and signalling the QMI layer.
+	 */
+	ipa_uc_response_hdlr(ipa);
+}
+
 /* Configure the IPA microcontroller subsystem */
 void ipa_uc_config(struct ipa *ipa)
 {
 	ipa->uc_powered = false;
 	ipa->uc_loaded = false;
+
+	/* The uC may have signalled INIT_COMPLETED before this driver
+	 * enabled its interrupt; recover that now, while the UC interrupts
+	 * are still masked.  This also keeps the response handler
+	 * single-threaded: it is otherwise reachable only from the
+	 * (single-threaded) ISR, and a concurrent call could drop the
+	 * proxy power reference twice.  The recovery must run before the
+	 * QMI setup: the service lookup there can immediately trigger the
+	 * INIT_DRIVER request, which must see the up-to-date uc_loaded
+	 * flag.
+	 *
+	 * v2.x only: on v3+ a stale response must be ignored, as the
+	 * upstream driver does.  Adopting it would set uc_loaded, so
+	 * INIT_DRIVER would carry skip_uc_load; the microcontroller is
+	 * then not loaded, and DRIVER_INIT_COMPLETE - a one-shot report
+	 * tied to that load - never arrives, leaving the QMI handshake
+	 * incomplete forever.
+	 */
+	if (ipa->version <= IPA_VERSION_2_6L)
+		ipa_uc_check_ready(ipa);
+
 	ipa_interrupt_enable(ipa, IPA_IRQ_UC_0);
 	ipa_interrupt_enable(ipa, IPA_IRQ_UC_1);
 }
@@ -194,8 +269,15 @@ void ipa_uc_deconfig(struct ipa *ipa)
 {
 	struct device *dev = ipa->dev;
 
-	ipa_interrupt_disable(ipa, IPA_IRQ_UC_1);
-	ipa_interrupt_disable(ipa, IPA_IRQ_UC_0);
+	/* Quiesce the UC interrupts: masking alone is not enough,
+	 * because an in-flight ipa_isr_thread() cached the enabled mask
+	 * at entry and could still dispatch a UC response.  A response
+	 * handler running after this point could re-enable power
+	 * retention (which the uc_loaded check below would skip) or drop
+	 * the proxy power reference a second time.
+	 */
+	ipa_interrupt_uc_quiesce(ipa);
+
 	if (ipa->uc_loaded)
 		ipa_power_retention(ipa, false);
 
@@ -214,6 +296,15 @@ void ipa_uc_power(struct ipa *ipa)
 
 	if (already)
 		return;
+
+	/* If the microcontroller is already loaded, the INIT_DRIVER
+	 * request will tell the modem to skip the uC load, so no
+	 * INIT_COMPLETED response - and thus no drop of this reference -
+	 * will follow; don't take one.
+	 */
+	if (ipa->uc_loaded)
+		return;
+
 	already = true;		/* Only do this on first boot */
 
 	/* This power reference dropped in ipa_uc_response_hdlr() above */
@@ -229,16 +320,16 @@ void ipa_uc_power(struct ipa *ipa)
 /* Send a command to the microcontroller */
 static void send_uc_command(struct ipa *ipa, u32 command, u32 command_param)
 {
-	struct ipa_uc_mem_area *shared = ipa_uc_shared(ipa);
 	const struct reg *reg;
 	u32 val;
 
 	/* Fill in the command data */
-	shared->command = command;
-	shared->command_param = cpu_to_le32(command_param);
-	shared->command_param_hi = 0;
-	shared->response = 0;
-	shared->response_param = 0;
+	UC_FIELD(ipa, command) = command;
+	UC_FIELD(ipa, command_param) = cpu_to_le32(command_param);
+	if (ipa->version >= IPA_VERSION_3_0)
+		ipa_uc_shared(ipa)->v3.command_param_hi = 0;
+	UC_FIELD(ipa, response) = 0;
+	UC_FIELD(ipa, response_param) = 0;
 
 	/* Use an interrupt to tell the microcontroller the command is ready */
 	reg = ipa_reg(ipa, IPA_IRQ_UC);

-- 
2.98.0

