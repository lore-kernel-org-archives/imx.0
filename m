Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664232;
	b=qCyf5k+8cmG2wWBCHUh2bgU4cR7QYAgCvU3w4vqfVa6IhtqHLlsZAev4XM0PGAn4hbJX
	 5yh7kFoFkomYGnsvYG85rRSm23KhEh+z5HhOVhqBPJC7NySv8rtjpXhfRQOP70KrS1T4/
	 w3WEiXGMzu0wTAhiuIgNz4BO7ju6w8WubMSy28PwvcGr4yRA31NrmGOZowWuQT3PLcKly
	 NJ3ZHiOO3xfJfUdAsQ1lC2rMXSklaXralkzhxcwQZ44E5NdGllEYEo5NCDHzzQmowku21
	 1/+S+4ew+f8jEEgolayahgAvbjqHAa7HMKs66/AaanQDgK0xIp/gyrsudrilCpVOFeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xLpSxGAMB/1GpcHb7ZEEUoxiBlZaqFnFjzjTDYvtgWM=;
	b=nsGFlTELSfo5EeTRMrfjEtkljPJ5JefHE0rqIZ6238J0pgOhDsbVDQDy3TQJ2kNSui6z
	 Ozd7gze/HRh16SJdRDxjVS2vuHrq7pwIDEd5BR4U6TfhyNQUhTktj+WE6H6UrmmZ3YPD3
	 jFEq6dhRK/eRF/r5FgttFcEZAfdfUpuqxyker+x4aFASdF9Qf/EJF3Y9PS4aa7A0FCjQJ
	 2Uue8Ydg31EdRxR864iZTFonIsyJ+IJrDg8PGf4uguf6eGuUBCK3+3ir3vNkvOVIv0aLf
	 iuRQxSw1dSU2GtAStP6D2PCkZwSjrp1qZXmRrl2JOys7VEmnmLTj7C69gDgXnbuu0Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gtVIJYpk;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6CE4606A6A3
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 17:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6CE4606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gtVIJYpk
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so3028064f8f.0
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 09:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664230; x=1797269030; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xLpSxGAMB/1GpcHb7ZEEUoxiBlZaqFnFjzjTDYvtgWM=;
        b=gtVIJYpkEReN5jg4GqZ1MCLtLqV1U0xvUx7iIXnATvj/P2PwL04mL406ZJsTir+F+k
         5JGsTY6HkDvwxTNqwzx7jnYKhyud918Q+AwYE0gj3bN6GypOJx+5FfcS1I9W3SzeR0+Q
         v9/hfnR5LpLsmqYGBjcV9z4nloArCAksOXnoPRHzBDTSoc+vhbrIdJfcZz5Gk+2BRLyx
         egjtIvL+6C7iltjK9yekNhtdOG5aqQNVi+ULnvN2FDmP3COjIzadWoQG6QX13FY6CdiN
         zx9ie4YTMFo3eIawH0xsxoKVnolFvDa0JGrE31WvQAeakzJMYrTqmM1p1xGqil69Xfje
         zlQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664230; x=1797269030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xLpSxGAMB/1GpcHb7ZEEUoxiBlZaqFnFjzjTDYvtgWM=;
        b=u5GhpP+B35txmrScMQ5aLKMGsST1UaITt7OJn5iY4gEJsb762PRkIYkL547xpT11gx
         9Kj5JDWywDAUKyyAL9pP5wj+a5NVZkHAbDyxeKV3oymtPgAxF1mdDu8FtLACmBWpTUbr
         P61lzLgE9xuBVrbeRNbG9YKS6T3KgwZ08RkrgIybl9UDBNWwRL337S8J3JSVCT1FuLTt
         HSEuSeilRmXSn7DR36MPVUfe1oN7L5RjlJmN3Ju3ShyAvdzgk6L5HGDiyB4Xb0hGZrKq
         m2VrTQ00sD+zGphd1pgYVftxMRbB5XA2NV+AykjQYZOd0j220gS4uvLUjHG6Rx5D8IuI
         w+qA==
