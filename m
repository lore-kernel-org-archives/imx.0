Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290229;
	b=RoT6KBC6zLND3UEA+ogCT1ygLY2tVoK2qnwnDnWBYLg8l1RcDCCQJp6nl2c/jZURfKzE
	 /mkxc2g/bqSeQCfPXYacZwn9PWUqx+m62NIrOMFk1jH3JI1MsAZv7BtOtX6VjO6g8t094
	 SpxbojbEoTQWvbnkbsSmp4Mgs/AHVAzR+wum4hjRXnSusfVl4Qjb44aLKHtm5kosDS0Vh
	 6HqfjljpKSkYMc0t2OtLL5f6SxYtwYl57AyEZ+EfMbHgsfVCfDl0oj2QpIi2+bVtP7gpS
	 3FM8FZwFSHcsvgu9J0JVYZtVrFcd9I/CywxPkHAaw3pLTEK2IqUvgHwrsU3uplrHJ5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290229;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=jw9q5dFLY03hpPaGvaFbIpbQVXZdtMYVcciR+TGVdaQ=;
	b=kIfk5b1Azd8ChaZIZVbAHbOLdi/sivdrbW5x3nQPCAyrNFKFl3NPzPt78NhVho5xLOwD
	 cw2dIwXuLAeQyJaptMcgPnuhUk/jCab4Z5BqcEjP8IqnwttimGkNq9qB5A3NTlrA3bMXz
	 0zlECwh685CZ6/TZIJ7x3//ikzdj+JupmPTJNyJI6OPbZO/Uf4Ggb6hQoAfqMT82M5EPt
	 LxXlyJ8QQLvhjnjrVFWl5wYCEttluUsCWBDZJb6AMruDpwQDADjRVQn5awvvnjP5v/itD
	 8Wx68Or42W9F8+cl+tIcdw19ot0wCFPgIzDNGs9OSuZJaSb+Rg1OUsCD8YzS0vWjUng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="rG1t/xUy";
	arc=none smtp.remote-ip=91.218.175.131
Received: from mta0.migadu.com (out-131.mta0.migadu.com [91.218.175.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FCE1606A334
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 09:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FCE1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rG1t/xUy
X-Envelope-To: imx@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=e9qB7n18W40E2+IJ4moAQbZTOfYAPTijUfGmryShYDE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290226; v=1; x=1796895026;
 b=rG1t/xUymolqmwaX9c/czLRGXKn8OJlxAMez1fDAF+zrS+jn5lxvLMT//CVMm1OSkW+y3QH5
 Y3eO1EcsRz0vsET5NDEDwP8u5bdasvIpY/Sbxgij9PNjXFWlVP7s3B6oY8CNxjSE8HPaXxOEmoD
 Z6D4vaeKFtTgcU5p1Xddpc5Q=
X-Envelope-To: imx@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 5b15bc5b97ad0ff5;
	Thu, 03 Dec 2026 09:30:26 +0000
X-Mizu-Trace-ID: 5b15bc5b97ad0ff5
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Date: Thu, 03 Dec 2026 17:29:20 +0800
Subject: [PATCH v2 8/8] irqchip/imx-intmux: Factor out
 imx_intmux_teardown_channel()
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
Message-Id: <20261203-imx-intmux-v2-8-a6db1eed3b5f@nxp.com>
References: <20261203-imx-intmux-v2-0-a6db1eed3b5f@nxp.com>
In-Reply-To: <20261203-imx-intmux-v2-0-a6db1eed3b5f@nxp.com>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shengjiu Wang <shengjiu.wang@nxp.com>, 
 Marc Zyngier <maz@kernel.org>
Cc: linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.14.3

From: Peng Fan <peng.fan@nxp.com>

The per-channel teardown sequence (detach the chained handler, dispose
all child IRQ mappings, dispose the parent mapping) is open-coded in
both the probe error path and imx_intmux_remove(). Factor it out into
imx_intmux_teardown_channel() so the two paths cannot diverge.

The helper takes the driver data directly: probe only calls
platform_set_drvdata() after the channel loop, so re-fetching it via
platform_get_drvdata() would dereference NULL on the error path.

No functional change.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 drivers/irqchip/irq-imx-intmux.c | 44 ++++++++++++++++------------------------
 1 file changed, 18 insertions(+), 26 deletions(-)

diff --git a/drivers/irqchip/irq-imx-intmux.c b/drivers/irqchip/irq-imx-intmux.c
index eeba45f312be..cce21ac8c21d 100644
--- a/drivers/irqchip/irq-imx-intmux.c
+++ b/drivers/irqchip/irq-imx-intmux.c
@@ -200,6 +200,21 @@ static void imx_intmux_irq_handler(struct irq_desc *desc)
 		generic_handle_domain_irq(irqchip_data->domain, pos);
 }
 
+static void imx_intmux_teardown_channel(struct intmux_data *data, int i)
+{
+	/*
+	 * Mask the parent interrupt and wait for a handler that is already
+	 * running to finish before its handler data, chip and mappings are
+	 * torn down. irq_dispose_mapping() installs no_irq_chip before its
+	 * own synchronize_irq(), which loses the GIC active-state check.
+	 */
+	disable_irq(data->irqchip_data[i].irq);
+	irq_set_chained_handler_and_data(data->irqchip_data[i].irq, NULL, NULL);
+	for (unsigned int hwirq = 0; hwirq < 32; hwirq++)
+		irq_dispose_mapping(irq_find_mapping(data->irqchip_data[i].domain, hwirq));
+	irq_dispose_mapping(data->irqchip_data[i].irq);
+}
+
 static int imx_intmux_probe(struct platform_device *pdev)
 {
 	struct device_node *np = pdev->dev.of_node;
@@ -290,20 +305,8 @@ static int imx_intmux_probe(struct platform_device *pdev)
 
 	return 0;
 out:
-	while (i--) {
-		/*
-		 * Mask the parent interrupt and wait for a handler that is
-		 * already running to finish before its data and mappings are
-		 * torn down.
-		 */
-		disable_irq(data->irqchip_data[i].irq);
-		irq_set_chained_handler_and_data(data->irqchip_data[i].irq,
-						 NULL, NULL);
-		for (unsigned int hwirq = 0; hwirq < 32; hwirq++)
-			irq_dispose_mapping(irq_find_mapping(data->irqchip_data[i].domain,
-							     hwirq));
-		irq_dispose_mapping(data->irqchip_data[i].irq);
-	}
+	while (i--)
+		imx_intmux_teardown_channel(data, i);
 	pm_runtime_disable(&pdev->dev);
 	pm_runtime_put_noidle(&pdev->dev);
 err_disable_clk:
@@ -324,18 +327,7 @@ static void imx_intmux_remove(struct platform_device *pdev)
 		/* disable all interrupt sources of this channel */
 		if (ret >= 0)
 			writel_relaxed(0, data->regs + CHANIER(i));
-		/*
-		 * Mask the parent interrupt and wait for a handler that is
-		 * already running to finish before its data and mappings are
-		 * torn down.
-		 */
-		disable_irq(data->irqchip_data[i].irq);
-		irq_set_chained_handler_and_data(data->irqchip_data[i].irq,
-						 NULL, NULL);
-		for (unsigned int hwirq = 0; hwirq < 32; hwirq++)
-			irq_dispose_mapping(irq_find_mapping(data->irqchip_data[i].domain,
-							     hwirq));
-		irq_dispose_mapping(data->irqchip_data[i].irq);
+		imx_intmux_teardown_channel(data, i);
 	}
 
 	pm_runtime_disable(&pdev->dev);

-- 
2.56.0

