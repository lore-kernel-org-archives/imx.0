Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290186;
	b=tHdIkDah33kl/rckOPP0xcKSzQhL4alv8QhKohXZa4W52uKMDn86YuCgqBlg7canBQbx
	 anehZWfVQ8tgudRkxgy6eTwKP5x3h7288fi8dqhU2lsvmIcut+w7lBsuTmvwCF0XbZkNC
	 JSp7Mc9Hd3emgjqy52sK9fK/49ofjJ0cB2b55+HxMd9Vw/Wr9JuPQLbp+SIJIUa7G/mUH
	 8gLkpHC9TFbQT0CxuGEfR4fNUhnhWH3YKq5ZlRjgrLW3VFwOdiGGXVQwaNpAUPw5gksmS
	 lt2ONUjgWe0B12IDkS9KV0LORD5C0ihFucNxriy04soRIUQCeNH4zQ6RHSAqRXbqoPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290186;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=bjzZbmZ/zQhT3qel//KfqSdYr/mAgOTYgGbO1DXAtBs=;
	b=IlO+AgYWZn98d21J9P5ARDkyyHibiVwgyCTvLaoEZi5ufKj2KMZLV3fjVsdk2kXUB3+5
	 ndb3OyVcgzVlxrNLdd7FdbsekSym92HdI72WY2lI3geXF1CtEUICWqBR8HLyRTpftwzJG
	 HxKghuRVPpQ4TNAqr5uYU3oLEYgrQK46KEaOqDBJsWkLIKauCNTX6EO9fC1bvsUqFXoAp
	 hl8l/vpQ2wXl/uWQIhBVEFT5bQOyC7GmpROMVFmsexu+3GS/wrnt0LItLEtAlLRc4WwVF
	 4wZapIQNbxVuVmQUzzn0C/gw1kNqWw/9t5vDB9rcYHv3DQjA6m6JXrX9nj+aAby21Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aWKcB+aH;
	arc=none smtp.remote-ip=91.218.175.102
Received: from mta0.migadu.com (out-102.mta0.migadu.com [91.218.175.102])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC0D7606A32F
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 09:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC0D7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aWKcB+aH
X-Envelope-To: imx@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=kvJl0ZyPh8j3J1i2GZdZ3g18wTaZ/bzRnjcViPxdWsc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290183; v=1; x=1796894983;
 b=aWKcB+aHlI6+/xit6hDbiHtiFpoX/XRhJgGFZsAuAgoKMucANS8xeREKwERVSCEx+3mY+t/N
 hkV2ST7ZAlO+v3pXbSg58HFqovrupfvX1UxkEaIGtPl0mezF6adGFzHSJ3i56vsjiz9QcIpiJts
 IvCVXB3pyv4b/RScpmIm3Eds=
X-Envelope-To: imx@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id dc01bf7f0cbbbdba;
	Thu, 03 Dec 2026 09:29:43 +0000
X-Mizu-Trace-ID: dc01bf7f0cbbbdba
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Date: Thu, 03 Dec 2026 17:29:14 +0800
Subject: [PATCH v2 2/8] irqchip/imx-intmux: Dispose IRQ mappings on remove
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
Message-Id: <20261203-imx-intmux-v2-2-a6db1eed3b5f@nxp.com>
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

The driver removes its IRQ domains without disposing the mappings
created for their 32 input lines, and it never releases the parent
IRQ mappings obtained with irq_of_parse_and_map(). Removing a domain
while mappings are still present leaves those descriptors pointing at
a freed domain, and the parent mappings leak on every unbind.

Mask the parent interrupt and wait for a handler that is already
running to finish before detaching it, then unchain it, dispose the
child mappings, remove the domain and release the parent mapping.

Fixes: 2fbb13961e74 ("irqchip: Add NXP INTMUX interrupt multiplexer support")
Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 drivers/irqchip/irq-imx-intmux.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-imx-intmux.c b/drivers/irqchip/irq-imx-intmux.c
index 7552a3d0c369..3b4eb9bd6678 100644
--- a/drivers/irqchip/irq-imx-intmux.c
+++ b/drivers/irqchip/irq-imx-intmux.c
@@ -296,10 +296,19 @@ static void imx_intmux_remove(struct platform_device *pdev)
 		/* disable all interrupt sources of this channel */
 		if (ret >= 0)
 			writel_relaxed(0, data->regs + CHANIER(i));
+		/*
+		 * Mask the parent interrupt and wait for a handler that is
+		 * already running to finish before its data and mappings are
+		 * torn down.
+		 */
+		disable_irq(data->irqchip_data[i].irq);
 		irq_set_chained_handler_and_data(data->irqchip_data[i].irq,
 						 NULL, NULL);
-
+		for (unsigned int hwirq = 0; hwirq < 32; hwirq++)
+			irq_dispose_mapping(irq_find_mapping(data->irqchip_data[i].domain,
+							     hwirq));
 		irq_domain_remove(data->irqchip_data[i].domain);
+		irq_dispose_mapping(data->irqchip_data[i].irq);
 	}
 
 	pm_runtime_disable(&pdev->dev);

-- 
2.56.0

