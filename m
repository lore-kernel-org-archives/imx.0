Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290192;
	b=WTteD7OEgySvlml2D6P+CXspYo0h0pTKwBLBJKNbjfECJpPOo0fC4sWESSpaes8ghh1q
	 1hyJPUpLhBb4tV/pS+Jddj4jazja5XQe8PbkFQDq01J2wI1R0fBCF1GPr16Haui2iahFh
	 ba+Mo7vQiaDYvHj0OSqgqwFJ8k/CNo6ArHCKvnY35otRPQC+wkosLbmnFpRgv9N1qikCU
	 FF8W1L57xderVyq4vacTPYrGo299LpzNU2wE2M1GSrDMuFft9EE+eKXn5D4WxRsOg5Q4Y
	 lyAMXK9kBSBqC5a3W5WvTkgv4/ANIQfnE0SL0aWiJZT6jsTjiF1+W5RoHLC7gELQYwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290192;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=438rndoiXBxTOuMD2g2N5rkzmqpq5RwXRSxHm2I8S1M=;
	b=RUA+W9JH6YD+SozB6tOdnHvWE45KAIEVTdF2E7kprbM25KzB+gjYwYHafO2+srP1GGnr
	 keyxbgJxbJ5U647Bt84zYpGD37W8HfNz5xvMUVIbIRWB7IiZewtGF8H27HgRxQ3cQ41L9
	 FLHhMfjzhVzJ6+BZa2lBx/Zbsou5O6Ql41+D7eqojznpqIjODaV8SMYzV9gr7QTUHTP3p
	 3udBjUOqBSu9GneDNrSEJuNi+F96LM1LChPAX6EByk+7Eq9NvSADkCkE9xdS0yI+uZ3dg
	 t+0MR2N6sVfD6qynfjUe7+z9Au5CCk+hVveeboN3EI+S97QMYjr0frOIAKzNmXTaxpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gbTUjSmR;
	arc=none smtp.remote-ip=91.218.175.105
Received: from mta0.migadu.com (out-105.mta0.migadu.com [91.218.175.105])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B12F606A330
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 09:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B12F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gbTUjSmR
X-Envelope-To: imx@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=8JQTK6gUtSouFP4pNxeO75ozwbposljcoPmhKGo6nso=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290188; v=1; x=1796894988;
 b=gbTUjSmR/HGrppvv7u1q2NvDEe9zN8uSQWRdcglpgV3T6rRv4AutqQS95obSSgjKsAlsbx7j
 hqTC7k+MYwGXNamjBX2xJ/Tbf7w/NL5B8yTaqcx66LR8ckMitvjgzF6jniRo5woCfv2ygty/BEX
 Z0CecXIe/b7guC3WI0JM647M=
X-Envelope-To: imx@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 3dfb2d978844866f;
	Thu, 03 Dec 2026 09:29:48 +0000
X-Mizu-Trace-ID: 3dfb2d978844866f
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Date: Thu, 03 Dec 2026 17:29:15 +0800
Subject: [PATCH v2 3/8] irqchip/imx-intmux: Fix probe error path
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
Message-Id: <20261203-imx-intmux-v2-3-a6db1eed3b5f@nxp.com>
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

When setting up a channel fails after previous channels have been
initialized, the error path only disables the clock. The chained
handlers of those channels stay registered with handler data pointing
into the devres-managed intmux_data, which is released when probe
fails, leaving dangling pointers behind. The created IRQ domains and
parent IRQ mappings are leaked as well.

Unwind the initialized channels, tear down runtime PM and only then
disable the clock. Mask each parent interrupt and wait for a running
chained handler to finish before detaching it, so the rollback cannot
race with an in-flight imx_intmux_irq_handler().

Also enable the clock before touching runtime PM so that a clock
failure cannot leave runtime PM enabled with an unbalanced usage
counter, and propagate a pm_runtime_set_active() failure after
unwinding the usage count and clock reference.

Fixes: 2fbb13961e74 ("irqchip: Add NXP INTMUX interrupt multiplexer support")
Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 drivers/irqchip/irq-imx-intmux.c | 32 ++++++++++++++++++++++++++++----
 1 file changed, 28 insertions(+), 4 deletions(-)

diff --git a/drivers/irqchip/irq-imx-intmux.c b/drivers/irqchip/irq-imx-intmux.c
index 3b4eb9bd6678..06cf75a93373 100644
--- a/drivers/irqchip/irq-imx-intmux.c
+++ b/drivers/irqchip/irq-imx-intmux.c
@@ -229,16 +229,21 @@ static int imx_intmux_probe(struct platform_device *pdev)
 	data->channum = channum;
 	raw_spin_lock_init(&data->lock);
 
-	pm_runtime_get_noresume(&pdev->dev);
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-
 	ret = clk_prepare_enable(data->ipg_clk);
 	if (ret) {
 		dev_err(&pdev->dev, "failed to enable ipg clk: %d\n", ret);
 		return ret;
 	}
 
+	pm_runtime_get_noresume(&pdev->dev);
+	ret = pm_runtime_set_active(&pdev->dev);
+	if (ret) {
+		dev_err(&pdev->dev, "failed to set runtime PM active: %d\n", ret);
+		pm_runtime_put_noidle(&pdev->dev);
+		goto err_disable_clk;
+	}
+	pm_runtime_enable(&pdev->dev);
+
 	for (i = 0; i < channum; i++) {
 		data->irqchip_data[i].chanidx = i;
 
@@ -256,6 +261,7 @@ static int imx_intmux_probe(struct platform_device *pdev)
 		if (!domain) {
 			ret = -ENOMEM;
 			dev_err(&pdev->dev, "failed to create IRQ domain\n");
+			irq_dispose_mapping(data->irqchip_data[i].irq);
 			goto out;
 		}
 		data->irqchip_data[i].domain = domain;
@@ -279,6 +285,24 @@ static int imx_intmux_probe(struct platform_device *pdev)
 
 	return 0;
 out:
+	while (i--) {
+		/*
+		 * Mask the parent interrupt and wait for a handler that is
+		 * already running to finish before its data and mappings are
+		 * torn down.
+		 */
+		disable_irq(data->irqchip_data[i].irq);
+		irq_set_chained_handler_and_data(data->irqchip_data[i].irq,
+						 NULL, NULL);
+		for (unsigned int hwirq = 0; hwirq < 32; hwirq++)
+			irq_dispose_mapping(irq_find_mapping(data->irqchip_data[i].domain,
+							     hwirq));
+		irq_domain_remove(data->irqchip_data[i].domain);
+		irq_dispose_mapping(data->irqchip_data[i].irq);
+	}
+	pm_runtime_disable(&pdev->dev);
+	pm_runtime_put_noidle(&pdev->dev);
+err_disable_clk:
 	clk_disable_unprepare(data->ipg_clk);
 	return ret;
 }

-- 
2.56.0

