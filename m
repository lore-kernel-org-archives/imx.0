Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798643930;
	b=AIWAFPn4vnwF4T/cXbxZ+6+NW55S8PWXK9a6RO5Su6E7yzZnEaE/MtGi8owl1WEeaOjy
	 osCbj5Ub8ThdJmC7clPg3/6xXJfiryYn8lWQtNrAv8QAdE8yNTmCc+KPqvd4eDKuM22nx
	 hzTbGhqeJDXcUfGgCHh6fql2W0/g26dBvW7bZ1/6fgN6a9RsqHaD4yWYNl7R1HV6AYDEr
	 T6Pf6bFnTVwNioqp+bRuxEuUzm+BPgKdEPF7rKEllXntbEvXzg4spsmRvQOX2xUZG6v52
	 TT3b9UZo7r2vyijVu3tHee6/fz++qIqnEgA7a33gPvvKWjagQ14Yp20Lha97Crdlw+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643930;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=baRuereTQhdZ1v886zqwmzIV1ClGiHZnaQUVuu5L+xY=;
	b=afLyecJfr7AQa+XnnPIufWQqhcVX9LNFBHyWVqJeJWw2ubLKArc5xoGevWqlQxX27Rw3
	 G1CiOVjxArvWBZQCoAO3hPmlaOigwJwc3ZHoRRHLx3EDBzrXl2woBDvN5bfwTrENGjgnp
	 tY4S7EiFVTQ9PNhaZMwNfu4nSy6ZAt9+hDdzJdqQf2Hr+jroTOAQH5lEPbaeku6Dqh/GI
	 nq4yLUmYq09TnW6+8ERL158By+TbGc2bR+B4LZjmbH/hBO915QjDsPpN1GV3wyy4cCPgA
	 Yrkhd34W42kNoN1HbdPMPluSm655Njqj42IVzijpTGwYC639nUFxpcKC+o71VYLsDfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=WSdEltmp;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=cg04W8gP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.10
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E7C606A695
	for <imx@lists.linux.dev>; Wed, 30 Dec 2026 15:18:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42E7C606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=WSdEltmp;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=cg04W8gP
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1798643929;
	 b=q6Cqhqq+vVkaq/pXf7KAktVW4vbouo3NW21yWTDl1anlt0cimgDju38oZ09ySQ9FS8VsilsHCv
	  77xo8Ex0B6dx3S+8QMs+/QD6qQLISAAiaOuYwX4oj/u/eaUACUk32qvH6m0S0JTXt0opiBUW9J
	  uO0mML8sa85U+QMGNO817mfrUjvT6XadBgi9FbDWafMfPJUQMSRCGbwC//IJKPaFTP2NoDVdG2
	  H5Om+wNPEwmwcD7NgVKMUot6Te0vifFQnvr7Lkl5K1JYFF0CWbgxsVUQ58WfqbLOD9Q3Igbstw
	  fnAWU6qFY6FGANcn4EBM0uHFbJza+IIghgta3YW/oNsrhA==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1798643929;
	bh=XK9LMia7Gcy0EW2vysBN1n/KVOXglp5czNQ7cbDjNDo=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=PS6x2JdABKow+opZWONTVqnz1pwWxJ6pgGYmdxO4aJSnP0JRdoFKea/kH3EPP1wQxRi0pQBpjH
	  LQY4mq1mr3ob/4J8AzggmU/D3B0zS9rFeoYJmYF9Go3y7zr7SDwyVSLhWolVwQobKwvbmFzx3M
	  ENN5DhYiQRyVMWGDgupGRwa3p5XTXqr+Dy1Gua/rWGu/2oEUWE6xXEAnFjjTwYi5QZxvpmE3ZG
	  BDX2haWErC4rnXADYH4z+AuN4aCcWR3x4HrbMksHxNuy4kqQfdYON0Vg86Mss3PQcn0pCpdSb0
	  KIT/LRhSLV7yOJGr+GjSiDAp6lKRqUq3FI/4X4BLVBHn9Q==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=baRuereTQhdZ1v886zqwmzIV1ClGiHZnaQUVuu5L+xY=; b=WSdEltmp2d9Pa1H6lTQOnZTllU
	f0bcsbGVEKxSFQxiCkNIxlDtR5TYT2QnE3b9p/60eItYgmNkFrRHf1N9QbKrLYCeJdPlEMkLt6/HA
	Ffu1oQElYFi3VwNvGW/jD+RqDZesqUscbyhfanpIwsTxOGpBqBDbDOT/3RbjBN/GSwq8=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-dx93.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xivRp-00000002KWo-2e9U
	for imx@lists.linux.dev;
	Wed, 30 Dec 2026 15:18:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=baRuereTQhdZ1v886zqwmzIV1ClGiHZnaQUVuu5L+xY=; b=cg04W8gPTDYc/1jRwdfTIbm08i
	XhQThkXVZPTo4PpZf17IsDSM+1tU8PvuNZj/lYcwJaXN89zw4AmZQqcbWHeMJrvEHstvaq7ZM19ox
	30yEf9GsFfRvvemO8/P+UCuRS8ez6CbeH+AqZTW11bQm3m7orYaujYiyVaMKLv4Nlgu4=;
