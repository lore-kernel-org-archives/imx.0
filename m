Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979486;
	b=XjWGDcBQaTljHqMS2ZA+D65gO6IdRiQNtw7VBQxDOoSgOTMcpcpjIznI1233Tlyd0zZW
	 5kQx5RvYVCna9sgfdfVr2woSchKxaACsILoQ3uT9uad6EMGUmlYlnUOctawbxi0BuCzVe
	 XtXG8dhPb12HTv0lCL0WWX/Bbw2SOvIT08xJE9+lkazpMqhAek8E/deQcpjm/Jqf/6I+d
	 7QdtiN7hoYokAzgFSHl30f6muQFpSpqO4vrvPdTxIxdDt2NkKFe1lD5gOj+HeUWySR+iu
	 EbSJVgxWlIlPMb5GW/6DfCZg9+FSbwoZ286rpEEFEEp2LXfZMPmUrFQWE91BeEwUi6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979486;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=ACBbWjRs090rRLs0mJy4TatQ11PM5ZCv/Gq7hck7rgs=;
	b=igZDjdbyssX42Cd5evrjsfge/+1aeFx6Ohtmu2yNIgG3ep6IQw84HseBVDcxSz8efPrx
	 F4NPJGDFORNO44yOasKAPzJBh9DDHWDvafmQGSGNCOH2KBXobGfVui/v0mszAmXT/+0AL
	 FrEUuPRoA2alLoEd6Xz+lOYK6DCeWPqH43EIN9inL9cXekWVT+b4dAhzHtPobUHBREslN
	 LpnZ+v2bU3ZJpQ24QYe+gO2kXS/wlAgYgBI+FCnwldgieaukCQBbN0bDArpJT9fVgV7/v
	 A+yWJYP4/qKN1ZAP7tmK3LB10kwUPzf1L8Pj6QKeBBNVUjg8oWg2HKtsmSQgltH5cEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=DFXxLYWD;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F7D2606A680
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 08:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F7D2606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=DFXxLYWD
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709551f9a;
	Fri, 11 Dec 2026 16:58:01 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] crypto: mxs-dcp - initialize queues before requesting IRQs
Date: Fri, 11 Dec 2026 16:57:58 +0800
Message-ID: <20261211085759.495219-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26452da8003a1kunmda9654f8ce24b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSxhMVkNLT08eTE9MQkIaSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=DFXxLYWDbcjniu2w6upjmFvr/clx2UuFzQyhEkLopOW3+ArJ2jEcBdsuIlRHSPLXiL+VIpT4fuYI4mqBSvQ8qZOPvzooQT3D2I3L92SYrMt2qmypyWFinHw5Xw0CH4riOUVmRIWGWYSSZztdJuzvN+RqbAEBi5rt2VuP3r9INps=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=ACBbWjRs090rRLs0mJy4TatQ11PM5ZCv/Gq7hck7rgs=;
	h=date:mime-version:subject:message-id:from;

mxs_dcp_probe() calls devm_request_irq() for both interrupt lines before
the per-channel spinlocks and completions are initialized. The lines are
started by request_irq() and mxs_dcp_irq() completes
sdcp->completion[chan] whenever the matching MXS_DCP_STAT bit is set, so
an interrupt pending at probe time runs complete() on a zero-initialized
completion and dereferences a bogus wait list in hardirq context.

The pending status can be left by the bootloader, by kexec, or by a
previous user of the block: the driver resets the block and clears
MXS_DCP_STAT only after it has requested the interrupts.

Initialize the per-channel state before the interrupts are published.

Fixes: 15b59e7c3733f90ff1f7dd66ad77ae1c90bcdff5 ("crypto: mxs - Add Freescale MXS DCP driver")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/crypto/mxs-dcp.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

Tested on v7.3 (KASAN + LOCKDEP) in QEMU. The unmodified driver was built
out-of-tree (its Kconfig symbol depends on ARCH_MXS/ARCH_MXC), bound to a
virtual platform device with two IRQs, and one interrupt was injected in
the window after the first devm_request_irq(). Before the patch the guest
reports "BUG: KASAN: out-of-bounds in complete+0x5f/0xe0" with
mxs_dcp_irq() on the stack (3/3 runs); after the patch the same run
produces no splat and the probe completes. Builds with W=1 and default
options are warning-free.


diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
index 479fdaba8337..db14d7817c0a 100644
--- a/drivers/crypto/mxs-dcp.c
+++ b/drivers/crypto/mxs-dcp.c
@@ -1085,6 +1085,11 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 	if (IS_ERR(sdcp->base))
 		return PTR_ERR(sdcp->base);
 
+	for (i = 0; i < DCP_MAX_CHANS; i++) {
+		spin_lock_init(&sdcp->lock[i]);
+		init_completion(&sdcp->completion[i]);
+		crypto_init_queue(&sdcp->queue[i], 50);
+	}
 
 	ret = devm_request_irq(dev, dcp_vmi_irq, mxs_dcp_irq, 0,
 			       "dcp-vmi-irq", sdcp);
@@ -1142,12 +1147,6 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, sdcp);
 
-	for (i = 0; i < DCP_MAX_CHANS; i++) {
-		spin_lock_init(&sdcp->lock[i]);
-		init_completion(&sdcp->completion[i]);
-		crypto_init_queue(&sdcp->queue[i], 50);
-	}
-
 	/* Create the SHA and AES handler threads. */
 	sdcp->thread[DCP_CHAN_HASH_SHA] = kthread_run(dcp_chan_thread_sha,
 						      NULL, "mxs_dcp_chan/sha");
-- 
2.43.0

