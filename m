Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195299;
	b=GUDNJNE6b3jBDiXUO4Udg3W2p2QhaUszDWXrVFOJze46J1z6QZmpt28E5GvfofheQuKB
	 WWyoKp18MmB9R0qje8xg+TLV+fXmqFAzDKW/Wu1FmaxQJzBpKUPPvNbWhH/5s723rNY/L
	 E6nkfZZyHiOqWCBqRWwwLT01qJ4LO9b5IpjKT+rb8JL+oZDN5WI6aS1ZOlMJ34C/4Bxdu
	 0FdiH1RhTSrPPzqUSS6EXIEadx1EAEhW9oGhIex6Pkvn+m0PnM6tf14xrRCxSQyP5pHNI
	 mX8xA2ClGQde0qhaF3s9DRfY669Ql/ReoeRiwhQDYG+WDP9HtRhJ5p2akblhulBYdmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2L9y+0Z71+ifoADp+kP/dt5hToQAqRjRHky5Ov5gteg=;
	b=cMK4SaaoWHb6n3s7x1zH+uaez/rhAdbYarXn10Y8DU5kdX561Rv/j3KAZ8cHP9NmlwAA
	 4tUPyRtbAesSt0IKt6IprUDkMO4bTCjIsyUAdylidnkOi8yI36HitRojY2evVZ6PvPlIx
	 PvP/uq7nJAtuNKCt7cr4YYdDdAQtil689eMqV4RlxCIcAhQ9DKoCn6Du/EST81JufI5mJ
	 k03fxqWAa9cb197O7uG/YTfVHdGG+i6+r+0g7vwww0uk5dBELlhskxvmEQ4N/Uz0nSw5i
	 jloGW+Jw3+4HD1McoEq89eicXCULgKiWbY6HSzmxpYE36AWh2EX8yGn22VBBVJUBpqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yORthzgT;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5DA4606A685
	for <imx@lists.linux.dev>; Fri, 25 Dec 2026 10:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5DA4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yORthzgT
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso33865155e9.1
        for <imx@lists.linux.dev>; Fri, 25 Dec 2026 02:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195297; x=1798800097; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2L9y+0Z71+ifoADp+kP/dt5hToQAqRjRHky5Ov5gteg=;
        b=yORthzgTzqU5Dy775yB5zPfklAc+HUqKxzxyQe+jpF00ymzYlHnH1T4rHjk7lWbOMp
         iqUwt/LT/26AzmYyuh3s4Nu0En1BGmOiOrUalhePKvhQRZPLmQK1Pm4xAYy4b4IWhtRB
         eh6oXSKjfibDzGxToVpEa8wg5LNyJ+sES8FIwfZWZ3fg7sYzCiyAYNER/eaqm3/VPZ1h
         lAa3vbVkq9LrUpSGJbawvMOco6yRy+7m504+dHyntoB7YJHtvWZe5IVrwnb/W9r4WrnQ
         zEYMn4HLxM3UQd9E1tiLPodutjebr+plXlfhkqNS7/VP67/TdbSgqll7RR0z3PMyi3B9
         1BBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195297; x=1798800097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2L9y+0Z71+ifoADp+kP/dt5hToQAqRjRHky5Ov5gteg=;
        b=xw8E3dpir8m6npUBcc3g+kqEm25yykt2K//TbDGnPAS/DnkO4HFjGQ86VCwmCqJH5X
         OLKxnZddts8CD/XRKEmdqGvhPJoGUHHm/fhOTv45W/aZEIg/jpjL7GfpmYPKCtA6nqUh
         NqCmMZJYxQ4DFqmp5GwinKgFSV7+HrC2e9FjfaswuZ4jYVfrr43yuYpflQCjjddbBqHh
         SsoYl4IcxJoxdg7NQ/ANbu5auHKYxaxNnccmAUeaDkHuWTcOHCLjrZ0CjXqUyTPm+uBi
         tvISgFMkZG594XZQw/wXGyyvXMcEHcR0JJMKywm5MvLfKoSbdiD15QORENTv4UufQOZg
         W78Q==
