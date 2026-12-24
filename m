Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126542;
	b=WG5aDEp0Ku1fYW5/NHAQIKXPGNfoHX/uRUWCg1ZhS/E2O7VJPvLBqT0cz6gavgMCe1vx
	 JKvBn8R0q/S9YhukZlzIabosi2O3ukx+bkkMPW1VG+UVxcZx/pV/HVaFIpOVN+lu6VIib
	 GfXDm8B5x28QpQW8EdnRCSpTMHqHaPmbKZiqaJbXvlladLQh3IExR10KpJOZJaGNpuwjt
	 vFbOog0nIb3uZc5fHpurGFrRVJAMC1XGpXBI6Vxkb7xpVJ5siH/t57HhyYRMnvAecESUX
	 hTilbzwKZDCLR1o8LzdOjHsxGpk6TIbaonCWt50c6FSOk7rMFhupfbZlcz63fqYTllw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vrnijfU1rwiA8raB7Fg+fURRHVVXLfgaEPaBRDFBHmA=;
	b=0Ft2+COUC1DLSVhjMikbvfEewrdEzZNcvM5spuhwihgcpnPPb/KAatfql9Odp4ug3wjn
	 Z5SUX1OQtRjbh+E2ABYHfEdSzwfOaILreN9az9G5ZuY9KPD/3rmqU3hA9MfkmdTCDnGWB
	 WKi3kdQijyTc8/PQVOmi474K5hCmfzfslPxk3DqUNCa7vGsbWjqldfFElQzDzuErVnazP
	 Iew5T3VhI8+yhl3VfrpewFz8aG22Qb3oySg5WrAOZwEk0VZvp8L3KRfKHbASGRUMWOb6s
	 MiHzGgW9BW70UXPRE0K/g9UsiN4RcujP8pEAAHvWW2wAa/EfT+3pjuHy6fnGuUdzWVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bF/QNaIs";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E008606A338
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 15:35:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E008606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bF/QNaIs
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso20909545e9.0
        for <imx@lists.linux.dev>; Thu, 24 Dec 2026 07:35:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126541; x=1798731341; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vrnijfU1rwiA8raB7Fg+fURRHVVXLfgaEPaBRDFBHmA=;
        b=bF/QNaIsXanSRSpnZRNMrh4MxFN+EvRsajiv810CVxUyL+PZZzNfWAbq2QuMCJNcPE
         W/IY4B8Xb9kesGxqz+Aeircw9y96q9rBnbARQfP8WVrtM91krIWeG/eMGReTTD2JISYz
         Zi/kZudaygk4kTTQ+ZdQVAvNQzMvpuOde746Ac2sQZzs1jKhHFnVmOMPilsrx1DZ5WUn
         MCqaGkNA0kSQUGBjI95SLJQL6H5N1qgl+u7ZqqXwysQ8CuTeW81y/XCx9QrlCblXKKkl
         J9ICgMTPaSGycE1ForgoesYpEP2dGesNyvkYVJFJTrYvHmMCE+MuoCPsU/QGPPsf/KAs
         WGjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126541; x=1798731341;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vrnijfU1rwiA8raB7Fg+fURRHVVXLfgaEPaBRDFBHmA=;
        b=Vu14HVXfG6qFeAKCar5AOSaz/EBxATEJ/oQOj8/dShGFCL9qO9GFqeNeeqs68+BK/M
         dqg/oZIbhaFL8cagbh6KCSEprTkAEbs0ebiB5sMUv2FqO4m5LadQv1fw0E0GPHDlUgIU
         Jx0o1BJl+vrdP4D4TQpEMMF+VX+DHhyATjXSalQlhlaSKSNkMz7JTxYMn1m18dUyaVcc
         X+b+LOqcXllXECmxJweV16eVH6N/ARfGJa8r5azzx/JJXytY0JmgBlPS+18KsxyeKR/G
         uDkEBOwPNUXise7QGMc2obpHtLsDzDLPKKFVl1GKJX/LcMYJnWIvk0aEsj+E+yKi2WES
         mDzQ==
X-Forwarded-Encrypted: i=1; AL+hErFFX31b96XbeRlfhXGr0+DnrsMGig1E9NFVdHvsBxr0tk28YoubkhGGHnEBZJirBPNJhKc=@lists.linux.dev
X-Gm-Message-State: AB4q+uGNekv+nZypBMK2/+AXkVuLT/YIhExCLi2tzjDp5Ieg7iGbhP8+
	l2Q191tCzV4bLqBAHXt747rL/Ecb0eMEWi0XCrfMit7ZZ4nokwUotdo6
