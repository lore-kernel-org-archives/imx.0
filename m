Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359398;
	b=kYkTz3dW05TxnIkxgtONVDM9ipf4tzD3OusXZTJKPCEkLzUHh2BehiWPrknBzqklSigL
	 vfTV2tDBVXSI0itDdtbR5JuB/2eSISd/db92HOZoXlBbSp8bbSy+F9NaUUFisYmbFOedd
	 NSXszBAWDU2AVnZs7ndThyoiDaTdaDYg+I96yTcMa00v9V/CGfUk8/s7DOLjf1dqZMfDl
	 leWj1y/K6sHahKLdv/sYpZ2xAZmnFEyz6pAf9r5vp7b+4TweD7a4YaWSvjhQGB7uPdSef
	 EaU2DpNNuDX8LtHmp3PmSltN5QgKNFwoG7yI0i1KTQA1mjNDbo+WRPWgf7n15qQfzOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+5eJNkuxNNUlmXhs+jm1ZkIewPIhJ8V5sXISaHbAerA=;
	b=adgWUVCfNQPvS0VTuDaeYVMYWP64oiKsk66YOtNCurqfdGE8iKljjZZLbccLPZKaAHbt
	 6zUpo6IK6qedpwDEOHdUWikIci8rIk4WVp+NyFbbZb+ddprLZy8/UMVP1bngqCyG19uZe
	 8HTv9hqTUGFy5yACXDDbDoJ4JkNlokK9yGft+RpakQrlyOIUzdVs48Thw91NI9xxZcTai
	 XI6TRrOcjl/5ThBfOmlpEuKnCLpmutSBuWH9yHJIXR71GGSOFdyspZeoT41RWa4YR0Vrd
	 NazUuXvzkmY0AcVfeZTKXQL00wHXtj+bblH4JE/oJCnbzzITB8xim/t9hYGCR2WWsfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JIML4JMw;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 378F5606A686
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 18:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 378F5606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JIML4JMw
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so7122045e9.1
        for <imx@lists.linux.dev>; Tue, 15 Dec 2026 10:29:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797359396; x=1797964196; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+5eJNkuxNNUlmXhs+jm1ZkIewPIhJ8V5sXISaHbAerA=;
        b=JIML4JMwGtzBEZfntxXi/SJueX/ON68S4W3kyH1brmMcbh81ji2iupE3IkgRWJ5siO
         xXtv2EWLCccql8iLohoVc9jBgQdlu8G7OlI4FPPDaDJaKbkhK/uLOj5dIArakELsUeOU
         ZYukwKWs6eGdw/wYUkvh1pkUa+zbu3FOaaroL+TtXYccsOjBE9wnJqUCi9ETdsFfS/b7
         o5DdABbKREToMIX9nSWNtwfweLi1hRxL8HX/R7VDEYU0LLKRKF3yjGd7BEDUuUm53+MD
         /z6pVepVveStA9EDv0aHk4Cp07azIzSzf5XtDZOe+MFfLzdrRijYWMXlJzvuN8l49kBH
         Xo3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359397; x=1797964197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+5eJNkuxNNUlmXhs+jm1ZkIewPIhJ8V5sXISaHbAerA=;
        b=TQwTsRsehAeT2oECS1gLVJfr/sKLGwrQlilPS2buvu3KzogWIIZoWzAmrA7k3v3xqu
         ma6yYxwOPRh1/nHhnJ9qfm6l6HtbF1LHmEbPgvE7H07EowODp88kZjNhIqLiDaD6F3va
         Mrl6L4+w5XPaPsVA8rIabH52Jf6MD6F6YdV46henlMUv81mZJ1ttG0mCXRL8m/SP/8bn
         uuXf1AE8BqJzkJ2lYiIVH4++RpaoxNWFSuk8FOihqUOzdyd3IpFxgmZRK7vQOBeDESw6
         LzfqOcc9HDfTSBxvM4fL0319NQyUD01HKHPq68s0H9eebInjIYMuB5p4JOzo23qnGvMY
         cFhg==
