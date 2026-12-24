Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118803;
	b=GCS+wYz3Rq+m5o70yBnw4q/fG5NW57D/484OkSuhl6Hn5CsvwHWHxkCWlWO5PZZAlxzZ
	 tLTihUFkTnuTLmWgqLehGUEkDAzNJ4bWH400iJcDLMNdOtGpW3WzIM/oemQpx/WE5RCyv
	 pxby3SnbmZmq5z9lZ5wF6Rg9+vHWXeMZG3T84pyfh/LEX46MBXCvxWBdnmDAu+vWzCpV5
	 Hn5RpU9bq7+7d3Mx8fLxO0AmSqJbdvf5RjqzeF5HVpOLp5M4ZQpwGU1exnjuQuzPPJhtN
	 vDXMxyjS+pVNvHiBNbgrhi7iFs6ShJ7UloQiRTSG4mmdgcXVBpyvXeesgY+oW/lX20A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118803;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4NgKnPuYxjz9n+skZaj4pQbxLhujGvZaEsJYjWYO58I=;
	b=a/uw8hmBlXLW6hc/nkd9qWKiJ5oo6exnlw5py2WEUAxv2jTWmYjgeuArzEi9jfcSiapO
	 UnfVn2xdk9J/BoooGvy8fnBSe/v9flW+wbTVZCpvWZHzcecDEOf2ysLmoabZIB/iMR66i
	 sW+bdW2msVSIW9ZD7ma3MG3rxPiIAdPhNu3Ea1/zKQUUIkEtPRVEKXTfeGNtyfhuZ5xAK
	 vr3RmB1uQq56xSSJYfBdjYWcw0v+dqVcVXgyQ6Qg7JOK4OJd0OGBZz1MGlE2Vd39g40Gz
	 CZpEiNUd8Zhbz1Ewk3hoI4cKthvZeWBDLvMQgzkyOq7icu/6vWieVofew6JrXYKjNXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=INoVPias;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UCtZDn32;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E44F606A333
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 13:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E44F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=INoVPias;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UCtZDn32
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3pHi3283124
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 13:26:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4NgKnPuYxjz9n+skZaj4pQbxLhujGvZaEsJYjWYO58I=; b=INoVPiasgtrV6edD
	eLJgXhPW6vgKKWgjSFIq8le3Q7Q8qU/WsRn+HLaWEchySOSf7TmCt1PjiMyiZDp4
	/tM8FIaUwcuTBJtFpcxR+SEve9KKiYf6P4EoGdrJ5NMT4SomS1EMmy16gPQI8+PN
	kpJOcE/g3jaKzO8kCI555qnXJR5AvxrFLHXiejJ74qyz4RP/SJJSkdoAilZxKbBe
	9ilAG8ahQFkpdKfooUlP6ynoffBL5ZD6rKT/Cg+3zNA40t3wqFeYl1j3YnxPvwpw
	sm2xZIzRiOcGSq+7s+mqzzGqxP7oa4TnPdru7SCOLI+AygrzFBcr/YnKgS74TdDq
	ROIYfg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw72kc9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 13:26:41 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bba05c1250so3834604a91.2
        for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 05:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798118800; x=1798723600; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4NgKnPuYxjz9n+skZaj4pQbxLhujGvZaEsJYjWYO58I=;
        b=UCtZDn32rgA/+B1R7+0S2ayIZmnm6eY/ok7U+SUqr5Ro+YP3tMbTKm4/DEZgMf1j8a
         G11Th/2DW0B1vbaG8v2u7Ds17blBoj0yzrFCw2CCIa3KhNiILQXGn+Vn0qQELKmkzlrD
         JpBnoM0XbEROwRvEgwHZ6YATRpX6HUt4BLZn0IQO/JguthYN7BIyOmBME4geFpHTE1PY
         Hlc7YmKSTEwwI6efmMoDm6waG45rbuVd2MaWYPMtdobH2PsBBHHHPzkONxKX3hwBk1sP
         0y/pCOQj90he2gYKW4RuAsDTcPBG50uFKtqcVBkzUAiYGn0b5NBBHpsD1xvZDLpmu+m9
         eUqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118800; x=1798723600;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4NgKnPuYxjz9n+skZaj4pQbxLhujGvZaEsJYjWYO58I=;
        b=eYdddOQ2R3/BekB34kvlSC1WDPPxA61YGYZBxDk30DMyBfmnBcIq1+y4xHcJdrAiAJ
         FVT/hHx5XDBbSMB1SNFe+K7TGe/4FImOVe/PJIlTcgKjLXruy4Z4tskjp2X08nlFSn64
         Yy+YoIkRsTVnxJVVPumOed37sttGW3eIub/wGP296d1eVqtHPcpnZZfkiBgIxC79q1e0
         Jf9xQitmwMh5lOmjL+hnC6mBLCyY3O0FIvs53dxWu7dgxJyAOKRcvKwirrMKAMx5FZUG
         2+b9wasfAAQjRREBw3Ybvp84Kbo1vnjdCN1Z1O4rJMXKLB7hZKyWMDz2wjWNiVjbYsZd
         xD8g==
