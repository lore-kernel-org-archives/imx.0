Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619646;
	b=u7gzXAmJzGhoqeCvu3rSJmwVwzZv3mIb6YyagQ4WGMvvOSlT15K1160j6FYihGRAT5Vz
	 E4tdzaxUCUGL9xST4nmhaEzNx7y3BA5exdkVSF9XaydUTaMeGQHyGDZTFyb/r/xFgNG7G
	 hgp+qSikTaXHp4hYn6Ir//nkjJzfoAyGE1OEJ17Z3QHAYrC0FgJGD2VvoZCds/s6tVdT6
	 czceKHRVPnREj6/3ikGWqHQ/qQV6gywN7sdt+l+8BAvMzTt9Vf76o2nMTWLpyReZjMi9N
	 P/N1lxg98HkMnz/0YuWCS0hQVzF/ddXR2AF+4YoIMUEQJKiklLKsA77ULPSWsdpplPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619646;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=GWv94ddR0sYtLsJ53O5kPaNZqhMZ6rBJm9hujnTT+xI=;
	b=zuzPE0YddHSzJp2DOp5GQtfLCT/aQJNxa2P1UFSLuZF6Zsp2/yfBQxh3mCU1igw0kNO5
	 2WGbgfDSVXfrlkdHUyyewketGeiLkTJUVQW5jaeDCXFbKthXUCm7HkWUvhyEX5DigW8+0
	 PbFRBUsk2fnDeQ+nSJy54m1f0MYsUCmdw3PeAYUoCI7Ck7Jw1u4rZ8QWIb6R4zTcmrGuu
	 APWQvZnK63qqQEzejfbfZ1x+qC2UQ+IH3pH4l/XsuYzXK5nYCr6X+Eh8rBRY6PGKvJwqr
	 GyhWk8ZMmokKWeA0P1UISTEkyO3C2S+adFHERJ4QNDC1jNfVTfKFBA6j2f9gC7cvwPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yinhe.ht;
	spf=none smtp.mailfrom=yinhe.ht;
	dkim=pass header.d=yinhe.ht header.i=@yinhe.ht header.a=rsa-sha256 header.s=default header.b=PI5ClLwe;
	arc=none smtp.remote-ip=115.124.28.75
