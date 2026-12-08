Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743330;
	b=Y8z5swAhjhjLwQvhAQrdgGvClfcormxrL26kKT7MjI8Qpnors4IWDQwDWmoU9Xuo36pz
	 8wJPEGx3RnkCPngWI68TbdqeJBUDw7MPRR2o/ghMHFHSQRII4/04ImJuziiygTMBbPbke
	 1PGphVQBFvghxrUBPkNY7i2m4GfDA5AUvIAHWfaAdP+a3pQTfAL/PZuWoEMQXX1pS5CyP
	 lVdKF+O21v/1z+mAWrTyH2TtV28Py3TKvG/LSyFTia6A3yothD8YxzkMGlpuwmXVMqSVs
	 mOBpkHkXPRkgYku8YivJ+VwdQdNE+9lQPoNQJRxO601brWe42u+xiU/RCuzmw6YGQ0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=maoOcSKP22gJgWEexyiXieci6Yp9S68qNolnVXjVeD4=;
	b=ar56gO89a2xaRcYt+JR8V9hCuKVeNB5TAkuYhZpBYxSf11LzDMeyvab1qEcNLaa+vD0p
	 Tz/dy9HzgtiqvYhDXD0M5Uqi/2VjCSqAmu38xSFQQcfVLaKeQl+LR0ixzItqhtMAEW3XS
	 0PXP9vT+J3/9dtHyXNJmWEFt6sWcSvnSGI7yHBEDeHEGm+hXAxPOgGQxnh9N5XQQScWY2
	 Z/zEzL4QhyjpG8tgoe4UhzeEiL4zKTzW2/lrqampiuW/EZE9AbiRoeZNSdF03nLBMRWVU
	 GqR7+n0oI+4UksyeRcZIPX94aR3fQ/HW16n3modwHo6VLIR5B0aJGnJDXQWgykNWgdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LK9qwbH+;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F32606A68F
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 15:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99F32606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LK9qwbH+
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f05bc71e01so29387555ad.0
        for <imx@lists.linux.dev>; Tue, 08 Dec 2026 07:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743329; x=1797348129; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=maoOcSKP22gJgWEexyiXieci6Yp9S68qNolnVXjVeD4=;
        b=LK9qwbH+Oj/MU1HiNYyS64WkwJxAUL3xaeisJ3I3ijhJfrFnkee3T814TEHsn/82m2
         yzx5GnhP8sxLYh+ppEN9VV61uH7TzVNE+MwiX83VH0O3rbjExie0Fx7cQR7SVII9oHAb
         knj64tAvku2Az3l8P+NRom+Q5fE9VAg+NBHa0cZer5AMXG/Yn9Q+jUoBYWgcgzrVhDGy
         IYmkz7EDOqgf2HKDPVcmdCsjHuA2AOifp03fGdabgieSsgdE+lNbLYTqXENVjeo1YJxG
         TTkniiAW5aLpbMzqQDohmgw1rhleGIwBadw007Z9vOkEnbJ2FZYAFWfK++LTCWKlgGB3
         ZBiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743329; x=1797348129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=maoOcSKP22gJgWEexyiXieci6Yp9S68qNolnVXjVeD4=;
        b=H6mkx+j5YxZww8+GclDLfLhVxNHd0DF1PP5dwo87VdZBT+VAZ/Hkw2DogBlofv6VyR
         y7o3wVlhkwEu8MMSdYZeM0FwTv2NXhybp+jOzOlqKA7yF/gTsK5lGpqO9ApcQqhMAUx0
         TMcgr15kndYnBiSkU1QwNBEWod6/6/IbggeIEbnSq5VJu1e/otwNWkIQ/1Xkyc4kuOLt
         Yc0/2IrHkl8YJnVSECnEYr4lk5Qy7x7fSSsHX1ObWXWaMNatZXaOflYAKDAlWuziVN3J
         RUrEqMEWFSTdKljnLZyrDQ7Pg7iewj+kk8hw84Th6aA8IyWICmY/V4zvG3PhEmOQSy3Y
         c8EQ==
X-Forwarded-Encrypted: i=1; AL+hErFZ/kZVlsxn+E6JhMXS9Qg8AyHUtl8ka/x/KOwT/fRfaAwc9QSVWBG6BZW0rxeDAvYC3AE=@lists.linux.dev
X-Gm-Message-State: AB4q+uHnUzMApunwrILus9Hyc8/UZlYbGvsRPJ+dWGvLNPofyTF4T8cY
	MwfSfTXljciqTdOjDEQeFrfRJUQE3TNs8dkwrTUdVlBVZ5fpJC44WZIv
