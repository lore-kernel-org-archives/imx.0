Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.86.107.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593431;
	b=Xxc33gnCWt8xDvrt4JiPe6FOgaqCSZ2SkMXmvxsTYz2kaqp424DIGKUhM+ue0f3vr4wP
	 5JOXbsjYUTmcVYuXee7vlo6dkFA9Vc48sNeW/r00DCaevu/KMQvvPaRLlHqwcUZBRKlj4
	 WZNCK1x15wXXktyuNGUPFh1H5fcIBBbbk4LWOAZ3blx/Ia0qF3ZtnPcb24Z0f49Ag1Vii
	 WL22Q/Z29DKV50yDRfDaJpdMCYE3/velB4eX9ZYkcIugrzihN4gFyqh935C+4r+/6H3cL
	 A28KybLBh4tDTa1yYZgZ+VUWsICMduLrj5eVoAePicT0h8O8/EKHaaAFBTjjMqw3TFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593431;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=34CgjJQ/xAxFq/LvGpLSJSSMQV08xUlJFhUPXlOPjqg=;
	b=KNBcVe2dJdfi20SYlcJOst903QPGVgoXInzYKGOg4bzC7JaL7Hak/P6fvBTjdO/sqiRU
	 PRqqwscOPccjmzyGLA0joq4TF5BPqZzMdcdv6O56nQzaK7ikDDM0ecFhwqq8UbA1fGnDU
	 8xcA90WUXHT9VZVlnSCE9m9k8gQfQvrWcRePG6e2sfJ4zweTV31lnwOgYmK341TVzf8XA
	 as+LZDTwMnLCs0FkyqBVdspGOrJTDjcowlPEJdYQP8csxgIlBrX4PFxT05UBnvxrN7QBl
	 J61oFZrlkx8//3gSaf/+6awmu2tt97ZJpke8lYHMPxNHGxixzVv4EBvUeAeXyBiDk+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rendec.net;
	spf=pass smtp.mailfrom=rendec.net;
	dkim=pass header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=exOH1ahc;
	arc=none smtp.remote-ip=80.86.107.70
Received: from mail.mindbit.ro (xs1.mindbit.ro [80.86.107.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB395606A687
	for <imx@lists.linux.dev>; Sun,  6 Dec 2026 21:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB395606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=rendec.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rendec.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=exOH1ahc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rendec.net;
	s=default; t=1796593429;
	bh=lDgLU14oOY7Y+5ltN0juYDrUO6yJTUqHALU4qTrdMxQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=exOH1ahc3fMxg7R5LWhU4kH0zyQVtsTmzoOLp9CbdZgKOijTRU11zf4EjEfY3gCp0
	 t93M5bQATN+g6X3vOTFXh8gY3WLwiKxIp8NmbSp8F4ZJmBKOQqrxvlaB+NEybeU6NN
	 Is78DcgvWzoUQuOl7RIdXahveHs85721S8Q8ZkLS3LV5TgeDRW/jsUKSM/u67SDbqY
	 Au8sH+67Ap3NouNgqv+Mk2YRfPEgXux6FpvsAs+OvZkeoK/30nmcbGyyn7MKA/BMPu
	 R7kxAi2W8mY1+dL9yeAByrIe1UWekut9I5fnpUtwi8xyy02HIJjxBiLRJfwiaHdByE
	 APMb93ljD0TJw==
Received: from dog.kanata.rendec.net (pool-174-112-193-187.cpe.net.cable.rogers.com [174.112.193.187])
	by mail.mindbit.ro (Postfix) with ESMTPSA id 450F81C0626;
	Sun, 06 Dec 2026 23:43:47 +0200 (EET)
From: Radu Rendec <radu@rendec.net>
Date: Sun, 06 Dec 2026 16:43:04 -0500
Subject: [PATCH 2/5] irqchip/imx-irqsteer: Use the implicit irq mapping
 disposal on remove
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
Message-Id: <20261206-irq-rm-mappings-v1-2-47f61a6ef487@rendec.net>
References: <20261206-irq-rm-mappings-v1-0-47f61a6ef487@rendec.net>
In-Reply-To: <20261206-irq-rm-mappings-v1-0-47f61a6ef487@rendec.net>
To: Thomas Gleixner <tglx@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Zhipeng Wang <zhipeng.wang_1@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Fabien Dessenne <fabien.dessenne@st.com>, Marc Zyngier <maz@kernel.org>
Cc: linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 linux-stm32@st-md-mailman.stormreply.com, Radu Rendec <radu@rendec.net>
X-Mailer: b4 0.14.2

irq_domain_remove() can dispose of the active irq mappings automatically
if a specific domain flag is set; use that instead of open-coding the
irq mapping disposal.

Signed-off-by: Radu Rendec <radu@rendec.net>
---
 drivers/irqchip/irq-imx-irqsteer.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/irqchip/irq-imx-irqsteer.c b/drivers/irqchip/irq-imx-irqsteer.c
index d005edf1d80e7f640db475e50b75e4f1af780007..09800267dbce215862b7a71f97699e78ad5e2bec 100644
--- a/drivers/irqchip/irq-imx-irqsteer.c
+++ b/drivers/irqchip/irq-imx-irqsteer.c
@@ -252,6 +252,7 @@ static int imx_irqsteer_probe(struct platform_device *pdev)
 		dev_err(&pdev->dev, "failed to create IRQ domain\n");
 		return -ENOMEM;
 	}
+	data->domain->flags |= IRQ_DOMAIN_FLAG_RM_MAPPINGS;
 	irq_domain_set_pm_device(data->domain, &pdev->dev);
 
 	for (i = 0; i < data->irq_count; i++) {
@@ -290,9 +291,6 @@ static void imx_irqsteer_remove(struct platform_device *pdev)
 		irq_dispose_mapping(irqsteer_data->irq[i]);
 	}
 
-	for (unsigned int hwirq = 0; hwirq < irqsteer_data->reg_num * 32; hwirq++)
-		irq_dispose_mapping(irq_find_mapping(irqsteer_data->domain, hwirq));
-
 	if (ret >= 0)
 		pm_runtime_put_noidle(&pdev->dev);
 }

-- 
2.47.3