X-Forwarded-Encrypted: i=1; AL+hErG8rC0qVkd+Ti5N7dvDBwinLx57iZP/yD5zY/yF4l6iFfQm/ce1cQ7CYBe2i1il4etuKR0=@lists.linux.dev
X-Gm-Message-State: AB4q+uG14O0UnEKIYZw6xr062oFKMgiASpdFBW1HgN9yyLmVwlsh5Rku
	K4vmYc5Et/X0Prc07/4VsBXQjrEUAejZC7RkuDbrDDwncDzaJQLv06XC
X-Gm-Gg: AZFdTZeNBQW2RKHDwWAInOzZcvgw9/gYk+Qr7kFDoLUUll6ulv6JulthXAIqaHFZ4f9
	ezUMa1EVHyW6h63Ddy8wtQp7XWw/uugN+fenULMaySIweJWhputDjIJjapwV8/AI4GtcriPiaEA
	jUW1tRa5tySujQ7/r+lIwOI94SUB5YR0y0CuXPpHsOO1QBNaxe7drT25Lq+4QjPxIJQCRMKLzRX
	/6rI0L9sIubskIsYCQlm6jcpQ+JGQr14nW4JJ+1KsupVB//DUvcXQuaKB0Zot8tUmjRxza2DbCe
	exEkqCndDLZR1DurwqLDYajhljcMQxwpxQ/xk2w45D4laKYexvypNKoufOCdm7BEwc2ozMS1w1J
	+8Kp0PAWO0rNvPW/ApvabB40fGMEMSsKbIiB6SA4KhnGpiz/aZYLCbgVTgopy+8moo+GBIgBKEK
	UXBoaiwEqaT45e2sk5Af2AedZIt12q58yCTNQO/2p/XEszocbTRA5nUHb0e7OEw0KbFTyCdw45R
	3wwHGAqrWnLLq3PYLipVM24YCZkR88xe6FEeaet1m0t0XLoqT86pMhj9NbvxGPep6BE23XTv2/j
	ehZgimANdNyZlUkE95f0dnYJd/kQW92ZSAuyv8Y5nmDxABZagT7r+lQb
X-Received: by 2002:a05:600c:3e87:b0:4bd:945e:e134 with SMTP id 5b1f17b1804b1-4bdcf8cfb56mr184125995e9.25.1798195297136;
        Fri, 25 Dec 2026 02:41:37 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm57155215e9.9.2026.12.25.02.41.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:41:36 -0800 (PST)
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
Subject: [PATCH v7 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Fri, 25 Dec 2026 11:41:33 +0100
Message-ID: <20261225104133.1249134-3-mehmet.fide@gmail.com>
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
index d0e2b5d2edbf..7c0359a8a087 100644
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
@@ -1135,7 +1140,8 @@ static inline void i2c_imx_isr_read_block_data_len(struct imx_i2c_struct *i2c_im
 	i2c_imx->msg->buf[i2c_imx->msg_buf_idx++] = len;
 }
 
-static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned int status)
+static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx,
+				      unsigned int status, unsigned int ctl)
 {
 	/*
 	 * This state machine handles I2C reception and transmission in non-DMA
@@ -1149,6 +1155,11 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
+		if ((status & I2SR_RXAK) && (ctl & I2CR_DMAEN) &&
+		    i2c_imx->dma->dma_transfer_dir == DMA_MEM_TO_DEV) {
+			i2c_imx->state = IMX_I2C_STATE_FAILED;
+			complete(&i2c_imx->dma->cmd_complete);
+		}
 		wake_up(&i2c_imx->queue);
 		break;
 
@@ -1215,7 +1226,7 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
 		i2c_imx_slave_finish_op(i2c_imx);
 	}
 
-	return i2c_imx_master_isr(i2c_imx, status);
+	return i2c_imx_master_isr(i2c_imx, status, ctl);
 }
 
 static u8 i2c_imx_addr_byte(struct i2c_msg *msg)
@@ -1273,6 +1284,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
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

