Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556741;
	b=u8taGUJCuHRuL0P31OMN8q0EbV13RcHeTO7WsKTiwGi/sojjVnyxQqqnySOpBFTs80fX
	 rsdK/4lX4jP+tkzU3XmG1l8mqsUgzhK3qbbx4SVcfAkV7FPe0vwdKthyb6RbzCUHWENMT
	 Q+NSMIzLaj94tiohydbg3oya+NT/lO6I/HQ2HGvFAmyO2Qi30ZROiIGgwBjoEZvONO+X+
	 V5lCgx0UYr/k++MSvf9F775H6CMfGvCliyxzG/7vyMmDHWWSBfufHM/FQ1Zd7Op94qrCv
	 8/0gSkSitSHGs+LCgJq031uAY2vHe6bd5lvvXuixprB9cNX9KcmfgegCGTYxxmoP0yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vrjKfE3Y5wpVTnWV5Tsf+Lohx/EKwlCEfXWt/22DBHQ=;
	b=nhhpXff2OFr9pUSn0Z1hSaFsb8/i6m17cUlAqjY9FpK4/gP88jDd0zA4eCARu+DTFnup
	 L+MlFe1isTTLouReeL/2MOUQsMBipjQa3FgWw288E85TE9RxKmc+ROviXWGOgpnStkLZO
	 MrL+BvN04ZpZQ8I3G8hMW6AGt6pERfyKCrAVH8BACZBDHT7d1hbggIAdQgPkmUyHCxNGX
	 F5ij/CGXLjsP5A3ZCM/5nwYFvO+6yrTaxKxgEHxiRTs+8rH2CSKad97RFJEFiR5jOjGg9
	 ue6DRZ5m1P3efMfGjwuTS4DdK5B2DC4sfb/ZTK0eYYZ7viWfiAZv4tIc7IW+FbyllKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BND1iDiL;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E25B606A68A
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 15:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E25B606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BND1iDiL
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bbce259cf9so3035989a91.1
        for <imx@lists.linux.dev>; Tue, 29 Dec 2026 07:05:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556741; x=1799161541; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vrjKfE3Y5wpVTnWV5Tsf+Lohx/EKwlCEfXWt/22DBHQ=;
        b=BND1iDiLnNNGRkQzCw5+fsaTUm9E1v0YdSRIU9WddMQmNTU0UZTw346/XFb99ANR3c
         OnrYIpiQ+2V/EyUEKaSLK/VLgTtQFE+o6pHwIuXLZhCbTgVhu/7MxfGQ46+lH0ljVg2e
         rqCdeCmQwflStIaJGUAQWQik9gJHWx7lQuqJGVifqC0mYdoITqdftGWFFSWWjTKQruho
         /Pi1TlM6RUzzqDmRYz42amI3l+YLokeqQDiguH1azOf2A66mT0Ieh2DMe5JKbJBPV0LE
         O7QbUYxY0v7WlAino/PJuvBFU/Y+zBw0ra+IVY77GnHdsio8+luRxPlJrj8WfCNL8teu
         6o5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556741; x=1799161541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vrjKfE3Y5wpVTnWV5Tsf+Lohx/EKwlCEfXWt/22DBHQ=;
        b=O01GoyG7/T/uJiAegXZKxPUAyisM31Q440ubXXOU1NG+w84x4YD2QBDUg6OVVd17RQ
         S08fSLguGdSEia/AUd5KbuIxLVkltmRfS3OlRgx7fguvvkSQawpEeUgKT7Gw6mFeckwW
         uBKPdI6JVM+mip7jLlIm7C0yne86BLH9Bocyo3W8Oj/dBurfeOe7bQe7bgnxPPn9AWEF
         j+gAn8wAQZ8Q9nbzpStSJhaChA8GHOYe/csye44ZmNWmKb+9kmVEIhyADBjGPOOlgwIK
         jAbO/Leok5AFeianMBUOcQv4yp4r4vFYbW2OluAu4bnVHF5Ms5wbw48zx6aS7uDeNarJ
         A0LA==
