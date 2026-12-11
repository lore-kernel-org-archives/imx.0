Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980736;
	b=qvY8sRzOjhoOVHnE/hen8314pVyEcSUxacSiJvUWJDi0jc+MGInyq2izT1zMgZRBaPNP
	 cmzhrjhyyQGq80zLlplwpAmo+cYaros9+Q7Pfv71cYro3rECjUoQxV1S7o+56yw+L4IgM
	 7nTCTErjptEuq7PacO/NWgFrf6DYo7wVOOqAUZ20XOd/iLfkLMGahdqoM7Xm4j1XvNACa
	 vkCKkwkLpXkGgK4L/9XF0RXKLdivKJDRUaAUbkxV4yZ/+B4cf9xzRH+OfU5J17aeq4an1
	 Xd1HFrAOtEjuyXruqO1Skx9+iNo01qUb4l5nbydZGYfNRaVFxNzMS/ln0H2cAw4tTYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980736;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=bFsJEWGAWhDRpTg5OcodYn4+J7Ojsh650kYgGfUGFrs=;
	b=Z6lh6VGo/YiEujNsMl+7+4NtMbKypxC237VOZmg+0AVGzcEU4L6eCcLx14FW+a6orrg+
	 o/zw+IEcbXY9OuZGSJuSKBgp4jcAVMyMAMJExfUEhPU4AAJWY6uBQZ/bLvLD+loIgkgZ3
	 sj94tr4y3q5/0M4SsOVrXUT3y+ccAzzPzJbb6UAs+hf+amOnd9sVyPxgxisuAIfQgwYMk
	 R1z2f8PJVlE6qRUF7+TZxcLmuHDcfv2IVn4ItPWAchQEON9cq/qj8wUTNDbsxzTOXPp9m
	 nmcfVDwiD5CEYq936OTaRw3boqFfkR39OfvbP9H/PNyL82/8MFeU0Klpstb8TD/6KwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=A2zxx2J9;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE411606A31D
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 09:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE411606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=A2zxx2J9
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70964c94e;
	Fri, 11 Dec 2026 17:18:52 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: linux-watchdog@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	imx@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] watchdog: imx2_wdt: set the drvdata before requesting the IRQ
Date: Fri, 11 Dec 2026 17:18:50 +0800
Message-ID: <20261211091851.556369-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26465f32b03a1kunm7cc272accf845
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQ05OVksdT0tOQktNQh9IQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=A2zxx2J9cs4inMQFL/PmxIdJh0voh4G5YdMOi41emz5tgO4P14B3iDD+RXV8WBh8M+EXNf0gP0JKMWrErRCJkrS3sn6ImnNNdIu8pNCsmwuLFve3+NNzkGaYwyT6znvzB4VMl+FzC3wL8w/el/Li/9Xjigo5qgjlXN/ifVkC4rI=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=bFsJEWGAWhDRpTg5OcodYn4+J7Ojsh650kYgGfUGFrs=;
	h=date:mime-version:subject:message-id:from;

imx2_wdt_probe() requests the pretimeout interrupt and only later calls
watchdog_set_drvdata(wdog, wdev).  The handler starts with
wdev = watchdog_get_drvdata(wdog) and immediately dereferences
wdev->regmap, so an interrupt delivered in between uses a NULL wdev.

The WDOG cannot be stopped by software once the bootloader has started
it, and the driver does not mask or clear WICR before request_irq(), so
a pending pretimeout interrupt is delivered as soon as the IRQ is
enabled.

Set the drvdata right after wdev->data is read and before
platform_get_irq()/devm_request_irq(); drop the later assignment.

The crash seen when a pending interrupt is delivered during the window:

 BUG: KASAN: null-ptr-deref in imx2_wdt_isr+0x2a/0x70 [imx2_wdt]
 Read of size 8 at addr 0000000000000008 by task insmod/80
 Call Trace:
  <IRQ>
  imx2_wdt_isr+0x2a/0x70 [imx2_wdt]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_simple_irq+0xdf/0x100
  resend_irqs+0xac/0xe0
  tasklet_action_common+0x187/0x200
  </IRQ>

Fixes: 39487f6688a5 ("watchdog: imx2_wdt: add pretimeout function support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/watchdog/imx2_wdt.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

Tested on Linux 7.3.0 (x86_64, KASAN + LOCKDEP).  That kernel is
built without CONFIG_WATCHDOG_CORE, so a small module provides the
three missing watchdog core symbols; the driver itself is unmodified.
A platform stub with a fake MMIO page and a virtual IRQ plus
kprobe_widen on devm_request_threaded_irq was used.  Before the patch
three runs crashed with KASAN null-ptr-deref in imx2_wdt_isr (address
0x8, wdev->regmap); with the patch the same run executed the handler
399 times inside the window and completed the probe with no splat.
Compile-tested before and after with W=1 and default options, no new
warnings; checkpatch --strict clean.

diff --git a/drivers/watchdog/imx2_wdt.c b/drivers/watchdog/imx2_wdt.c
index 4240732b2c34..58e82ae028ef 100644
--- a/drivers/watchdog/imx2_wdt.c
+++ b/drivers/watchdog/imx2_wdt.c
@@ -305,6 +305,8 @@ static int __init imx2_wdt_probe(struct platform_device *pdev)
 
 	wdev->data = of_device_get_match_data(dev);
 
+	watchdog_set_drvdata(wdog, wdev);
+
 	ret = platform_get_irq(pdev, 0);
 	if (ret > 0)
 		if (!devm_request_irq(dev, ret, imx2_wdt_isr, 0,
@@ -341,7 +343,6 @@ static int __init imx2_wdt_probe(struct platform_device *pdev)
 	 */
 	wdev->no_ping = !of_device_is_compatible(dev->of_node, "fsl,imx7d-wdt");
 	platform_set_drvdata(pdev, wdog);
-	watchdog_set_drvdata(wdog, wdev);
 	watchdog_set_nowayout(wdog, nowayout);
 	watchdog_set_restart_priority(wdog, 128);
 	watchdog_init_timeout(wdog, timeout, dev);
-- 
2.43.0

