Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664230;
	b=jGpy08xuWx5Ugjnyy5sFvCPqQ965QxspRhjDvW5tO2fz9y/R+f9XmfHHRze478gJsbRZ
	 5hmYolpEHaDY8U9H97qXstkoO/4pkWf+Qp55EBXLa05IJBiCsgpfy050gD9J6KbbiyOeo
	 L9OV4YcLtlvWAr+Y6G7qMloiUgmW7BtE5FPhVETuYoO+Mn5Ef14L+3KU+2uwz0fRXdcZf
	 7ekJ0TMMBlroXi0RWVQLP1lwJ7JItVTu8n0QvoD1n6j5cEnKyWRlwZt4J4dO6iuTlwP0n
	 j1sFLC5aenjp8N46Mz0vQi+Rzr/Xi8/o3ue5vzXnKHs5eucULS4++D/0TpfZlZlFdBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yJvREzWTGlPKQz+Z9AfRzZI+9oPa/wgsksEKLBPBmDg=;
	b=tDXhjRgh6m4gjxyPVlZI+iCVEd6C8qy8l9s9PmC/yWA9H2zNtriuRqJUqPVR9GbuWZfP
	 SrM/lDVvlnqfFCfdbrstcptafMhYESSCGGL2c7pxDZ6/MfT8l1cqd40w81ecdy/1+1B3S
	 KxsfhPN4UjzPW2maPqU9vaTTSE19MM+kedw42cOxmjAID41f4dyM8p1Bqt+olqsxZLhtL
	 WDaXAfJHLr9YjQcmIZH5cPQYPIPN7leb7E8f0qbe0ByzO8PmGj63JMopVn4oYidjReH+z
	 Qgi2Dq6mjrXFa5fabNEGMf8XJIzjMSM7hdaHUY8nnzVZhuGowKVDW3G9g09J2O52fJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fzJml3Yl;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B49606A687
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 17:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5B49606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fzJml3Yl
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso3722371f8f.0
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 09:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664228; x=1797269028; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yJvREzWTGlPKQz+Z9AfRzZI+9oPa/wgsksEKLBPBmDg=;
        b=fzJml3YlXGiG7ViMljlxw9ZkYj5I1vg+oC1YWFz5aPHK2tVQsLUCVp1TRnMvC9pJy6
         j9GbMJAE/hkrWcVOVbFa/lICfsHb/B9TEhx22bcnpKwVNZZU16MzDMOhfeSnYj1Dv2u1
         D2BeY32JMFS8p0jGdCnkU6q6N0j1ajhwBzxfI4lMZm7/85WMlVU7gjHfC2bCw2+kqwR3
         Gnnp9Ny9o7W6aeVTk8CszmZeVDw7CRFyPvxUjuhmJcvEvCMqqkhscbJJjGWxe5lUHeGU
         cpxk/vKiRN+FgFPQggOFM4oZdLU3FzUAhUMGxdUZVii0oc+lO4sIkMRTFHO/jBYBFqIw
         Gfhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664228; x=1797269028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yJvREzWTGlPKQz+Z9AfRzZI+9oPa/wgsksEKLBPBmDg=;
        b=GhDEp8K93x2j90Jl7nxMNokxS0mAk5KYZDVwibQwQnr5iJ9wjzg7ZIVQqoqfEHS0lJ
         fJsBzmc3aEwfQ1m/rxJVdkH0DzYcaBsSgY/CcapyN6EBvUehu+SCvqjNFYbAZMQY2feA
         N088r94/GQbQrOv2aqG49T+H4MyGa9WNuIr5VOPxbtk9Lo40jtisllBfx2g0UZUp8lI6
         wGnCrqiMnO90AJfg+OkF+y+vPcY3niqqq26ISgOkD4kevSa/l4OOAdD+Px+hAhVFtCjK
         YWHZJy9opNPkarVtms5BI4bzDdS+fBAvAN/mLPOVFPK215C/kv7ff+WyexbZj8+lz+0X
         a8Mw==
X-Forwarded-Encrypted: i=1; AL+hErEXCmla3jT+Drnh3BYqIEGxi9UTxRbuNw/S/lvwcealrUnzr6R1lxvJtaetyfNZH8NSGSw=@lists.linux.dev
X-Gm-Message-State: AB4q+uGAyrhFg7TW7zLrgRVF3AnPHE6NZsZXvGIedIGPpZsnXTzozUjF
	9ekTm4rYVnqVyylRSAjsbbUlswCHCQBi7UYwebF7ICXluDow8dyPpcFZ