X-Forwarded-Encrypted: i=1; AL+hErHEHjaQSRZlId8l6tv/mj+Gy0RCOMsMZ+dm1rurMyORMiN3y+Uo5BZ92ZSvsvfNGsDSpcIRpYiptM7adS0qSg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHECQpbTL2paLwV5pPn4qPWOIw8WDzGK/spsrCXVoSUllQyWy+7
	1E7AE5ioUqGV9+45vcGEqpJ1YCGINJEtq1mX5FJYyqrlDzxiYEi05+KWfUoAIPmhcUbIpztO/VN
	r9KGjtSrokc9GWvz/9ZNYDT6/KENsVTgfcxl/evHX987VJVcIWzHT/hM+wYCEx7PFgKTyMg==
X-Gm-Gg: AZFdTZcM+t2P6PGSIW91hwOFHEd/DobyaZUCTiNJyNJzc9yMvywX6gZCyxFWFNFXIQe
	YAavu47zK3IWhMsEwkaf5+9YAOyx0Nj5orezIUpUE3IwZ/2uYbj/QxsOMo8BGuf0ekguBtz9rSc
	6h6T9WT82LpKW+ZJ5dr+A3McRRVDRhSZ+zsd/ogugORzvn1PjBhEF+6iIn8+Wu07AHYqXujuwWx
	Ig/Uq56Z3uaKzND7zKQOv1O/HliLeR6dfG7QbWbxLosYV6d1l07Qt4FYkmRhYU+U/QEDVz8ZogG
	Fz0E/D7AezY+EEKcG0iq0sn2Dm6HONnzfI+1ZGgRgJWJ6TDT/Bn4athKv1r0oelnsMpI3EgArac
	RnAgV/Z3kA+qqbc17ibL4qd5n4WHoxQusWqUt7uorrzxMw4BNCobBVTM6ykOiHQ07lI1k5SV+H7
	0RbxC8Tdu7tJdQ6SCSlOEaaFUZ6Z0SRTNXpze/48Ed7zWp9iLEy3i/X+16YzItEpSlpyU7YJMBb
	SoLz7qq6g==
X-Received: by 2002:a17:90a:d00d:b0:3bb:96bb:d149 with SMTP id 98e67ed59e1d1-3bbbb7c653dmr7930889a91.37.1798118800083;
        Thu, 24 Dec 2026 05:26:40 -0800 (PST)
X-Received: by 2002:a17:90a:d00d:b0:3bb:96bb:d149 with SMTP id 98e67ed59e1d1-3bbbb7c653dmr7930851a91.37.1798118799520;
        Thu, 24 Dec 2026 05:26:39 -0800 (PST)
