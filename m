Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126541;
	b=ygGZD4KxfkU6K7yBd0zoyv/L5bqPnUaX58PvVv0GVZwcz6CxkUqQqLdtDP/bFrj5OEdS
	 inz1BMB31/m4626GdyngWP9J4hhFeMWy1NeCzRICFXoo3BJ4BmtIPq3/Ph61YMhWjqI1a
	 iyVBUFY/06uHveBNtmS4rAXFZzUruIXDT0oRA9oWYPxG8opf4ZvUEBfSAwler4F9DymX3
	 w8LgNcoFNWjWIu+SVaCN0xxYZeci2hu9TUcB34bewEpmbJMolvXqsYr4HRXotduIm5kE2
	 xBIR72y3IdpKNzc3NpTz1BhHoYEYY5kPa5MbMbbc4KnA4YmWR0gvAjToZ3/x5yj240Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gkeZUgFf0wAxibO8XoMA2xsxpLGVY0busSp+AZSayfA=;
	b=ex7eXAxdcwIboAAOrCJ/OV1+y88UHUVBorZqixa3tJrIuh+ZdfL6IyQmzAUTdsRUkHJw
	 Trc6UmuavdZdo/54z0d/GeZHPkyQK1ZSiT9B0GZ8yyMMNCCDurAuj1d6JzLh6HbIJ7WHi
	 5VTYmuUtU6XsWzsClLGn3WV6Z8vz2yiApxJUPwu8exxCs+82wcKQOmo613jY57MmgZjON
	 Q1AchW6Hw5MOcq7FHpK5iL/ycLbzkyaB4O0JHgCOnECGOj7nh6sTzMxIonJ74Ct9AVulV
	 x+vDNgm0DX+PGcenoXGkZ8eu96sG51m0JKmT4fQGu+8RnHJPYXfmj+M4JjE96vJ1Eiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMldvqJG;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C536606A336
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 15:35:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C536606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMldvqJG
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso1721835f8f.2
        for <imx@lists.linux.dev>; Thu, 24 Dec 2026 07:35:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126540; x=1798731340; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gkeZUgFf0wAxibO8XoMA2xsxpLGVY0busSp+AZSayfA=;
        b=FMldvqJG5Aw4yOfjzm71VWjIgKyRT8P+XE9D5LOpm2zwKMARkcNaWUhJBNXyK14T3z
         LoEPxV3MmX9Y1ixyvgNminTR3gdY44zOflbHx8hMusfesgeXcZFLcbjKHmlCv/PEOb0N
         B8ihTqDX3BDvmN6qmBT9BJzsoeC2lr9ww8wybWR172KtSODPq/bonPGcXHO/so7BgTqJ
         /9TwJ/qmZ3po8IIDzQKkXbjPE24AyIrqvayET6+aYilNdoyNkCyoaG8a8dT8jA4HT1sn
         e0t7c4MC38Yjc7C1nMhV1IZ3cpq4F+RNwf5tcjftotCLmPqxEZb3SkOnQjDb8jmG4NOz
         a5RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126540; x=1798731340;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gkeZUgFf0wAxibO8XoMA2xsxpLGVY0busSp+AZSayfA=;
        b=rxmpfsJuEQBOMgdCSMA9fiVBVqBN99XExMQrJWEXMmi9TCtZJCUZmbV8JLHhga37Sl
         PaB1G2bqhK5qb/+Kfq/24sUKUtCTqMN8YrHlBRlyKTdsRyDQyuuQrbdIm2LY//CaVFzg
         N2mZmMTu0CmxUSZX3t4oQ4siQe9Fdu+YRmgO2c/UBnrewavfrB/L7gFn2IN05G/a8He6
         HwjO3lGou2fD2pGZlS+AbvMgJ7JXcSSK8es4ja9YAh1A/kzPdNQqxaZ46WhbcNYl0EBK
         H8RJYhpZ44LBMLzcPjIaZX3P6iErrIEMMo32knGlrnrZ05hMkdjZrWH8DDyR9ECLx4r5
         CdRQ==
X-Forwarded-Encrypted: i=1; AL+hErEoNu2+Bky2BedrKt6qDzf+wqqWUDAHmrHQoFuBn9BSCGqcTIEf8OpOvytuycHdwq8SEk0=@lists.linux.dev
X-Gm-Message-State: AB4q+uG9oPmHmZh8059CzIf+eB9jZmamk6sbAACvmvw1RlssNNao8u2o
	zxnc+Uv5DGzR4yLDJhP63RALSVmVoTEt+Y3uc5LZeKvJfkePM41mef6c
