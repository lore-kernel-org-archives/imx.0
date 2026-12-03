Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290204;
	b=QxZvbq3ATRQmGsUOrK1bsupFIEs4Y9fRjtT6DLW0shA5660T2xSHmvIXY25bmrZ0Xcpg
	 ty4OAWgJuKQ5KPtgUZxBGOXEKRLuBGOfmpJ2no779SP0wWNHXCLAJeZLiqVaRXqRu5o6+
	 wddjE0txaslJZMcJ5ZXhVl6z+fIXgeORtYhtnYYfuIcMO18SNsywtOrnm0i6wRlwrFFWC
	 0JWjaR0MGO5LjwaxPqZxZSDlh8/sakVCNWwY+d6IJiTG7sSyI+w6mV4IyflBBRZUNqnyv
	 zSTZ6iAO5r7hIDOpaXBf2WbFTYLz3wqBEG2F87EJwmDh6gZKBzYCboUJJJ3u23k9+dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290204;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=wkENjjTvP0gO8LRPNmA+3yuc/VYZZOToj0ZhoN+K9QU=;
	b=uhTUHwi+ZooihvSJIKmcXMnN9kVEtj22OoGTbpTmibaMyaTAAP9V6mcMhEc2BGG2hd9s
	 CHyeVvTrbq4srg2TTUJT7OoHpba9mI6X02pvzcOQRnS63ImIH2K+B0aajNYUDWfEEqlMD
	 Q/meAypgENFeFhpL20YFGwwJytQ1UiUExPC5XP5lW/Z+5HSQKY/NWr002jpLVT9zys3o6
	 gRkHjU+ysNb0t3xIey7qse4Nv4EyuPevr3H1lkZgxUsKjat48y/fS4VCMlae4VeQqGtB3
	 1dSfJCdzYLJL9nX3ypuNX1gT6swsvoBGIeNwLB1Rm0c5BaPupi7B6sNw5Yh+RjZrn1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I8rt1lMw;
	arc=none smtp.remote-ip=91.218.175.118
Received: from mta0.migadu.com (out-118.mta0.migadu.com [91.218.175.118])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30564606A335
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 09:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30564606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I8rt1lMw
X-Envelope-To: imx@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=BkuHWDbh6rbuwk79pU1AyNnX+0GVed9Kr02gep7QWgA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290201; v=1; x=1796895001;
 b=I8rt1lMwHpT+pKBISoLriSE9xhBKEjrnoiXTUixjePf/nahIzrwu1MwJ7ie1xRo5vQyGlvGX
 8Favg00R63M03Oe94VDDsGmzT5DU/naqcfd8/FeIl1KJHnWyMnfwfk1E2JLpuPJSPg5kEDmEE34
 /fn+uS5EvG1OBMLV1uTsY9X0=
X-Envelope-To: imx@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 57a451147556b8b2;
	Thu, 03 Dec 2026 09:30:01 +0000
X-Mizu-Trace-ID: 57a451147556b8b2
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Date: Thu, 03 Dec 2026 17:29:17 +0800
Subject: [PATCH v2 5/8] irqchip/imx-intmux: Mark input interrupts as
 level-triggered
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
Message-Id: <20261203-imx-intmux-v2-5-a6db1eed3b5f@nxp.com>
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

The child interrupts are handled by handle_level_irq() and xlate()
advertises IRQ_TYPE_LEVEL_HIGH, but the descriptors are not marked
IRQ_LEVEL. Apart from the inconsistency, the flag feeds IRQD_LEVEL,
which makes check_irq_resend() skip replaying level interrupts.

Set IRQ_LEVEL in the map callback.

Fixes: 2fbb13961e74 ("irqchip: Add NXP INTMUX interrupt multiplexer support")
Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 drivers/irqchip/irq-imx-intmux.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/irqchip/irq-imx-intmux.c b/drivers/irqchip/irq-imx-intmux.c
index 8eae3ed121c8..a9c554eba958 100644
--- a/drivers/irqchip/irq-imx-intmux.c
+++ b/drivers/irqchip/irq-imx-intmux.c
@@ -124,6 +124,7 @@ static int imx_intmux_irq_map(struct irq_domain *h, unsigned int irq,
 {
 	struct intmux_irqchip_data *data = h->host_data;
 
+	irq_set_status_flags(irq, IRQ_LEVEL);
 	irq_set_chip_data(irq, data);
 	irq_set_chip_and_handler(irq, &imx_intmux_irq_chip, handle_level_irq);
 

-- 
2.56.0