Received: from [87.15.232.140] (port=64769 helo=[10.0.0.1])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xivRg-00000000IDe-2H79;
	Wed, 30 Dec 2026 15:18:32 +0000
From: Francesco Valla <francesco@valla.it>
Date: Wed, 30 Dec 2026 16:18:23 +0100
Subject: [PATCH 2/2] remoteproc: imx_rproc: always use non-blocking
 mailboxes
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
Message-Id: <20261230-imx-mailbox-byvalue-v1-2-91fa9742d547@valla.it>
References: <20261230-imx-mailbox-byvalue-v1-0-91fa9742d547@valla.it>
In-Reply-To: <20261230-imx-mailbox-byvalue-v1-0-91fa9742d547@valla.it>
To: Jassi Brar <jassisinghbrar@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Ming Qian <ming.qian@nxp.com>, 
 Zhou Peng <eagle.zhou@nxp.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Shijie Qin <shijie.qin@nxp.com>, Hans Verkuil <hverkuil@kernel.org>, 
 Andrew Davis <afd@ti.com>, Beleswar Padhi <b-padhi@ti.com>
Cc: Peter van der Perk <peter.vanderperk@nxp.com>, 
 linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org, 
 linux-remoteproc@vger.kernel.org, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6154; i=francesco@valla.it;
 h=from:subject:message-id; bh=XK9LMia7Gcy0EW2vysBN1n/KVOXglp5czNQ7cbDjNDo=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNmmCsdk+nSz5JaEOCxz3iuqfme/guCM6i+3L+5aK8697
 tOZpqXLO0pZGMS4GGTFFFlC1t24t2eu+be0DYyPYOawMoEMYeDiFICJNGUyMhz0vmX31fJW/FFT
 5ai5Bo8WPpzidWctC7/KbrWPs++zCFQx/I/K3qQzQ+tDXkZFj3+5XuTPidM+tLNs1XW+JVqRuPX
 4FS4A
X-Developer-Key: i=francesco@valla.it; a=openpgp;
 fpr=CC70CBC9AA13257C6CCED8669601767CA07CA0EA
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - esm19.siteground.biz
X-AntiAbuse: Original Domain - lists.linux.dev
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - valla.it
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-SGantispam-id: 6a05fc24837719fba21a635ee7c7a082
X-AntiAbuse: ID - 6a05fc24837719fba21a635ee7c7a082
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xivRp-00000002KWo-2e9U-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

Blocking mailboxes may lead to sleep during the kick operation. This is
fine for current usecases, but prevents introducing support for some
virtio devices (e.g.: virtio-can) that kick their virtqueues with
spinlock(s) held.

