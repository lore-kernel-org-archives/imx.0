Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065487;
	b=x/d0Wk1BUEXZn/AnmzOesAO6GvOyrVXo08K28pYSYLnIG0lhnDqSN8pLmuGvn1PTCzRf
	 5vqVTuhuEx57AgxRdTUFAa2F7FkWvu84Z+XhM9eFmXuJw/9WdqGVuAoacBBNv6tYWz0KK
	 WnmHsV+Wa43P8vezSVWtJjnECja0fclXLYq8bHUuPMkqf/tXZ95z5YmB65524qvBony1V
	 nlz0meKBoDzgZopfiTVRe85qLtdBaHJd69gd69WoUQcU/eNqp2Z5Pm0TnQ6ZwW77NAxzY
	 ErgT5RXYXDEnwIC3UMUL6Qmfh7jqEEESJmF6l/QVkCFwJvlhAP+AYK/XUYp9PF4D2Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065487;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=/Rxcea55LEnp9NF37wuOLdVuMz2SSSkzHAz1f9ntY/w=;
	b=fvOnFNiLcVGBRQAkRm0940TA2edL6o7ixz/yndwz84w4jMUAgYhMigrtYeCMByC8OIE2
	 QnsAYxWGAg0yJS6Hcz2Fzf/YYSYuWvJjwVxMseXLLklzVuP5HQFLM1x4kqIOEXu3uIRwE
	 EYQWCAmzfdTw9jbyYK3EQoH2xyBA8bz8bDzLUosu17BqhQCJnClFT8Gh/xAm7CYrDUbdG
	 gRybkO1wrJeHlt5gvXavwQgGzKluzVT5BXGHunZaOm0mi/akoGgKCvTT2Aq1TEoxKy7Re
	 by6pkMO0pfs+AR+Yhl34hlg8GuNDtBlIaFjitzfSmMYbCIeM3RaM1XdWBDMugNUPt2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=YQ4vcVSi;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87521606A31A
	for <imx@lists.linux.dev>; Sat, 12 Dec 2026 08:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87521606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=YQ4vcVSi
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad23ebc;
	Sat, 12 Dec 2026 16:51:20 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-media@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: [PATCH v2] media: imx-pxp: manage the m2m device lifetime with devres
Date: Sat, 12 Dec 2026 16:49:59 +0800
Message-Id: <20261212084959.2721190-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <667fe7ade76b609f2c32d9ae7c60094fc528bb90.camel@pengutronix.de>
References: <667fe7ade76b609f2c32d9ae7c60094fc528bb90.camel@pengutronix.de>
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
X-HM-Tid: 0aa269731add03a1kunm02de282010f3ef
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGhgeVktPHUIdSEpJGk0fSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=YQ4vcVSi/NEUamLDpp32fA0uWywSu88TtRlUhN6kSN+0LLqdoFPVy5NooQchc7kfDWWIn4EA55FjNyRqZ2FMaiiT/W0RtK6MOs4gtfnl23IU2c8XfVy4MwclCl3QUOJTz0sO9CyB6Xv5wAHJWU5p1e6Hw93hCJwFQ3e6q8hszMY=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=/Rxcea55LEnp9NF37wuOLdVuMz2SSSkzHAz1f9ntY/w=;
	h=date:mime-version:subject:message-id:from;

pxp_remove() releases dev->m2m_dev with v4l2_m2m_release() while the
interrupt handler registered by pxp_probe() is still installed.  Probe
requests the IRQ with devm_request_irq() before the clock and the m2m
device are set up, so the action is only removed by devres_release_all()
after pxp_remove() returns; the remove path never calls devm_free_irq().
An interrupt delivered in that window enters pxp_irq_handler(), which
calls pxp_job_finish() and then v4l2_m2m_get_curr_priv(); the latter takes
job_spinlock in the m2m_dev that v4l2_m2m_release() has already freed.

Manage the m2m device lifetime with devres instead of adding an explicit
free_irq(): call v4l2_m2m_init() before devm_request_irq() and register
v4l2_m2m_release() with devm_add_action_or_reset().  devres actions run in
reverse order, so the IRQ action registered afterwards is released first
and the m2m device is released only after the interrupt handler has been
removed.  The explicit v4l2_m2m_release() calls in pxp_remove() and in the
probe rollback path are dropped; devm_add_action_or_reset() also releases
the m2m device if probe fails after it has been created.