Received: from hu-sivagupt-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm4215073a91.9.2026.12.24.05.26.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:26:39 -0800 (PST)
From: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 18:55:53 +0530
Subject: [PATCH RFC 3/4] mailbox: qcom-cpucp: support multiple regions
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
Message-Id: <20261224-mbox-v1-3-23822f62502a@oss.qualcomm.com>
References: <20261224-mbox-v1-0-23822f62502a@oss.qualcomm.com>
In-Reply-To: <20261224-mbox-v1-0-23822f62502a@oss.qualcomm.com>
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev,
        Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798118778; l=12961;
 i=sivansh.gupta@oss.qualcomm.com; s=20261009; h=from:subject:message-id;
 bh=uIEO1ehPD5I6YiWDcnyk1zmL+HGC9KOPCd6rojL5Ptg=;
 b=hdCpRP0z11LcQlap6Ufe4Iw9HLIStDGiJB8ahRQl426ltqHg04NScxp42bYGCJ0szjTMpPNOc
 xyEM/ghONenAcvmcGfK+HOQoDLglUzChUj4O+0X/iZVFWCR07we7E55
X-Developer-Key: i=sivansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=FlECOaX69DTzzKU8Gkt1zsAy0qNbAjbWuX+HULfCv/Q=
X-Proofpoint-GUID: j14SRvHAJY1tnrxWe61iYDw2UDYns7SW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX0KLZ6pzjoxoO
 OjTtsNx2NkWfiEU0TuuEuix9WLB3L3roqf8pg1UJaKuMVVysCOnXjOZZZup9zb+9aYMsIxBPCuu
 k1nCP9BiGAOGhWTicWB5N8+MjEAaKg6/7OuUIgVpC5rkaK0743kKpKh0YlOMzjebfbCE/ib9TEU
 GlFuZRmAMD6BDqfJ0pEAPxkQEBLm8KJVE16vVl9Gjjp8eJmxqJIdTotokY0am50t4LoA5GwUpgJ
 +Fc0kjTsM3Yl9i5xtebzxBIzhwUWKUzoR4K0psL3VO1j28C6r5Gld3iQTGiIBkbTMFzH93IrKbi
 m2KXhCBXfDDHlkviz4bpeht2S5UHdPZAVWgO6MppDuWt4IqBra3gz7cEoIhkZpUpoXw0iFlsWRp
 IAhEdu7XTzTsyYOQv42LxmTjwyYrxWklMLQNPkRotysxVgwJMA2zmQAQaSNIXBf29ecOtUkAgEg
 pcFWJlpiu77dlWfxIJQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX85Yv4ikUMJLe
 aDcscLqxdCEeYC5PXeoktRv9ifznPy0y/j+1DV+vV3fAxY0R17741fu321/NXOfw82upEXpy8lO
 eV7O9R6Q7m+LP1LV/hgKo3Ln2fNF1Qc=
X-Proofpoint-ORIG-GUID: j14SRvHAJY1tnrxWe61iYDw2UDYns7SW
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2d1d91 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=F1mQwStx83Mkul4kBLcA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240053

Add support for shared RX region and multiple TX regions.

Mailbox clients now encode the desired channel and region within the
passed cell value, the lower 8 bits describe the desired channel and
the rest describe the desired region.

The new driver also adds reference counting for channels in use, disables
them when no clients are using the channel.

Signed-off-by: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
---
 drivers/mailbox/qcom-cpucp-mbox.c | 277 +++++++++++++++++++++++++++-----------
 1 file changed, 197 insertions(+), 80 deletions(-)

diff --git a/drivers/mailbox/qcom-cpucp-mbox.c b/drivers/mailbox/qcom-cpucp-mbox.c
index b88ea2527265..1122ae4b5f29 100644
--- a/drivers/mailbox/qcom-cpucp-mbox.c
+++ b/drivers/mailbox/qcom-cpucp-mbox.c
@@ -12,6 +12,8 @@
 #include <linux/module.h>
 #include <linux/platform_device.h>
 
+#include <dt-bindings/mailbox/qcom-cpucp.h>
+
 #define APSS_CPUCP_MBOX_CMD_OFF			0x4
 
 /* Tx Registers */
@@ -25,6 +27,8 @@
 #define APSS_CPUCP_RX_MBOX_EN			0x4c00
 #define APSS_CPUCP_RX_MBOX_CMD_MASK		GENMASK_ULL(63, 0)
 
