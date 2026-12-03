Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290198;
	b=EbjxMx8nhae0/Kz3meXzoPCwz3tj/yVJCXIjRQA6j18Fveqyu8sMYEDotcxkh+feMLhn
	 H64tOOdFaxCVLBiQS7rx43LHzrFQri+J3Egq4JDY6SPcjTD7dX6eqMFRtVTNYXMqIabXQ
	 MH/I73oljE4m7eloCv4T/G64HeMk7FMT2frWcTKzMcOB2Gfymln8f7iI5TehcRegv6dVO
	 oVyyTQOB1HAenyqQIzXdS6hEfQWJeCCTXqGAvOIqsNDaitOpVBR3nSlxoLg3W8Z4l1vqx
	 5qQ1yVFE1mN2xRxVdk0SE001Arx7/2PcGiei0TttorQSRPpVDYdLvZsSHnoHVbsaFgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290198;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=5lB0ehHvPiL9XGR/VV+dEpQeZYHCnEK1t2UQsJNGWFI=;
	b=e3rJlesSnzPdXxXXp1RskfRwOG8o86DHLFA98Y5R0D132ZhpLTKN+5atCUdgpC4Y31ab
	 qTwdeZxXMr9Gn7yoQm91fVmLwA6R1/Y505MBlhN8BFHjHW6zgTkl2TUeXBuP2lRn3Lj8g
	 rUHHlPCgDKamsZ+byt2xD96azFOfZ5brPIe6IgmL+Fvjl0G3iqAJ4W8YL0vR3QkcrNctB
	 DLFFth/Ykz2Sw5EhJGGJvcizl6y/5OCiE9legQyq2M+/9qtgn8EfYxd9hC3pGkoFmAFB0
	 /deaFOcpZiKpfw2Jp5dLFtKzHbOtwVFFCue714a5iHuCjFYSkntkRjei5U35Q9a0ceA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FU4aoBSQ;
	arc=none smtp.remote-ip=91.218.175.114
Received: from mta0.migadu.com (out-114.mta0.migadu.com [91.218.175.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 470A4606A332
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 09:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 470A4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FU4aoBSQ
X-Envelope-To: imx@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=egEUr+dgksOvvl84+d8BHWssOTiqhSdPFenYiFvo5U0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290196; v=1; x=1796894996;
 b=FU4aoBSQLKl2yXkQM31pzFFGEwFe4ryiwAY6mdcw3tdDt0+zgbBeL322Qbp24q9hpj7As1Tv
 yw+sNqvWYbhs/uLs3HBg58oK0cLVlOH7G4n+Dj+QxRIH/05DCfmACn8KFyFuCJo/2AALZqentzs
 qiKD9tsnc3BnAq/0JJtCuOyM=
X-Envelope-To: imx@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 1580d9ecc6c14f20;
	Thu, 03 Dec 2026 09:29:56 +0000
X-Mizu-Trace-ID: 1580d9ecc6c14f20
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Date: Thu, 03 Dec 2026 17:29:16 +0800
Subject: [PATCH v2 4/8] irqchip/imx-intmux: Reject zero channel count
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
Message-Id: <20261203-imx-intmux-v2-4-a6db1eed3b5f@nxp.com>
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

of_irq_count() returns the number of interrupt entries and never a
negative error. A node without interrupts yields zero, which passes the
upper-bound check and lets probe succeed without initializing a channel.
Reject a zero channel count.

Fixes: 2fbb13961e74 ("irqchip: Add NXP INTMUX interrupt multiplexer support")
Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 drivers/irqchip/irq-imx-intmux.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/irqchip/irq-imx-intmux.c b/drivers/irqchip/irq-imx-intmux.c
index 06cf75a93373..8eae3ed121c8 100644
--- a/drivers/irqchip/irq-imx-intmux.c
+++ b/drivers/irqchip/irq-imx-intmux.c
@@ -205,9 +205,9 @@ static int imx_intmux_probe(struct platform_device *pdev)
 	int i, ret;
 
 	channum = of_irq_count(np);
-	if (channum > CHAN_MAX_NUM) {
-		dev_err(&pdev->dev, "supports up to %d multiplex channels\n",
-			CHAN_MAX_NUM);
+	if (!channum || channum > CHAN_MAX_NUM) {
+		dev_err(&pdev->dev, "invalid number of channels: %d\n",
+			channum);
 		return -EINVAL;
 	}
 

-- 
2.56.0

