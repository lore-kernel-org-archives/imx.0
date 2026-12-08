Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753446;
	b=hxxjkbuQCsU3oa/yxdrQEwwPmoh75JNd//YQggzQKeKNCCPg9LB89fRLG8UpE2efpplX
	 OA1pa5JRKABMYQ4YxecQlr/LpWlavuHRQDBrzJWDqHxF/8tqrLJ1sIgUMy2MsbXSw9t7g
	 imb/LKbu6037lRc6txpOFtkCqh53mz7+gGidrlvXfo5bTMn/CxDAhfQW1mPaWCdSQVshR
	 NQNw5iVrsGtRCoB53HMwySMabS2kLXmyfkmHCTdcnzb6ADh/kVCj6nM9DUdVK2nY3B3Fq
	 xg1dLTyb43zOTm3kWBVgxIyI3ua7KISxSZpibDBHCLM476K4n58+OxhJGa/+1JmShoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YU72xEIEczb8OUYUpdjYIYvGD+weQfFkqki1rllE+qY=;
	b=vxroLEQTAiM0ByU3SSg2NX+of3ETtcNWrVhSX5alNtQXAlvqaovVLZHYvyirQ+9Ij9Wg
	 Z1mQKLE+j7vikYs2sejo1jElg4sdoJqKZYQDiwOgp2KX9Cb/4LeuHsbSD+XCPYlD+YB83
	 owQulhtvj6T40cfjrNXo81UywXYtvabNeJHR+ILLY9Fq1ij7lacG6SpDp9OiNbq6n2VNt
	 LNqowcMzi7xBERd0WZeSzq1FF4N57PlQ0FbjbXV/Z/IfshHVmSZwKYQLB1BDoWXBhvwwJ
	 U+2Oyldi7RU9NEDFJBS21ysbxLFabzQgPx/kYTtbLQ5NTQmuoh/yCXrChOYbvx08A9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ysNAnYP2;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 175EC606A6A8
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 18:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 175EC606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ysNAnYP2
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso180685e9.1
        for <imx@lists.linux.dev>; Tue, 08 Dec 2026 10:10:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753444; x=1797358244; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YU72xEIEczb8OUYUpdjYIYvGD+weQfFkqki1rllE+qY=;
        b=ysNAnYP2VJwT2ISsY6rbWXQO6kHjlBs97seYIAIzCpn5HlW9l+w4e4JbNfNGJP899F
         2OBk8H2xJX/W0DFsqRxHq+LzujE6nMVhH8Hgx4Z56yFm5nPddNIrgxvCUJG2pwaXanCI
         h+pkpSQ2Y4ZeG1Ea4dljpQKz2HJWMyTZKUwjQTOdb0m5mjH/KHfI2lLCBfPSZmpHmcQ0
         LppboiYs0bKYsLc9TsD3SDpd+dEJAVmrMH29G6aYKKBmc9Ba2Rx0ieoqjI1ZTFFlSr3o
         Loci1jmWdaGOzrynIh+Q8+OpRG3MHE8Fj7eZ4RwwME0QZEh7yZfkAyGzNvTtqzvdnACK
         QxSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753444; x=1797358244;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YU72xEIEczb8OUYUpdjYIYvGD+weQfFkqki1rllE+qY=;
        b=VVGlOS+1LgyP49TsNJgMPh0MmM2YsdYclRFn/xBleVQbHAuIQhIbBN7rOLmo505VH1
         58f7l4ZP5rj+5UWBuBgiA5tuwgtwCfY3HAlWtI5DByb12Sjo86ZnaOkmSNaiZGf7hNyA
         ak5jt9WBG/fukZagKLPzpqOtJz8IElCqrCctVIbIja7KxIXcIhTb/Ntqsm0xcxyT9AKJ
         iWGHxNOnfyHmsmWKDC1e0fXvC1xRlO61CrT20iokfhsn2dZoNdu5lTxm1+k8Qt6X1TOZ
         WlTdo9a33yY0yMD0ZYp6xn5jB6TnqKHISPmgoV5TL9IpWJN2Kk+PeyszE3KqiYg0J4py
         rn2A==
