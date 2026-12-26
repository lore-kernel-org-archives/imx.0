Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798302159;
	b=D8Wu/tusGqf7HOwwiTZ2Z3nvaWhZsFMHbpzE7tRTLYeAscUUiuOhQW/bRmCaV7zzuK2/
	 9OgFHLcaguRUUWxiYE7PMl5pFiLgMLWPfmE0LZKGpCU7p0Y+GTlpPG2lZihTLqqbzqGPU
	 QvV65AVrbSPTiMJXuWPel0+4Tbq6uddhsdPVr2409wRZY24RyJbhwJyEa1tPy5PT3C5FD
	 0vX6ixFdsuV3Cc52M9kQr7xlvNpNtHSgFmIG+V2GVqC+Lltk6e/sl16I4kM12st05WoVD
	 Y06AXNz/f76P8eZEiUk4U0Ky/nc9e1UnjCOGhwmOaRhOVLibQw9Ae21Zc4c3RT+m1lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798302159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sqiy0Eq0tCBi2jOaOGlxYZnj9CklQesW1fy9rKBAwDI=;
	b=uVPo2NcdNhLyU2yt7xNRivcLdxMv2SEkakBobmkqjxA5XVbECiCn+EsUqxEugqQ+oHGo
	 +KKPcd/+1gEYyRNDqqwwAW0+XgoMt2XquPGXRc1G7cikHDzCA4zfh+43AWJ+G5SkwY33P
	 Lmk9n2Sj2jI0doaiCfBzc06YOSxTecIGVjtbfceJvkOggIVq2f+w3FfXldDiCvqxsmg+f
	 LtPmdqCljnIkqY1T9EfIQKHIZfSAKaP9ZOEtrSObR25o2eXYT0bXlx7aykPfTqYrR6/Gq
	 IQO9wmhQah0dI6I26VFYe+5RZvql47bcUZN5ZX8TgT/YN5KxPfU2eKDDi2KjvG650DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kwDQU6JY;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA9D6606A33C
	for <imx@lists.linux.dev>; Sat, 26 Dec 2026 16:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA9D6606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kwDQU6JY
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso29663935e9.3
        for <imx@lists.linux.dev>; Sat, 26 Dec 2026 08:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798302157; x=1798906957; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sqiy0Eq0tCBi2jOaOGlxYZnj9CklQesW1fy9rKBAwDI=;
        b=kwDQU6JYe9TVxfSDanU43+2fp2/4gVq9uDcKE7JbHJEGvyQkBnYsezzbXiTexSv6vX
         FcAulsb/OUCX0TUIaBK4qWP4Yd0E2xTOIteUzNrLT0de9zcRjsHD2Yi2ilb5tKLiNYVp
         FwRsZ03iQzyXBP9pE9P2SoOb4mPoHGSW3UqfAuEL4GUS39hAprOy+RNy1m4/KTeJIWr7
         Y8loPA6zXKukOuYSzGN0I2qgF040nI8KoYFT/DH8YztuUDqe5MZ3V4a6G9B1AL3n0Fs6
         Rj3uFwiatFpxEnszZnPiMmHIFJuZJRhg/sXM6A7bXgj1eusVzD5aJRbeCL3TgEdrVMid
         FGbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798302157; x=1798906957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sqiy0Eq0tCBi2jOaOGlxYZnj9CklQesW1fy9rKBAwDI=;
        b=PMjMyXZoVMiyszTjQeT3XI6ZczyzQOw74qdGNy3+0D+zTwtTWI7v60S3lem6x8oeaS
         HrK/hZLPYxm95F8ReU5MVIkbgY9q8YoohRdbeWb1/wAYcPugB43LKSJRvA5PrPBWIutw
         hVXFM7EuduNKdvoFfvRyf2S5NAOLycKICyELKIPevLMb1E8W/rJiDZz7V17dp8777JHD
         U+joAiGJOPxpWqntl4RwyGJG/namSYam8FLyIEITJE+za/pzUTvbRwvd4pbqx4BTTpxI
         hYnLohRDhSTt0o3PIJFXrHhVc0l+SYWLk2WVR6QUqhdf0USLmuLnxek6CvgmiuandvlD
         GYYw==
