Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189289;
	b=BAoc1cHfrteZJttBPfxIOoT9wXp/7Rpr9jev7oWXCIfDuA/EnNdR8hOWcs4noFbzjex4
	 Qyh+r0HnaMDjbJmJAA8RSS0IBeXBlgUNJ4v2rKB3LNyEeie0aFABHSaOEQmB3aFba1/b7
	 1RQ1fxX2jSuQ4qB5vx0DBFCjnMNFlMoSH/ckxsHFDVPuM4m/geyVynjGhJ/5LqIGrcRh2
	 PzJXRNazG0NNpqkOOSLVR9wSn1N92KSAgq6KndJ7xstG0hUB2NYVj4BpZX6O8ouPcbRNK
	 O8lesoBAQuFh/kykwmkHConrGO2Pd1HTa455t7KnA0NCYSLuhPTzmLpWr1yYh5pdHmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189289;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=rSW4K4gALrSc5LUhotOzjV+vR5qqFpZGsrjvsxvdDQ0=;
	b=1RRSH4W7beRpRbffWUInyMOIvEAbISprNCQ1GQpXXI7Y8iqx9+8+AixWNkbOJWg/5uIQ
	 DioZ7R7Q6gu9XYahtAqH1IZk+l7b5vRxNWKlyzmXgKFUKlDm2LSueGs4HkWphz2cdmcRC
	 VxQhxN90HTPMqRbbHUlkkQuuCkcRVgL5V9+JyWT1+aqZrZQkGmjYGJSjxKg1Yhs9ThFlp
	 tXyjtC78oDiujJFLLG+Opf4lr+id2BD+OSaFI011lJ0s4+IYY4Xa3Io5pW0jNSVZAZ22I
	 23vlJOxQXZ5UUvSkvVmIbGs/An2+/W6QYO586A1104xzAgf/k5k+IRxUS4VHDNbsuIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=o6bS0RXg;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=vlYbdml6;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4251260A2631
	for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 19:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4251260A2631
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=o6bS0RXg;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=vlYbdml6
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797189272; bh=rSW4K4gALrSc5LUhotOzjV+
	vR5qqFpZGsrjvsxvdDQ0=; b=o6bS0RXg47zjna/k9CwDwvlfoHI4yAKYoOOYzHhT6Z3d1XaXCu
	NMk1YaN/xpJ69NZ+2SZz/sm2mflMpbFaHABQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1797189272; bh=rSW4K4gALrSc5LUhotOzjV+
	vR5qqFpZGsrjvsxvdDQ0=; b=vlYbdml6gmrneZerKpaTnZ5qt+kcclTMRlxsvZvba9NVgfhLae
	gDdFZKGeE7jaT9HINNK9tvHabOpBiTsNpnFId+OoovrSiv6Sp5G/EbQ96hooFE5V+PsNvZPYGdN
	yYyMhVM5TUxAk7U/ZdcW9ITY13GgpXr8U622sNwxvAmDNiQlC5bUCkmpyuNG+r0SP0k+uqUloz7
	9aJxjVUBibnGVFu2JUYHg9jAiuDOBmPpvVrAr9TbeAKhDUrRHpZXcI3KPi2ULtH3WPCW6qog7Fh
	2RZudZLDhP9cKoLakCYsh4F+WNmmPQurt5hk4AegEj8i3fud+1++38ZwVa0AKfMG8LA==;
Message-Instance: m=1; h=sha256:Rd37zOp7/v14FykJBAYKCfV9ZtzzhSUj8AfIsLdy
	Qlw=:jo5R+24A6VbydY6Z/eIiGn1oyl5oxc7arFbyZhnVtJg=;
DKIM2-Signature: i=1; m=1; t=1797189272; d=mainlining.org; mf=PHNldG90YXVA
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
	cm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:rj0JB5cs8OmcQQgTmCkLNj2G
	lCW3GAhKoZkU86iq9lopTjvcSAS5qAFhKGZlc8Mxzolaw6t+So+kqp7MiNfiBg==|
	v2-mldsa44-20261206:mldsa44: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
	298AAAAAABQkN0s=|v2-rsa-20261206:rsa-sha256:fVEILmar87Vcn+u493WQx33Fb9CG
	QBLv3IGSIVowQPn3lexatAid1TwEvU+MijFGkicRXpn6Te0kAONVRtTiQkvxuhDa4Q2hqA8R
	mvxf1rkJiPJN4Ot/RU9nBRMfAWhpb4E3zdTqg6pVcau0tLbBvdQmurIcK+E+7S3u4EmmEF+c
	fQ1+9z1924I8iOmG7kzJXvbce4lyJngTN2/HTBhWvvmiLqpUdIQ4p5Jc3YeJW5bGfQjjllJk
	8LRSYKiGZwhxNgklur+6cTRZIUDi1vf/7TUeHWV0T6rQFoupBj4o9Il0nB1GjqqUcmMyy3qb
	rd1X7oVe54qvY57Ez6zZcHamog==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Sun, 13 Dec 2026 22:14:23 +0300