Received: from out28-75.mail.aliyun.com (out28-75.mail.aliyun.com [115.124.28.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC40606A68C
	for <imx@lists.linux.dev>; Wed, 30 Dec 2026 08:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BC40606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yinhe.ht
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=yinhe.ht
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yinhe.ht header.i=@yinhe.ht header.a=rsa-sha256 header.s=default header.b=PI5ClLwe
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=yinhe.ht; s=default;
	t=1798619636; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To;
	bh=GWv94ddR0sYtLsJ53O5kPaNZqhMZ6rBJm9hujnTT+xI=;
	b=PI5ClLwelJM4oFDlw7FlLlBBTSeJytV0e0bAzUtdssM+BEhr6GeuaPbKG7QQs+lAsAA+mRawOZr1j1YFQsMgMKLvci6w+XnRpwKO7SgoMw1b8+EC8y3xEnkWOKPBUiGqkB+P8vY6kyhxNqMDRHna/1vRb8VFCptgqCw5i6iHU+R2OunnOBq42gPFxDuvkgjqSgopUV/uQrVEJsMTv+qvBx2wjrLVOlkSIamaWmDjc6Bp7YKxjfJEbWd87rjND2JbUGZYB/6K5wCTVYQKx9pu5+0PwjxjAKbap0dzkFyiP0iD0s8xVM5vZohHsVuFG6hsdZ8Je9tN6lR0BnLE9A1Ayw==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436267|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0261422-0.00805035-0.965807;FP=16543704646098363841|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024159255;MF=chunyuzhiqiang@yinhe.ht;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kZW5.qg_1798619635;
Received: from 172.16.121.183(mailfrom:chunyuzhiqiang@yinhe.ht fp:SMTPD_---.kZW5.qg_1798619635 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 16:33:55 +0800
From: ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>
Date: Wed, 30 Dec 2026 16:33:54 +0800
Subject: [PATCH v3] mtd: rawnand: gpmi: use actual clock rate on i.MX8QXP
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
Message-Id: <20261230-gpmi-nand-clk-rate-v3-1-800b7d130ea0@yinhe.ht>
X-B4-Tracking: v=1; b=H4sIAPHBNGsC/4XNQQ7CIBCF4as0rB0DQyrBlfcwLqDQMlGxgYbYN
 L27tCtXuvxfMt8sLPtEPrNzs7DkC2V6xRry0LAumDh4IFebIceTQMlhGJ8E0UQH3eMOyUwerG5
 biVZZJXpWD8fke3rv6PVWO1CeXmnefxSxrT+5IkCAc9gbhby1aC8zxeCPYWKbVvC/gFXotZIet
 baa6y9hXdcPT9h0JfUAAAA=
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

On i.MX8QXP, read the actual rate from the SCU clock feeding the LPCG
gate after clk_set_rate(). The SCU clock has CLK_GET_RATE_NOCACHE, so
clk_get_rate() queries the firmware rather than returning the cached
rate kept for the LPCG gate. Refresh that parent rate in
gpmi_nfc_apply_timings() before setting the rate again so a stale LPCG
cache does not skip the SCU update. Reject rates outside the valid range
for the selected timing mode, restoring the previous rate on failure.
Other SoCs continue to use clk_round_rate().

Fixes: cbbfb0b4f897 ("mtd: rawnand: gpmi: add iMX8QXP support.")
Signed-off-by: ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>
---
Testing:
 - compile-tested with x86_64 COMPILE_TEST and CONFIG_MTD_NAND_GPMI_NAND=y.

Hardware validation of the clock path on i.MX8QXP is pending; the
affected board's NAND ONFI parameter page is corrupted and needs a
separate device quirk to probe.
---
Changes in v3:
- Reject clock rates above the requested rate to avoid overclocking.
- Refresh the SCU parent clock rate before gpmi_nfc_apply_timings() so
  clk_set_rate() is not skipped by a cached LPCG rate.
- Clarify the parent SCU clock rate readback rationale.
- Link to v2: https://lore.kernel.org/r/20261230-gpmi-nand-clk-rate-v2-1-f973e299b909@yinhe.ht

Changes in v2:
- Read the actual rate from the SCU parent clock instead of the cached
  LPCG rate.
- Restore the previous clock rate if the resulting rate fails the
  minimum requirement.
- Add a Fixes tag for the i.MX8QXP support commit.
- Link to v1: https://lore.kernel.org/r/20261230-gpmi-nand-clk-rate-v1-1-dd2fa7205b2b@yinhe.ht
---
 drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c | 42 ++++++++++++++++++++++++------
 1 file changed, 34 insertions(+), 8 deletions(-)

diff --git a/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c b/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c
index 0608020a0e0cfc2f091f3abc027bbf6f353d9ccd..0f03acdce85b078e4acbfc11731c9c7882ee81b2 100644
--- a/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c
+++ b/drivers/mtd/nand/raw/gpmi-nand/gpmi-nand.c
@@ -879,30 +879,49 @@ static int gpmi_nfc_compute_timings(struct gpmi_nand_data *this,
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
-	if (clk_rate <= min_rate) {
-		dev_err(this->dev, "clock setting: expected %ld, got %ld\n",
-			hw->clk_rate, clk_rate);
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
+	if (clk_rate <= min_rate ||
+	    (GPMI_IS_MX8QXP(this) && clk_rate > rate)) {
+		if (old_rate)
+			clk_set_rate(r->clock[0], old_rate);
+		dev_err(this->dev, "clock setting: expected %lu, got %lu\n",
+			rate, clk_rate);
 		return -ENOTSUPP;
 	}
 
@@ -956,6 +975,7 @@ static int gpmi_nfc_apply_timings(struct gpmi_nand_data *this)
 	struct gpmi_nfc_hardware_timing *hw = &this->hw;
 	struct resources *r = &this->resources;
 	void __iomem *gpmi_regs = r->gpmi_regs;
+	struct clk *parent;
 	unsigned int dll_wait_time_us;
 	int ret;
 
@@ -966,6 +986,12 @@ static int gpmi_nfc_apply_timings(struct gpmi_nand_data *this)
 	if (GPMI_IS_MX6Q(this) || GPMI_IS_MX6SX(this))
 		clk_disable_unprepare(r->clock[0]);
 
+	if (GPMI_IS_MX8QXP(this)) {
+		parent = clk_get_parent(r->clock[0]);
+		if (parent)
+			clk_get_rate(parent);
+	}
+
 	ret = clk_set_rate(r->clock[0], hw->clk_rate);
 	if (ret) {
 		dev_err(this->dev, "cannot set clock rate to %lu Hz: %d\n", hw->clk_rate, ret);

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-gpmi-nand-clk-rate-b95532b7b71f

Best regards,
-- 
ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>