X-Forwarded-Encrypted: i=1; AL+hErHtQ2JFWPMWEvcRhSg75x+GO7NQ/mBal2sUZzOGr5lC7g1y2bEURFe33tQyuYYAIGqG7CA=@lists.linux.dev
X-Gm-Message-State: APuU4Z/DW675h3Dct6xu+NLtF9SVS47zM0BA9hk70J/qBhAC8UQPrT2+
	artY88YZljq+5+Ud7pB4gBHltoxUoNWlH4zqX8US7UhJPZ+9zxOlroaC
X-Gm-Gg: AZFdTZdZVFElnzTEZE735kCqWlrbeOGEj2GUDkbP5C8SqlxAbmw7XqTI7a2ffp+FGKc
	z+zTJPTLy59YtVzB3H83whVU779xiKzF33eHL/MDaY//RKyhfMd9uLLmqts0Q3c1iLqNLFKGz6E
	KENRoCFLLs9gOa6lsPp2EQHo8W1sJmtzO20shgUWGhifFzG+wRDAHaK7EsOkCL1yii9J9zY6RR0
	22lvD0LF8e7/8YLI7wkcTpMwL2gQdsB/pA1p1W3nul4zETdulJ8zEwuuyyDiDImGo+qJMQ+6qhg
	KU/a4fJ5YztZHRUzIoUcKc+JHImxz/Qh1LX3pfsD7qfKLaG/HrvjLl4neHCExyttZevqFUy3jzk
	13DdDDXc7eL7CueIXr1NnfhC/UfQajj2RYc93EHcKISVCYSBrr2+ZnsW6Q4HOkJTHHs/6GGT52t
	ciYV9tl+LknjnLDkvbOK4zdLMCv3KCxWpVjpqk5gXjuKqwHkaciuWi1+06CGfdME2hpTsUdKyBp
	pb/JvCKazJ0yun/SLuOYp92In4yJaEypqDsB1TuAxlhpC6MQSHzqBmHqDF59ToL0t1Xp2VBa2o8
	gEb1ZGSc8uYBt+TlS9W2WTCLtQFX5B/e4tGS
X-Received: by 2002:a05:600c:630f:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bc0ed114femr3090635e9.14.1796753444349;
        Tue, 08 Dec 2026 10:10:44 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb97a8sm2446845e9.12.2026.12.08.10.10.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:10:43 -0800 (PST)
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
Subject: [PATCH v4 4/4] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Tue,  8 Dec 2026 19:10:36 +0100
Message-ID: <20261208181036.1795541-5-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208181036.1795541-1-mehmet.fide@gmail.com>
References: <20261208181036.1795541-1-mehmet.fide@gmail.com>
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
 drivers/i2c/busses/i2c-imx.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index fbfabceb29ac..59aa9240eee5 100644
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
@@ -1112,7 +1115,8 @@ static inline void i2c_imx_isr_read_block_data_len(struct imx_i2c_struct *i2c_im
 	i2c_imx->msg->buf[i2c_imx->msg_buf_idx++] = len;
 }
 
-static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned int status)
+static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx,
+				      unsigned int status, unsigned int ctl)
 {
 	/*
 	 * This state machine handles I2C reception and transmission in non-DMA
@@ -1123,6 +1127,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 	switch (i2c_imx->state) {
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
+		if ((status & I2SR_RXAK) && (ctl & I2CR_DMAEN) &&
+		    i2c_imx->dma->dma_transfer_dir == DMA_MEM_TO_DEV)
+			complete(&i2c_imx->dma->cmd_complete);
 		wake_up(&i2c_imx->queue);
 		break;
 
@@ -1190,7 +1197,7 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
 		}
 	}
 
-	return i2c_imx_master_isr(i2c_imx, status);
+	return i2c_imx_master_isr(i2c_imx, status, ctl);
 }
 
 static u8 i2c_imx_addr_byte(struct i2c_msg *msg)
@@ -1248,6 +1255,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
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