Fixes: 51abcf7fdb70 ("media: imx-pxp: add i.MX Pixel Pipeline driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Changes in v2:
- Manage the m2m device lifetime with devres as suggested: v4l2_m2m_init()
  is called before devm_request_irq() and v4l2_m2m_release() is registered
  with devm_add_action_or_reset(), instead of calling devm_free_irq() from
  pxp_remove() and the probe error paths.
- Drop the explicit v4l2_m2m_release() calls; devres releases the m2m
  device after the IRQ action.

On the single-core question: this is not about the device raising a new
interrupt after the reset.  The IRQ stays enabled while pxp_remove() runs
and is not masked before v4l2_m2m_release(); a previously latched
interrupt can be delivered in process context at any instruction
boundary, including between v4l2_m2m_release() and the
devres_release_all() call that removes the action.  The test injects an
interrupt into exactly that window to make the ordering deterministic; on
real hardware it would be a late delivery of an already-pending
interrupt rather than a new one.

Test notes:
- QEMU, Linux 7.4.0-rc6, CONFIG_KASAN=y and CONFIG_DEBUG_SHIRQ=y; the
  imx-pxp driver is unmodified, a stub platform device supplies MMIO, a
  fake virq, a fake OF node and a fake clock.
- The removal window is widened with a kretprobe in the test environment
  only, and a fake interrupt is injected after v4l2_m2m_release() returns
  and before devres_release_all().
- Without the patch the same unbind gives the report below in 3 of 3
  boots.  With this version the window is still widened and the interrupt
  is still injected in 1 of 1 run, but no KASAN report and no warning
  appears; probe and unbind complete normally.
- A reproducer is available privately on request.

[   10.885363] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
[   10.885385] Read of size 1 at addr ffff88800c2ae230 by task sh/93
[   10.885450]  <IRQ>
[   10.885697]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
[   10.885742]  pxp_irq_handler+0xdc/0x2f0 [imx_pxp]
[   10.885959]  </IRQ>
[   10.886694] Allocated by task 81:
[   10.886748]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
[   10.886790]  pxp_probe+0x55e/0x7d0 [imx_pxp]
[   10.886989] Freed by task 93:
[   10.887040]  kfree+0x31f/0x500
[   10.887051]  pxp_remove+0xda/0xf0 [imx_pxp]
[   10.887163]  which belongs to the cache kmalloc-1k of size 1024
[   10.887172]  freed 1024-byte region [ffff88800c2ae000, ffff88800c2ae400)

 drivers/media/platform/nxp/imx-pxp.c |   27 +++++++++++++++------------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/drivers/media/platform/nxp/imx-pxp.c b/drivers/media/platform/nxp/imx-pxp.c
index abad39d74..ffa8a8db9 100644
--- a/drivers/media/platform/nxp/imx-pxp.c
+++ b/drivers/media/platform/nxp/imx-pxp.c
@@ -1768,6 +1768,11 @@ static int pxp_soft_reset(struct pxp_dev *dev)
 	return 0;
 }
 
+static void pxp_m2m_release_action(void *data)
+{
+	v4l2_m2m_release(data);
+}
+
 static int pxp_probe(struct platform_device *pdev)
 {
 	struct pxp_dev *dev;
@@ -1805,6 +1810,16 @@ static int pxp_probe(struct platform_device *pdev)
 
 	spin_lock_init(&dev->irqlock);
 
+	dev->m2m_dev = v4l2_m2m_init(&m2m_ops);
+	if (IS_ERR(dev->m2m_dev))
+		return dev_err_probe(&pdev->dev, PTR_ERR(dev->m2m_dev),
+				     "Failed to init mem2mem device\n");
+
+	ret = devm_add_action_or_reset(&pdev->dev, pxp_m2m_release_action,
+				       dev->m2m_dev);
+	if (ret)
+		return ret;
+
 	ret = devm_request_irq(&pdev->dev, irq, pxp_irq_handler, 0,
 			       dev_name(&pdev->dev), dev);
 	if (ret < 0) {
@@ -1845,17 +1860,10 @@ static int pxp_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, dev);
 
-	dev->m2m_dev = v4l2_m2m_init(&m2m_ops);
-	if (IS_ERR(dev->m2m_dev)) {
-		v4l2_err(&dev->v4l2_dev, "Failed to init mem2mem device\n");
-		ret = PTR_ERR(dev->m2m_dev);
-		goto err_v4l2;
-	}
-
 	ret = video_register_device(vfd, VFL_TYPE_VIDEO, 0);
 	if (ret) {
 		v4l2_err(&dev->v4l2_dev, "Failed to register video device\n");
-		goto err_m2m;
+		goto err_v4l2;
 	}
 
 #ifdef CONFIG_MEDIA_CONTROLLER
@@ -1886,8 +1894,6 @@ static int pxp_probe(struct platform_device *pdev)
 err_vfd:
 	video_unregister_device(vfd);
 #endif
-err_m2m:
-	v4l2_m2m_release(dev->m2m_dev);
 err_v4l2:
 	v4l2_device_unregister(&dev->v4l2_dev);
 err_clk:
@@ -1912,7 +1918,6 @@ static void pxp_remove(struct platform_device *pdev)
 	v4l2_m2m_unregister_media_controller(dev->m2m_dev);
 #endif
 	video_unregister_device(&dev->vfd);
-	v4l2_m2m_release(dev->m2m_dev);
 	v4l2_device_unregister(&dev->v4l2_dev);
 }
 
-- 
2.34.1
