Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743311;
	b=zrSAPkt9UHMiHV6yCid1URFPVNV9iHwNX5HrrG790kW34VpbtP7oGPa1mv6L421oK8Oz
	 CNsGlOlA8kOsZ/6vktz9gFnj/Of0jnr/CsDuliXi/2gyNtHzSxX/wq9PvaccHi3ifoDQL
	 87SdX3NIFhj03+IwUJrjufRx5LL9u5Wqj+I0dU0qpKLNu51Hy721Ac6z+65QR9BifrDMR
	 +N3kFRJDoWfPbATq/O7XrF6vud3cDBuynJQgUixiY4C9t01PU78EtTnMiWalGECOqbssm
	 TvJG67brXyKc8vw8fqoyiJmEleNNd26TFG2/EECVpDx2rLvioUQq3xCSbAP2klq2Irw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gNpkYJkZTPQZggtqiwpGRGg1uzVN/U2KlOWXFnkFyP0=;
	b=q9SZ0SIf8Di6dFXd+HKA2EkypxulCHEChrAt6pmF1w5kc/PAu2yJwbF1YoCEGtzSa/6U
	 wclXSnMI5Z3HQ+oM0MMCM3ouuFpPP+s532nuI1FBv1+pEZlqgxGUD5zK0NCrsq3KhSdO4
	 RxsT1OxoGt63D6UBFsI6a2MfURXavsT1aDucxHNciN38mSYzv3hnYpTaE4a9xyEIY7Jji
	 PphBSiUu4wWXlOrZ4lAe+zw0UvozVNBt5+p2WVpBl0XQcSnTwRI5J4hiZyVlfH/q2rBIu
	 6NXnuUNo/1KiTVjVeQoXTJnwVm5/QfOv+lwQ8B/oER88aIuphBnzhTiC9fQfvFbf1+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+ANjAsJ;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48329606A686
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 15:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48329606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+ANjAsJ
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so2654422a91.2
        for <imx@lists.linux.dev>; Tue, 08 Dec 2026 07:21:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743310; x=1797348110; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gNpkYJkZTPQZggtqiwpGRGg1uzVN/U2KlOWXFnkFyP0=;
        b=a+ANjAsJXcA29+lu2pTUl6ZRuJWGIhJY8wCqSgQ2WXVI8+XzrLvXhvl4UuZMF/SVi8
         n7/a83s0icSmC4Q5ZzWnvcZURwieJUF3Fnkng+enEY8CI5gpawjXVPJUcFK5r0wI3pJS
         dMbGERp2RSsUGMi7Eb0u1WSX3QMnkP1ltpGcTC4lp+Xifre0YJ4f3xHqrFt8Lgm8br+o
         FyFpnsEQjPhWYfDiaHwPWdH8FFno/zgd2z0xJQBcjGCge/I6yiEaOgYaNDyA4/5KZvg6
         uEU6Pa+ojjUHW0h/gqK4cD4MNEMERX1/lgS/H6yf7ItQhM+D2UtGvlEJT5Fu5qMyJRYB
         ziwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743310; x=1797348110;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gNpkYJkZTPQZggtqiwpGRGg1uzVN/U2KlOWXFnkFyP0=;
        b=PLyJRKumBNVGjitnAVNqqYi6QANnu9dqGj9xrnVTR0LzIu5GVXY0A2sBk4QJyUWfmX
         vhUJ8bPC8qOCpyyfisewAO0vkbMBp/S94UY+D0tF6gx2MOVDSKgLOUJC4fC6tbVpdji1
         4pbTOyVwLQaOapohPAm6QfCfnD/gu/LnJxr2hJIewTldOoFA7DfKOIoRmBahfdia+skM
         tDQRf2hB50nNj+0NT6k1PIV2WTFkOMyGU5kXO2Rf4KU4H3zo7QJiLFWGi86rTs0oUtHF
         wdQKEb4hR4+JRIlUfjKEY/WqOPM5AwcrcyIoX8DUgCp8QG7cOQ5uekwnrPKE7sVmkiRX
         Z+2A==
X-Forwarded-Encrypted: i=1; AL+hErHhYdDZqhhZk33dZKavGj7YSNS6xO+EHZFC+6e7CAR9VZjeFPt+VyOzdTTU/BmZ4QPR/fE=@lists.linux.dev
X-Gm-Message-State: AB4q+uGXyZRtLOJHRec96ER6Cajqwje9SVN7EfrurB4bLY9OW83PkSvN
	ma67+zE32SuUMm/d/MOFBpjpYyWsLMWWAc8XHfkfB2xQadJJA3kFi51d
X-Gm-Gg: AZFdTZeLggolqKvVtuhWRAX0yj5ZyAg4SiznoM6n8vmZdaJAUkCgZiBaAM3LKDuPFnP
	OkSvsxn2BU608YQZCLjXSusJIaeRxMXyITnG8iHJxDfIAzBIm388VOWpwhchSrpRIS91wa7ans6
	d8CXOYrxZUMB1X27OmT3qA30oST2W2oW7H0Jq0bA+CiQeeu+Wvx6akvdXhfYa+dmHHfBdRVcl1t
	LLT0iyt5ORLJ/yu4/ivQcxN5MPMNeS+Rp2H4NZ+pf2AtmO58B4a458J2BKCggfalq5Vqz/hqPpZ
	EpIGq8+GRZOhOgSrPxpXmI4OI59MF74R47Q7vRD/BTfXySoizT7tfrjhJCuYDUPC/xJcxqyPt5i
	Hlyyoky9cV86GmlGOpgqgyMCK5fk2PQBB7SoReDeyxx5lis85xA+mXaHhCWsoNqjGnSco5pufhw
	Ntf+SwYMjcPrRNgEJua4Tdor/jSK0ripGCzsmEehmWbMT6tAKuc0UeU2zly0C4MxYqejXduiRiX
	CkGv3HeegsxC6ZNhtW9seaubIuflJe+qAzECV/C5djMsQIG8fmacjHpR8fWQPTT38F3UEO58OPN
	QMW0XJBfaHO+upBQj7l8wms2nfV/jtPzH91dJyDfMNTZCOwwjE4E5w==