Align with the behavior of all the other remoteproc drivers that use a
mailbox to perform the kick (i.e.: omap, st, stm32, ti_k3_*, xlnx_r5)
and move to a non-blocking mailbox here as well.

As a side effect of this modification, the close-reopen action performed
on the mailbox for the i.MX7ULP during restart and shutdown can now be
dropped, since the mailbox is now always non-blocking.

Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/remoteproc/imx_rproc.c | 64 +++++++++++-------------------------------
 drivers/remoteproc/imx_rproc.h |  1 -
 2 files changed, 17 insertions(+), 48 deletions(-)

diff --git a/drivers/remoteproc/imx_rproc.c b/drivers/remoteproc/imx_rproc.c
index 6668390826ee..d00dcdc850d2 100644
--- a/drivers/remoteproc/imx_rproc.c
+++ b/drivers/remoteproc/imx_rproc.c
@@ -21,7 +21,6 @@
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
-#include <linux/reboot.h>
 #include <linux/regmap.h>
 #include <linux/remoteproc.h>
 #include <linux/scmi_imx_protocol.h>
@@ -97,7 +96,7 @@ struct imx_rproc_mem {
 /* Linux has permission to handle the Logical Machine of remote cores */
 #define IMX_RPROC_FLAGS_SM_LMM_CTRL	BIT(0)
 
-static int imx_rproc_xtr_mbox_init(struct rproc *rproc, bool tx_block);
+static int imx_rproc_xtr_mbox_init(struct rproc *rproc);
 static void imx_rproc_free_mbox(void *data);
 
 /* Forward declarations for platform operations */
@@ -442,7 +441,7 @@ static int imx_rproc_start(struct rproc *rproc)
 	struct device *dev = priv->dev;
 	int ret;
 
-	ret = imx_rproc_xtr_mbox_init(rproc, true);
+	ret = imx_rproc_xtr_mbox_init(rproc);
 	if (ret)
 		return ret;
 
@@ -728,13 +727,21 @@ static void imx_rproc_kick(struct rproc *rproc, int vqid)
 	 */
 	err = mbox_send_message(priv->tx_ch, imx_mu_to_message(vqid << 16));
 	if (err < 0)
-		dev_err(priv->dev, "%s: failed (%d, err:%d)\n",
-			__func__, vqid, err);
+		dev_err_ratelimited(priv->dev,
+				    "failed to send kick for vqid %d: %d\n",
+				    vqid, err);
+}
+
+static void imx_rproc_kick_tx_done(struct mbox_client *cl, void *msg, int ret)
+{
+	if (ret)
+		dev_err_ratelimited(cl->dev, "failed to kick vqid %u: %d\n",
+				    imx_mu_from_message(msg) >> 16, ret);
 }
 
 static int imx_rproc_attach(struct rproc *rproc)
 {
-	return imx_rproc_xtr_mbox_init(rproc, true);
+	return imx_rproc_xtr_mbox_init(rproc);
 }
 
 static int imx_rproc_scu_api_detach(struct rproc *rproc)
@@ -895,7 +902,7 @@ static void imx_rproc_rx_callback(struct mbox_client *cl, void *msg)
 	idr_for_each(&rproc->notifyids, imx_rproc_notified_idr_cb, rproc);
 }
 
-static int imx_rproc_xtr_mbox_init(struct rproc *rproc, bool tx_block)
+static int imx_rproc_xtr_mbox_init(struct rproc *rproc)
 {
 	struct imx_rproc *priv = rproc->priv;
 	struct device *dev = priv->dev;
@@ -918,10 +925,10 @@ static int imx_rproc_xtr_mbox_init(struct rproc *rproc, bool tx_block)
 
 	cl = &priv->cl;
 	cl->dev = dev;
-	cl->tx_block = tx_block;
-	cl->tx_tout = 100;
+	cl->tx_block = false;
 	cl->knows_txdone = false;
 	cl->rx_callback = imx_rproc_rx_callback;
+	cl->tx_done = imx_rproc_kick_tx_done;
 
 	priv->tx_ch = mbox_request_channel_byname(cl, "tx");
 	if (IS_ERR(priv->tx_ch))
@@ -1247,22 +1254,6 @@ static int imx_rproc_detect_mode(struct imx_rproc *priv)
 	return priv->ops->detect_mode(priv->rproc);
 }
 