X-Gm-Gg: AZFdTZdKDrsgtEMy4oFQKW1ExLzb/c3bg1vta1fZvbyZSmEYiRj5JTBwp1zsVuLEite
	4ANQI9lARdkZ7GlPpqwc3UDnM7uo/0D8Eb5wDgRKsIo8Z1NaEXyUBrUaqIeFkb5YXuVhNQK4hKK
	wU47cVpa5DEV8UabDfZW0Qb/5Pd9DcYkHpCYEo6e+7N/5yUmRxdR0K9vqf7fWXxTMBuWUHmS4TL
	DZrnon8iF/G8MvWd+Oq/Drhad6gBCoe5hncqKp5BpDkzyUyzg49bG83Eq87/bIdy6AlEa/URjgA
	mfWg5TQ5FLj//qXWoYUoTfp27fwrG+QPmMvewucXu3Q+u4ua139QpIAeI3RBzbIJEdV/cuR0ejD
	ekkSN4WiSng2Pa5MundXwgG329dgV4Unmh0Vy50CRSbh8U81bbN9IRmm/ghcr1QSvWahcj/NmPp
	QzyAaiJav6VIyupnsmVulIHtCLDxS3+hawdudsv6BH3AzYZaOxIOYmRh5Xxi+Eb+Bo/IoZIbF8f
	w8tiuOnmGdAr0LLIi8cZnXMwHgvJJiI+2G6vA0UuiJ8969mh+qxthuNc81Fxx93eqvIbMVmdpZt
	Nu9kZzhWjUsFtrIgR8jY+hZAB9jrPlzLXMVRv9+AG7eC7zAKuGOPJs3I
X-Received: by 2002:a05:600c:4ecd:b0:4bd:bb06:c608 with SMTP id 5b1f17b1804b1-4bdcf8b8dfemr161445095e9.27.1798126540847;
        Thu, 24 Dec 2026 07:35:40 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm17846705f8f.41.2026.12.24.07.35.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:35:40 -0800 (PST)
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
Subject: [PATCH v6 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Thu, 24 Dec 2026 16:35:37 +0100
Message-ID: <20261224153537.321345-3-mehmet.fide@gmail.com>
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

A DMA write whose byte is not acknowledged gets no DMA request, so it
waits DMA_TIMEOUT (1 s) and fails with -ETIMEDOUT, where the interrupt
driven write fails with -ENXIO. Let the interrupt end the wait on a NACK
while the DMA runs, and check the acknowledge of the last DMA byte
before the final byte is sent.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index f7f7f33d9255..2918851ff8f4 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -479,8 +479,13 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
 	int result = 0;
 
 	if (!wait_for_completion_timeout(&dma->cmd_complete,
-					 msecs_to_jiffies(DMA_TIMEOUT)))
+					 msecs_to_jiffies(DMA_TIMEOUT))) {
 		result = -ETIMEDOUT;
+	} else if (dma->dma_transfer_dir == DMA_MEM_TO_DEV) {
+		guard(spinlock_irqsave)(&i2c_imx->slave_lock);
+		if (i2c_imx->i2csr & I2SR_RXAK)
+			result = -ENXIO;
+	}
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
@@ -1137,7 +1142,8 @@ static inline void i2c_imx_isr_read_block_data_len(struct imx_i2c_struct *i2c_im
 	i2c_imx->msg->buf[i2c_imx->msg_buf_idx++] = len;
 }
 
-static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned int status)
+static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx,
+				      unsigned int status, unsigned int ctl)
 {
 	/*
 	 * This state machine handles I2C reception and transmission in non-DMA
@@ -1151,6 +1157,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
+		if ((status & I2SR_RXAK) && (ctl & I2CR_DMAEN) &&
+		    i2c_imx->dma->dma_transfer_dir == DMA_MEM_TO_DEV)
+			complete(&i2c_imx->dma->cmd_complete);
 		wake_up(&i2c_imx->queue);
 		break;
 
@@ -1217,7 +1226,7 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
 		i2c_imx_slave_finish_op(i2c_imx);
 	}
 
-	return i2c_imx_master_isr(i2c_imx, status);
+	return i2c_imx_master_isr(i2c_imx, status, ctl);
 }
 
 static u8 i2c_imx_addr_byte(struct i2c_msg *msg)
@@ -1275,6 +1284,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 		schedule();
 	}
 
+	if (temp & I2SR_RXAK)
+		return -ENXIO;
+
 	temp = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
 	temp &= ~I2CR_DMAEN;
 	imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
-- 
2.56.0

