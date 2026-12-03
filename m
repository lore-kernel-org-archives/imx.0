Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290213;
	b=ebWfPmYuiv3AA1oemzSYvl+mkAFYKIoP/KEsbXcMO+8UnIjAJVynsxMpBy3Ep5Va42a6
	 +rEjzaphRjnnj8CZpTUWpPYolartfcPi9cMHcOucrh1BdCAuy9UNMaZ0aJOoF2nAkodSw
	 CB3YrrlS6zzUXW7yzHH1SUn1L0tVUAYi1oLX+TurlbRLY0Yjrg1zD/MJtFWURs+EY6kyD
	 xgQbFhKWpTdEmlHxx3XWX99H/7ibaSLDJDhkpOxcsauW2ZFUihJzWILCZxVWf2QNqVjyA
	 8urN0+PQ29qZgpcSPBnVPBr6ogqOGltDkCgWDEYO8WoS0sAmUfXPYhGdl8jQQJzEasg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290213;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=4rT/dYMmECDlcixaMjxqOABEmibkizwSyWGZvBp5PQ8=;
	b=Ufi1BrOceorsEhGsWJwx53DCELva8zQ4zF1GaruBSnI+degOG0TygR4TDhw/cIPfsUL+
	 YHR78uIzjNN2X2Sek/uYF833xhELSHz3w5SRh9j5pMjLU5+wE52YEJHz6DGuQW7Q6zJX+
	 UAdPLQIIQTy2YbJpxjpI2/yGAvZZrO80gjN2ARJTRjQGF4qvVCG/VOd4I8BbMrMQKFhUB
	 dg4u5Ly06PlhS2SP+YVPPQIb4FDLjl92zvFKIsNroqJZkY7+B3a9GCIE5r0XIuShScv8N
	 d5LMWIIna8dcAy9OV1Qg/0duAWsHx+p5WQ8dmSc7YTpn8OXK7auMOvCdqmQRDCelW5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="gR/ei4Y7";
	arc=none smtp.remote-ip=95.215.58.128
Received: from mta1.migadu.com (out-128.mta1.migadu.com [95.215.58.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C2E9606A339
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 09:30:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C2E9606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gR/ei4Y7
X-Envelope-To: imx@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=xQqR6NepKuyDXdqnOznX+JoNcj78i4JeXWIo5z4EC1g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290210; v=1; x=1796895010;
 b=gR/ei4Y7FyahPxIRdJV3k3jThDGku70rAM0n9RchJjQGKOZeG2wEY9rZNNz7q18fkfGJQ9Jq
 1zAa/wxvg2Gf104s+eZpL9OOhWNypOkf4LFy59qu01uND3RsrfdWJFTjmz6FDnIJl93Rz09MIKp
 1tIkSvD/Ke4pXefmTdpT0X3M=
X-Envelope-To: imx@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 4331bf169842e4fc;
	Thu, 03 Dec 2026 09:30:10 +0000
X-Mizu-Trace-ID: 4331bf169842e4fc
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Date: Thu, 03 Dec 2026 17:29:18 +0800
Subject: [PATCH v2 6/8] irqchip/imx-intmux: Don't WARN on malformed
 interrupt specifiers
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
Message-Id: <20261203-imx-intmux-v2-6-a6db1eed3b5f@nxp.com>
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

The xlate callback validates the interrupt specifier cells, but uses
WARN_ON() for checks that can be triggered by user-supplied device tree
data. A malformed specifier is an expected, recoverable error, so the
WARN only floods the log.

Return -EINVAL without the splat. Also reject source numbers beyond the
32 inputs of a channel instead of letting the association hit the WARN
in irq_domain_associate_locked().

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 drivers/irqchip/irq-imx-intmux.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/irqchip/irq-imx-intmux.c b/drivers/irqchip/irq-imx-intmux.c
index a9c554eba958..369132b4677b 100644
--- a/drivers/irqchip/irq-imx-intmux.c
+++ b/drivers/irqchip/irq-imx-intmux.c
@@ -145,10 +145,13 @@ static int imx_intmux_irq_xlate(struct irq_domain *d, struct device_node *node,
 	 * the 1st cell: hw interrupt number
 	 * the 2nd cell: channel index
 	 */
-	if (WARN_ON(intsize != 2))
+	if (intsize != 2)
 		return -EINVAL;
 
-	if (WARN_ON(intspec[1] >= data->channum))
+	if (intspec[0] >= 32)
+		return -EINVAL;
+
+	if (intspec[1] >= data->channum)
 		return -EINVAL;
 
 	*out_hwirq = intspec[0];

-- 
2.56.0

