Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394504;
	b=EmBvMKbsDDtmU4h9qLxXzrRK/bxyLcduCpC0sKrNOE5AiiDCmvnhCUsv63c7BOa+p4ge
	 1pPeCueN7vLksr+NuaWCfzsrkhR4ioYZTiqqjWdo16rph35QOZYWwGLQLdAq7e/QkY8Uk
	 N3RIDaH75GkDU6yB7SUltOItlaXlUXZ6jxcphjLh3rEW/JfHIcrszTR101RELh1k03clp
	 3LI4RbmVsjyw73ZKgoaik9jpH5aUcG2WIddNaaj0fBxXGY7prJqV+8uSmq9ZIuyodinjj
	 bvHM+2iHyT3dDr1CX92lz1WUslz5XVoNjNqW47MI24Arg4qXUPMRi7yXP6pBZObhj7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r0qkQvQlALq0/GUCK7Tr964fs0Y4NMkhW80N2p2y+b4=;
	b=CLpVjIqgxWwXUyvLIBCDML6/7bsyG4cfzV0IEW3ziFMdFBsur+JVYy1TmGTZ+0MpmpGz
	 5REQ1ufYliA7tHJcD+i3gpX27T+mWu/mM/Y2mc7GYBt1RgTxLrsHm6ei0vFVPoOK8BX3w
	 OUsA5on37/8evWM9Mxbm3X0IpahqdJqX4grR0srOsEK8fgNNTeW6b8Lt2F8NPkVu/A1TP
	 2zgt3VGz0jnxRcfnSF0kNm1+JjtNsl5FYnAAZURjQ77Qv6ux/2FHtTOrhS0BvfgcjsfHU
	 A4ZgktB6cJrtALjJFor1okPgA5Fu1lse9dBXpmkAjdDdpHYjEdQTmjtXS9DdlUnNATA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d8uvQ7be;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F038606A339
	for <imx@lists.linux.dev>; Sun, 27 Dec 2026 18:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F038606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d8uvQ7be
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f15e363f36so1226571f8f.2
        for <imx@lists.linux.dev>; Sun, 27 Dec 2026 10:01:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394503; x=1798999303; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r0qkQvQlALq0/GUCK7Tr964fs0Y4NMkhW80N2p2y+b4=;
        b=d8uvQ7beNJr2DXIIqykbkjIDGcFvU4X4CNpMDueaxPHtaLTBzOGaRD/61A8mc31zsC
         j7JpOKuoo2oyGPy51ARwl2K4UK5zaETaBKXA/15xU0ztm8dTgnf8iAkwoBa4J1q6Ojxt
         IyycZutTtQXOdoRfkbtpBpq4wxGbZKj/rMGQdlL4ryvjeG9QSOTXXbEI1rdDy/S0K963
         ocZNhxBhgiQ6Nl7o+tZKHwYs2sMM8mr8jVK3Mn0p1ZMZSSiPb3APgtiRvmfODCvmdngv
         D3AaTKT8mPPVfqTYJiHkKlQSmx5R+9N6VmXW791ALlBrDlc7nso58ubh+j5Hm5Qx/MJC
         KixQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394503; x=1798999303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r0qkQvQlALq0/GUCK7Tr964fs0Y4NMkhW80N2p2y+b4=;
        b=Mh8+VvAEq/t3vL91zi0KRg3FXNXP1AKvdNo+iT2CK1EmgaKfzV2ta/uVjySNpex4kN
         OvE0sJXEIzLMnNM7TlNbZRiW0W8SrnMd55Cb4NS1ISBZAlDjQJPDcUC4sUyiyebZpTX6
         2coX4hM5PdNQ9ItlY5XSdeqeXGLovfn95mmdGFfaP6Dg+dX2n47NCpT/2zkgVjpUZ+im
         j+vBVz96Nx5aP3YrO8BbSeX0TB/zzf6Hq7N4+B0tum3egePSpaozJltvnSj9iMuB2kqZ
         Gn1YSWjcSKfhIXDKTkdW5leyPXWYN5LXIz9w0NVIkWT1VB6fzjiWQNRF4a2VrH67ukZG
         Kahw==
X-Forwarded-Encrypted: i=1; AL+hErHxmmE1p/xS5vJ2LlBgH9Jqxb8TO0ce+tJ1jm4AiYMNMqWgPlxJd2teBx9dHp0WyrmuO/4=@lists.linux.dev
X-Gm-Message-State: AB4q+uHF2QuiGuhs5d28U+rpdlASTZCnCJZ8hFnWt+zj/8K7Hs43RPqQ
	p1idQCOIkxDaaHhFsceFGeXcvMM6fzYQCuqwK6gybnp3EnIlHlXQH6Lp
X-Gm-Gg: AZFdTZcOboeU3lc/KxXd6nE/9qPvBSOMbN7Hn+C9TLTrXtXdcfDuUo4cdggnzO/a9wN
	w+KbXmI6vxiPMVy8uwWuC96RX1585jO35jJVPLMRq3HxSjBeiuJWD1DsX/5AORkPxWCvzGPoLt6
	BFxVtq6RLFMWcpaBoUB+DIq0lXlj5gVQEfV5dGHlM1vkJ6xzYIFsTqn2RdAXLjDwu8E3jtOk1w+
	tSoYYNBnZ3UgoReUu11ElHhZG25/7dHgz0jY2Y3+rwgH7ND2s8GybWPhnCqyqu98sirKtQMUQRz
	Ma+rW47wcZgr6w7x8QzUinNnEHsTV4FE0GKPDkyBbSGCyqkvEgoWpOp+bsEG7kaVdwwpPHXvSID
	HMUVM+PiKJ5JKXbj+YUJ+w15H3Za+yGm9vpkYgQIFw9VPvYSSzqdrpDXUx+3dAEvZNMjowIfDCW
	3/10eqUHFM2SZ6gIZCriedBOxuMuFJJWRq0w7XDYrVh38kjhLq38MbUIbbembJNIYbD6PRqy1J+
	kxHI9YZ6H0BkD+wUSH5JjbBe4YqfwjvHYJ5M/Yorl02zJBbQVyboWcTWYBvSyJbEYbhl89r3VOQ
	Y48V85lsbw5Q49UH57uDs4X5DKvGyYEk/qysepBbafMfpUy/H9p4mVt/wOZ8e7OLMRV0g5vgvJF
	tIA==
X-Received: by 2002:a05:600c:4e86:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bdcf8aa528mr302877785e9.17.1798394502987;
        Sun, 27 Dec 2026 10:01:42 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm36512791f8f.13.2026.12.27.10.01.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:01:42 -0800 (PST)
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
Subject: [PATCH v9 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Sun, 27 Dec 2026 19:01:39 +0100
Message-ID: <20261227180139.1786983-3-mehmet.fide@gmail.com>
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
index d541c4e4f7cb..5475ccf7670d 100644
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
+		    (ctl & I2CR_MTX)) {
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