X-Gm-Gg: AZFdTZekzoLr0YELVc5aSCMWiBAKCjuGZwTZWtS89hB8r8Za7MZ0YwN1kGVfBNPqtso
	1I5IWcOIzhfjmgJ/OE83O/46/bELi2nsya92+uS8SuaDlBBQCIhgblUS7WvRNTvRsdPXHNkGUYV
	aPMVlYNYHM6xLOVBHApQKfDuvJ4qbJnK12VOGpbG7c/t7x4edVyTOmn7DEpozKzT7YNzs9CQBus
	TL4yWBsiHK+wdLqaPrYobthm7xZg/pCKYw8LVBo+8KdAcx+tDfVSmHxqh9FaKzJatWEyqckx+/M
	51le15GLGtUMJNKCdMYVOe75s2dev4HLCB123Izix8YyBbYUSuJvbeVOLlYcikawRuvLpRbyRfg
	tivVMnoW/FSHItFhRsVYIa+o8WozLXYTs5Gh7SScQ8xWoY3D/VHgzzvk9cVHEtzMsm90me0NZuA
	hVubusJaJUPcJfsU4yCPEaqiibdUrg6pMd1Wwl2qBjyMqhPR7jZ4BdfLUr2J5lXTltGkWsphtzR
	QKqUQ1fHboCetNi9wyYAz3XMoB+tsvIe1M5sRNcsgNPeD0YYRjZ5KIRBdpGaNaH5US6bTuHFtci
	wwABKHRQA3eG1zjlT0EQeuLp3GbMUsqAAsk=
X-Received: by 2002:a05:6000:98c:b0:4d1:45e4:6e12 with SMTP id ffacd0b85a97d-4d1e291c48emr22273126f8f.3.1796664228167;
        Mon, 07 Dec 2026 09:23:48 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm25844985f8f.7.2026.12.07.09.23.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:23:47 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v3 2/4] i2c: imx: wait for a DMA transfer in one helper
Date: Mon,  7 Dec 2026 18:23:42 +0100
Message-ID: <20261207172344.3616028-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207172344.3616028-1-mehmet.fide@gmail.com>
References: <20261207172344.3616028-1-mehmet.fide@gmail.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The DMA read and the DMA write wait for the completion of their
transfer in the same way and terminate it on a timeout. Move this into
i2c_imx_dma_wait(). No functional change.

Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 37 ++++++++++++++++++++----------------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index f20727ffb5ce..d8b4b1df2fa8 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -474,6 +474,21 @@ static void i2c_imx_dma_callback(void *arg)
 	complete(&dma->cmd_complete);
 }
 
+static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
+{
+	struct imx_i2c_dma *dma = i2c_imx->dma;
+	int result = 0;
+
+	if (!wait_for_completion_timeout(&dma->cmd_complete,
+					 msecs_to_jiffies(DMA_TIMEOUT)))
+		result = -ETIMEDOUT;
+
+	if (result)
+		dmaengine_terminate_sync(dma->chan_using);
+
+	return result;
+}
+
 static int i2c_imx_dma_xfer(struct imx_i2c_struct *i2c_imx,
 					struct i2c_msg *msgs)
 {
@@ -1192,7 +1207,6 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 					struct i2c_msg *msgs)
 {
 	int result;
-	unsigned long time_left;
 	unsigned int temp = 0;
 	unsigned long orig_jiffies = jiffies;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
@@ -1217,13 +1231,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 	 * The first byte must be transmitted by the CPU.
 	 */
 	imx_i2c_write_reg(i2c_imx_addr_byte(msgs), i2c_imx, IMX_I2C_I2DR);
-	time_left = wait_for_completion_timeout(
-				&i2c_imx->dma->cmd_complete,
-				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
-		dmaengine_terminate_sync(dma->chan_using);
-		return -ETIMEDOUT;
-	}
+	result = i2c_imx_dma_wait(i2c_imx);
+	if (result)
+		return result;
 
 	/* Waiting for transfer complete. */
 	while (1) {
@@ -1298,7 +1308,6 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
 			struct i2c_msg *msgs, bool is_lastmsg)
 {
 	int result;
-	unsigned long time_left;
 	unsigned int temp;
 	unsigned long orig_jiffies = jiffies;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
@@ -1321,13 +1330,9 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
 	if (result)
 		return result;
 
-	time_left = wait_for_completion_timeout(
-				&i2c_imx->dma->cmd_complete,
-				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
-		dmaengine_terminate_sync(dma->chan_using);
-		return -ETIMEDOUT;
-	}
+	result = i2c_imx_dma_wait(i2c_imx);
+	if (result)
+		return result;
 
 	/* waiting for transfer complete. */
 	while (1) {
-- 
2.56.0

