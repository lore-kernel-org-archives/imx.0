Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762141;
	b=h6+i78zuajsl9FH+AVXrriRZa8kw11XX+OfU4ga2iAZa73TY0+7lZHml/j5rSvtnNCcc
	 XBEs2zMCG2SrxX2q8yFAIDf49VCsFXFT2k8r1Z7IrlaOn69RvvuASVViC8VdUJABgSXCS
	 k/CB0Bb84XaQGZr5OjyODv8VMRFyJdLC+Mf406CxgUCOZQGYHtI4sSENLh+MYKZF9y6Kj
	 5V/ZVjAcuJ3CTSmIEvqjWPCe2T8Y64qsF0fELrnbhPbVYzPIaPy89t3tMcJltBSmk/bZH
	 zKGAjT+tkovlcYSjkzmLllAGdKLxabS0iwnUldVnAuSvfkwwILGU140IKL1PVLo6plQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762141;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=reMvw8/DNzlrutA4LjLOxIeAGLB7F6CogKs1bz26UFw=;
	b=CNlKkD622gsMLKfQlP+BYr/YiQ/opgSMuli4PYJfQQzBsk5KDxJtF+ds+YcovX6djMSx
	 c6sCG2w4O2BVX0arDUScraLF5CENt4huet02XAFjx1mUQK4O9zoH4SRcmMnmOQ4PkWC6u
	 aoaAhrOTeMLUywd3fQC5+3AoC3MbzvNTm9X4e9dMRNEISo6c9FUBhX9tkbPUDreo0wNTP
	 Kg6KGQYafkAOeqpCkP7h7DW8Qtytkqw8lsY6kcc7ysZteHbx/qzOh1ORYL1wnjeQZLAZU
	 dL68Cx3/VV8Zt6+/wzWsYY8mUFNJOZ8fYdHdugJSJYgyU+bn4FY5LeaxQN2PFDvOhww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=jpz5kdy4;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF9B7606A699
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 20:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF9B7606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=jpz5kdy4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796762117;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=reMvw8/DNzlrutA4LjLOxIeAGLB7F6CogKs1bz26UFw=;
	b=jpz5kdy4ZceBCN9IMGRs6Rxl89QEIbU1Vylb0XlMg6S2g2S7eTgxzktFBVtY8SZryxwV7f
	0Jn/SbiqzFIGwHRuZPRs3uB93eIFowU58LOTKHvfmaMMZjnOyIQk+Cih7qz+DeCFOExBhE
	SPDH2Zd19+qqcD8gTUg3pU/GojFwuBw=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id 5540cd69 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 20:35:17 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 08 Dec 2026 21:35:13 +0100
Subject: [PATCH v2 09/11] dmaengine: mcf-edma: fix wrong BIT() usage on u64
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
Message-Id: <20261208-wip-ks-stmark2-dma-fix-v2-9-0256b3500e53@kernel-space.org>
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

Fix wrong BIT() macro usage on u64.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reported-by: Sashiko AI Review <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20260907134037.1855408-4-gerg@linux-m68k.org?part=1
Fixes: e7a3ff92eaf1 ("dmaengine: fsl-edma: add ColdFire mcf5441x edma support")
Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 drivers/dma/mcf-edma-main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/mcf-edma-main.c b/drivers/dma/mcf-edma-main.c
index cf2048bd77bb..82fadfe4552b 100644
--- a/drivers/dma/mcf-edma-main.c
+++ b/drivers/dma/mcf-edma-main.c
@@ -29,7 +29,7 @@ static irqreturn_t mcf_edma_tx_handler(int irq, void *dev_id)
 		return IRQ_NONE;
 
 	for (ch = 0; ch < mcf_edma->n_chans; ch++) {
-		if (intmap & BIT(ch)) {
+		if (intmap & BIT_U64(ch)) {
 			iowrite8(EDMA_MASK_CH(ch), regs->cint);
 			fsl_edma_tx_chan_handler(&mcf_edma->chans[ch]);
 		}

-- 
2.56.1

