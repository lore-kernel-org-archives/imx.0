Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798302158;
	b=jqOp7MuF9HC8vd78yaWvexhzktbdut0XW9gkDnG9z0k1ekeRjqboU/UeJb8CNS71bSKY
	 GKXN1ezxprpvxHJlLvFn0eYO+kgsKdyi60eSKW6dRK9jZJVglvMGSXc3Hh7ypqHD8kjeS
	 aYnKkcD/BpA7V9d9lvBPiFODbmU7v99AD5OUbUqy0HCbXtdjEOXRgE1mwjJr/bcUYMxPp
	 RL7LNReGFTmjAOvxiosQjkvP5yc9ym6D/dR2fN1/bJflI3hlRwvd+yli4V32/zjAjR41A
	 d+7AHH1SXkG35ZQvTP3tYs3xWBZgAVooTYdyj2XQYwCTWEToNe5tb4zSznX0H7h+PmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798302158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uboekqwtuk1AcWh76UFxR1+Edu79NP/BdIRD0uCxwTs=;
	b=HVO09v9TUNrddenw0KzrUWe3b0BkXsjqPlXD8C5oWoXys3PMX89xGdfSiuQjxkKpCvBL
	 ubGxjTedO0OnTvQoi9C0OeYVdkiOZS5ncnM05LcKhz8KDGCGVMhCXKvvUToJgUOKMdFlV
	 qirhiVmemZdKNspKN3atgG9u6WeitfxMbtJydb2c12EwYokKurZNpiJIDAc2iPCP5N+op
	 zmQcKR2vZgf4xIiFuU6hp16/nA47bQ1c6Jl2Vmme+o91FqRrMtjcYTQPF5lRgNXrCGMer
	 c3/usrYv5idUMOGjGsuhhELRdULdW0k8CxrCudFIGsMhR2K5KS/leBL4xD9gnFWA/fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RszZNVHD;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D404A606A32C
	for <imx@lists.linux.dev>; Sat, 26 Dec 2026 16:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D404A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RszZNVHD
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso28930455e9.0
        for <imx@lists.linux.dev>; Sat, 26 Dec 2026 08:22:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798302156; x=1798906956; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uboekqwtuk1AcWh76UFxR1+Edu79NP/BdIRD0uCxwTs=;
        b=RszZNVHDjcS5BLmTiLuLI6954lUoGKdEucjeBVjzm2ewFYO8UFwcJlNbmk4mBPa5GJ
         Kaw1MG1Qr0Lgnqj8gb8wZk+cIPFV76oOQgMwIDlR2iUYiKAvXTqw+dU12lAflLEP2MqH
         i3wHoOjHLLzCmIKRgFDKDAuflcKc4piL/bGKKMLatuIluDnzGdcQF3SFfD65SCbi22aG
         oG1/ntzoq19u96Fc0UMIflGDdKy+AK5e46sJeTY70uuHUap7rh56n/yEOQ8fLrAzzO0c
         24W8pHXPneU4Cx7Wt6jxvzuE29qMlVTnCpgzTuhYj4eh1ta8rsaHO45Zeza6HjcGRZT5
         TeOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798302156; x=1798906956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uboekqwtuk1AcWh76UFxR1+Edu79NP/BdIRD0uCxwTs=;
        b=s1CIckKT/e2/Z0oNdh3OIaHlzIckV5zXxFcXCbXKWeZQShug7fenDcsyK+rlHz8TmT
         5V5n77Oz1fPhXpj8NA5S7WKUd4SAZ8JSbAzQCPqN+DtJ5pSG2SBi6Mx7RJDWIZckpUds
         MV5dq5evv09NTuq0HZELLE9aH5GqcK1xMzUZ34xOM6XL9Xd85m2XA2hTiq9eXvl6UuBE
         QseVNogLTQ+zptsrjQAxQEv6lMrQoaMRw9R6Io19JUBip8OD1Yw8X450N22R4JPq7CnD
         1nLJYCV+sHZldJj2Dx9xM1arzCK4AsH2skYx/cjIdZpeMrwudWTfFqkk2QylPbyuGjnx
         NizQ==
