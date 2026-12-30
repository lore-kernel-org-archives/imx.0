Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798643928;
	b=Apv6c6iyTjcUi6DvGVq2/rRM110aDKWxrQl6ZubBiEgk+M3dabqxcLZ7vysVCZ9JFCZz
	 WoQV5vDqdDMBhynAuaI1CmmKb+FwIuyOcp9S9Zfe91vb2cbCUVhOBCpIuCpk5RUfs0H/G
	 g6BovcFAsPCPZthp1EbvzdBoUi5T3S9d1s5LSrrOOpLITov/dNCYHBbr3MxTadpRyHajb
	 prun4M2wosn7dCyWgazxRXuHZJ0E3ote1ZWewghaPfpILZXQLtPMRXx1CSK2lz+fy/xi8
	 DPhqdawq1DDn873TQOZcqiDvj1sOnHSm3t/VPZUuTJh+9mc3HRIIww6dtj/SbxCtwog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643928;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=LLubGACc0pldIH/l5xJNTALAuE2AfAE06xZ+eWimtAo=;
	b=SZF5TSKqdeTC9ltT5eQ4Xx+goFdWI8NZ/QIx/I/fY8LvExnsBhKdoZBtRZ3H6OHrcCYF
	 hghAChqRtnPFY2Q7+PwaISn5UAJWRDy1SQq+eeNCCktT8yYjfaOVfu+5vuh4HBivP4Egh
	 I9aPs5jzwYt+n1No8q7jrV283OfxgBVEiUba9BgbYCZXjlNYVUYCGyOseDtQWNRq2OMRx
	 0Qp4rSem9xCu7DpV7uJcwc4C96x7ITCZeudIFufoUs24b5N6Wt+Y/A1srTmWv6mVYUj0d
	 aFD8kS8cecLXRWnJYfraIwJMv8Ctj8Tv3jGwoj6N17T70P4fS8uIWnO4uN6pHBZISQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=dtOwugtj;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b="S4/r6/24";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.7
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04873606A686
	for <imx@lists.linux.dev>; Wed, 30 Dec 2026 15:18:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04873606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=dtOwugtj;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=S4/r6/24
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1798643927;
	 b=MDWq9jA71rLjSYmNBUy6pQo7Zw1j25gBn6qt/uTfofF0BvRLay2VcrNiSC1TucCrX5BtiYAt6K
	  m7oTKlH6QADqSRnrGrMeWl6FS7izvKp9tCAB+x0F0FmMiUTb4/kXnXf8fnxriycO6o7Snns6TO
	  JjuYkUrfnrXfbO/GN40ODdw4h3OOrgVJz6qome+uRD1roHYO0BvumeE4teFU1h3cdzqsqze5cr
	  4mVjF9qnGkc6zsWUk8kjDJvOIJpGgThr0vNTSZ9cPo0RljcT41rfHVlUYFrj6GIwFEIYp+aagh
	  2RW1FUxHRbWDPBJ0GTi+KB+hwPhkWadTVwvqDBlVJM3eiQ==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1798643927;
	bh=zK9KTrrxNNdTuLXV3Mp3IDzYGwAddWeQDyCAiXKtz44=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=MFz2gB97gFtTunFZ+b/6XbIvXYMfPBJ/HvH09Ti7z2VKFE4JI/PFQEJ25xFEMLwQoAwIpyXT1d
	  8SstUqKwuCpH88SvNTX+BN4uhVSBuQ8BS27Wp4zogy8r56XDUWYWnZpPtT0N4FRUXfJxuwxiZW
	  t5eAGFit2BQsPLl2gGN27jGjGQ0eq9YddkZ0bbwxZJNrmRjUanK8cmDfIIiIhwzcMYfRwY9+fR
	  GPDsTWGzMvo3mgFkotODiUkQANXeKatRVh0De5aLNU4rZ/0uuJLl7wVB7oCaQ9KJRsbiAsxmF6
	  UwtAcjitNFTmh3mErWpra+L31Y8RI2zInOOYM/EHNMbdGQ==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=LLubGACc0pldIH/l5xJNTALAuE2AfAE06xZ+eWimtAo=; b=dtOwugtjVfMX0xqz4Hn0viyDtx
	+lmJ0uPQIP3lZzEkbdQzOURHBEUMqzDtBJe8qx10UsJtMzRebl+91zLg9jEPOe4cBtADNYr8ksL2S
	TBXFGB5+I4O19bBYcv7dSQvlUziGpyRxrvVm/MLOARmSzq28M3/u4QHcGaeF5UU/RtYI=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xivRo-00000002Y6u-2CmV
	for imx@lists.linux.dev;
	Wed, 30 Dec 2026 15:18:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=LLubGACc0pldIH/l5xJNTALAuE2AfAE06xZ+eWimtAo=; b=S4/r6/24UnGg0LwNT3DdXBg6To
	WK417konmujANLDix+cOZQ7XdA4DFT3BqmOfPopmKLrcZEUnhGRX/HGszhcmk/UA7x63o3nvzADyW
	ARgEnmN17hK5/GUomhEmEKAwnYxJ46ODm5ypm80v/SzUBXylApw4h6PPv29G89zPtMZs=;
