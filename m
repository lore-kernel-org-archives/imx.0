Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762143;
	b=0KC9+mGj2wmIjkS2RHlC06Dr5ruMRbiqUpwpwa7KosI98+Em+HdvtVSpNfr9s2oMHTJ1
	 HgLsad3U0rWduVXT5/Y1wuSrYoqYIGmC/ClYiR3Te3fXQNVtnMOx4tO0slPFirw5641Sc
	 tzqV1cZ8zDHTVXQA1Tl58isjAUo/Sd/nioNBtXMWtu8PQUGT7h+L2bqo3GcGbSeJeQjPR
	 rclmVLR0Gobm7T2s7mF8bRihAjgVnoOfog7I2T/auaChaekt0F9f4r9G/V+JRBubdeyyu
	 do7kEhUdcAKPwmwYtJh4MlaO7Eg63XOyiHE4jjjmQ7MuSBXXSubKvyB5pacWxslb38A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762143;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=7qj9hID2LmqdW7470WA/LW9lBBcCSvmhYYkVmvfCe84=;
	b=oNcanfCph31FewewEDjYNYdPtBm4ntBSBsGz0B9qutDgaOXOtmpoLwyOHyk2EX0ZawS5
	 yE5aO0Mh08wfdiaFiRhmpS/vCBT1r97ClBlrY6cPMZ5YCjG0w9uhNfo+4JorRHHIxfW1l
	 jr5maGh7M9j7WNL8Cv8UveCyViRq/aLFTfrw8ubIjjWcgazBqwqmGbzvciaUf02I8xGWK
	 seKycdfuz7nWKrwQvxqFGQvc59B9NEl8MDbaCCzQ7H9GjwEmokfG6CsVahoHurDBv+XL2
	 3Rq8p11/6Rsf+WsCnr36vOYCO0qpQvFK1qIXo7QUXf7J/imlPHsuv2ZBNUQi+Ox9BYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=c2aWrBen;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1243B606A699
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 20:35:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1243B606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=c2aWrBen
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796762117;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7qj9hID2LmqdW7470WA/LW9lBBcCSvmhYYkVmvfCe84=;
	b=c2aWrBenmLuGjxTQdE2YM/eaDyR8R+mDJ1kDcH65kRWUm7UKI3MLzUbdTxgw2cxXE8BvaG
	U5u8qd1lZuDqSeLWRl1SvMAO7cIX/ZiJPoLHvpcMZsxmRvq8x6Y/XEJtNNNVzvtJ/mirMq
	KeS+jrx0jDCWRY0KbaDu8h3JXwfMFQo=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id a6d49dcf (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 20:35:17 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 08 Dec 2026 21:35:14 +0100
Subject: [PATCH v2 10/11] dmaengine: mcf-edma: fix wrong error handling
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
Message-Id: <20261208-wip-ks-stmark2-dma-fix-v2-10-0256b3500e53@kernel-space.org>
References: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
In-Reply-To: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>, 
 Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@kernel-space.org>, 
 Frank Li <Frank.Li@nxp.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev, 
 Sashiko AI Review <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2

Fix wrong error handling on error interrupt.

In the usual case of no errors in "errl" register, previous code was
returning IRQ_NONE, skipping the check of the "errh" register.

The fix simplifies the check with a single iteration over all 64 channels.

Reported-by: Sashiko AI Review <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20260907134037.1855408-4-gerg@linux-m68k.org?part=1
Fixes: e7a3ff92eaf1 ("dmaengine: fsl-edma: add ColdFire mcf5441x edma support")
Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 drivers/dma/mcf-edma-main.c | 23 +++++++----------------
 1 file changed, 7 insertions(+), 16 deletions(-)

diff --git a/drivers/dma/mcf-edma-main.c b/drivers/dma/mcf-edma-main.c
index 82fadfe4552b..7465ca969441 100644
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