X-Forwarded-Encrypted: i=1; AL+hErEPQQAVgYadE0TLLPYRZ8PwABX1zteMRxyMWGgjlfDuc2A0+O7kxZcdzElzXdxPlmTB7vY=@lists.linux.dev
X-Gm-Message-State: AB4q+uEhyEGyQqvq6yIUr5sNECHUoe+a04K/momTL4zaWj7VrR8Unr8l
	dEp9oSTuqbtR5jo19UixbXHLza8qXShsClLZT6ShmFBD/HlqV4dzT12a
X-Gm-Gg: AZFdTZddjClcYyExoVHa0xHKBU47Q8bATSmLYWG6g6hblFgoomSqarqWvzjOSi9yEcX
	zbaS0Z5HPFQVnxLZCjGqJNurcWhef/oCx53AKqMMwUq7I9yFiSXEp35ybzGB8032LkXhCHwqBiO
	jHwNNgrh07Tc/Bfq7fEDwpZna10caHCGbKK/CULTw3oOr9o7wpmZ2rdGW7myJ7aERMhftWaXknY
	FwFMhH5YfA8KFFtiVMhLxw72IsZ3W9x7Z9vgXAm6d4oM+M06eYLpXw5MdM08CI2sRz4J+ZMu0BW
	EhYEQZrRh8TBN4uQG9Hb7vY8hmj5jFvmi1hVu8KeNqmfGrV8h/+BuqO+oj+lV1SOq8XHFDT8Er0
	iMKFywDe0xN4Qb/Ysy6Oq+Qat9drK6BAqXZ9rEEg2O7JIHrl+l3Kuu2kVKvOGS7TVpfseyzkuKs
	ByLmnkecLVRDJlHwTUBCsDRwjnraA4W8Zm71WAF/TpHeLbAPbO3zI4NFzZe4DJOsbdRwTtUekM/
	tdBXekKnV7UftCebwcT9XIG7i/xE7O7XxNSFssWN+tELKUCIqUoHlpLWAq1jNsVqQcn+qe7nzLO
	SLDjYNKa+chErTbeXq1bIUM28c2nSrkWv30=
X-Received: by 2002:a05:600c:4e12:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bd92d2f8c9mr1047475e9.19.1797359396456;
        Tue, 15 Dec 2026 10:29:56 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm119337f8f.32.2026.12.15.10.29.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:29:56 -0800 (PST)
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
Subject: [PATCH v5 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Tue, 15 Dec 2026 19:29:52 +0100
Message-ID: <20261215182952.2883404-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215182952.2883404-1-mehmet.fide@gmail.com>
References: <20261215182952.2883404-1-mehmet.fide@gmail.com>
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
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index ae2ff8689435..aed079f776f3 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -481,6 +481,9 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
 	if (!wait_for_completion_timeout(&dma->cmd_complete,
 					 msecs_to_jiffies(DMA_TIMEOUT)))
 		result = -ETIMEDOUT;
+	else if (dma->dma_transfer_dir == DMA_MEM_TO_DEV &&
+		 (i2c_imx->i2csr & I2SR_RXAK))
+		result = -ENXIO;
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
@@ -1116,7 +1119,8 @@ static inline void i2c_imx_isr_read_block_data_len(struct imx_i2c_struct *i2c_im
 	i2c_imx->msg->buf[i2c_imx->msg_buf_idx++] = len;
 }
 
-static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned int status)
+static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx,
+				      unsigned int status, unsigned int ctl)
 {
 	/*
 	 * This state machine handles I2C reception and transmission in non-DMA
@@ -1127,6 +1131,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 	switch (i2c_imx->state) {
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
+		if ((status & I2SR_RXAK) && (ctl & I2CR_DMAEN) &&
+		    i2c_imx->dma->dma_transfer_dir == DMA_MEM_TO_DEV)
+			complete(&i2c_imx->dma->cmd_complete);
 		wake_up(&i2c_imx->queue);
 		break;
 
@@ -1194,7 +1201,7 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
 		}
 	}
 
-	return i2c_imx_master_isr(i2c_imx, status);
+	return i2c_imx_master_isr(i2c_imx, status, ctl);
 }
 
 static u8 i2c_imx_addr_byte(struct i2c_msg *msg)
@@ -1252,6 +1259,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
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

