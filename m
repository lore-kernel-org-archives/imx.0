Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774164;
	b=Qtj5gQYt24fF58P4trlQyBn/pmE12/5QHfjm/v1cUq+kZlt3+NHkWS+5l90HdUwDvPsO
	 flelNvSszO8ly62Qi0L8ArKenFfQvaITMmEKPcJClTRK+LBbRDJzH9hxmhVUQbCHtS/kr
	 01oFR540btdZczq7UvVl9zk3l303adjw9F+DiK8eUSt6nu/mABRWvd0jwfAR22998LhMI
	 fOVascPWavFaMWTOMsPSmja0RKIMZpFxROlRRPejEKWGSOoNGvih4bq2+j9UVeRnlS0Qb
	 lwuqXcqx9td/E5ltbYBQPO+DrpxbAzZLLrt+IjCoKclHhxAKf+L+IrVJeYT0Z0Cn8Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774164;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=ZPOnazBGM1moM5qRP0vWuGhs/8S0X0zCPKG/mrja5/4=;
	b=uOoeYPWAY9u9fxRlngcb6NNnYnXjDL0yVDRgAl/ezEjf9HeMcPMOpD+KRGXyl4OnI2ER
	 IiXUXJRN17swN2pTkOfsGinKAXv+tHFY3A6Dalitma7qxzXM1FCs9YA/NOTYRiW/dJDlq
	 Sb07VYflARt/bcTW+4k3YXyPz8tTf/3yLsOCAY0Dk2Zmp+nbcaev3VHge2MHRYO3kel4m
	 WJpWrQ9ehwDGIxcHLsHaq3k2IqlWuXYMm7Ep/xNNFNc1gkowt4EdUBiceAa0MLZXk8gHt
	 Dj4qqeMdYZKakr0vVc3nKJqbBK0ERUrxAykE8rd9fOksb9ql8+O9C4JUWzgfMAskszA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=UTw6dAam;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D480B606A33E
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 13:42:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D480B606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=UTw6dAam
Received: from PC-202605011814.localdomain (unknown [222.191.246.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71925bbe4;
	Sun, 20 Dec 2026 21:42:40 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Vinod Koul <vkoul@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Frank Li <Frank.Li@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Lucas Stach <l.stach@pengutronix.de>,
	Robin Gong <yibin.gong@nxp.com>,
	dmaengine@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: imx-sdma: Protect sdmac->terminated with vc.lock
Date: Sun, 20 Dec 2026 22:42:40 +0900
Message-Id: <20261220134240.4173463-1-runyu.xiao@seu.edu.cn>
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
X-HM-Tid: 0aa293b0b21803a1kunmb588bb82b4d85
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGUsYVk1KGEgaTBgfS09IQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkJKVUlPTVVJT0lZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=UTw6dAam5prl1i+WaPTl9y9vTdIyo1d+tdtdwqYiYXAhYQCbnewH3ayK418LOWA1GuVT/0rq1eheu5Ergzn3Ekiz0R3v9MRrUMzqopB1+pounr69TNLSrEitcRXZuHgIFGITEenL+RR3CL4mGSgMnW1W3rxReALzIAf/DI/CqO8=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=ZPOnazBGM1moM5qRP0vWuGhs/8S0X0zCPKG/mrja5/4=;
	h=date:mime-version:subject:message-id:from;

sdma_terminate_all() holds sdmac->vc.lock while splicing descriptors
into the persistent sdmac->terminated list and scheduling
terminate_worker. However, sdma_channel_terminate_work() passes
&sdmac->terminated directly to vchan_dma_desc_free_list() without
holding sdmac->vc.lock. If another sdma_terminate_all() runs
concurrently while the worker is freeing descriptors, both paths mutate
sdmac->terminated simultaneously and can corrupt the list.

Splice sdmac->terminated onto a local list under sdmac->vc.lock before
freeing the descriptors outside the lock.

This issue was found by a static analysis tool and validated by manual
code inspection (not reproduced at runtime; no i.MX SDMA hardware was
available). An LLM assisted with this patch.

Compile-tested only (ARCH=arm64 defconfig W=1 build of
drivers/dma/imx-sdma.o with Clang 21.1.8, zero warnings).

Fixes: 4e2b10be1f4f ("dmaengine: imx-sdma: add terminated list for freed descriptor in worker")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 drivers/dma/imx-sdma.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/imx-sdma.c b/drivers/dma/imx-sdma.c
index 749f1fe779075..304a2a484bc16 100644
--- a/drivers/dma/imx-sdma.c
+++ b/drivers/dma/imx-sdma.c
@@ -1187,6 +1187,9 @@ static void sdma_channel_terminate_work(struct work_struct *work)
 {
 	struct sdma_channel *sdmac = container_of(work, struct sdma_channel,
 						  terminate_worker);
+	unsigned long flags;
+	LIST_HEAD(head);
+
 	/*
 	 * According to NXP R&D team a delay of one BD SDMA cost time
 	 * (maximum is 1ms) should be added after disable of the channel
@@ -1195,7 +1198,11 @@ static void sdma_channel_terminate_work(struct work_struct *work)
 	 */
 	usleep_range(1000, 2000);
 
-	vchan_dma_desc_free_list(&sdmac->vc, &sdmac->terminated);
+	spin_lock_irqsave(&sdmac->vc.lock, flags);
+	list_splice_tail_init(&sdmac->terminated, &head);
+	spin_unlock_irqrestore(&sdmac->vc.lock, flags);
+
+	vchan_dma_desc_free_list(&sdmac->vc, &head);
 }
 
 static int sdma_terminate_all(struct dma_chan *chan)
-- 
2.34.1