X-Gm-Gg: AZFdTZd+JQ9W1/4ICOEDwmUReQL/TpPue6Walssh9hYGgJ3Hr1uzFNSUDpPCXOHB+Fm
	+nNwZr+JBE3ZE+/uTlhC7Wt0lcQ91o8XDj3ddft16U6ibBqNNe77qQH87r49hDuZw/4ODU/z7Sl
	n4lTXmIUylAFgWibbDREayN2KBIeejVECVy9thXwCbdPZ2jS05H6ui9IEcnEG2WOWvO0t0RtMtW
	pZravjcdvAW9f9EkUopqaFn8vLV96vtXOEcGQXfJlCmJKpgaPchQ/EWUE1h77elXYramHeTW+u6
	+6FhVwRH7FkK1GzJqUImJJZ+xHMBhemBXv5C062qOmQ+VPlrog1QpinLVJuwm2KZHgvLtahihT+
	8ly5QjJqGirhn7rtTo2eoEFIA58gPgaJS37G5WIo3MwZHW7Is6bIbZN8Y8uBR6YQaTR6712ZtLE
	uYiqyXwYfDbW4t2DvEFzL2kBU6a5TSivegORUMXoibFv7pq+DDUmzrPXHyKFfLFOnlaFZiTwFGv
	TdyGtt81yMM94TU5TB+YI/sHmFzu+kkzWiMVwswLbbIBvtAb7wlkeNl9AIGNLnyEQmf3yFXz8aa
	jopJfDWSnT3MbUYyEJxwUMr0ZCElv+G9FJ94BX1Zy5bexXZyAVceXL+d
X-Received: by 2002:a5d:6608:0:b0:4e8:f317:f845 with SMTP id ffacd0b85a97d-4f00dc04037mr13490707f8f.23.1798126539879;
        Thu, 24 Dec 2026 07:35:39 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm17846705f8f.41.2026.12.24.07.35.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:35:39 -0800 (PST)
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
Subject: [PATCH v6 1/2] i2c: imx: end a transfer under the lock of the interrupt handler
Date: Thu, 24 Dec 2026 16:35:36 +0100
Message-ID: <20261224153537.321345-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261224153537.321345-1-mehmet.fide@gmail.com>
References: <20261224153537.321345-1-mehmet.fide@gmail.com>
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
set i2c_imx->i2csr after the next transfer has cleared it. End a transfer
under the handler's lock, interrupt cleared and controller marked idle.

Fixes: ddee1e5c8c39 ("i2c: imx: do not carry the interrupt status over to the next transfer")
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 59 ++++++++++++++++++++++++++----------
 1 file changed, 43 insertions(+), 16 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index fbfabceb29ac..f7f7f33d9255 100644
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
+	/* For slave events and for the start and the end of a transfer. */
 	spinlock_t     slave_lock;
 	struct hrtimer slave_timer;
 };
@@ -733,17 +734,21 @@ static int i2c_imx_start(struct imx_i2c_struct *i2c_imx, bool atomic)
 		return result;
 
 	temp |= I2CR_IIEN | I2CR_MTX | I2CR_TXAK;
-	if (atomic)
+	if (atomic) {
 		temp &= ~I2CR_IIEN; /* Disable interrupt */
+	} else {
+		scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock)
+			i2c_imx->state = IMX_I2C_STATE_DONE;
+	}
 
 	temp &= ~I2CR_DMAEN;
 	imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
 	return result;
 }
 
-static void i2c_imx_stop(struct imx_i2c_struct *i2c_imx, bool atomic)
+static void i2c_imx_end_xfer(struct imx_i2c_struct *i2c_imx)
 {
-	unsigned int temp = 0;
+	unsigned int temp;
 
 	if (!i2c_imx->stopped) {
 		/* Stop I2C transaction */
@@ -755,6 +760,26 @@ static void i2c_imx_stop(struct imx_i2c_struct *i2c_imx, bool atomic)
 			temp &= ~I2CR_DMAEN;
 		imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
 	}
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
+		 * finds no interrupt of this transfer and an idle controller.
+		 * An atomic transfer has its interrupt disabled and needs no
+		 * lock.
+		 */
+		scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock)
+			i2c_imx_end_xfer(i2c_imx);
+	}
 	if (is_imx1_i2c(i2c_imx)) {
 		/*
 		 * This delay caused by an i.MXL hardware bug.
@@ -1121,6 +1146,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 	 * the ISR, SMBus devices may timeout, leading to a bus error.
 	 */
 	switch (i2c_imx->state) {
+	case IMX_I2C_STATE_IDLE:
+		break;
+
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
 		wake_up(&i2c_imx->queue);
@@ -1172,22 +1200,21 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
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