X-Gm-Gg: AZFdTZec6xQREoHkBANUa4rFKyawod1SdLy+JoYZK9e8WYvyTjJVC8XnzaCdjmhUR41
	dcLb9V10ePRnfo7iR4hpYNnO52Up82dBAeGRC1YuHflEDvH6BmGjhkZ2PQxJRNfCP87ErG7cPR4
	3Z0uauX5LL7JkMnN8VrM7tM1AYZE8JAqWLv8y0axNHI1EO52a/H+E7ErTR+5EL6gz08IcCNBFbG
	Du7S3CTENYWFWsOxRNpTlvW2YnFg4dHSyxWl6d22VFu/koHp2tet1qLSrhxHAWItECdIEUbyBRO
	8ceXVln3dU7b+3BQTaTY8l4fMbaS/lBGSivqz4HE4HC7IeoNh29PFMeguuY3tF8tlSa4CCIFokl
	LtZIou2hBs7GdOPYPUKfLP3oSgYATxGXTWglb0FvD/iR+07a711JYSFXPgCH3lZ49aT44ZgJ4SI
	xHoSD35GgCYIH0+gRzFR8nZVoWMxyXW8eFJJ9Gc0oULwklWsPhjSU7vXm2/MHLAbch6hhO8GgvD
	tQJFc0U7R4nd9Hvoa5x/DWLK8fQHLylLeAaA1iF9ECVY1QbcT93xRb0DagA54gt3JUoJ6x2IUvm
	3TxTXsqR+rvXH6jcj3D5gtpILHbxuCE=
X-Received: by 2002:a17:90b:2804:b0:3b3:b92a:aff9 with SMTP id 98e67ed59e1d1-3b5e063ecadmr13882889a91.56.1796743328905;
        Tue, 08 Dec 2026 07:22:08 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:08 -0800 (PST)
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
Subject: [PATCH v5 14/30] dmaengine: mxs-dma: use dmaengine BH scheduling
Date: Tue,  8 Dec 2026 07:19:31 -0800
Message-ID: <c80122efcf0da16b2941db350ee52a94874728fe.1796741956.git.allen.lkml@gmail.com>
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
 drivers/dma/mxs-dma.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/mxs-dma.c b/drivers/dma/mxs-dma.c
index 7acb3d29dad30..149ac402f7b4b 100644
--- a/drivers/dma/mxs-dma.c
+++ b/drivers/dma/mxs-dma.c
@@ -109,7 +109,6 @@ struct mxs_dma_chan {
 	struct mxs_dma_engine		*mxs_dma;
 	struct dma_chan			chan;
 	struct dma_async_tx_descriptor	desc;
-	struct tasklet_struct		tasklet;
 	unsigned int			chan_irq;
 	struct mxs_dma_ccw		*ccw;
 	dma_addr_t			ccw_phys;
@@ -300,9 +299,9 @@ static dma_cookie_t mxs_dma_tx_submit(struct dma_async_tx_descriptor *tx)
 	return dma_cookie_assign(tx);
 }
 
-static void mxs_dma_tasklet(struct tasklet_struct *t)
+static void mxs_dma_tasklet(struct dma_chan *chan)
 {
-	struct mxs_dma_chan *mxs_chan = from_tasklet(mxs_chan, t, tasklet);
+	struct mxs_dma_chan *mxs_chan = to_mxs_dma_chan(chan);
 
 	dmaengine_desc_get_callback_invoke(&mxs_chan->desc, NULL);
 }
@@ -386,8 +385,8 @@ static irqreturn_t mxs_dma_int_handler(int irq, void *dev_id)
 		dma_cookie_complete(&mxs_chan->desc);
 	}
 
-	/* schedule tasklet on this channel */
-	tasklet_schedule(&mxs_chan->tasklet);
+	/* schedule BH on this channel */
+	dmaengine_schedule_bh(&mxs_chan->chan);
 
 	return IRQ_HANDLED;
 }
@@ -781,7 +780,7 @@ static int mxs_dma_probe(struct platform_device *pdev)
 		mxs_chan->chan.device = &mxs_dma->dma_device;
 		dma_cookie_init(&mxs_chan->chan);
 
-		tasklet_setup(&mxs_chan->tasklet, mxs_dma_tasklet);
+		dmaengine_init_bh(&mxs_chan->chan, mxs_dma_tasklet);
 
 
 		/* Add the channel to mxs_chan list */
-- 
2.43.0

