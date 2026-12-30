Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613866;
	b=t7PtClOm1i5K4MDYwnMXzWP+a40yvfFWLXLQX5N+I6gOdxyB2PnkIdWHncM8/NTG68v0
	 IAQ43NNzoTosmoZI3RK78yn5iE+aeB4a14HnZB2cSUjbLvX2hNoJpDZM67b+dz3N4qLFP
	 htbXr5fqfKfCgBGOyNKQ87KfKrLJXBQkUsjE+13OVXEtMqNoChgwvtQuT8gsepNdIwuno
	 sPSHB205CHoBRJoUwP/bkdiDkv4RwNR8M6HbfN/jLY3ikDrY8KVDRKe2YlIXxBmwM+gKn
	 XnW9c7496EPLwzoIWpDIyPUUDpNRq4rOKerpMlzIIQZhyabbuQ29v4M6H3imQqOTUMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613866;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=Rmqg8A6tjOx6ibmnhUPr6po2ATnbl1bjxoJUsUx4+u8=;
	b=AK8ZtWIlYo/5kjzdoxTkH8HuuBaO/s2mdFqerQ3tnDRAgQgL7eejFEc7Ls1WAsuO5Jk6
	 3/SOSWHbeTe8akclduWak/v1NXtO4aUUajiEwNKjYt3HfjaNfIDiwC9rMswwHr84YYq3p
	 OQuO8oNI8iS24bgQrGsq4/VvKGVFMPmP6UmA3s9vjDCWFxbAvk0YINc6ob5/luZx8gT9R
	 WPXlTSYz+fGZicASj5b/IdxKWx18cU/bHGG57eDxraTRWIuTJPy7KZnFXKFkLC39yuV4o
	 128s9RLzq5I+Caip9xpbMxz3WbrBtHoPaedP9veGgMhUv5UwuepV8LkpfatIZygTJKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yinhe.ht;
	spf=pass smtp.mailfrom=yinhe.ht;
	dkim=pass header.d=yinhe.ht header.i=@yinhe.ht header.a=rsa-sha256 header.s=default header.b=SUByJLbs;
	arc=none smtp.remote-ip=115.124.28.219
