Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980148;
	b=sQ/2mcr8v6zpO76isFhWSHcDJRRBJDPIYAl8JOti7HVFV3dP/PGGYq9fEaMpwgPlmn23
	 1Xbb8PpRfkytC4Krd2fhgtHviuvT1eQyvvejR/03cdhquR39l6ldT0ZH9okDCcgidm2iL
	 17HrdeEMVUMN9EfSylY/SLLuAL/IkI5gEYWHGqo7N00dEvxhonQ+RXqoeVTW3JVzYlDzc
	 GMCX6KjbmNhKlB6BcDmnF+GfWo/H9jql8WWE6om99dUw/pT8T47PD0vaeM+cAQweRtX/F
	 YZnOfYfxenkdHKxxBQD/eZ/cMOet6TTT9sRtpC8UTp54gHC3WPuZW9erXO2OySY2S1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980148;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=85R76d1WvrKqrQvMqeVRodLzcDrJcLRM3p/0oPdic9I=;
	b=D9a3jWDocecBgtei+j+sy1nHmmc0juAFf0HztjUw+IJdyWhS52OdJ0eL3znlyJunJ0Gi
	 5Jb9jJz8DqAJv58mkC+K7VrtZY8PFbrwAHAxAL6x8FV+JUhqmg5kDNBTqw9utkzPB6U+t
	 D4uJve/HxNNw9WcOVjBwlnIGujqh+8gYdn7zQTExh/NfRuLEfR3VZe46ZnsS1J41Fcorl
	 GCDt19gWtMFwtffrDJGOkUryShin7ArS6rr4F+fNMQrew9xkZp+ddB2AN0+HPQBGoBx+s
	 4PKZEFsK/2GgxlR18sftQZImr/CufLsxyeyLDmlBZ2weztkjiD46qR+i5RGP2tMOhMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=dyw3g2YB;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A234606A327
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 09:09:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A234606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=dyw3g2YB
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7095dab75;
	Fri, 11 Dec 2026 17:09:03 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-media@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: imx-pxp: free the IRQ before releasing m2m_dev
Date: Fri, 11 Dec 2026 17:09:02 +0800
Message-Id: <20261211090902.2074639-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa2645cf58c03a1kunmfcab6bf2ceeda
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQxhIVh5MHkMZGRhPGU1MTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVKS0hKT0
	hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=dyw3g2YBD0AamEnE/Vp6iAnu32oBTs+isWVfpN0gcq3Tcg0R/S7iJ6mGnjPFqhaZIqS0IQiB3fJRcIpWJABN4h0Osa9x1QmkT1td8Q0eZGX/PW0Khak87qSy20jVK9UXpu3WDS8Y6agICi1ixjGaZ7ndZezFol7dnRjUeaLQ9uY=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=85R76d1WvrKqrQvMqeVRodLzcDrJcLRM3p/0oPdic9I=;
	h=date:mime-version:subject:message-id:from;

pxp_remove() frees dev->m2m_dev with v4l2_m2m_release() while the
interrupt handler registered by pxp_probe() is still installed.  Probe
requests the IRQ with devm_request_irq() before the clock and the m2m
device are set up, so the action is only removed by devres_release_all()
after pxp_remove() returns; the remove path never calls devm_free_irq().
An interrupt delivered in that window enters pxp_irq_handler(), which
calls pxp_job_finish() and then v4l2_m2m_get_curr_priv(); the latter takes
job_spinlock in the m2m_dev that v4l2_m2m_release() has already freed.
The window is short in normal operation, which is why it has not been
seen without widening it in the test environment.

On 7.4-rc6 (292ac9b693fa) and on current mainline (07aa4b02beee) with the
unmodified imx-pxp module, unbinding the driver while an interrupt is
pending gives the KASAN report below: slab-use-after-free in
_raw_spin_lock_irqsave(), reading the lockdep map inside job_spinlock of
the m2m_dev that v4l2_m2m_init() allocated in pxp_probe() and
v4l2_m2m_release() freed in pxp_remove().  An excerpt is included below
the --- line.

Free the interrupt before the object it uses: call devm_free_irq() in
pxp_remove() before clk_disable_unprepare() and v4l2_m2m_release(), and
add the same call to the probe error path at err_clk.  devm_free_irq()
matches the same device, irq and dev_id that devm_request_irq() installed,
and free_irq() waits for a running handler to finish, so pxp_irq_handler()
cannot run or be delivered after it returns.  It also drops the devres
entry, so the later devres_release_all() does not free the IRQ a second
time.  The change is one call in each path and takes no lock that the
driver holds at this point.

Fixes: 51abcf7fdb70 ("media: imx-pxp: add i.MX Pixel Pipeline driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on 7.4.0-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y) with the
unmodified imx-pxp module and a stub platform device that supplies MMIO, a
fake virq, a fake OF node and a fake clock; only the test environment was
modified.  The remove() window was widened with a kretprobe in the test
environment only; the driver source and the module under test were not
changed.  Unbinding the driver produces the report below in 3 of 3 boots
without this patch.  With the patch applied the same unbind gives no KASAN
report and no warning in 2 of 2 boots, while the window was still widened
and the fake interrupt was still injected.  A reproducer is available
privately on request.

[   10.885267] kprobe_widen: [1] widening window after v4l2_m2m_release() by 2000 ms on CPU 0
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

 drivers/media/platform/nxp/imx-pxp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/platform/nxp/imx-pxp.c b/drivers/media/platform/nxp/imx-pxp.c
index abad39d74..9d03311f1 100644
--- a/drivers/media/platform/nxp/imx-pxp.c
+++ b/drivers/media/platform/nxp/imx-pxp.c
@@ -1891,6 +1891,7 @@ static int pxp_probe(struct platform_device *pdev)
 err_v4l2:
 	v4l2_device_unregister(&dev->v4l2_dev);
 err_clk:
+	devm_free_irq(&pdev->dev, platform_get_irq(pdev, 0), dev);
 	clk_disable_unprepare(dev->clk);
 
 	return ret;
@@ -1903,6 +1904,7 @@ static void pxp_remove(struct platform_device *pdev)
 	pxp_write(dev, HW_PXP_CTRL_SET, BM_PXP_CTRL_CLKGATE);
 	pxp_write(dev, HW_PXP_CTRL_SET, BM_PXP_CTRL_SFTRST);
 
+	devm_free_irq(&pdev->dev, platform_get_irq(pdev, 0), dev);
 	clk_disable_unprepare(dev->clk);
 
 	v4l2_info(&dev->v4l2_dev, "Removing " MEM2MEM_NAME);
-- 
2.34.1