X-Forwarded-Encrypted: i=1; AL+hErE3SeeMU0bWcUnYe3eLK+2OzK9eL/9JpFdxELYdoSKXoqx4udAYekiAhXCqHCoqzCZMR8w=@lists.linux.dev
X-Gm-Message-State: AB4q+uEIDExtrP3rk780JY/2JL8jU/SHKsvNk7bNgcjdYjZUYY7WRdRj
	6JvxOnyIZ//cJeAxmmRN2ekvoT4LFQ4Civcv9WpnGNcJ9QuYFSyvlhNz
X-Gm-Gg: AZFdTZdKjo0pV+kUUloRzcVEBczA7TgM382dj406vfKQV+4usXMD1uCSw5CUY1j+Bec
	eu3/uvZ7vwos5WHEliCEVgZ7tx3VtEMfd9yQJHXDH/ByCB+ful+9YEcfLr4gZakJEy4AOY+K/tt
	s3RCU3LR3oSZC+nzZg5ElZuO5NyjEeDsanwkYoxoUndtb6cKdCNhHScKTbIcax9XManIj5aRKi0
	74SmflYG52t7BgvTbZvExMcIasAT6mGGjd6y9wjgozlemuR3/RRN2GMVqlkGNSrHTcwN9oRm+oy
	TAtJQxz/iXB0lfmk0blfdBFMtdrnVjBBPNQ/02vqkew1+2xZ/tI6+R60GnQIhKRgpD1IeX+FBUZ
	K+tn3/kGLwOzE6FKJV83a8WyHQqD2BDWi6UL1GVf+APlfHnOBuClBqyaDoIBDe+bmYn4ynydI2a
	hdTkLPm53NlN5N+ZJulbza5XhHe6+0qCxVuLPbezkte3bTU6LfmEzd1/y6H7vOetqYbnF9RyMGK
	W5mD8zt9P5EaWTBYOkeZpwIcYBgFHs+BdK0PKWn07TShpH3jGF8AvlVf8QfPsd+ivMe+rlct5c7
	tSh0PY0jaj4EPwLdb7HWw1HmgYgeSkV3QTk=
X-Received: by 2002:a05:6000:4518:b0:4ce:53bf:f78b with SMTP id ffacd0b85a97d-4d1e2a133cbmr14763058f8f.4.1796664230091;
        Mon, 07 Dec 2026 09:23:50 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm25844985f8f.7.2026.12.07.09.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:23:49 -0800 (PST)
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
Subject: [PATCH v3 4/4] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Mon,  7 Dec 2026 18:23:44 +0100
Message-ID: <20261207172344.3616028-5-mehmet.fide@gmail.com>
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

When a byte of a DMA write is not acknowledged the controller raises its
interrupt and no DMA request, so i2c_imx_dma_write() blocks for
DMA_TIMEOUT (1 s) and returns -ETIMEDOUT, where the interrupt driven
write returns -ENXIO.

Let the interrupt handler end the wait when it sees a missing
acknowledge during a DMA write, and return -ENXIO. The last byte the DMA
writes is still on the bus when its completion arrives: look at its
acknowledge once the byte is out, before the final byte is sent.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index fbfabceb29ac..06b082c677a3 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -480,6 +480,9 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
 	if (!wait_for_completion_timeout(&dma->cmd_complete,
 					 msecs_to_jiffies(DMA_TIMEOUT)))
 		result = -ETIMEDOUT;
+	else if (dma->dma_transfer_dir == DMA_MEM_TO_DEV &&
+		 (i2c_imx->i2csr & I2SR_RXAK))
+		result = -ENXIO;
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
@@ -1123,6 +1126,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 	switch (i2c_imx->state) {
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
+		if ((status & I2SR_RXAK) &&
+		    i2c_imx->dma->dma_transfer_dir == DMA_MEM_TO_DEV)
+			complete(&i2c_imx->dma->cmd_complete);
 		wake_up(&i2c_imx->queue);
 		break;
 
@@ -1248,6 +1254,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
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