+#define MAX_SUPPORTED_CHANNELS 64
+
 /**
  * struct qcom_cpucp_mbox_data - Per-hardware mailbox configuration data
  * @num_chans:			Number of IPC channels supported by this hardware
@@ -33,90 +37,122 @@ struct qcom_cpucp_mbox_data {
 	int num_chans;
 };
 
+struct qcom_cpucp_mbox;
+
 /**
- * struct qcom_cpucp_mbox - Holder for the mailbox driver
- * @chans:			The mailbox channel
- * @mbox:			The mailbox controller
- * @tx_base:			Base address of the CPUCP tx registers
- * @rx_base:			Base address of the CPUCP rx registers
+ * struct qcom_cpucp_mbox_controller - Per controller data
+ * @parent: Parent mailbox driver
+ * @chans: Mailbox channels
+ * @mbox: Mailbox controller
+ * @chan_mask: Mask of active channels
+ * @tx_base: CPUCP TX register base
+ * @rx_base: Shared CPUCP RX register base
  */
-struct qcom_cpucp_mbox {
+struct qcom_cpucp_mbox_controller {
+	struct qcom_cpucp_mbox *parent;
 	struct mbox_chan *chans;
 	struct mbox_controller mbox;
+	u64 chan_mask;
 	void __iomem *tx_base;
 	void __iomem *rx_base;
 };
 
-static inline int channel_number(struct mbox_chan *chan)
-{
-	return chan - chan->mbox->chans;
-}
+/**
+ * struct qcom_cpucp_mbox - Main mailbox driver
+ * @num_controllers: Number of TX-region controllers
+ * @controllers: Per-TX-region controller data
+ * @chan_users: Users of each shared RX channel
+ * @rx_base: Shared CPUCP RX register base
+ * @lock: Protects shared RX channel state
+ */
+struct qcom_cpucp_mbox {
+	u64 num_controllers;
+	struct qcom_cpucp_mbox_controller *controllers;
+	u64 chan_users[MAX_SUPPORTED_CHANNELS];
+	void __iomem *rx_base;
+	// lock for shared RX
+	spinlock_t lock;
+};
 
 static irqreturn_t qcom_cpucp_mbox_irq_fn(int irq, void *data)
 {
 	struct qcom_cpucp_mbox *cpucp = data;
 	u64 status;
-	int i;
+	u64 val;
+	int i, j;
+	bool is_owning = false, is_handled = false, is_channel_handled = false;
+	struct qcom_cpucp_mbox_controller *controller;
+	struct mbox_chan *chan;
 
 	status = readq(cpucp->rx_base + APSS_CPUCP_RX_MBOX_STAT);
 
-	for_each_set_bit(i, (unsigned long *)&status, cpucp->mbox.num_chans) {
-		u64 val = readq(cpucp->rx_base + APSS_CPUCP_RX_MBOX_CMD(i));
-		struct mbox_chan *chan = &cpucp->chans[i];
-		struct mbox_client *cl;
-		unsigned long flags;
-
-		/*
-		 * Provide mutual exclusion with changes to chan->cl.
-		 * Save cl locally and clear the HW interrupt inside the lock,
-		 * then invoke mbox_chan_received_data() outside the lock to
-		 * avoid a PREEMPT_RT self-deadlock: mbox_chan_received_data()
-		 * can call back into mbox_send_message() via scmi_rx_callback()
-		 * -> mailbox_clear_channel(), which re-acquires chan->lock
-		 * (converted to an rt_spinlock under PREEMPT_RT).
-		 */
-		spin_lock_irqsave(&chan->lock, flags);
-		cl = chan->cl;
-		writeq(BIT(i), cpucp->rx_base + APSS_CPUCP_RX_MBOX_CLEAR);
-		spin_unlock_irqrestore(&chan->lock, flags);
-
-		if (cl)
-			mbox_chan_received_data(chan, &val);
+	for_each_set_bit(i, (unsigned long *)&status, MAX_SUPPORTED_CHANNELS) {
+		is_channel_handled = false;
+		for (j = 0; j < cpucp->num_controllers; j++) {
+			unsigned long flags;
+			struct mbox_client *cl;
+
+			controller = &cpucp->controllers[j];
+			spin_lock_irqsave(&cpucp->lock, flags);
+			is_owning = controller->chan_mask & BIT_ULL(i);
+			spin_unlock_irqrestore(&cpucp->lock, flags);
+			if (!is_owning)
+				continue;
+
+			if (!is_channel_handled) {
+				val = readq(cpucp->rx_base + APSS_CPUCP_RX_MBOX_CMD(i));
+				writeq(BIT_ULL(i),
+				       cpucp->rx_base + APSS_CPUCP_RX_MBOX_CLEAR);
+				is_channel_handled = true;
+				is_handled = true;
+			}
+
+			chan = &controller->chans[i];
+
+			spin_lock_irqsave(&chan->lock, flags);
+			cl = chan->cl;
+			spin_unlock_irqrestore(&chan->lock, flags);
+
+			if (cl)
+				mbox_chan_received_data(chan, &val);
+		}
 	}
-
-	return IRQ_HANDLED;
+	return is_handled ? IRQ_HANDLED : IRQ_NONE;
 }
 
-static int qcom_cpucp_mbox_startup(struct mbox_chan *chan)
+static inline int channel_number(struct mbox_chan *chan)
 {
-	struct qcom_cpucp_mbox *cpucp = container_of(chan->mbox, struct qcom_cpucp_mbox, mbox);
-	unsigned long chan_id = channel_number(chan);
-	u64 val;
-
-	val = readq(cpucp->rx_base + APSS_CPUCP_RX_MBOX_EN);
-	val |= BIT(chan_id);
-	writeq(val, cpucp->rx_base + APSS_CPUCP_RX_MBOX_EN);
-
-	return 0;
+	return chan - chan->mbox->chans;
 }
 
-static void qcom_cpucp_mbox_shutdown(struct mbox_chan *chan)
+static int qcom_cpucp_mbox_startup(struct mbox_chan *chan)
 {
-	struct qcom_cpucp_mbox *cpucp = container_of(chan->mbox, struct qcom_cpucp_mbox, mbox);
-	unsigned long chan_id = channel_number(chan);
-	u64 val;
+	struct qcom_cpucp_mbox_controller *controller =
+		container_of(chan->mbox, struct qcom_cpucp_mbox_controller, mbox);
+	u64 val, chan_num;
+	unsigned long flags;
+
+	chan_num = channel_number(chan);
+	spin_lock_irqsave(&controller->parent->lock, flags);
+	val = readq(controller->rx_base + APSS_CPUCP_RX_MBOX_EN);
+	val |= BIT_ULL(chan_num);
+	writeq(val, controller->rx_base + APSS_CPUCP_RX_MBOX_EN);
+	controller->parent->chan_users[chan_num]++;
+	controller->chan_mask |= BIT_ULL(chan_num);
+	spin_unlock_irqrestore(&controller->parent->lock, flags);
 
-	val = readq(cpucp->rx_base + APSS_CPUCP_RX_MBOX_EN);
-	val &= ~BIT(chan_id);
-	writeq(val, cpucp->rx_base + APSS_CPUCP_RX_MBOX_EN);
+	return 0;
 }
 
 static int qcom_cpucp_mbox_send_data(struct mbox_chan *chan, void *data)
 {
-	struct qcom_cpucp_mbox *cpucp = container_of(chan->mbox, struct qcom_cpucp_mbox, mbox);
-	unsigned long chan_id = channel_number(chan);
-	u32 *val = data;
+	struct qcom_cpucp_mbox_controller *controller =
+		container_of(chan->mbox, struct qcom_cpucp_mbox_controller, mbox);
+	u64 chan_num;
+	u32 *val;
 
+	chan_num = channel_number(chan);
+	val = data;
 	/*
 	 * mailbox_clear_channel() calls mbox_send_message() with NULL data to
 	 * signal the remote side that the channel has been cleared.  Nothing
@@ -125,11 +161,58 @@ static int qcom_cpucp_mbox_send_data(struct mbox_chan *chan, void *data)
 	if (!val)
 		return 0;
 
-	writel(*val, cpucp->tx_base + APSS_CPUCP_TX_MBOX_CMD(chan_id) + APSS_CPUCP_MBOX_CMD_OFF);
+	writel(*val,
+	       controller->tx_base + APSS_CPUCP_TX_MBOX_CMD(chan_num) +
+	       APSS_CPUCP_MBOX_CMD_OFF);
 
 	return 0;
 }
 
+static void qcom_cpucp_mbox_shutdown(struct mbox_chan *chan)
+{
+	struct qcom_cpucp_mbox_controller *controller =
+		container_of(chan->mbox, struct qcom_cpucp_mbox_controller, mbox);
+	u64 val, chan_num;
+	unsigned long flags;
+
+	chan_num = channel_number(chan);
+	spin_lock_irqsave(&controller->parent->lock, flags);
+	val = readq(controller->rx_base + APSS_CPUCP_RX_MBOX_EN);
+	if (WARN_ON_ONCE(!controller->parent->chan_users[chan_num])) {
+		spin_unlock_irqrestore(&controller->parent->lock, flags);
+		return;
+	}
+	controller->parent->chan_users[chan_num]--;
+	controller->chan_mask &= ~BIT_ULL(chan_num);
+	if (val & BIT_ULL(chan_num) &&
+	    controller->parent->chan_users[chan_num] == 0) {
+		val &= ~BIT_ULL(chan_num);
+		writeq(val, controller->rx_base + APSS_CPUCP_RX_MBOX_EN);
+	}
+	spin_unlock_irqrestore(&controller->parent->lock, flags);
+}
+
+static struct mbox_chan *
+qcom_cpucp_mbox_of_xlate(struct mbox_controller *mbox,
+			 const struct of_phandle_args *sp)
+{
+	struct qcom_cpucp_mbox_controller *controller =
+		container_of(mbox, struct qcom_cpucp_mbox_controller, mbox);
+	u32 region_num, chan_num;
+
+	if (sp->args_count != 1)
+		return ERR_PTR(-EINVAL);
+
+	region_num = sp->args[0] >> QCOM_CPUCP_MBOX_REGION_SHIFT;
+	chan_num = sp->args[0] & QCOM_CPUCP_MBOX_CHAN_MASK;
+	if (region_num >= controller->parent->num_controllers ||
+	    region_num != controller - controller->parent->controllers ||
+	    chan_num >= mbox->num_chans)
+		return ERR_PTR(-EINVAL);
+
+	return &controller->chans[chan_num];
+}
+
 static const struct mbox_chan_ops qcom_cpucp_mbox_chan_ops = {
 	.startup = qcom_cpucp_mbox_startup,
 	.send_data = qcom_cpucp_mbox_send_data,
@@ -141,7 +224,8 @@ static int qcom_cpucp_mbox_probe(struct platform_device *pdev)
 	const struct qcom_cpucp_mbox_data *data;
 	struct device *dev = &pdev->dev;
 	struct qcom_cpucp_mbox *cpucp;
-	struct mbox_controller *mbox;
+	struct resource *res;
+	struct qcom_cpucp_mbox_controller *controller;
 	int irq, ret;
 
 	data = of_device_get_match_data(dev);
@@ -151,18 +235,37 @@ static int qcom_cpucp_mbox_probe(struct platform_device *pdev)
 	cpucp = devm_kzalloc(dev, sizeof(*cpucp), GFP_KERNEL);
 	if (!cpucp)
 		return -ENOMEM;
+	spin_lock_init(&cpucp->lock);
 
-	cpucp->chans = devm_kcalloc(dev, data->num_chans, sizeof(*cpucp->chans), GFP_KERNEL);
-	if (!cpucp->chans)
-		return -ENOMEM;
+	if (pdev->num_resources < 2)
+		return dev_err_probe(dev, -EINVAL,
+				     "need at least 2 regs, %u given",
+				     pdev->num_resources);
 
-	cpucp->rx_base = devm_of_iomap(dev, dev->of_node, 0, NULL);
-	if (IS_ERR(cpucp->rx_base))
-		return PTR_ERR(cpucp->rx_base);
+	cpucp->num_controllers = pdev->num_resources - 1;
 
-	cpucp->tx_base = devm_of_iomap(dev, dev->of_node, 1, NULL);
-	if (IS_ERR(cpucp->tx_base))
-		return PTR_ERR(cpucp->tx_base);
+	cpucp->controllers =
+		devm_kcalloc(dev, cpucp->num_controllers,
+			     sizeof(struct qcom_cpucp_mbox_controller),
+			     GFP_KERNEL);
+
+	if (!cpucp->controllers)
+		return -ENOMEM;
+
+	for (u64 i = 0; i < pdev->num_resources; i++) {
+		res = platform_get_resource(pdev, IORESOURCE_MEM, i);
+		if (!res)
+			return -EINVAL;
+		if (i == 0) {
+			cpucp->rx_base = devm_ioremap_resource(dev, res);
+			if (IS_ERR(cpucp->rx_base))
+				return PTR_ERR(cpucp->rx_base);
+		} else {
+			cpucp->controllers[i - 1].tx_base = devm_ioremap_resource(dev, res);
+			if (IS_ERR(cpucp->controllers[i - 1].tx_base))
+				return PTR_ERR(cpucp->controllers[i - 1].tx_base);
+		}
+	}
 
 	writeq(0, cpucp->rx_base + APSS_CPUCP_RX_MBOX_EN);
 	writeq(0, cpucp->rx_base + APSS_CPUCP_RX_MBOX_CLEAR);
@@ -173,21 +276,35 @@ static int qcom_cpucp_mbox_probe(struct platform_device *pdev)
 		return irq;
 
 	ret = devm_request_irq(dev, irq, qcom_cpucp_mbox_irq_fn,
-			       IRQF_TRIGGER_HIGH | IRQF_NO_SUSPEND, "apss_cpucp_mbox", cpucp);
+			       IRQF_TRIGGER_HIGH | IRQF_NO_SUSPEND,
+			       "apss_cpucp_mbox", cpucp);
 	if (ret < 0)
-		return ret;
-
-	writeq(APSS_CPUCP_RX_MBOX_CMD_MASK, cpucp->rx_base + APSS_CPUCP_RX_MBOX_MAP);
-
-	mbox = &cpucp->mbox;
-	mbox->dev = dev;
-	mbox->num_chans = data->num_chans;
-	mbox->chans = cpucp->chans;
-	mbox->ops = &qcom_cpucp_mbox_chan_ops;
-
-	ret = devm_mbox_controller_register(dev, mbox);
-	if (ret)
-		return dev_err_probe(dev, ret, "Failed to create mailbox\n");
+		return dev_err_probe(dev, ret, "Failed to register irq: %d\n",
+				     irq);
+
+	writeq(APSS_CPUCP_RX_MBOX_CMD_MASK,
+	       cpucp->rx_base + APSS_CPUCP_RX_MBOX_MAP);
+
+	for (u64 i = 0; i < cpucp->num_controllers; i++) {
+		controller = &cpucp->controllers[i];
+		controller->parent = cpucp;
+		controller->chans = devm_kcalloc(dev, data->num_chans,
+						 sizeof(*controller->chans),
+						 GFP_KERNEL);
+		if (!controller->chans)
+			return -ENOMEM;
+		controller->rx_base = cpucp->rx_base;
+		controller->mbox.dev = dev;
+		controller->mbox.num_chans = data->num_chans;
+		controller->mbox.chans = controller->chans;
+		controller->mbox.ops = &qcom_cpucp_mbox_chan_ops;
+		controller->mbox.of_xlate = qcom_cpucp_mbox_of_xlate;
+
+		ret = devm_mbox_controller_register(dev, &controller->mbox);
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "Failed to create mailbox\n");
+	}
 
 	return 0;
 }

-- 
2.43.0