X-Forwarded-Encrypted: i=1; AL+hErHUdlWpG6k8WCeTQJ5sqxVrt5ruPa1wbEH0d2BgWzLuwNJ6ZW/BWKMbReQhYRAQ7BtWoAo=@lists.linux.dev
X-Gm-Message-State: AB4q+uH4CXhAxcb7fZynVmV3iHe0SV0m2oLPpktMdW8nqqEsnbocEUTb
	pdts532e+D2gil/CH2CWxAfh82/4xZDgljm5wBcgW8QWYK+RDD6TI46m
X-Gm-Gg: AZFdTZf3cliPzc+3Vbkv2Du2Ihb3SqurqYRaXIVKVvaa333K1JCP61uQq/tdcz4JMvD
	7BENQmxTSBUFcR6HaO4J2aDb/aGCs7yci3OLNAvqpSy4dL0GDvtNz6QgrjNGiQsploYhe6ZYZU+
	GX1A55gbPjFnU6n6qZIbx7qZiTFjCjIwLQMFfXzfsvXAfgc0hj9x4bRb3js314owovLZY1TX8Ox
	WlH7KGBV5Wf6or0maoqqnG0mJA3S+EuRmvgud7Q/KiguzNqhjPKKRnJN3+TkJmD57HFGrVZanU9
	i5K1yaxS7w93SRFug1nDy8lTxliyEUpVu3iq1yVcz1zjdrIykAz1swNdLK/cTULP7RejVOHpVZJ
	SEOlbuOMaaTjC4k2JLABygUI8uS5E3RV3ISXQoGS9Z0bLHgqHdrLWa+YMe8/OajxGuVC+1zeCaY
	izyn2v1CSNLMEGrRRID6DC4SvS66v5ro47dlaEQjDTet1gaO9icBJ6PFBYpc+7RamW7rKHH9zlD
	p8XujcN4A6Y2F/MecxsjoSmN6hW+2YBfIpL3r7mMoBUlf4Htj9P5tzkdNEl7v1gSBS70dii2yCl
	Kd5HuphuOn/OflKOluJ4D+viMY0st5+AKGvtI/XTkwnyUppoBcc=
X-Received: by 2002:a17:90b:4d8c:b0:3bc:d548:6ba7 with SMTP id 98e67ed59e1d1-3bcd5488633mr572935a91.27.1798556740602;
        Tue, 29 Dec 2026 07:05:40 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:40 -0800 (PST)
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
Subject: [PATCH v6 09/29] dmaengine: imx-dma: flip per-chan tasklet to dmaengine BH
Date: Tue, 29 Dec 2026 07:03:41 -0800
Message-ID: <5269d4f5a46092019c861182f38b3a101f6a5e5b.1798555165.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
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
 drivers/dma/imx-dma.c | 25 ++++++++++++-------------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/drivers/dma/imx-dma.c b/drivers/dma/imx-dma.c
index 81c6276436f81..6b40a88299548 100644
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
@@ -592,9 +591,9 @@ static int imxdma_xfer_desc(struct imxdma_desc *d)
 	return 0;
 }
 
-static void imxdma_tasklet(struct tasklet_struct *t)
+static void imxdma_tasklet(struct dma_chan *chan)
 {
-	struct imxdma_channel *imxdmac = from_tasklet(imxdmac, t, dma_tasklet);
+	struct imxdma_channel *imxdmac = to_imxdma_chan(chan);
 	struct imxdma_engine *imxdma = imxdmac->imxdma;
 	struct imxdma_desc *desc, *next_desc;
 	unsigned long flags;
@@ -1142,7 +1141,7 @@ static int __init imxdma_probe(struct platform_device *pdev)
 		INIT_LIST_HEAD(&imxdmac->ld_free);
 		INIT_LIST_HEAD(&imxdmac->ld_active);
 
-		tasklet_setup(&imxdmac->dma_tasklet, imxdma_tasklet);
+		dmaengine_init_bh(&imxdmac->chan, imxdma_tasklet);
 		imxdmac->chan.device = &imxdma->dma_device;
 		dma_cookie_init(&imxdmac->chan);
 		imxdmac->channel = i;
@@ -1211,7 +1210,7 @@ static void imxdma_free_irq(struct platform_device *pdev, struct imxdma_engine *
 		if (!is_imx1_dma(imxdma))
 			disable_irq(imxdmac->irq);
 
-		tasklet_kill(&imxdmac->dma_tasklet);
+		dmaengine_kill_bh(&imxdmac->chan);
 	}
 }
 
-- 
2.43.0

