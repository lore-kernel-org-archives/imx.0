Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065186;
	b=aqI20LjxhMXPF7PowCJ1+hotvHkgf6m8EOZSXIBsF5Jto+3Qb2OlEJTAu5skjSuAX+kn
	 tT1WJKR36HLxgnruE917jFSUswFjroVM3pF+wMvBORalGHnj3+rl19g1tlMIKbSpGZVHQ
	 vPVHdxRdfUy5cuSvU6zV8LtySC5YGuq+Q3vNJRJLUug4m18c7WsvxOI/97K1iXuKgGEH0
	 eKeUcrQu10VpXZHYgf23g2sr+U9DZwY3oCTaG9DFlrT6WsPUP5pLqG6t5qYQ8mRXKg1iR
	 twj3hQFb6P7AdVKMRkebu9MPkipFVQ+axyhnkgOd1dNt1KiGQ1ygKttAmNA9zgWEnJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065186;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=lCmv01/iZYPuJa5q12IVAHs2h8ULFkl6/0R9M68xRao=;
	b=gEJCLL9mXeD0sUs2V0+POG9xnEq5CJ2EORcgwfEd8IdESQRDsEVSISTZ+JuvSmOrXBA+
	 +Ky2ifYV4x3Zb/hhZ4H4fQxus31ndA2WAGqr2r5j2dIg2yvhS3/3DMktMOPhT6WyhP4R4
	 DGNhl5njR3b3xPU0ousSiG9Wxt5iScHjKOSLqN+c7f4gSQz+48A0O0sDpQfgCDeW/NaDp
	 wWZhz6vYmZsVYO8jZlXYRnKhmJQEp7WZjvwKKsZcIqK3zG/r6LZcxXF6wPEuNjkNgRNIF
	 GSBz8+0BMtuDnY+8ch+8UeqKrmjkBru4szX19qZe5w+sJ24cttQN7bsCuTB7lic3WYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=eBzeWomz;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4687A606A31A
	for <imx@lists.linux.dev>; Sat, 12 Dec 2026 08:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4687A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=eBzeWomz
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad15cf3;
	Sat, 12 Dec 2026 16:46:19 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Mirela Rabulea <mirela.rabulea@nxp.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Hao Jiang <haojiang@stu.pku.edu.cn>,
	imx@lists.linux.dev,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: [PATCH v2] media: imx-jpeg: disable the IRQ before freeing the slot data
Date: Sat, 12 Dec 2026 16:45:57 +0800
Message-Id: <20261212084557.2719366-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <axwN7lMS5LpxJk0d@SMW015318>
References: <axwN7lMS5LpxJk0d@SMW015318>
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
X-HM-Tid: 0aa2696e80ab03a1kunmec9b648f10efd7
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTRpNVkMdTU0fHkhPQx9DQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=eBzeWomzKNWJp3rT1U/ki1VsNTN+Igte7keOU6SdoyoEPh3wB1NZaU3abPuPKhRIv4q5n6MjuV57DzJ7bVCndc9zdY8ji/GcqSj1gVDKg6EPbdttCtWJXFl0nY70mpHYWSXD0q0ztz84oChzv1CtmNUkUPzbr2/3EjITpK168N0=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=lCmv01/iZYPuJa5q12IVAHs2h8ULFkl6/0R9M68xRao=;
	h=date:mime-version:subject:message-id:from;

mxc_jpeg_remove() frees the slot data with mxc_jpeg_free_slot_data()
while the interrupt handler registered by mxc_jpeg_probe() is still
installed.  Probe requests the IRQ with devm_request_irq(), so the action
is only removed by devres_release_all() after mxc_jpeg_remove() returns.
An interrupt delivered in that window enters mxc_jpeg_dec_irq(), which
calls v4l2_m2m_get_curr_priv() and takes job_spinlock in the m2m_dev that
v4l2_m2m_release() has already freed.

Disable the IRQ at the beginning of mxc_jpeg_remove(), before
mxc_jpeg_free_slot_data().  disable_irq() prevents mxc_jpeg_dec_irq()
from being invoked and waits for a handler that is already running, so
the slot data can no longer be accessed by the handler.  The IRQ stays
owned by devm_request_irq() and is released later by
devres_release_all(), so no explicit free_irq() is needed.

Fixes: 2db16c6ed72c ("media: imx-jpeg: Add V4L2 driver for i.MX8 JPEG Encoder/Decoder")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Changes in v2:
- Disable the IRQ before freeing the slot data instead of calling
  devm_free_irq() from mxc_jpeg_remove(), as suggested.
- Keep the IRQ owned by devm_request_irq(); it is released by devres.

On the hardware question: the report was produced with the remove window
widened in the test environment, so this is a cheap ordering guarantee
rather than a behaviour change.  A devm version of
video_unregister_device() and the other teardown helpers would make this
kind of driver simpler; that is V4L2 core work and is out of scope for
this patch.

Test notes:
- QEMU, Linux 7.4.0-rc6, CONFIG_KASAN=y and CONFIG_DEBUG_SHIRQ=y; the
  mxc-jpeg driver is unmodified, a stub platform device supplies MMIO, a
  fake virq and a fake OF node.
- The removal window is widened with a kretprobe in the test environment
  only, and four fake interrupts are injected into it.
- Without the patch the same unbind gives the report below in 3 of 3
  boots.  With this version the window is still widened and the four
  interrupts are still injected in 1 of 1 run, but no KASAN report and no
  warning appears; the interrupts are discarded because the IRQ is
  disabled.  Probe and unbind complete normally.
- A reproducer is available privately on request.

[   11.191454] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
[   11.191474] Read of size 1 at addr ffff88800bd7f230 by task reproducer/83
[   11.191497] CPU: 1 UID: 0 PID: 83 Comm: reproducer Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
[   11.191530] Call Trace:
[   11.191536]  <IRQ>
[   11.191713]  _raw_spin_lock_irqsave+0x3b/0x60
[   11.191770]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
[   11.191815]  mxc_jpeg_dec_irq+0x6e/0x5f0 [mxc_jpeg_encdec]
[   11.192024]  </IRQ>
[   11.192444] Allocated by task 82:
[   11.192498]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
[   11.192540]  mxc_jpeg_probe+0x57c/0xb40 [mxc_jpeg_encdec]
[   11.192801] Freed by task 95:
[   11.192852]  kfree+0x31f/0x500
[   11.192863]  mxc_jpeg_remove+0x53/0x70 [mxc_jpeg_encdec]
[   11.192975]  which belongs to the cache kmalloc-1k of size 1024
[   11.192985]  freed 1024-byte region [ffff88800bd7f000, ffff88800bd7f400)

 drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c |   5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c b/drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c
index 6054cd595..da65abf89 100644
--- a/drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c
+++ b/drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c
@@ -3141,6 +3141,11 @@ static const struct dev_pm_ops	mxc_jpeg_pm_ops = {
 static void mxc_jpeg_remove(struct platform_device *pdev)
 {
 	struct mxc_jpeg_dev *jpeg = platform_get_drvdata(pdev);
+	int irq;
+
+	irq = platform_get_irq(pdev, 0);
+	if (irq > 0)
+		disable_irq(irq);
 
 	mxc_jpeg_free_slot_data(jpeg);
 
-- 
2.34.1
