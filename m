Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290177;
	b=IZuUQUuQnTAVnw8216JoyfsoJj/g2j+wo0mX8xND8QKZwrH4I90Km1vh0EmWf+iYZnGp
	 G5zr2kedpFo+jOODAUMB/QB9a7hS4fMVvUjHNBp6YRROgV2U5G1ih0JrOpq8ITZW3DEiP
	 iOXAB7/AohVIALfX+zPy5kG8KXqnsqXIhXK+FYqV5LDZBBn/ydAzljkhdduhmidvBoPfm
	 YyR/8HvTFkXIo7QME6wkPm8mUxG+SjLu3pnnLe1tppqI21oGGZC5pqfYB0KJWovJbCvCX
	 WtaPWX+M6y2aiLqJytXVYXhCVtmaNGBeC0ltZ9qRYYVx/VzU+kA8aPjgCF+UjhyhwFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290177;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=1XToIcWJYJo/lWdisgbh8tNjzvY9E9InggcwiQTgEF0=;
	b=aIJGaDjJGzVuUt3E16EX6vB0zUcHjBU6NJu/8reriQGCj1JtUlAbaYFiKMuKyCxpmr1w
	 yA93HmUZ7QUPgP9i2+5c5p3d7fBjvCyo7uO7jRdRHo9+e4YceG44Td3jP7Mg2l+89chv2
	 zAGTEH/2ZdQUPrWHOxbj0Fkz8JFwlurKPHwTKSJXfs4pqy25+jB9fdZqqFuudVqSm06n6
	 yGzvixJMQ8f9We0Sm5ciVnHg+eKhwaAqe64+7g1Q08GXksrHxbYrKBuxT5FW0ko8YHjow
	 xn5VkjTtxKyYZuchjZLDaWvRoxVpzSu2GncT9bJd9ao4zPOGf2X1KhgsQWBUAhVk8mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UkzyA1OV;
	arc=none smtp.remote-ip=91.218.175.95
Received: from mta0.migadu.com (out-95.mta0.migadu.com [91.218.175.95])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D82606A686
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 09:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D82606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UkzyA1OV
X-Envelope-To: imx@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=OBhG3rKSYkfDJ62r960/cDnDYiasyBVzjU+vcAgwL8k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290175; v=1; x=1796894975;
 b=UkzyA1OVSJcuvETeemCx4JudHZf+BNBsVj3qhB0cdGE2odDF7G1P5uU6C7Ztsrx1xQ9JYa4K
 X1+zUze1hf5Kw4CQQmJQHpC417LDOzAKXHl+2lJDAlhvU3H57l4LE7sZR+SnfxrVaHPhoX8AZrG
 d4OBmA/9VaqMc6HkKRQ1HbRs=
X-Envelope-To: imx@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id e1203e1a8a8ae6a2;
	Thu, 03 Dec 2026 09:29:35 +0000
X-Mizu-Trace-ID: e1203e1a8a8ae6a2
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Date: Thu, 03 Dec 2026 17:29:13 +0800
Subject: [PATCH v2 1/8] irqchip/imx-intmux: Don't create parent mappings
 while counting channels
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
Message-Id: <20261203-imx-intmux-v2-1-a6db1eed3b5f@nxp.com>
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

platform_irq_count() resolves every parent interrupt while counting the
channels. Resolving an interrupt creates a Linux IRQ mapping as a side
effect, so a probe failure before or during channel setup leaves
mappings behind for channels that were counted but never reached.

Count the interrupt entries with of_irq_count(), which does not create
mappings, and resolve each parent lazily with of_irq_get() in the channel
loop. of_irq_count() cannot return -EPROBE_DEFER, but of_irq_get() still
does when the parent interrupt domain is unavailable, so probe deferral
is preserved.

Fixes: 2fbb13961e74 ("irqchip: Add NXP INTMUX interrupt multiplexer support")
Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 drivers/irqchip/irq-imx-intmux.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/irqchip/irq-imx-intmux.c b/drivers/irqchip/irq-imx-intmux.c
index 73926dec52ab..7552a3d0c369 100644
--- a/drivers/irqchip/irq-imx-intmux.c
+++ b/drivers/irqchip/irq-imx-intmux.c
@@ -204,10 +204,8 @@ static int imx_intmux_probe(struct platform_device *pdev)
 	int channum;
 	int i, ret;
 
-	channum = platform_irq_count(pdev);
-	if (channum == -EPROBE_DEFER) {
-		return -EPROBE_DEFER;
-	} else if (channum > CHAN_MAX_NUM) {
+	channum = of_irq_count(np);
+	if (channum > CHAN_MAX_NUM) {
 		dev_err(&pdev->dev, "supports up to %d multiplex channels\n",
 			CHAN_MAX_NUM);
 		return -EINVAL;
@@ -244,10 +242,12 @@ static int imx_intmux_probe(struct platform_device *pdev)
 	for (i = 0; i < channum; i++) {
 		data->irqchip_data[i].chanidx = i;
 
-		data->irqchip_data[i].irq = irq_of_parse_and_map(np, i);
+		data->irqchip_data[i].irq = of_irq_get(np, i);
 		if (data->irqchip_data[i].irq <= 0) {
-			ret = -EINVAL;
-			dev_err(&pdev->dev, "failed to get irq\n");
+			ret = data->irqchip_data[i].irq;
+			if (!ret)
+				ret = -EINVAL;
+			dev_err_probe(&pdev->dev, ret, "failed to get irq\n");
 			goto out;
 		}
 

-- 
2.56.0

