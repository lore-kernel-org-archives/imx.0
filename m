Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.86.107.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593438;
	b=Yx144v1h8eA39kFW+XsWxK0cGN93fuTcSVs29PMu9Vud7bt/oEBy+lPaptpnys91zQT1
	 k3BmyDit2cezRO0KRG8GenCyiPmxkwSvy33V+JbGoB0yCx5Fww4ZYAH2mfNLPNxbZtmwY
	 MWvuyJss80Ub1EXbZRp6YjRpIweto+3E/u+VgWehOe5UE8cSCPF9sW8D2WK+8RTJNhFvH
	 Wc7dA6VKknkl4QPlo8JKbQi0HbGaL1gP/c3Rw52s40XV52poC6sRlHIhxYI+GiJBLg2va
	 wbdy1wxgrAs31MnBorqcWCZ4rpMwNHgtzoFFKf9zfBiE0vS275SDl2CYl638oGiuRAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593438;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=1hEPIb8B/W0abrQvKDT0g8UcoydjepY4Epzjeo+6NSk=;
	b=bL1oHAxgC1dU/ArUYNwx1NqWxWJ4/xujztO6I6+whGR2MDLLgwfOSO7fgg9gZ1/RwaDs
	 amwOm7H3PkbLTBYpUUZF3LeXASQ/y5tmYuadJBZmOzd0EXKnmkST+FkSvR3YyYPy1p4Cj
	 XFufNASy5sS+rAoibf6djyyQYZgDntLT3sam8gVRQsQ5GQF9gmVuKqwJ70btjtUM1bZh8
	 +cmoeE8D+ml4kTclhsuunjvDpFP73JgmjRwd0ht/MEGc6P/t6SwxBRzeOUFxPqAC5LEES
	 wPWIiFERRU+5MR47as+lT38YCPhfyuAXt+wuZpaK5elucEEcr82tJZrzRLSPfK/IxJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rendec.net;
	spf=pass smtp.mailfrom=rendec.net;
	dkim=pass header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=ingnJ4LX;
	arc=none smtp.remote-ip=80.86.107.70
Received: from mail.mindbit.ro (xs1.mindbit.ro [80.86.107.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C8A606A335
	for <imx@lists.linux.dev>; Sun,  6 Dec 2026 21:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C8A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=rendec.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rendec.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=ingnJ4LX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rendec.net;
	s=default; t=1796593436;
	bh=owrhaiDE0BW7TaFhO2JO6Zqn3Hteefm3qViYfbxdHAU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=ingnJ4LXESH1/UHA0yK5SDLsBe4AGJMJ0t73cH/plmz7H6jKD1MyGHFnAvIKFAarv
	 X2KDodaDakYaUEcn4TilDAWb1kwcuotiSGrOiji5Reml8Cn8jvoP23310it9GUJUQT
	 +VXitymHu3jilWeJiiJISHUpPikHy9z5zU45f5qWIC5EyOArsBZwvJpOkOnKDBH3bD
	 Z9PZzJjGrI2Cvun2Or+QR48FhKp48A5HwY4M16/jL54F+mzZhdVJ9WCrbur3+TbhzV
	 3GwS8O00ybCD50DHUa5JCQK8fej0dGbc1ufk/nONRJ3BWWJEHQyhgAHsyX0wZmN8DJ
	 S2db3IOEnpi1w==
Received: from dog.kanata.rendec.net (pool-174-112-193-187.cpe.net.cable.rogers.com [174.112.193.187])
	by mail.mindbit.ro (Postfix) with ESMTPSA id 6C4C21C03EC;
	Sun, 06 Dec 2026 23:43:54 +0200 (EET)
From: Radu Rendec <radu@rendec.net>
Date: Sun, 06 Dec 2026 16:43:07 -0500
Subject: [PATCH 5/5] irqchip/stm32mp-exti: Use
 devm_irq_domain_create_hierarchy()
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
Message-Id: <20261206-irq-rm-mappings-v1-5-47f61a6ef487@rendec.net>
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

Use the new devres-managed sibling of irq_domain_create_hierarchy() and
avoid calling devm_add_action_or_reset() and implementing a devres
action handler that just wraps irq_domain_remove().

While at it, pass a domain flag to have the irq mappings disposed of
automatically on domain removal. Failing to dispose of any active irq
mappings before removing the domain leaves behind dangling pointers to
the removed domain structure, as irq_domain_remove() makes no internal
checks (and this behavior is documented).

Signed-off-by: Radu Rendec <radu@rendec.net>
Fixes: cfbf9e497094 ("irqchip/stm32: Use a platform driver for stm32mp1-exti device")
---
 drivers/irqchip/irq-stm32mp-exti.c | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/drivers/irqchip/irq-stm32mp-exti.c b/drivers/irqchip/irq-stm32mp-exti.c
index a19e91fbd0100f8b230aaab0292f2bdaf497545a..9f50657780e649d51fbd623657eb482f0f30e1e5 100644
--- a/drivers/irqchip/irq-stm32mp-exti.c
+++ b/drivers/irqchip/irq-stm32mp-exti.c
@@ -611,13 +611,6 @@ static void stm32mp_exti_check_rif(struct stm32mp_exti_host_data *host_data)
 	}
 }
 
-static void stm32mp_exti_remove_irq(void *data)
-{
-	struct irq_domain *domain = data;
-
-	irq_domain_remove(domain);
-}
-
 static int stm32mp_exti_probe(struct platform_device *pdev)
 {
 	const struct stm32mp_exti_drv_data *drv_data;
@@ -681,17 +674,16 @@ static int stm32mp_exti_probe(struct platform_device *pdev)
 		return -EINVAL;
 	}
 
-	domain = irq_domain_create_hierarchy(parent_domain, 0, drv_data->bank_nr * IRQS_PER_BANK,
-					     dev_fwnode(dev), &stm32mp_exti_domain_ops, host_data);
+	domain = devm_irq_domain_create_hierarchy(dev, parent_domain,
+						  IRQ_DOMAIN_FLAG_RM_MAPPINGS,
+						  drv_data->bank_nr * IRQS_PER_BANK,
+						  dev_fwnode(dev), &stm32mp_exti_domain_ops,
+						  host_data);
 	if (!domain) {
 		dev_err(dev, "Could not register exti domain\n");
 		return -ENOMEM;
 	}
 
-	ret = devm_add_action_or_reset(dev, stm32mp_exti_remove_irq, domain);
-	if (ret)
-		return ret;
-
 	host_data->dt_has_irqs_desc = of_property_present(np, "interrupts-extended");
 
 	return 0;

-- 
2.47.3

