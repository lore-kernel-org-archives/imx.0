Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164854;
	b=s+ALITr4E3ABv7QQyGh8tifZp4H7tDMcssgy3yAD3BK6UEygDAkcB7Dmx/lrOeasgYnj
	 p/a/e04GZ+kaIE1QA7xQAKj7cn4J3olb1CARjZhmv2I9V5Ba+CxxlCiakOcB/mtHQ80At
	 PtXPunBeuXJNxfkKIyveohjmNgdt10XXkXY+KOU3cEDrIJkpEBGPAkVYLGIBVWaKyPjQ6
	 fv2HOZB7SgZk1r23AoPpt+x5akNlXXU5KuamsIaQshG1aTrCJcEVznzhxo6P6kds+KV4y
	 +avFsZ/d5m5+NThmJpyfvIfyhy9R3xo0H+7QtxOtOpL/sKw77yahVULjcaZXXrUpssw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164854;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=rnrPidhafu1EDqx2YSsAntUqyCBICxfHi1aqfF2B510=;
	b=P/o0BOGGMuq7C3gF2eC6Od91l55JOZVNuXQfmuN2mhRFhe97RqeCsD24atDFFCMtFgAp
	 PDuUnfqypumgienUZH0m87jzxoJKOdINdNpOPEyZCgo7Wr9W5pCIll8p4IDzV+cOGbyUE
	 hUmoWUgeE6k8yGcn21XU/h5HGRYsimwoesiAI0Oy++u5cBvbucTMNmEB3uVbYfwo9noSR
	 Ns1dgak5gEs1DbgpVI2Hy5VuTjeITKHw5bVyifZHXz0N8nS47RHdvapOrNCV3QrctLxuL
	 4OO74HRlD4JFfX7+sbE75LWdG4iSwByUY9A+kfZSjB6RbVTCV6v4Me+ocq7bVr1U/rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=0182hqym;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC29606A31A
	for <imx@lists.linux.dev>; Tue,  1 Dec 2026 22:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DC29606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=0182hqym
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796164819;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rnrPidhafu1EDqx2YSsAntUqyCBICxfHi1aqfF2B510=;
	b=0182hqym41cnfkVt3vrfPgxu7o6Z64Lnnx1nFs6vQOZb5eDArRm/JPMQOs7dMbQW15ZVMv
	MPCwTu4f58jE1dizyrUvJHS91NWrL95npMfmoA5eEpu9Pgc7Lk6uHLit5WyT2SiCKaCI1A
	hvRB6Cz3w3tS4KfVIIv4pXIsguFBCUA=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id 968d9e1d (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 22:40:19 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 01 Dec 2026 23:40:20 +0100
Subject: [PATCH 09/10] dmaengine: mcf-edma: fix wrong error handling
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-wip-ks-stmark2-dma-fix-v1-9-99748ff19937@kernel-space.org>
References: <20261201-wip-ks-stmark2-dma-fix-v1-0-99748ff19937@kernel-space.org>
In-Reply-To: <20261201-wip-ks-stmark2-dma-fix-v1-0-99748ff19937@kernel-space.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>, 
 Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@sysam.it>, 
 Frank Li <Frank.Li@nxp.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev, 
 Angelo Dureghello <angelo@kernel-space.org>, 
 Sashiko AI Review <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2

Fix wrong error handling on error interrupt.

Reported-by: Sashiko AI Review <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20260907134037.1855408-4-gerg@linux-m68k.org?part=1
Fixes: e7a3ff92eaf1 ("dmaengine: fsl-edma: add ColdFire mcf5441x edma support")
Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 drivers/dma/mcf-edma-main.c | 23 +++++++----------------
 1 file changed, 7 insertions(+), 16 deletions(-)

diff --git a/drivers/dma/mcf-edma-main.c b/drivers/dma/mcf-edma-main.c
index 281919f59612..60940c891409 100644
--- a/drivers/dma/mcf-edma-main.c
+++ b/drivers/dma/mcf-edma-main.c
@@ -42,29 +42,20 @@ static irqreturn_t mcf_edma_err_handler(int irq, void *dev_id)
 {
 	struct fsl_edma_engine *mcf_edma = dev_id;
 	struct edma_regs *regs = &mcf_edma->regs;
-	unsigned int err, ch;
-
-	err = ioread32be(regs->errl);
-	if (!err)
-		return IRQ_NONE;
-
-	for (ch = 0; ch < (EDMA_CHANNELS / 2); ch++) {
-		if (err & BIT(ch)) {
-			fsl_edma_disable_request(&mcf_edma->chans[ch]);
-			iowrite8(EDMA_CERR_CERR(ch), regs->cerr);
-			fsl_edma_err_chan_handler(&mcf_edma->chans[ch]);
-		}
-	}
+	unsigned int ch;
+	u64 err;
 
 	err = ioread32be(regs->errh);
+	err <<= 32;
+	err |= ioread32be(regs->errl);
 	if (!err)
 		return IRQ_NONE;
 
-	for (ch = (EDMA_CHANNELS / 2); ch < EDMA_CHANNELS; ch++) {
-		if (err & (BIT(ch - (EDMA_CHANNELS / 2)))) {
+	for (ch = 0; ch < EDMA_CHANNELS; ch++) {
+		if (err & BIT_U64(ch)) {
 			fsl_edma_disable_request(&mcf_edma->chans[ch]);
 			iowrite8(EDMA_CERR_CERR(ch), regs->cerr);
-			mcf_edma->chans[ch].status = DMA_ERROR;
+			fsl_edma_err_chan_handler(&mcf_edma->chans[ch]);
 		}
 	}
 

-- 
2.56.1