X-Received: by 2002:a17:90b:28cb:b0:3b5:f366:ad72 with SMTP id 98e67ed59e1d1-3b5f366c518mr10832825a91.6.1796743309548;
        Tue, 08 Dec 2026 07:21:49 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.21.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:21:49 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v5 09/30] dmaengine: imx-dma: flip per-chan tasklet to dmaengine BH
Date: Tue,  8 Dec 2026 07:19:26 -0800
Message-ID: <763838c7a347989abac3c47358b5ec3050d470c5.1796741956.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796741955.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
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

Replace the per-channel tasklet with the shared dmaengine BH helper.
The handler continues to run in softirq context while dmaengine owns
the common scheduling and teardown mechanism.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/imx-dma.c | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/dma/imx-dma.c b/drivers/dma/imx-dma.c
index 81c6276436f81..308fe407fe161 100644
--- a/drivers/dma/imx-dma.c
+++ b/drivers/dma/imx-dma.c
@@ -145,7 +145,6 @@ struct imxdma_channel {
 	struct imxdma_engine		*imxdma;
 	unsigned int			channel;
 
-	struct tasklet_struct		dma_tasklet;
 	struct list_head		ld_free;
 	struct list_head		ld_queue;
 	struct list_head		ld_active;
@@ -344,8 +343,8 @@ static void imxdma_watchdog(struct timer_list *t)
 
 	imx_dmav1_writel(imxdma, 0, DMA_CCR(channel));
 
-	/* Tasklet watchdog error handler */
-	tasklet_schedule(&imxdmac->dma_tasklet);
+	/* BH watchdog error handler */
+	dmaengine_schedule_bh(&imxdmac->chan);
 	dev_dbg(imxdma->dev, "channel %d: watchdog timeout!\n",
 		imxdmac->channel);
 }
@@ -390,8 +389,8 @@ static irqreturn_t imxdma_err_handler(int irq, void *dev_id)
 			imx_dmav1_writel(imxdma, 1 << i, DMA_DBOSR);
 			errcode |= IMX_DMA_ERR_BUFFER;
 		}
-		/* Tasklet error handler */
-		tasklet_schedule(&imxdma->channel[i].dma_tasklet);
+		/* BH error handler */
+		dmaengine_schedule_bh(&imxdma->channel[i].chan);
 
 		dev_warn(imxdma->dev,
 			 "DMA timeout on channel %d -%s%s%s%s\n", i,
@@ -448,8 +447,8 @@ static void dma_irq_handle_channel(struct imxdma_channel *imxdmac)
 			imx_dmav1_writel(imxdma, tmp, DMA_CCR(chno));
 
 			if (imxdma_chan_is_doing_cyclic(imxdmac))
-				/* Tasklet progression */
-				tasklet_schedule(&imxdmac->dma_tasklet);
+				/* BH progression */
+				dmaengine_schedule_bh(&imxdmac->chan);
 
 			return;
 		}
@@ -462,8 +461,8 @@ static void dma_irq_handle_channel(struct imxdma_channel *imxdmac)
 
 out:
 	imx_dmav1_writel(imxdma, 0, DMA_CCR(chno));
-	/* Tasklet irq */
-	tasklet_schedule(&imxdmac->dma_tasklet);
+	/* Schedule the IRQ BH */
+	dmaengine_schedule_bh(&imxdmac->chan);
 }
 
 static irqreturn_t dma_irq_handler(int irq, void *dev_id)
@@ -592,9 +591,10 @@ static int imxdma_xfer_desc(struct imxdma_desc *d)
 	return 0;
 }
 
-static void imxdma_tasklet(struct tasklet_struct *t)
+static void imxdma_tasklet(struct dma_chan *chan)
 {
-	struct imxdma_channel *imxdmac = from_tasklet(imxdmac, t, dma_tasklet);
+	struct imxdma_channel *imxdmac = container_of(chan, struct imxdma_channel,
+						      chan);
 	struct imxdma_engine *imxdma = imxdmac->imxdma;
 	struct imxdma_desc *desc, *next_desc;
 	unsigned long flags;
@@ -1142,7 +1142,7 @@ static int __init imxdma_probe(struct platform_device *pdev)
 		INIT_LIST_HEAD(&imxdmac->ld_free);
 		INIT_LIST_HEAD(&imxdmac->ld_active);
 
-		tasklet_setup(&imxdmac->dma_tasklet, imxdma_tasklet);
+		dmaengine_init_bh(&imxdmac->chan, imxdma_tasklet);
 		imxdmac->chan.device = &imxdma->dma_device;
 		dma_cookie_init(&imxdmac->chan);
 		imxdmac->channel = i;
@@ -1211,7 +1211,7 @@ static void imxdma_free_irq(struct platform_device *pdev, struct imxdma_engine *
 		if (!is_imx1_dma(imxdma))
 			disable_irq(imxdmac->irq);
 
-		tasklet_kill(&imxdmac->dma_tasklet);
+		dmaengine_kill_bh(&imxdmac->chan);
 	}
 }
 
-- 
2.43.0

