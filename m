Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394504;
	b=Iim0CyXZx8NwjLcn97hvEAEZKR6kNg/kIdoB2OZTFq+dv2IK4FPMY7Sn/XKKuTowsLBb
	 X7qni82ISsVa1n3eD6XdWb6TS1O9kGxfqNY88p3swwuIthFLp0fVd0+dIcN0aYT27TP7g
	 su0IJ1/hTRythmAdvZxe9/jHBlL/XgXicQ7WaPqb7UuSA6nD/LgwRIGg8o/pvSiyexFMy
	 len8GVtuzGzFNw1ndasg9xxR0gHVtFkmIA0GUT9+1SjXTU7mZPqgC1iSzvrhZeC/Qgbzr
	 CF0b1e8/575DHpR0T9KX6EuHtyiieRqL9R39CnWmw++Fb8tZLaqzIfJF8HASrAT2Whg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uboekqwtuk1AcWh76UFxR1+Edu79NP/BdIRD0uCxwTs=;
	b=Yu7ztO7Xr919xg8vhM7HP0gjPt637+7VQI1X+wCpNq6k01X4nhhz82pUApTXBEGlz/n1
	 kkQ+XQo5Q53SPiDvxrB6QoKDPyyVvtAzaU6IuAJ47oYhgSOn2nHuv/Zv2qJ1kIjsBLUeJ
	 Jejt/1jiKMSMVUhct6lCt+kjzkDH2dYKOq7fqBsOq1YY1IJoR8ycdrf9cvhOPPkSS+ZyP
	 4a3cMccFPF9PkUoyiTYc/yJeFIWsWrW4IjhSW9wpQUZWN5MZhz9tvJoIdZsLQHho43Mbb
	 pmwckbrHO3TYc7XXvVfs5Wq5JwmEwiV5dbjfVm8zm/sno7la6HG/yzeld2DJa3EntiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QkwQIjfp;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE66606A31A
	for <imx@lists.linux.dev>; Sun, 27 Dec 2026 18:01:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDE66606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QkwQIjfp
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso2540179f8f.3
        for <imx@lists.linux.dev>; Sun, 27 Dec 2026 10:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394502; x=1798999302; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uboekqwtuk1AcWh76UFxR1+Edu79NP/BdIRD0uCxwTs=;
        b=QkwQIjfpSb0pU8gCEPyh/s+u+DLyMLkwL48R7SRuzdJs3UoxtQSNiIqNBFaah96CA1
         LwTiGTCtVrf39xxLX0Y8E8xENG3K8Uu2U8sEXZOGIh/sIo5eAnJ90jEakkztn419xXB9
         swhTof3P2mxAcfKH0advPBZSAibKY42Dl5K5WRvSvSE2qIPNtvivomcCcBaIUcEIypOU
         yoEULBG7zXftW+bDCyKNS4YHKzZ/Ymb40AIpGmZ5Lya9Px2VIu4sO8/7Hx3qwiaubrLZ
         DkYgN7qF4q7G8DDd/ejQbE46wKMLCmX2mEdMBP9ILSzbZvBkq62A+5rHCLmjf1ENDE63
         d2IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394502; x=1798999302;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uboekqwtuk1AcWh76UFxR1+Edu79NP/BdIRD0uCxwTs=;
        b=0qif2EE161rXZI0qxTkY2XM91lrSWbYTz2cBN2QNmMAu7+W8myQD870DoQBSS9Bo0X
         TtND0vNgI7EWRIOK0wL4tL61+cMprWuWIN8pLZaAT7tocNDlJYnMRBNIJ2AAE5LvJp9Y
         gOzbaMf9oFsVyVFgo8z1jeJ9TLhgBH+c2htlxb640nz0uAfs6mLeSIw2OvnBPQGiAvDt
         vYysOQri7q2oBy2rk3uGSu1hc0v2tmXhifjx9QIzteGo9O9MHsz2MwyRgG+PoWb7W71J
         doUOwpfYpbFTPUyYhuFKJ2pbWz3ZvKymjdt5cLR7YMXmdRzwFIljmev9uaKybv1cV9JH
         gUnA==
X-Forwarded-Encrypted: i=1; AL+hErHV6wjvHUxOgvooKQHuQc/nPt2Xw2EvQZqwOktSjg9gAnx5gtI0NgbObTOCPtW82AsjuCw=@lists.linux.dev
X-Gm-Message-State: AB4q+uGeSe+IHaETCMcRG2GcTIRysN1y3i+hgzDeWsYQTRcj3wbAvgrt
	KL8yvC70Vknd3BsNZ7cXbY+1n7cH5IUYjLOs526GF4cmjCjJGOseQZjU
X-Gm-Gg: AZFdTZcIP3nqbjSp8tjylVwEBWUbnoJ72on+k2DKS+34Twb8JhyApvfyvDnZTu8PULM
	sFVvQkuGs9g5kxXZR3zvu066K/V7IXd/vC5ARGRf/8xm0Xkz5T+B9Yw84lRo9HvG8JwQSlQrxAJ
	u73QVRtJAnrcnpDLSKG/FKFv5lsAzzi8/iiVTUhH60Uq361q8bstVXmrDT9WZ4XvDDv2oiVysFG
	G7YFWiVRenweMCPHEsNFrkiRZ+Yf1mtcpccdS1zP/yOttlAe60K9KbbDeVb5SKK996PZWHc04o5
	ypPxVQrRsKz1oU2Cl9VF1c4KemAMmrm1BvfrpFCeTRlPNPcAFeuvwMz3wUUx2budefN1HS+kHyt
	b5OUkT/5igGg/GE7JJfYFHam/HxKRMyPSpYSpLwO3iNroOuz/nKx0qkE4rkIsv9w8Dg+AU94Zmb
	oyz/Wqmk6wOn4DKlSlBOim6BcIgUTDJVv4OI68hmCT1DVtmJfDx+Yd7HpASDghWV0TowBPhYOfN
	kjn5NMylBwUKo4rVi1uNKCBAnbw+wrbE8VCaoY6IpVkWPJhfaCZn7XfSD/sGahk21izhnunpUjU
	33fCNen0j9zoVWqiqD0RIFFeLzMt1wYe+7la74ITDdcJ5d3rvzgBr3oFJ8cCBe6EXjdldcYy4x6
	OyQ==
X-Received: by 2002:a05:6000:1845:b0:4f1:4df7:5270 with SMTP id ffacd0b85a97d-4f14df752f4mr18695909f8f.32.1798394502087;
        Sun, 27 Dec 2026 10:01:42 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm36512791f8f.13.2026.12.27.10.01.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:01:41 -0800 (PST)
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
Subject: [PATCH v9 1/2] i2c: imx: end a transfer under the lock of the interrupt handler
Date: Sun, 27 Dec 2026 19:01:38 +0100
Message-ID: <20261227180139.1786983-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261227180139.1786983-1-mehmet.fide@gmail.com>
References: <20261227180139.1786983-1-mehmet.fide@gmail.com>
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

