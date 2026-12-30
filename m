Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615907;
	b=phhPFamQTARH38fE2c2ZbHBWo0tYtAx2yqNNWf+VhsixiLtkrKHUTpQkZ8ZiLbtv0fzI
	 EcemvnXhTDBUKPWm0IrUhLZ3WJniPeOyLScDOFouNEVCkm6JyeQvqt/MrvItRmG8r0R4/
	 IVZh4rXXpxwrVcMl2sgSFnnK8lhirqNprHFsObxMqFsIL2KQkA/eYbbyYbOQzaFATa/TG
	 GGXuNd77arLVHJMpdt0afPT20WySwjpDhBGjQkTQI4qJiIKGVdZTohBKJPA9cqPxrUtNN
	 noBeNcl6KtvxHaslZl7qqXoIwR5m00dGx7kIg3FLqzkjmpTqln9V3WeHx8TqCOkvzLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615907;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=IFKI5q+WiGjJG0JvBZudUnDlh+bg6AGjmHXEyV2rdaA=;
	b=FBJ3fHgsuXUFc9HED8TCwGQqtGHyoGcy/KN6LfEtZkpZyZunekfB3TMersvgMkyCCiip
	 YJszTqh+Ailr7KdgnFHgqrXX7acQ3xT1KWRKd9sYG2Rs/G6AV0uApXgVhRRFldTtA/PB1
	 aRJ2Cfizt2xSbJwX7DEm+AIecoLHEHbS7oaPXuH2ZMnRcMFFw0Wkit4fUstLSyPSVzLE0
	 zgp0MY2qhcyXwWoHHO2mxUr8VSxTjW3BtMa1eFcvazpuNKhe6J49Hdr0lSahf/T8gaadr
	 VOvC0fgrMsMWRX2MamWtw+mNUjmCvMY+1khOTbTskeaTjSPW2+RK13SfS3vnPdLtLvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yinhe.ht;
	spf=pass smtp.mailfrom=yinhe.ht;
	dkim=pass header.d=yinhe.ht header.i=@yinhe.ht header.a=rsa-sha256 header.s=default header.b=gxyQCDFH;
	arc=none smtp.remote-ip=115.124.28.197