Subject: [PATCH v3 12/16] net: ipa: add support for IPA v2 microcontroller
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
Message-Id: <20261213-qcom-ipa2-support-v3-12-1f3397d83fa1@mainlining.org>
References: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
In-Reply-To: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189253; l=18631;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=jo5R+24A6VbydY6Z/eIiGn1oyl5oxc7arFbyZhnVtJg=;
 b=6ycgRb1xCgZTpJcybcIqIZPNb8ZT59p+oznnAKPAHIcH+rWxLoBUHowOIz/e5Y3sD9oaJSwFY
 rxaBWGmbim0BHKvj9DQvrXUBClMfPStmTDqCkFy4tcHFJpCq18z2p/a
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
 drivers/net/ipa/ipa_qmi.c       |   9 ++
 drivers/net/ipa/ipa_uc.c        | 199 ++++++++++++++++++++++++++++------------
 drivers/net/ipa/ipa_uc.h        |  11 +++
 6 files changed, 196 insertions(+), 61 deletions(-)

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
index a8565f4ced64..6d01c6d10ad5 100644
--- a/drivers/net/ipa/ipa_qmi.c
+++ b/drivers/net/ipa/ipa_qmi.c
@@ -148,6 +148,15 @@ static void ipa_qmi_indication(struct ipa_qmi *ipa_qmi)
  * with the AP sending the modem an INIT_DRIVER request.  Within
  * that request, the uc_loaded flag will be zero (false) for an
  * initial boot, non-zero (true) for a subsequent (SSR) boot.
+ *
+ * Concurrency: the handshake flags are plain bools updated from
+ * several contexts without a lock; each setter stores its flag with
+ * smp_store_mb() before checking them all, so concurrent setters
+ * cannot both miss a flag on a weakly ordered CPU.  The remaining
+ * races are bounded - racing the clears in ipa_server_bye() can at
+ * worst start the modem after it went down or send the indication
+ * twice.  A lock would have to be held across ipa_modem_start() and
+ * the data-format negotiation, which the QMI workqueues also reach.
  */
 static void ipa_qmi_ready(struct ipa_qmi *ipa_qmi)
 {
diff --git a/drivers/net/ipa/ipa_uc.c b/drivers/net/ipa/ipa_uc.c
index dc7e92f2a4fb..73e576d47e39 100644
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
@@ -153,20 +173,30 @@ static void ipa_uc_response_hdlr(struct ipa *ipa)
 	 * We can drop the power reference taken in ipa_uc_power() once we
 	 * know the microcontroller has finished its initialization.
 	 */
-	switch (shared->response) {
+	switch (response) {
 	case IPA_UC_RESPONSE_INIT_COMPLETED:
-		if (ipa->uc_powered) {
-			ipa->uc_loaded = true;
-			ipa_power_retention(ipa, true);
+		if (ipa->uc_loaded)
+			break;
+		/* The modem can boot (and load the microcontroller) before
+		 * this driver probes, in which case no SSR "before powerup"
+		 * event has set uc_powered.  The uC-ready signal is what
+		 * completes the IPA QMI handshake on v2.x, so accept it
+		 * regardless, and only drop the power reference if we
+		 * actually took one.
+		 */
+		if (!ipa->uc_powered)
+			dev_dbg(dev, "uC ready before modem powerup event\n");
+		else
 			(void)pm_runtime_put_autosuspend(dev);
-			ipa->uc_powered = false;
-		} else {
-			dev_warn(dev, "unexpected init_completed response\n");
-		}
+		ipa->uc_powered = false;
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
@@ -180,11 +210,41 @@ void ipa_uc_interrupt_handler(struct ipa *ipa, enum ipa_irq_id irq_id)
 		ipa_uc_response_hdlr(ipa);
 }
 
+/* Pick up a uC INIT_COMPLETED response that arrived before this driver
+ * enabled its interrupt (for example, the modem booted long before ipa.ko
+ * was loaded).  The response stays in the shared area until the AP writes
+ * a new command, so it can be recovered here.
+ */
+void ipa_uc_check_ready(struct ipa *ipa)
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
+	/*
+	 * The uC may have signalled INIT_COMPLETED before this driver
+	 * enabled its interrupt; recover that now, while the UC interrupts
+	 * are still masked.  This also keeps the response handler
+	 * single-threaded: it is otherwise reachable only from the
+	 * (single-threaded) ISR, and a concurrent call could drop the
+	 * proxy power reference twice.  The recovery must run before the
+	 * QMI setup: the service lookup there can immediately trigger the
+	 * INIT_DRIVER request, which must see the up-to-date uc_loaded
+	 * flag.
+	 */
+	ipa_uc_check_ready(ipa);
+
 	ipa_interrupt_enable(ipa, IPA_IRQ_UC_0);
 	ipa_interrupt_enable(ipa, IPA_IRQ_UC_1);
 }
@@ -194,8 +254,16 @@ void ipa_uc_deconfig(struct ipa *ipa)
 {
 	struct device *dev = ipa->dev;
 
-	ipa_interrupt_disable(ipa, IPA_IRQ_UC_1);
-	ipa_interrupt_disable(ipa, IPA_IRQ_UC_0);
+	/*
+	 * Quiesce the UC interrupts: masking alone is not enough,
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
 
@@ -214,6 +282,15 @@ void ipa_uc_power(struct ipa *ipa)
 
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
@@ -229,16 +306,16 @@ void ipa_uc_power(struct ipa *ipa)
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
diff --git a/drivers/net/ipa/ipa_uc.h b/drivers/net/ipa/ipa_uc.h
index 12997ecf5faa..5d0c875be7c2 100644
--- a/drivers/net/ipa/ipa_uc.h
+++ b/drivers/net/ipa/ipa_uc.h
@@ -41,6 +41,17 @@ void ipa_uc_deconfig(struct ipa *ipa);
  */
 void ipa_uc_power(struct ipa *ipa);
 
+/**
+ * ipa_uc_check_ready() - Recover a missed uC INIT_COMPLETED response
+ * @ipa:	IPA pointer
+ *
+ * If the modem (and its IPA microcontroller) started before this driver
+ * registered its interrupt handler, the INIT_COMPLETED response from the
+ * microcontroller can be missed.  The response remains readable in the
+ * microcontroller shared area, so look for it there.
+ */
+void ipa_uc_check_ready(struct ipa *ipa);
+
 /**
  * ipa_uc_panic_notifier()
  * @ipa:	IPA pointer

-- 
2.56.1