Received: from [87.15.232.140] (port=64769 helo=[10.0.0.1])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xivRf-00000000IDe-33Hs;
	Wed, 30 Dec 2026 15:18:31 +0000
From: Francesco Valla <francesco@valla.it>
Date: Wed, 30 Dec 2026 16:18:22 +0100
Subject: [PATCH 1/2] mailbox: imx: pass u32 messages by value on generic MU
 channels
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
Message-Id: <20261230-imx-mailbox-byvalue-v1-1-91fa9742d547@valla.it>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=9299; i=francesco@valla.it;
 h=from:subject:message-id; bh=zK9KTrrxNNdTuLXV3Mp3IDzYGwAddWeQDyCAiXKtz44=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNmmCkfD524Nk2F3YhdL2bFYsuf/spbeHyc7lRfN8FM8b
 SKmrenQUcrCIMbFICumyBKy7sa9PXPNv6VtYHwEM4eVCWQIAxenAEwkYzrD/6R3cYuthMMnvwxi
 1tnPGtHYFRgoG/DN4VGyUNJJJ5YH9xgZ3vef/uM+M+xfqsuZ0k6Dz+fWvPYPXu7FJu4uH2VucuY
 REwA=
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
X-SGantispam-id: db6b714c1809175debfcb428be848b0d
X-AntiAbuse: ID - db6b714c1809175debfcb428be848b0d
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xivRo-00000002Y6u-2CmV-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

The generic i.MX Message Unit (MU) channels carry a single 32-bit word,
yet imx_mu_generic_tx() and imx_mu_generic_rx() pass it via a void *
pointer to a u32. When a client uses the mailbox in non-blocking mode,
the pointed-to payload must outlive mbox_send_message(), or a dangling
pointer will be dereferenced. This can currently happen e.g. in the
Amphion VPU driver, which is sending messages using pointers to stack
variables.

Following what is done by the omap-mailbox driver, add helpers to encode
and decode the u32 payload directly in the void * argument, and convert
imx_mu_generic_tx(), imx_mu_generic_rx(), and all their clients
atomically.

The specific (SCU/S4/ELE/V2X) and SECO paths transfer multi-word RPC
structs and remain pointer-based.

Note that on 32-bit platforms, the value 0xFFFFFFFF collides with
MBOX_NO_MSG ((void *)-1) and is rejected with -EINVAL by
mbox_send_message(); this limitation is shared with the omap
implementation.

Fixes: 61cbf1c1fa6d ("media: amphion: implement vpu core communication based on mailbox")
Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/mailbox/imx-mailbox.c             | 18 +++++++++++----
 drivers/media/platform/amphion/vpu_mbox.c |  9 ++++----
 drivers/remoteproc/imx_dsp_rproc.c        | 10 ++++-----
 drivers/remoteproc/imx_rproc.c            |  6 ++---
 include/linux/mailbox/imx-mailbox.h       | 37 +++++++++++++++++++++++++++++++
 5 files changed, 62 insertions(+), 18 deletions(-)

diff --git a/drivers/mailbox/imx-mailbox.c b/drivers/mailbox/imx-mailbox.c
index 683ccea6f2ba..6f612adc0c62 100644
--- a/drivers/mailbox/imx-mailbox.c
+++ b/drivers/mailbox/imx-mailbox.c
@@ -13,6 +13,7 @@
 #include <linux/iopoll.h>
 #include <linux/jiffies.h>
 #include <linux/kernel.h>
+#include <linux/mailbox/imx-mailbox.h>
 #include <linux/mailbox_controller.h>
 #include <linux/module.h>
 #include <linux/of.h>
