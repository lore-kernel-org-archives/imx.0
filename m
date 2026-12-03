Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290219;
	b=2Mj32MOXBds7krYZE/Q0As7qKTx42RCz07nu/xRT6goezpJAISOKtpBrdKwNDD1JJSF9
	 JjQmd1LDptVFl4mP8sXB220zfGd78o8dpFq09QVjVFM5fKZUwRYSpwD/xxShGWMdu4nLV
	 qI9Bdt1kcR3yHBAY7CRbgMQjR2qYYH0E8CDP28dxaz+DMkdkwXvYx0DHPvRdn0BOKl+5N
	 R845DmI80fjQ5UaK5uaiKPhSTKTIi/bNYl5QaA238WVCbrdRgFDKC0EF5W6C1d6ei3g57
	 PPXYBvsEXvI1kzVWX2egUTc7ND+gCbqFku0l2TvQvyNNySNdvdUvAF2UGv/2EwuaBIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290219;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=7pBMP4ehiiKiyB+7NH3d7iBlNHHoXetBFtmsS0ITK3U=;
	b=AXxxiWt3qAGnj41gixnjOR20ApIhkqy8qXcaZ3LIbDsWegOCjfqhrCR1SHri4aSTbFKO
	 BTmkEgPGOy+Mxn/4AeSrg2RV7u7ybRPIr5DF3Cldd7AjirWjmgD51RczC05KE11ksASgz
	 L+FH96XoG3GwU6sjYzuXgdpzUuxbvi3Y548+CQopyJofBmd4CaFimfIfNyObOJAnc5kKZ
	 Y+uK631gbC5WksEjJrGDD6SDEwegQBSLRO7VvgshNZJzmG7T8Gk6Dpqv3iW1DE8NoRG/C
	 I3/QWM19qOzs+U/CW19KL5LQvG0FF3o5PgWleSiNcRECCt3YGebIxW/UXm19Qo+sYDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ixAOOIWr;
	arc=none smtp.remote-ip=91.218.175.125
Received: from mta0.migadu.com (out-125.mta0.migadu.com [91.218.175.125])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A29FF606A337
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 09:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A29FF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ixAOOIWr
X-Envelope-To: imx@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=jOggEBSxyQB6nwV4u3EGJ03CvrbVfQIhfKnCRQPwNWE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290216; v=1; x=1796895016;
 b=ixAOOIWr4hAVF7yHpv26TQkvDxZ50EQy9uVnatv2BZHb+QL44lNA1Ev1ew/Fvt2Dhj6LTPXH
 HKIQNscezjzcDhzW94TZiYGqMQjhL4gdVBvouuN2XYQY686iNaFjfRcgBoYeRfwetWnoQOy+w8i
 DSSMNSQXYZws2AQaoV4Le+ss=
X-Envelope-To: imx@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 199009cb412cbcd8;
	Thu, 03 Dec 2026 09:30:16 +0000
X-Mizu-Trace-ID: 199009cb412cbcd8
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Date: Thu, 03 Dec 2026 17:29:19 +0800
Subject: [PATCH v2 7/8] irqchip/imx-intmux: Use
 devm_irq_domain_create_linear()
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
Message-Id: <20261203-imx-intmux-v2-7-a6db1eed3b5f@nxp.com>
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

Manage the per-channel IRQ domains with devres so that they are removed
automatically when probe fails or the driver is unbound, instead of
calling irq_domain_remove() explicitly in the probe error path and in
imx_intmux_remove().

The child mappings are still disposed explicitly before the domains go
away. devres runs after imx_intmux_remove() and after the probe error
path returns, so each domain is removed with an empty reverse map once
the IPG clock is no longer in use. The clock has no managed disable
action.

No functional change.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 drivers/irqchip/irq-imx-intmux.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/irqchip/irq-imx-intmux.c b/drivers/irqchip/irq-imx-intmux.c
index 369132b4677b..eeba45f312be 100644
--- a/drivers/irqchip/irq-imx-intmux.c
+++ b/drivers/irqchip/irq-imx-intmux.c
@@ -260,8 +260,9 @@ static int imx_intmux_probe(struct platform_device *pdev)
 			goto out;
 		}
 
-		domain = irq_domain_create_linear(of_fwnode_handle(np), 32, &imx_intmux_domain_ops,
-					       &data->irqchip_data[i]);
+		domain = devm_irq_domain_create_linear(&pdev->dev, dev_fwnode(&pdev->dev), 32,
+						       &imx_intmux_domain_ops,
+						       &data->irqchip_data[i]);
 		if (!domain) {
 			ret = -ENOMEM;
 			dev_err(&pdev->dev, "failed to create IRQ domain\n");
@@ -301,7 +302,6 @@ static int imx_intmux_probe(struct platform_device *pdev)
 		for (unsigned int hwirq = 0; hwirq < 32; hwirq++)
 			irq_dispose_mapping(irq_find_mapping(data->irqchip_data[i].domain,
 							     hwirq));
-		irq_domain_remove(data->irqchip_data[i].domain);
 		irq_dispose_mapping(data->irqchip_data[i].irq);
 	}
 	pm_runtime_disable(&pdev->dev);
@@ -335,7 +335,6 @@ static void imx_intmux_remove(struct platform_device *pdev)
 		for (unsigned int hwirq = 0; hwirq < 32; hwirq++)
 			irq_dispose_mapping(irq_find_mapping(data->irqchip_data[i].domain,
 							     hwirq));
-		irq_domain_remove(data->irqchip_data[i].domain);
 		irq_dispose_mapping(data->irqchip_data[i].irq);
 	}
 

-- 
2.56.0