Received: from out28-219.mail.aliyun.com (out28-219.mail.aliyun.com [115.124.28.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 819E8606A31F
	for <imx@lists.linux.dev>; Wed, 30 Dec 2026 06:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 819E8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yinhe.ht
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yinhe.ht
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yinhe.ht header.i=@yinhe.ht header.a=rsa-sha256 header.s=default header.b=SUByJLbs
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=yinhe.ht; s=default;
	t=1798613855; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To;
	bh=Rmqg8A6tjOx6ibmnhUPr6po2ATnbl1bjxoJUsUx4+u8=;
	b=SUByJLbspJHuZjaBC1NS2i0Ljd0JJ/AiOGJ23boodGcT+6lmyDFxcho7BhqC2qhSikDMt6r1jn3wRmM3jiOUPEkYKgpdGfUr01oD/4C+Il4q/yjG7LQgj6R5c8hNHfGCR9bH/uHnFPA+iQ5e0se6rv5UAlHQqeBiVLl8MizgXSkyOAg8XeTKLO64HdSIqFr5yvO5VAAjP02VSHx6yB2SGcbNQnas1ol9Y/y55/VIHYdKSp9o467FQMVjRV+2KYk5QH8eUocHNqBuG5N+nnoQm+GbbQEhW1Qd1egMwI3kQroQwWOABTlqNF1aCa1pwa+H3fHIJe9+KvKB0uSr00uXVA==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07501876|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0160387-0.00226109-0.9817;FP=16507111819277447137|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037071049;MF=chunyuzhiqiang@yinhe.ht;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kZOuZi4_1798613853;
Received: from 172.16.121.183(mailfrom:chunyuzhiqiang@yinhe.ht fp:SMTPD_---.kZOuZi4_1798613853 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 14:57:34 +0800
From: ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>
Date: Wed, 30 Dec 2026 14:57:30 +0800
Subject: [PATCH] mtd: rawnand: gpmi: use actual clock rate on i.MX8QXP
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-gpmi-nand-clk-rate-v1-1-dd2fa7205b2b@yinhe.ht>
X-B4-Tracking: v=1; b=H4sIAFmrNGsC/x3MQQqAIBBA0avIrBtQo6KuEi20phoqE40IwrsnL
 d/i/xciBaYInXgh0M2RT5ehCgHjatxCyFM2aKlrpUuJiz8YnXETjvuGwVyEtq2qUtvGNmqGHPp
 AMz//tB9S+gBsYFq7ZAAAAA==
X-Change-ID: 20261230-gpmi-nand-clk-rate-b95532b7b71f
To: Han Xu <han.xu@nxp.com>, Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: imx@lists.linux.dev, linux-mtd@lists.infradead.org, 
 ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>
X-Mailer: b4 0.14.2

The i.MX8QXP SCU clock driver's determine_rate() accepts the requested
rate without querying the firmware, so clk_round_rate() returns whatever
rate the GPMI driver asks for even if the SCU chooses a different
frequency when clk_set_rate() is called later. gpmi_nfc_compute_timings()
derives timing0 and timing1 from that reported rate, and
gpmi_nfc_apply_timings() then programs the clock without checking what
rate was actually set. If the SCU rounds the request to a different
frequency, the GPMI timing registers no longer match the clock feeding
the NAND bus.

On i.MX8QXP, set the clock rate first and read it back with
clk_get_rate() before calculating the timings, so they are based on the
frequency the SCU actually provides. Other SoCs continue to use
clk_round_rate(), and the minimum-rate check still applies to the
resulting clock rate.

Signed-off-by: ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>
---
Testing:
 - compile-tested with x86_64 COMPILE_TEST and CONFIG_MTD_NAND_GPMI_NAND=y.

Hardware validation of the clock path on i.MX8QXP is pending; the
affected board's NAND ONFI parameter page is corrupted and needs a
separate device quirk to probe.
---
 drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c b/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c
index 0608020a0e0cfc2f091f3abc027bbf6f353d9ccd..10ec4802b07eec9551d96280eff45b1eea8bed4b 100644
--- a/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c
+++ b/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c
@@ -881,6 +881,7 @@ static int gpmi_nfc_compute_timings(struct gpmi_nand_data *this,
 	u8 wrn_dly_sel;
 	unsigned long clk_rate, min_rate;
 	u64 busy_timeout_ps;
+	int ret;
 
 	if (sdr->tRC_min >= 30000) {
 		/* ONFI non-EDO modes [0-3] */
@@ -899,9 +900,20 @@ static int gpmi_nfc_compute_timings(struct gpmi_nand_data *this,
 		wrn_dly_sel = BV_GPMI_CTRL1_WRN_DLY_SEL_NO_DELAY;
 	}
 
-	clk_rate = clk_round_rate(r->clock[0], hw->clk_rate);
+	if (GPMI_IS_MX8QXP(this)) {
+		ret = clk_set_rate(r->clock[0], hw->clk_rate);
+		if (ret) {
+			dev_err(this->dev, "cannot set clock rate to %lu Hz: %d\n",
+				hw->clk_rate, ret);
+			return ret;
+		}
+		clk_rate = clk_get_rate(r->clock[0]);
+	} else {
+		clk_rate = clk_round_rate(r->clock[0], hw->clk_rate);
+	}
+
 	if (clk_rate <= min_rate) {
-		dev_err(this->dev, "clock setting: expected %ld, got %ld\n",
+		dev_err(this->dev, "clock setting: expected %lu, got %lu\n",
 			hw->clk_rate, clk_rate);
 		return -ENOTSUPP;
 	}

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-gpmi-nand-clk-rate-b95532b7b71f

Best regards,
-- 
ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>