@@ -249,14 +250,13 @@ static int imx_mu_generic_tx(struct imx_mu_priv *priv,
 			     struct imx_mu_con_priv *cp,
 			     void *data)
 {
-	u32 *arg = data;
 	u32 val;
 	int ret, count;
 
 	ret = 0;
 	switch (cp->type) {
 	case IMX_MU_TYPE_TX:
-		imx_mu_write(priv, *arg, priv->dcfg->xTR + cp->idx * 4);
+		imx_mu_write(priv, imx_mu_from_message(data), priv->dcfg->xTR + cp->idx * 4);
 		imx_mu_xcr_rmw(priv, IMX_MU_TCR, IMX_MU_xCR_TIEn(priv->dcfg->type, cp->idx), 0);
 		break;
 	case IMX_MU_TYPE_TXDB:
@@ -295,7 +295,7 @@ static int imx_mu_generic_rx(struct imx_mu_priv *priv,
 	u32 dat;
 
 	dat = imx_mu_read(priv, priv->dcfg->xRR + (cp->idx) * 4);
-	mbox_chan_received_data(cp->chan, (void *)&dat);
+	mbox_chan_received_data(cp->chan, imx_mu_to_message(dat));
 
 	return 0;
 }
@@ -475,6 +475,16 @@ static int imx_mu_seco_tx(struct imx_mu_priv *priv, struct imx_mu_con_priv *cp,
 	return 0;
 }
 
+static int imx_mu_seco_rx(struct imx_mu_priv *priv, struct imx_mu_con_priv *cp)
+{
+	u32 dat;
+
+	dat = imx_mu_read(priv, priv->dcfg->xRR + (cp->idx) * 4);
+	mbox_chan_received_data(cp->chan, (void *)&dat);
+
+	return 0;
+}
+
 static int imx_mu_seco_rxdb(struct imx_mu_priv *priv, struct imx_mu_con_priv *cp)
 {
 	struct imx_sc_rpc_msg_max msg;
@@ -1094,7 +1104,7 @@ static const struct imx_mu_dcfg imx_mu_cfg_imx8_scu = {
 
 static const struct imx_mu_dcfg imx_mu_cfg_imx8_seco = {
 	.tx	= imx_mu_seco_tx,
-	.rx	= imx_mu_generic_rx,
+	.rx	= imx_mu_seco_rx,
 	.rxdb	= imx_mu_seco_rxdb,
 	.init	= imx_mu_init_seco,
 	.xTR	= 0x0,
diff --git a/drivers/media/platform/amphion/vpu_mbox.c b/drivers/media/platform/amphion/vpu_mbox.c
index b2ac8de6a2d9..52ef361926fc 100644
--- a/drivers/media/platform/amphion/vpu_mbox.c
+++ b/drivers/media/platform/amphion/vpu_mbox.c
@@ -8,6 +8,7 @@
 #include <linux/ioctl.h>
 #include <linux/list.h>
 #include <linux/kernel.h>
+#include <linux/mailbox/imx-mailbox.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include "vpu.h"
@@ -19,7 +20,7 @@ static void vpu_mbox_rx_callback(struct mbox_client *cl, void *msg)
 	struct vpu_mbox *rx = container_of(cl, struct vpu_mbox, cl);
 	struct vpu_core *core = container_of(rx, struct vpu_core, rx);
 
-	vpu_isr(core, *(u32 *)msg);
+	vpu_isr(core, imx_mu_from_message(msg));
 }
 
 static int vpu_mbox_request_channel(struct device *dev, struct vpu_mbox *mbox)
@@ -101,11 +102,11 @@ void vpu_mbox_free(struct vpu_core *core)
 
 void vpu_mbox_send_type(struct vpu_core *core, u32 type)
 {
-	mbox_send_message(core->tx_type.ch, &type);
+	mbox_send_message(core->tx_type.ch, imx_mu_to_message(type));
 }
 
 void vpu_mbox_send_msg(struct vpu_core *core, u32 type, u32 data)
 {
-	mbox_send_message(core->tx_data.ch, &data);
-	mbox_send_message(core->tx_type.ch, &type);
+	mbox_send_message(core->tx_data.ch, imx_mu_to_message(data));
+	mbox_send_message(core->tx_type.ch, imx_mu_to_message(type));
 }
diff --git a/drivers/remoteproc/imx_dsp_rproc.c b/drivers/remoteproc/imx_dsp_rproc.c
index 4d1fcfb57864..af0b55bc492e 100644
--- a/drivers/remoteproc/imx_dsp_rproc.c
+++ b/drivers/remoteproc/imx_dsp_rproc.c
@@ -9,6 +9,7 @@
 #include <linux/firmware/imx/sci.h>
 #include <linux/interrupt.h>
 #include <linux/kernel.h>
+#include <linux/mailbox/imx-mailbox.h>
 #include <linux/mailbox_client.h>
 #include <linux/mfd/syscon.h>
 #include <linux/module.h>
@@ -507,7 +508,7 @@ static void imx_dsp_rproc_rx_tx_callback(struct mbox_client *cl, void *data)
 	struct rproc *rproc = dev_get_drvdata(cl->dev);
 	struct imx_dsp_rproc *priv = rproc->priv;
 	struct device *dev = rproc->dev.parent;
-	u32 message = (u32)(*(u32 *)data);
+	u32 message = imx_mu_from_message(data);
 
 	dev_dbg(dev, "mbox msg: 0x%x\n", message);
 
@@ -735,7 +736,6 @@ static void imx_dsp_rproc_kick(struct rproc *rproc, int vqid)
 	struct imx_dsp_rproc *priv = rproc->priv;
 	struct device *dev = rproc->dev.parent;
 	int err;
-	__u32 mmsg;
 
 	if (!priv->tx_ch) {
 		dev_err(dev, "No initialized mbox tx channel\n");
@@ -746,9 +746,7 @@ static void imx_dsp_rproc_kick(struct rproc *rproc, int vqid)
 	 * Send the index of the triggered virtqueue as the mu payload.
 	 * Let remote processor know which virtqueue is used.
 	 */
-	mmsg = vqid;
-
-	err = mbox_send_message(priv->tx_ch, (void *)&mmsg);
+	err = mbox_send_message(priv->tx_ch, imx_mu_to_message(vqid));
 	if (err < 0)
 		dev_err(dev, "%s: failed (%d, err:%d)\n", __func__, vqid, err);
 }
@@ -1174,7 +1172,7 @@ static int imx_dsp_suspend(struct device *dev)
 	reinit_completion(&priv->pm_comp);
 
 	/* Tell DSP that suspend is happening */
-	ret = mbox_send_message(priv->tx_ch, (void *)&mmsg);
+	ret = mbox_send_message(priv->tx_ch, imx_mu_to_message(mmsg));
 	if (ret < 0) {
 		dev_err(dev, "PM mbox_send_message failed: %d\n", ret);
 		return ret;
diff --git a/drivers/remoteproc/imx_rproc.c b/drivers/remoteproc/imx_rproc.c
index 099e0ad6d7b4..6668390826ee 100644
--- a/drivers/remoteproc/imx_rproc.c
+++ b/drivers/remoteproc/imx_rproc.c
@@ -11,6 +11,7 @@
 #include <linux/firmware/imx/sm.h>
 #include <linux/interrupt.h>
 #include <linux/kernel.h>
+#include <linux/mailbox/imx-mailbox.h>
 #include <linux/mailbox_client.h>
 #include <linux/mfd/syscon.h>
 #include <linux/module.h>
@@ -715,7 +716,6 @@ static void imx_rproc_kick(struct rproc *rproc, int vqid)
 {
 	struct imx_rproc *priv = rproc->priv;
 	int err;
-	__u32 mmsg;
 
 	if (!priv->tx_ch) {
 		dev_err(priv->dev, "No initialized mbox tx channel\n");
@@ -726,9 +726,7 @@ static void imx_rproc_kick(struct rproc *rproc, int vqid)
 	 * Send the index of the triggered virtqueue as the mu payload.
 	 * Let remote processor know which virtqueue is used.
 	 */
-	mmsg = vqid << 16;
-
-	err = mbox_send_message(priv->tx_ch, (void *)&mmsg);
+	err = mbox_send_message(priv->tx_ch, imx_mu_to_message(vqid << 16));
 	if (err < 0)
 		dev_err(priv->dev, "%s: failed (%d, err:%d)\n",
 			__func__, vqid, err);
diff --git a/include/linux/mailbox/imx-mailbox.h b/include/linux/mailbox/imx-mailbox.h
new file mode 100644
index 000000000000..c136ac6b53a3
--- /dev/null
+++ b/include/linux/mailbox/imx-mailbox.h
@@ -0,0 +1,37 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Helpers for passing 32-bit messages by value through the generic i.MX MU
+ * mailbox channels.
+ */
+
+#ifndef __LINUX_MAILBOX_IMX_MAILBOX_H
+#define __LINUX_MAILBOX_IMX_MAILBOX_H
+
+#include <linux/types.h>
+
+/**
+ * imx_mu_to_message - encode a 32-bit payload for mbox_send_message()
+ * @data: 32-bit message value to transmit
+ *
+ * NOTE: On 32-bit platforms, the value 0xFFFFFFFF collides with MBOX_NO_MSG
+ * ((void *)-1) and will be rejected with -EINVAL by mbox_send_message().
+ *
+ * Return: @data encoded as a void * pointer for the generic i.MX MU channel.
+ */
+static inline void *imx_mu_to_message(u32 data)
+{
+	return (void *)(uintptr_t)data;
+}
+
+/**
+ * imx_mu_from_message - decode a 32-bit payload from a mailbox callback
+ * @data: void * message pointer passed by the generic i.MX MU channel
+ *
+ * Return: The decoded 32-bit message value.
+ */
+static inline u32 imx_mu_from_message(void *data)
+{
+	return (u32)(uintptr_t)data;
+}
+
+#endif /* __LINUX_MAILBOX_IMX_MAILBOX_H */

-- 
2.98.0