X-Forwarded-Encrypted: i=1; AL+hErHx9ADV7837Iu1pYXVqiZMb2mapGB9g3bPpww1LSxMv7GIP6zXCzX06yyT6PBIsZ+c7tYo=@lists.linux.dev
X-Gm-Message-State: AB4q+uEE6/ZMgIZioyYse5uM+2KwpBSwxhotixOHrFPdZaZIEHxPBql7
	ql1Ed3ZJUl5x+N+anz+0IYPGSi3gpk1ulRXSc5OaqFvF2RYjLvdzYFxW
X-Gm-Gg: AZFdTZcIOKcslrFOpbXGoViPtv9AxIeMv6lNPstE1brr4IcCVL+qEDR8uAlITatevCz
	8L6AHKz4MiISys2Clo0ibQbxhFEuO0TdXMAGhsLOKwa+TWRZ7SypIbCv0cyOqMdfHqee/s/fikX
	ojq+2yIrcdIDjFaSBJXjHVsK5zxKfKZgVAL/id7l/JsnrkJ2aWHdQ8cihk1sf8vNA7v1H1Yd++x
	qoRZZcykI3kgmyyDPChxqG9Zo+zyAj1ifOGtXrsBnMlT1wy9gtXIxx+EcNYhectfNN8Z75Phg4b
	r0fdAuT9eLiFsG087yylfB58V11ePUhXf5ti2LrRPG0H07uygT4D17Q4vcfHPcZWSd2/FYIrptS
	pwm95YXL0k3pICkbIj0SFjpA9kS8KHwFVCCANQMqb2NV0hYr31tmiUjcWfr7iA4Qji+1gVR/spi
	aUTiJ4jeNTVui4FVp9af4WGp+cdLuyKInu5J4EFrNTYin8KkjLSBxJpeHFgrDKbxvv0T6GcdmTE
	+AZHX0P6Jbv9l/tAINEeE1ZsP9weGCHPgL8ViJ1kwzm4S9F+rDTDCNYIIhu7sMTA7eaznEHKl6e
	qXbyUY3DfG535Y2ZanaBvN3Ux9pR754E+mG2Xrt/1zUypSajfBMpBcEPGw==
X-Received: by 2002:a05:600c:3e19:b0:4bd:b783:56d8 with SMTP id 5b1f17b1804b1-4bdcf8b913bmr234067085e9.26.1798302156199;
        Sat, 26 Dec 2026 08:22:36 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm604486795e9.13.2026.12.26.08.22.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:22:34 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v8 1/2] i2c: imx: end a transfer under the lock of the interrupt handler
Date: Sat, 26 Dec 2026 17:22:30 +0100
Message-ID: <20261226162231.1483233-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261226162231.1483233-1-mehmet.fide@gmail.com>
References: <20261226162231.1483233-1-mehmet.fide@gmail.com>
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

An interrupt handler that runs late, as a thread or on another CPU, can
set i2c_imx->i2csr after the next transfer has cleared it. That transfer
then finds IIF set and returns before its byte is sent.

End a transfer under the handler's lock, with the interrupt disabled and
cleared and the controller marked idle, so that a late handler does
nothing.

