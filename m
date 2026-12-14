Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236980;
	b=lIzkqnjMgWIVjhoWY1ausgs+bFEzg/t9wqDu0Wu8GiUNh0XGCAMrQQcu8NbK6ZiztACh
	 mahD0XL3yAMQV5gKVshzj9W2gEY199kUS5j828IoO+WAjybk6WsF8z35q0/S7IfUBX/1W
	 RZ7T02KAdvo/fXAfZK60KqPhyMJ8yFK3LGA6NKatsRd544aWRhAucOELJzglx5xUGH0Dq
	 0SsJAAynBQpqM1T9bhtfWoaF06C7OPm8r3T6w2hAv3ShIMeyYf0JeID5MB0oPsNM1Dj6Z
	 0qvKyXPXUki7I38Luqg3PlZZ3Isv3S6q7NVydPYYpdRb0NmQfHzQ0iRRFu9cmPcGvPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236980;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Y8BtHnxrv5D/Ah4LIcb+heaurlx2zIwTnaWrWJYq+2U=;
	b=PCmlEYbfS8NpCpSavrEPnnLI8qbMvWW2Fx+qp+sAmDD+bzH0F0CKDxblf4X62oZYWbHe
	 0eoYJ0G+pbOUQ7CUwBKjATYPGrfZDkhugnQ5oiDu6dy33sF75VDwGFRoW6Zi6rCbGcDhA
	 jl94UWO/eRx0m6eNduTj9+8Z7Hhdrn5RvIIXRYpWyG7zD/r2YHjGmjGlv1AOyBBN9p3fA
	 0bmqX2h6HrAc4MDHCOYxdzmihWvYu+KlnLLJhKNGVhB7Vcdf9698NuUPlRgGTqDoYTuYF
	 2J8yp/4GIgbqHG6xMaIAOJmYS8AKOZyZxiWKVR0Z8oGsvCIiLdbKY7s+d3Eb3Y4wEBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=NvIQj72R;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42AE0606A696
	for <imx@lists.linux.dev>; Mon, 14 Dec 2026 08:29:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42AE0606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=NvIQj72R
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70d389d97;
	Mon, 14 Dec 2026 16:29:36 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>,
	linux-i3c@lists.infradead.org
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	imx@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] i3c: master: svc: initialize locks before requesting the IRQ
Date: Mon, 14 Dec 2026 16:29:36 +0800
Message-ID: <20261214082936.2497467-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa273abeb6703a1kunm4f4ec4db1902cf
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSk0eVkIdTUpISk5KSBlPT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=NvIQj72R8dEAEQVFhNSF2kACdzKzxXRseb/ojMP9HzVHEe/Mwt/MaX8t8m7lShaC0WlRBFXqrtIfcDbTP2OOCUncT7B5w6rwmuWvl4LQ7f/k8K4SlaWzsINmWOAYoZS+RYaW8NarqH6KWXziJSmoQSbPFqXG3UXq7xR/H2V+iIY=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=Y8BtHnxrv5D/Ah4LIcb+heaurlx2zIwTnaWrWJYq+2U=;
	h=date:mime-version:subject:message-id:from;

svc_i3c_master_probe() requests the controller interrupt before it
initializes master->xferqueue.lock and the IBI slot bookkeeping.  A
leftover SLVSTART interrupt from the bootloader, or an IBI from a slave,
delivered in that window reaches svc_i3c_master_ibi_isr(), which locks
the zeroed xferqueue spinlock (the IBI bookkeeping is initialized later
as well).

Initialize the queue, locks and IBI slots before devm_request_irq().

Fixes: dd3c52846d59 ("i3c: master: svc: Add Silvaco I3C master driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Compile-tested on v7.3 (c03c1a14507d) with the default and W=1
configurations: no new warnings.  The patch applies cleanly to
v7.4-rc6 (292ac9b693fa).  Not runtime-tested: reaching the interrupt
window needs a Silvaco I3C controller described in a device tree, which
this x86 test environment does not have.

 drivers/i3c/master/svc-i3c-master.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/i3c/master/svc-i3c-master.c b/drivers/i3c/master/svc-i3c-master.c
index e700392f0801..659332bf7d39 100644
--- a/drivers/i3c/master/svc-i3c-master.c
+++ b/drivers/i3c/master/svc-i3c-master.c
@@ -2043,11 +2043,6 @@ static int svc_i3c_master_probe(struct platform_device *pdev)
 
 	mutex_init(&master->lock);
 
-	ret = devm_request_irq(dev, master->irq, svc_i3c_master_irq_handler,
-			       IRQF_NO_SUSPEND, "svc-i3c-irq", master);
-	if (ret)
-		goto err_disable_clks;
-
 	master->free_slots = GENMASK(SVC_I3C_MAX_DEVS - 1, 0);
 
 	spin_lock_init(&master->xferqueue.lock);
@@ -2063,6 +2058,11 @@ static int svc_i3c_master_probe(struct platform_device *pdev)
 		goto err_disable_clks;
 	}
 
+	ret = devm_request_irq(dev, master->irq, svc_i3c_master_irq_handler,
+			       IRQF_NO_SUSPEND, "svc-i3c-irq", master);
+	if (ret)
+		goto err_disable_clks;
+
 	platform_set_drvdata(pdev, master);
 
 	pm_runtime_set_autosuspend_delay(&pdev->dev, SVC_I3C_PM_TIMEOUT_MS);
-- 
2.43.0

