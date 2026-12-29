Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556761;
	b=tsuMF0Dy8/Evf0rNYGTHa5K/AW9l91bIpNpUsrNEkH7SRkqSv02N5wW5wT+7/FSWALo4
	 HBfIpVkZNpaKZkWos+Mh5JkVYMQ0+VJilnvVXgz2dH7Ldv2Xb2Fl3ban4jjf4jEmhpZk6
	 JRa4IedEBhjewpDUgN2/3RatDo0HOtVhmAVqhke2/wSxRHmAyn2XHs5zXat1wUjvPJK1w
	 dr0NToDgo3OB+siTPJK21ayOPSgMoZIlv9wJSrfZgBtR4G9hHf0YlFJWm7YVoq4fAEI0i
	 pEFwO3InEV3ELPK1e4wE/py6w5VD2JsHaeqGhOtRhvEfsBzgzn5X7wYRlYrnsHm0cpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=maoOcSKP22gJgWEexyiXieci6Yp9S68qNolnVXjVeD4=;
	b=tcmFw33J5BsZ+hKSyxzcRxRFc9lxw3Lhn3d5dtEhTzaVKLMd5RXwnbpHwxxIqtOuOyk2
	 PpdqtK/oTLqvOreZKGI7MTHu/UedqxyNcXZc4ns+j87UwuVk6UoduwzzyJNOapo1Z83aE
	 Ax/tpiLbLLgFWvpLRL6raYbedDJvqgRVGtoBWovY1pM2Dpi0hoMrguG8UTNyLn4NMOvn8
	 mirXmWl9rpiG/JOFOlY4ZrLdyGPAbczoClrKibfKaR/QQtvJywuVIvH2gba1QywR+GG/r
	 4SGesqzaStDxbqMFqonVE4rzugX7bRuwQGSN9p6Nk86F1IgYo85NCBGVbSMkfQ2z+jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oKeqEUb7;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CCD6606A683
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 15:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CCD6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oKeqEUb7
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bc45398fbdso2068713a91.3
        for <imx@lists.linux.dev>; Tue, 29 Dec 2026 07:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556760; x=1799161560; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=maoOcSKP22gJgWEexyiXieci6Yp9S68qNolnVXjVeD4=;
        b=oKeqEUb7sjWQEKzcGREOcLI6ivcNkYwaE3dyNDOVudp4xqEiyB5RUtFYkpwkdrIdpc
         StmV1fYvTwAk4rAFq5K3NbvwJ34kCD2XWrv5lu27/bHnqoK45To3bHNc0MLFYUCKXW//
         Z+ImytWRGgJTJ/256DIyCwcKheAd2Yy4oALNBkhMjdHol8z4HeDXlOQqrLc/dRqwWUO2
         /Wnq5F4wFRBT6eqYqbX2GTYp/E2wOjkFyRDMp9VgdGTHDa6NqUczBiS3x6wlWnFdFunx
         /FllyGvc8/wswlTs/oL1ZpSAvAfcc8DZHVIP1rkKItGLC5ein9tPtdBzFL9f/EhLdM+b
         O9mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556760; x=1799161560;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=maoOcSKP22gJgWEexyiXieci6Yp9S68qNolnVXjVeD4=;
        b=Bi+3nZxZIbRnutioiUtLdN3l4KXJ2bsLA82OK4bXTtHjrHwVFh63Z4+pFdVrNUsPEd
         Q0HBHbztUkXMt3xVTrkivXj81g1dUEInR6Ko94TU2VQGeTYe5aSf2tFYjSoe87MOe8sb
         /0E2pRtRBS+uDxL90t9mRIQnZTXhhmCQ/rRopxZ1HI3v1uzD1uA+PhQX7gcUuhR4zF4F
         1dnQjnrwzgfg9h7xJ3TQK/IJ/hummqDzF2TWMaGZ69IlCMCGVqXW+oiA9LhqHwh11jJg
         31RBcy857zNjqYfWVdgP9eRF2IrfbWD/9U0GwFMDyvBDsrNP7+PnGn2pdmXvFeOnz9T7
         bI+Q==
X-Forwarded-Encrypted: i=1; AL+hErHcwOrnSVmbLeG63AWlb+Hv+EeFyCqTewsSFc+snOnQnD4nkI9ryKDyHvmO5/Edi0bymhU=@lists.linux.dev
X-Gm-Message-State: AB4q+uHwmojMklpQqMulDuA/gu9si2XcRiBnLYcNiARQ6AALzYPwZ/Qz
	hR19r7VW+z212vXse1UH9pdd8s7k4cvcobPpJGBQ6cf8GN0EMR36ATyo
X-Gm-Gg: AZFdTZcYFdHooRZ+LWIRp3cW9yImvEwJQPtw9e6V+2YW3SMdqr8tfVQHZALMqg+UAaA
	oy41EdkggMz4/14vCaMacy81AlrCqQeAW/EB2lsJKLrk2vVFl1ln+eJVK5HudRaUFCn7+tQmePO
	+Q+debrcNW4Z3vLC9021pGK+SzThToAchdX4RjFgp/EkdjJDga/RhMPK9kqi59gvEnZPOE9lD3S
	LJkp8fAIAa8wSnNm8fBKer7BWv9QkJ5ADWwi+hCBdybJtT5usOLhzeLdMGrM5yl0F6R3woMb6fG
	cjSsQzWRgUTOMHDiVtDSm8lbLFh+/wVE490HRGdjZKPVWGz/iATjYM/ml8HLlP58T0OLX4tppUI
	aCbobDPzWiHRXSokL3kI+PztnJ/T0wNwTDFEBF23rp4qY+GwDILg+eV1k8+2S6vTzPaaHsedMog
	Hkon7YeirVH8GI8KZyGzgcncXztXyYbWb6kQH4JaLvIKw2Timv1tLn3UipAJN/0sfu0GVdFTiE9
	QCfjqgQLP+XzUsWr17gBbzzijKdYjKxz9X2huqOLXasSsbY/L/CHip+K9p5kmMm82VPi8QlMfxo
	NDptN6GnyIQBMaH3KWX9qSU4eyB/R7LFDLoRS+c1BZiWs0iKAKA=
X-Received: by 2002:a17:90b:52cc:b0:3bb:74d4:63fe with SMTP id 98e67ed59e1d1-3bbbbad09b3mr19033414a91.62.1798556760295;
        Tue, 29 Dec 2026 07:06:00 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:00 -0800 (PST)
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
Subject: [PATCH v6 14/29] dmaengine: mxs-dma: use dmaengine BH scheduling
Date: Tue, 29 Dec 2026 07:03:46 -0800
Message-ID: <ecf7ea38ea5f2129da858fa19b5ecef7984c918a.1798555165.git.allen.lkml@gmail.com>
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