Fixes: aa11e38ce6fe ("i2c: iMX/MXC support")
Cc: stable@vger.kernel.org # v6.13+
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 60 ++++++++++++++++++++++++++----------
 1 file changed, 43 insertions(+), 17 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index fbfabceb29ac..d541c4e4f7cb 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -225,6 +225,7 @@ struct imx_i2c_dma {
 };
 
 enum imx_i2c_state {
+	IMX_I2C_STATE_IDLE,
 	IMX_I2C_STATE_DONE,
 	IMX_I2C_STATE_FAILED,
 	IMX_I2C_STATE_WRITE,
@@ -262,7 +263,7 @@ struct imx_i2c_struct {
 
 	bool			multi_master;
 
-	/* For checking slave events. */
+	/* For slave events, the interrupt handler and the end of a transfer. */
 	spinlock_t     slave_lock;
 	struct hrtimer slave_timer;
 };
@@ -737,23 +738,46 @@ static int i2c_imx_start(struct imx_i2c_struct *i2c_imx, bool atomic)
 		temp &= ~I2CR_IIEN; /* Disable interrupt */
 
 	temp &= ~I2CR_DMAEN;
+	i2c_imx_clear_irq(i2c_imx, I2SR_IIF);
 	imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
 	return result;
 }
 
-static void i2c_imx_stop(struct imx_i2c_struct *i2c_imx, bool atomic)
+static void i2c_imx_end_xfer(struct imx_i2c_struct *i2c_imx)
 {
-	unsigned int temp = 0;
+	unsigned int temp;
 
+	temp = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
 	if (!i2c_imx->stopped) {
 		/* Stop I2C transaction */
-		temp = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
 		if (!(temp & I2CR_MSTA))
 			i2c_imx->stopped = 1;
 		temp &= ~(I2CR_MSTA | I2CR_MTX);
 		if (i2c_imx->dma)
 			temp &= ~I2CR_DMAEN;
-		imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
+	}
+	temp &= ~I2CR_IIEN;
+	imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
+	i2c_imx_clear_irq(i2c_imx, I2SR_IIF);
+	i2c_imx->state = IMX_I2C_STATE_IDLE;
+}
+
+static void i2c_imx_stop(struct imx_i2c_struct *i2c_imx, bool atomic)
+{
+	unsigned int temp = 0;
+
+	if (atomic) {
+		i2c_imx_end_xfer(i2c_imx);
+	} else {
+		/*
+		 * The interrupt handler runs under this lock: from here on it
+		 * finds the interrupt of this transfer disabled and cleared
+		 * and an idle controller. i2c_imx_slave_init() enables the
+		 * interrupt again for a registered slave. An atomic transfer
+		 * has its interrupt disabled and needs no lock.
+		 */
+		scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock)
+			i2c_imx_end_xfer(i2c_imx);
 	}
 	if (is_imx1_i2c(i2c_imx)) {
 		/*
@@ -1121,6 +1145,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 	 * the ISR, SMBus devices may timeout, leading to a bus error.
 	 */
 	switch (i2c_imx->state) {
+	case IMX_I2C_STATE_IDLE:
+		break;
+
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
 		wake_up(&i2c_imx->queue);
@@ -1172,22 +1199,21 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
 	struct imx_i2c_struct *i2c_imx = dev_id;
 	unsigned int ctl, status;
 
-	scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock) {
-		status = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2SR);
-		ctl = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
+	guard(spinlock_irqsave)(&i2c_imx->slave_lock);
 
-		if (!(status & I2SR_IIF))
-			return IRQ_NONE;
+	status = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2SR);
+	ctl = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
 
-		i2c_imx_clear_irq(i2c_imx, I2SR_IIF);
+	if (!(status & I2SR_IIF))
+		return IRQ_NONE;
 
-		if (i2c_imx->slave) {
-			if (!(ctl & I2CR_MSTA))
-				return i2c_imx_slave_handle(i2c_imx,
-							    status, ctl);
+	i2c_imx_clear_irq(i2c_imx, I2SR_IIF);
 
-			i2c_imx_slave_finish_op(i2c_imx);
-		}
+	if (i2c_imx->slave) {
+		if (!(ctl & I2CR_MSTA))
+			return i2c_imx_slave_handle(i2c_imx, status, ctl);
+
+		i2c_imx_slave_finish_op(i2c_imx);
 	}
 
 	return i2c_imx_master_isr(i2c_imx, status);
-- 
2.56.0