-static int imx_rproc_sys_off_handler(struct sys_off_data *data)
-{
-	struct rproc *rproc = data->cb_data;
-	int ret;
-
-	imx_rproc_free_mbox(rproc);
-
-	ret = imx_rproc_xtr_mbox_init(rproc, false);
-	if (ret) {
-		dev_err(&rproc->dev, "Failed to request non-blocking mbox\n");
-		return NOTIFY_BAD;
-	}
-
-	return NOTIFY_DONE;
-}
-
 static int imx_rproc_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -1291,7 +1282,7 @@ static int imx_rproc_probe(struct platform_device *pdev)
 
 	dev_set_drvdata(dev, rproc);
 
-	ret = imx_rproc_xtr_mbox_init(rproc, true);
+	ret = imx_rproc_xtr_mbox_init(rproc);
 	if (ret)
 		return ret;
 
@@ -1321,26 +1312,6 @@ static int imx_rproc_probe(struct platform_device *pdev)
 	if (rproc->state != RPROC_DETACHED)
 		rproc->auto_boot = of_property_read_bool(np, "fsl,auto-boot");
 
-	if (dcfg->flags & IMX_RPROC_NEED_SYSTEM_OFF) {
-		/*
-		 * setup mailbox to non-blocking mode in
-		 * [SYS_OFF_MODE_POWER_OFF_PREPARE, SYS_OFF_MODE_RESTART_PREPARE]
-		 * phase before invoking [SYS_OFF_MODE_POWER_OFF, SYS_OFF_MODE_RESTART]
-		 * atomic chain, see kernel/reboot.c.
-		 */
-		ret = devm_register_sys_off_handler(dev, SYS_OFF_MODE_POWER_OFF_PREPARE,
-						    SYS_OFF_PRIO_DEFAULT,
-						    imx_rproc_sys_off_handler, rproc);
-		if (ret)
-			return dev_err_probe(dev, ret, "register power off handler failure\n");
-
-		ret = devm_register_sys_off_handler(dev, SYS_OFF_MODE_RESTART_PREPARE,
-						    SYS_OFF_PRIO_DEFAULT,
-						    imx_rproc_sys_off_handler, rproc);
-		if (ret)
-			return dev_err_probe(dev, ret, "register restart handler failure\n");
-	}
-
 	pm_runtime_enable(dev);
 	ret = pm_runtime_resume_and_get(dev);
 	if (ret)
@@ -1453,7 +1424,6 @@ static const struct imx_rproc_dcfg imx_rproc_cfg_imx8ulp = {
 static const struct imx_rproc_dcfg imx_rproc_cfg_imx7ulp = {
 	.att		= imx_rproc_att_imx7ulp,
 	.att_size	= ARRAY_SIZE(imx_rproc_att_imx7ulp),
-	.flags		= IMX_RPROC_NEED_SYSTEM_OFF,
 };
 
 static const struct imx_rproc_dcfg imx_rproc_cfg_imx7d = {
diff --git a/drivers/remoteproc/imx_rproc.h b/drivers/remoteproc/imx_rproc.h
index 0d7d48352a10..9a1400d0d081 100644
--- a/drivers/remoteproc/imx_rproc.h
+++ b/drivers/remoteproc/imx_rproc.h
@@ -16,7 +16,6 @@ struct imx_rproc_att {
 };
 
 /* dcfg flags */
-#define IMX_RPROC_NEED_SYSTEM_OFF	BIT(0)
 #define IMX_RPROC_NEED_CLKS		BIT(1)
 
 struct imx_rproc_plat_ops {

-- 
2.98.0