X-Forwarded-Encrypted: i=1; AL+hErFXberjvGMA/t4uYUsDbLRFHoWsrgcU1ozeDTvEk0wk5NjwTdLP0jVo9x+48H+e6zVI+Fc=@lists.linux.dev
X-Gm-Message-State: AB4q+uGcoWoTu00LNwIlwKjknMKXG2PVr4UeWR+uxluJ4N6a8kNwTOHK
	cLJM4jCPpHeZhcqe04xQVYC0Ih9QgDTLLYGswyY+UohmXn1o40BZGmi5
X-Gm-Gg: AZFdTZcbtxUgLF5SdFWD3TbkuarqIFekAS5p3yi/BXMq3J7A0KALYKUHRq4vj4ZsVTQ
	V/JCJqRHTxFW6H26EBrtuCYTcnHqTyxM1gcpAAP7+/m3gnPogpeZTj0YlrmEJI2ed9sXFQVho4k
	KH0x04apbzbHc7cQWJoYrpylheMEVBT1o+hxvxvSFbyX8qPAE47n0Yv0tyrpKteIml8ProR/D4b
	/7yVPH20rSXR1pj6/IKF5mJJaPsQTfSi+S1WNCutTU3ZhVgMnTWfi4T8tzPpKWoyJZjW/f9QKci
	+XBni0N6XJ9zN/82sKr/uynbiP6LMntaoNwh/t/nI7hKXYuc3o/fy1JWUFI9iLSpcooe6tge1xa
	bitVw1vJhntX5Inpc5BpHcb5Pl9jAfna3/2b8icY8gNfgEu0rBhjFPgWrqkhfakmJBNlTTVl6iF
	fVTADYwKSvaFl4QG073FDftWJGjYix4mBDCFm0E3hxwyS1S+P1JoTm/9Tyco9wvNXiDLDXCEc+B
	zzgAOVl7QjwEwzOCS7wHmTBlGjjTBlyLU+9/63DexujkZhUHhbUzdMrWU99/WLfFAx+fbjhB5O/
	7fyTcJhRib8D5HkRi0TvI/cjjIIibnE33iiOBLDwUdeOLb7oaFgkpylE
X-Received: by 2002:a05:600d:82e4:b0:4bd:a1a5:ec5e with SMTP id 5b1f17b1804b1-4bdcf8de21cmr241368705e9.29.1798302157108;
        Sat, 26 Dec 2026 08:22:37 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm604486795e9.13.2026.12.26.08.22.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:22:36 -0800 (PST)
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
Subject: [PATCH v8 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Sat, 26 Dec 2026 17:22:31 +0100
Message-ID: <20261226162231.1483233-3-mehmet.fide@gmail.com>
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

A DMA write whose byte is not acknowledged gets no DMA request, so it
waits DMA_TIMEOUT (1 s) and fails with -ETIMEDOUT, where the interrupt
driven write fails with -ENXIO.

End the wait from the interrupt on a NACK while the DMA runs and check
the acknowledge of the last DMA byte before the final byte is sent, so
that the write returns -ENXIO at once.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index d541c4e4f7cb..f20f88ab102a 100644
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
+		if (i2c_imx->state == IMX_I2C_STATE_FAILED)
+			result = -ENXIO;
+	}
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
@@ -1136,7 +1141,8 @@ static inline void i2c_imx_isr_read_block_data_len(struct imx_i2c_struct *i2c_im
 	i2c_imx->msg->buf[i2c_imx->msg_buf_idx++] = len;
 }
 
-static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned int status)
+static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx,
+				      unsigned int status, unsigned int ctl)
 {
 	/*
 	 * This state machine handles I2C reception and transmission in non-DMA
@@ -1150,6 +1156,11 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
+		if ((status & I2SR_RXAK) && (ctl & I2CR_DMAEN) &&
+		    i2c_imx->dma->dma_transfer_dir == DMA_MEM_TO_DEV) {
+			i2c_imx->state = IMX_I2C_STATE_FAILED;
+			complete(&i2c_imx->dma->cmd_complete);
+		}
 		wake_up(&i2c_imx->queue);
 		break;
 
@@ -1216,7 +1227,7 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
 		i2c_imx_slave_finish_op(i2c_imx);
 	}
 
-	return i2c_imx_master_isr(i2c_imx, status);
+	return i2c_imx_master_isr(i2c_imx, status, ctl);
 }
 
 static u8 i2c_imx_addr_byte(struct i2c_msg *msg)
@@ -1274,6 +1285,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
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

