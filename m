Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195298;
	b=YRPahbRzZnrAufihsuva3+d7dXk7BB9Yhm+TYBcbPs3FRHVljx2Xtmx2pKCsmAAckzub
	 7NppsAswaRlecV5EDgzVOSJFTA1uwz75VtkAL8PCBn4DjtRq/rsE4DhHRM8FW/TDVhQyG
	 lne+sXhHoiK3ip9W+WY3isiXQK5YifnlK0XTtuywYDIMskXONV+fbJG10mxn7TmsJmBM5
	 W+pDFZa25O9LSv3oqIKG9Au+y8B1xRuk9rXaXLNef6BOSmHQQd+ScFWJGbWCyEtHkw7u5
	 VFARVPaokc+AeuTZhaU8DALV+Iew5vd5ff6KTfnsB3a64b1XNWKEcYQyxwp72BDe5AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8+93aNCcyuF/qa+LcNTXFEtOp3ok7J0bziZ87ZDW5XQ=;
	b=Y36pk9XhnVHZlARDUm/fUc9maTUbhJ1GMBJ6bsFPWSZiLnKelMMIUz1lpsutz/4q4HI+
	 pzTXSMpU65pSQAqaDRjGmEhh4HSTvzEW5g82coJsa1rqmSvK2EjRfWkty63am0qvxb+1T
	 Pyp0mZoA/jgt97mPywk2DQNGV5+jM0XZBtmDBtcXnMc+V9LqVcdL2YnJTjqR9ELLrCt9t
	 uPJT5jD2lF/JZmYG2AV9QaNVx2S/1EKLvDruYmRNP7vWPN5cxS15E6/5SD15l20wooazl
	 5pF8dp9zSwMXm2J38M7uMBZlHHF+EjlpCn+VGw0cuWeS8pirj3QylHzqjgC1+aL+rjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HwmT9ZG7;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA10A606A327
	for <imx@lists.linux.dev>; Fri, 25 Dec 2026 10:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA10A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HwmT9ZG7
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4eff4679153so2750167f8f.2
        for <imx@lists.linux.dev>; Fri, 25 Dec 2026 02:41:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195296; x=1798800096; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8+93aNCcyuF/qa+LcNTXFEtOp3ok7J0bziZ87ZDW5XQ=;
        b=HwmT9ZG7Kh+gps7nupm+br9eqEgdODdlNLh/g6/A69A1FR5PVTYRckpUOn+/6w+koU
         DXpdfPnU28Gn5sBCAU22jkk1f2G2Y/wziGXfqMHfOxEcBNlKnsbejdVUBfLsFl40g96s
         c4SSzVAx3jSkNyqw6MMYrqNzIwIh4mjj+VSbDN9u5ulM4e1ftaKBaz1PCDLT5DNfCeSE
         hk4wXGQblWzt4rFmeI3DynKvA/Xp17lQYuDHpgn/GS7AYlLkgcMMowq67DxUJ+fBCB7+
         rJNO0yKr42/KSLEomldvL4mfDC/RLwttq/f/mRXuDzPi3uY00Mz7jM9Sp7XAjqmsWbj5
         12Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195296; x=1798800096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8+93aNCcyuF/qa+LcNTXFEtOp3ok7J0bziZ87ZDW5XQ=;
        b=kIb79W8JYHcQzVqzBYjcUbwwMewPjDLY6p8TMAeVqay18yVhTTx4slMTnnSWjs/POM
         mODnA8YrabCZJzWyS8rHAqg+66OBHNvpHZKf7G4tTYiZ9Jhhsl+vbbPgc1QCHEpSSeKf
         qOUJNnRLD9kE9jwQxcMJ/2splUVr1Kn4iW4Dt527uQIdji/Ed0FoyHFsr6/l2/rYYtyr
         d3/VbRpgWdeI9/5beZvubbqX+9mWNlInG3cDNaBRCUfJCHXpRZ6J6pf2RSq3r+7sVb4w
         3XeUOgDOHxjCbjxz4cfvvUZbYdi9Eoa+MXME1ncTDiMQ12fpVY3a3bQZmgwLEwRA0xX3
         taEA==