Received: from out28-197.mail.aliyun.com (out28-197.mail.aliyun.com [115.124.28.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC650606A31F
	for <imx@lists.linux.dev>; Wed, 30 Dec 2026 07:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC650606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yinhe.ht
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yinhe.ht
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yinhe.ht header.i=@yinhe.ht header.a=rsa-sha256 header.s=default header.b=gxyQCDFH
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=yinhe.ht; s=default;
	t=1798615896; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To;
	bh=IFKI5q+WiGjJG0JvBZudUnDlh+bg6AGjmHXEyV2rdaA=;
	b=gxyQCDFH26ecWeTu5Dq/MMJJhlQCov4ApgZtQTvM1RGIr34B/jdfa9/5mqfZlpG/K53Y7EBoO359EK1LafCwgGipwPpq0yWLQMpJs6WTu7cslQjq4ZZjTo6sTYrUsJvOCCbRpOcBYlv2x1qlhbUohOUNcVmMIXtfJW+tV0z/wLNXCrqdx5EHTpQHuI/Oy+uy3Mt2vcBIwQEY8Knl/32WGk2qJiNjL9qBgv1Q/+MPGt7GUXG9QZqMxZvHZqdeDAy+K8yW40HWGUYjnJ/o68FFuhIMOUwRVurjQCxtN0WuqCi3OKSv+jP6NpInaJD+kyi37CV+oNaXcWDtxrpy5CpxvQ==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436521|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0736229-0.011719-0.914658;FP=16543140889026373569|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037006180;MF=chunyuzhiqiang@yinhe.ht;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kZZvNrc_1798615894;
Received: from 172.16.121.183(mailfrom:chunyuzhiqiang@yinhe.ht fp:SMTPD_---.kZZvNrc_1798615894 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 15:31:35 +0800
From: ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>
Date: Wed, 30 Dec 2026 15:31:32 +0800
Subject: [PATCH v2] mtd: rawnand: gpmi: use actual clock rate on i.MX8QXP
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
Message-Id: <20261230-gpmi-nand-clk-rate-v2-1-f973e299b909@yinhe.ht>
X-B4-Tracking: v=1; b=H4sIAFOzNGsC/32NQQ6CMBBFr0Jm7Rg6BBtdeQ/DoqVTOlELaQmRE
 O5u5QAu30v++xtkTsIZbtUGiRfJMsYCdKqgDyYOjOIKA9V0UdTUOExvwWiiw/71xGRmRntt24a
 stlp5KMMpsZfPEX10hYPkeUzr8bGon/2bWxQqdI680VS3lux9lRj4HGbo9n3/ApQB0sOzAAAA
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

On i.MX8QXP, read the actual rate from the SCU parent of the LPCG gate
after clk_set_rate(), since the LPCG gate itself only caches the
requested rate. If the resulting rate does not satisfy the timing
requirements, restore the previous rate and return an error. Other SoCs
continue to use clk_round_rate(), and the minimum-rate check still
applies to the resulting clock rate.

Fixes: cbbfb0b4f897 ("mtd: rawnand: gpmi: add iMX8QXP support.")
Signed-off-by: ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>
---
Testing:
 - compile-tested with x86_64 COMPILE_TEST and CONFIG_MTD_NAND_GPMI_NAND=y.

Hardware validation of the clock path on i.MX8QXP is pending; the
affected board's NAND ONFI parameter page is corrupted and needs a
separate device quirk to probe.
---
Changes in v2:
- Read the actual rate from the SCU parent clock instead of the cached
  LPCG rate.
- Restore the previous clock rate if the resulting rate fails the
  minimum requirement.
- Add a Fixes tag for the i.MX8QXP support commit.
- Link to v1: https://lore.kernel.org/r/20261230-gpmi-nand-clk-rate-v1-1-dd2fa7205b2b@yinhe.ht
---
 drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c | 32 +++++++++++++++++++++++-------
 1 file changed, 25 insertions(+), 7 deletions(-)

diff --git a/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c b/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c
index 0608020a0e0cfc2f091f3abc027bbf6f353d9ccd..28d6cbb8851c81bd19fbeaf04852652c3887f7f6 100644
--- a/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c
+++ b/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c
@@ -879,30 +879,48 @@ static int gpmi_nfc_compute_timings(struct gpmi_nand_data *this,
 	int sample_delay_ps, sample_delay_factor;
 	unsigned int busy_timeout_cycles;
 	u8 wrn_dly_sel;
-	unsigned long clk_rate, min_rate;
+	struct clk *parent;
+	unsigned long clk_rate, min_rate, rate;
+	unsigned long old_rate = 0;
 	u64 busy_timeout_ps;
+	int ret;
 
 	if (sdr->tRC_min >= 30000) {
 		/* ONFI non-EDO modes [0-3] */
-		hw->clk_rate = 22000000;
+		rate = 22000000;
 		min_rate = 0;
 		wrn_dly_sel = BV_GPMI_CTRL1_WRN_DLY_SEL_4_TO_8NS;
 	} else if (sdr->tRC_min >= 25000) {
 		/* ONFI EDO mode 4 */
-		hw->clk_rate = 80000000;
+		rate = 80000000;
 		min_rate = 22000000;
 		wrn_dly_sel = BV_GPMI_CTRL1_WRN_DLY_SEL_NO_DELAY;
 	} else {
 		/* ONFI EDO mode 5 */
-		hw->clk_rate = 100000000;
+		rate = 100000000;
 		min_rate = 80000000;
 		wrn_dly_sel = BV_GPMI_CTRL1_WRN_DLY_SEL_NO_DELAY;
 	}
 
-	clk_rate = clk_round_rate(r->clock[0], hw->clk_rate);
+	if (GPMI_IS_MX8QXP(this)) {
+		parent = clk_get_parent(r->clock[0]);
+		old_rate = clk_get_rate(parent ? parent : r->clock[0]);
+		ret = clk_set_rate(r->clock[0], rate);
+		if (ret) {
+			dev_err(this->dev, "cannot set clock rate to %lu Hz: %d\n",
+				rate, ret);
+			return ret;
+		}
+		clk_rate = clk_get_rate(parent ? parent : r->clock[0]);
+	} else {
+		clk_rate = clk_round_rate(r->clock[0], rate);
+	}
+
 	if (clk_rate <= min_rate) {
-		dev_err(this->dev, "clock setting: expected %ld, got %ld\n",
-			hw->clk_rate, clk_rate);
+		if (old_rate)
+			clk_set_rate(r->clock[0], old_rate);
+		dev_err(this->dev, "clock setting: expected %lu, got %lu\n",
+			rate, clk_rate);
 		return -ENOTSUPP;
 	}
 

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-gpmi-nand-clk-rate-b95532b7b71f

Best regards,
-- 
ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>

