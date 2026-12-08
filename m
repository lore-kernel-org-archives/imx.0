Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762141;
	b=Jyf7LQYr2NAC8rvjFJlJI7zh8kkoQccP8o2TNeTMQaULis/jjyVAa7m5Gx4pxSE9Rb50
	 UcF38ZoMkzzvzzCUC2bs7+Ug1fnnGsV5gF7uCRm330TveZzXhxGyYQK+c/bQBVYow/Omx
	 cq8cL5u9qqvFQuKHO+dCxRTUtU9pXShxLtli399dpM4sMVD5wRzRe+oxPL0XncD8DN+EO
	 A2KPKSphjKXYRpj17Y0b6833l72sGjXf2cJqZP89kTc5yTj6b9+jMAv7hwSE8S0Dr878w
	 hc6hNb2ja3hkdd40qvLiyClCoutADBKL0jvRDiiIN1uzwrMnHNYRvvhn2swJ8gBklkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762141;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=uPLzuoeS+l0rmBpxcTgyAcsAoiAeSbhPQ4SK5/SXmlI=;
	b=hNalBsmKOput/ZD7i0dMwVB2KcQMyFs/wM17ufCVPMlVMTMkRkQDPCAIRKiktPV9A4PR
	 0kSmkx++3tu9262ghI5uDFCNEp4WaMQOmCxTyGcRzGr+ZlNOJyccgbFzE9aL1kfybrapz
	 DTsD5R+aq7ikJ89ATI6ksuIIODEawix0bsgwNCWiek4idJWGgpDto3BoaEeLYFcY5gOnk
	 iVxaQaUwXGgKCW09fzQpdFhCDYLSfF+64CoGnLbwBdE7TFJBObE7cku3FeY37ya02QXTI
	 lyf5Dy05CqFKizQHJeLFAGQWExcDBnBpZgPKLXybLXx1BSMvb6GhOBViMw2k21gmtsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=vSrmX397;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9467606A686
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 20:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9467606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=vSrmX397
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796762116;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uPLzuoeS+l0rmBpxcTgyAcsAoiAeSbhPQ4SK5/SXmlI=;
	b=vSrmX397+AkW+EiSt9W7RsgTVB34Dt/enDHZ7J1vCaMhOwtSQxsy03g2vxo0GVYlFBvHHK
	YX++YwJM0m43vEBAERPirDWm21i2Q+emGCtjotpBdUfLG9wMIbBsgMnURkDm5rt7OOmuGV
	z32nge6ArpsbPCzMOuf+OlecLYHhoDY=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id 1a26a164 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 20:35:16 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 08 Dec 2026 21:35:12 +0100
Subject: [PATCH v2 08/11] dmaengine: mcf-edma: enable module clock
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
Message-Id: <20261208-wip-ks-stmark2-dma-fix-v2-8-0256b3500e53@kernel-space.org>
References: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
In-Reply-To: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>, 
 Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@kernel-space.org>, 
 Frank Li <Frank.Li@nxp.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev
X-Mailer: b4 0.15.2

Enable clock always, independently from arch defaults that may
change.

Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 drivers/dma/mcf-edma-main.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/dma/mcf-edma-main.c b/drivers/dma/mcf-edma-main.c
index b5844a8d765c..cf2048bd77bb 100644
--- a/drivers/dma/mcf-edma-main.c
+++ b/drivers/dma/mcf-edma-main.c
@@ -3,6 +3,7 @@
 // Copyright (c) 2013-2014 Freescale Semiconductor, Inc
 // Copyright (c) 2017 Sysam, Angelo Dureghello  <angelo@sysam.it>
 
+#include <linux/clk.h>
 #include <linux/module.h>
 #include <linux/interrupt.h>
 #include <linux/dmaengine.h>
@@ -185,6 +186,12 @@ static int mcf_edma_probe(struct platform_device *pdev)
 	if (IS_ERR(mcf_edma->membase))
 		return PTR_ERR(mcf_edma->membase);
 
+	mcf_edma->dmaclk = devm_clk_get_optional_enabled(&pdev->dev, "edma");
+	if (IS_ERR(mcf_edma->dmaclk))
+		return dev_err_probe(&pdev->dev,
+				     PTR_ERR(mcf_edma->dmaclk),
+				     "Missing DMA block clock.\n");
+
 	fsl_edma_setup_regs(mcf_edma);
 	regs = &mcf_edma->regs;
 

-- 
2.56.1