X-Forwarded-Encrypted: i=1; AL+hErH5Z/6deKVKIM61qo5RQFZDAMmZLvBT/imUBauZkllSiujMsnCj2mffYdzgyPYoyjLir3k=@lists.linux.dev
X-Gm-Message-State: AB4q+uGhmD7fduojwD6HOA3Gs4u+N2r01F3i+6PA94P1lxD6IAO7E0aP
	wXmmWJv3YjS+qcGFpL/zz8KktfteMfJbWcAgYPnc1o0QmHzlWmPK3Wb1
X-Gm-Gg: AZFdTZfXzfx84NCe6AYHck1PSjWNzbsb18f7CcYEFAnOtG106ozO1bUkPPKR9IUgjfB
	9r0SrSW1jJJJMsFke67ceoSYrCyqdQjkdK+7JABBZJjIwoEUSvcmJnY16tzoX6ZYEY8JpQL7644
	NvM5hb4oSjXU0ZptRT3sgiCCjUZOJ5qcBwDgFeyu7vxGyxSlnVtuEJ/h54ptxZ5Dqt7xUUlEysH
	fwR2zVkVpAUxTpuTgGcfczCPlSdnkeso0Y3Yx5qPgzTRdGZ//WpFZ1XO/YCuXYqJjMm3dlafFuk
	dEPvX5BWG5VbbslBkpVhhbVCHR2gPrvH0idNZ1/Asss3qCxW3JqWcttE/dUUBkeuCBWiQkfaWws
	yPKfS4VG+my8yNswqtWy7ExsC/ynf8nC9uinIWufN8yOmgjPucxtshTlSkuvTHfSoqwJATkwUvQ
	LVNyWaFloNlfV9g1OE74gPDPAno+uWa9dR3Ew2uqpejP3LtXPnW21omEKVjFR0M2zvvt2Kvk8UY
	ny6MLQVEgKfeafKmy2/+OukAMHOgOqeEz1LN2I7IeXNBMwtwR0LD+81fIRRYto3ixawbTzYdJtW
	qk5xr6h6oK9T3T7laOsmDhpsMXAtQZLepm0W5Kg62bARwe/AjJ4glHXF
X-Received: by 2002:a05:600d:82e3:b0:4bd:d38b:41fa with SMTP id 5b1f17b1804b1-4bdd38b463dmr181174425e9.24.1798195296148;
        Fri, 25 Dec 2026 02:41:36 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm57155215e9.9.2026.12.25.02.41.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:41:35 -0800 (PST)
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
Subject: [PATCH v7 1/2] i2c: imx: end a transfer under the lock of the interrupt handler
Date: Fri, 25 Dec 2026 11:41:32 +0100
Message-ID: <20261225104133.1249134-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261225104133.1249134-1-mehmet.fide@gmail.com>
References: <20261225104133.1249134-1-mehmet.fide@gmail.com>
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

End a transfer under the handler's lock, with the interrupt cleared and
the controller marked idle, so that a late handler does nothing.

Fixes: ddee1e5c8c39 ("i2c: imx: do not carry the interrupt status over to the next transfer")
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 55 ++++++++++++++++++++++++++----------
 1 file changed, 40 insertions(+), 15 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index fbfabceb29ac..d0e2b5d2edbf 100644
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
@@ -737,13 +738,14 @@ static int i2c_imx_start(struct imx_i2c_struct *i2c_imx, bool atomic)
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
 
 	if (!i2c_imx->stopped) {
 		/* Stop I2C transaction */
@@ -755,6 +757,27 @@ static void i2c_imx_stop(struct imx_i2c_struct *i2c_imx, bool atomic)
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
+		 * finds the pending interrupt of this transfer gone and an
+		 * idle controller. The interrupt stays enabled: a registered
+		 * slave can be addressed as soon as the bus is free. An atomic
+		 * transfer has its interrupt disabled and needs no lock.
+		 */
+		scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock)
+			i2c_imx_end_xfer(i2c_imx);
+	}
 	if (is_imx1_i2c(i2c_imx)) {
 		/*
 		 * This delay caused by an i.MXL hardware bug.
@@ -1121,6 +1144,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 	 * the ISR, SMBus devices may timeout, leading to a bus error.
 	 */
 	switch (i2c_imx->state) {
+	case IMX_I2C_STATE_IDLE:
+		break;
+
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
 		wake_up(&i2c_imx->queue);
@@ -1172,22 +1198,21 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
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

