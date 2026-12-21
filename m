Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863423;
	b=ICZPFgp0Jmgsym5coFrvqSLpqJhMQENVK61dg/kGoSrR8ptRwFensLyDznvmS/tFY9Ri
	 WSOy5C1v2uVaBsAOfgN82YmkTBbTrmybIV6XEYcBeZyKiNPPLmrvjuSpBl8GBfZyS/xzV
	 Gj7cZPLnt2SHQ9VBH4Z6uWFFCpb/NM1gPmawCEb0/bMdHtfkeq10eng73hahSGGiLmSiA
	 aANIrdDiulYPQEPLGLBXtGH5MEJz2uzLvQl8VjksLFDjtCH75SfWYMqwaJyxQ2nE3PRlG
	 aoOIkIhZV9h9wdCr0ixOlFLXyzXi4bvAv/72r2tpOR9624C5JiPkikh15IHlSZ8ZPhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863423;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=KFnESf1YBqSKZs0CDN1p0VKcX50WuJGmG9Nw9ewUo3M=;
	b=Xbg5KLHCjx0fhLhLpLpvs3SFiu2Rs2r8BuhjYeMkCXuEGNzl9U8Zo1tHuYhKWXbGq2ex
	 3fK0aDnHnSU+tY62cALW2u1Ie8gZ+07Y1fTJjBmWtia8YGZhM0AhyQytIFP9Q7Vu0qri6
	 oGF2+f7O8Jlh0LZyMn0KQC8aFN3gLKAdeYcz5hQ+P5qLRODEk4LrXTaax++Vi5aV05ZT3
	 sGtXdb/pAd+MOk7P/EjUEL2Mr3HCToTHTCRBTj2PYqNpqntL61XHD2z4lRNmdhJZs2ge1
	 zdW21y/DdgBqJCkskdf4P3coDYkFaeZpVlRQFZZ0nmV5wdSQ7dG6LuwKvwgUHUDNDxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=r8ODsM9Y;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDCB5606A31A
	for <imx@lists.linux.dev>; Mon, 21 Dec 2026 14:30:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDCB5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=r8ODsM9Y
Received: from localhost.localdomain (unknown [113.81.84.235])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71b54b00b;
	Mon, 21 Dec 2026 22:30:17 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH v3] firmware: imx: scu: validate hdr->size in imx_scu_rx_callback()
Date: Mon, 21 Dec 2026 22:30:17 +0800
Message-ID: <20261221143017.40278-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-HM-Tid: 0aa29902a81103a1kunmfd95f9ffffdb9
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHUseVkpNHkIYGh9ISRhJQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSkhVQ0pVQ09VSUhOWVdZFhoPEhUdFFlBWU9LSFVKS0lCTU
	hKVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=r8ODsM9YHLv22FcqfMRJVX1GFGiLSIDWWoFwkI/54FI7gXwSYSg6AvEdkjQ5GJIGLDrzdHftGoQx7r3+QaqgSYCXG2eEZkmPH4IujSLgUEmnGLAict7Bf44fHvPERUiZnp2UqMFQAlSrgI3JBq65qDSvqsseo/UKxcPQVE7PUas=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=KFnESf1YBqSKZs0CDN1p0VKcX50WuJGmG9Nw9ewUo3M=;
	h=date:mime-version:subject:message-id:from;

While imx_scu_ipc_write() checks that outbound hdr.size does not exceed
IMX_SC_RPC_MAX_MSG (8 words), imx_scu_rx_callback() trusts the 8-bit
hdr->size returned by the SCU firmware in fast_ipc mode and copies
hdr->size 32-bit words directly into the caller buffer without bounds
checking. Because imx_mu_specific_rx() permits messages up to
sizeof(struct imx_sc_rpc_msg_max) / 4 (31 words) and in-tree callers of
imx_scu_call_rpc() pass stack-allocated structs of 2 to 4 words, an
oversized SCU response can overflow the caller stack buffer, while
hdr->size == 0 still overwrites word 0 and signals completion.

In non-fast_ipc mode, rx_size > 4 only logs a warning before writing out
of bounds, rx_size == 0 stalls until MAX_RX_TIMEOUT, and tracking words
with a simple counter instead of per-channel indices can complete
prematurely or desynchronize across RPCs. In addition, storing the
caller stack pointer in sc_ipc->msg without synchronization exposes it
to late RX callbacks after a timeout.

Pass the caller buffer capacity determined via __struct_size() into
__imx_scu_call_rpc() (keeping the exported imx_scu_call_rpc() function
symbol for binary compatibility) and stage incoming responses in an
internal sc_ipc->rx_buf[] bounded by sc_ipc->max_rx_size before copying
into the caller buffer. In non-fast_ipc mode, track received channels
with a bitmask (sc_ipc->rx_mask) and drain up to SCU_MU_RX_CHAN_NUM
words on oversized headers before completing with -EPROTO so trailing
channel IRQs do not spill into the next RPC. Synchronize RX state and
completion handoff with sc_ipc->rx_lock using guard() and
scoped_guard().

Fixes: edbee095fafb ("firmware: imx: add SCU firmware driver support")
Fixes: f25a066d1a07 ("firmware: imx-scu: Support one TX and one RX")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/firmware/imx/imx-scu.c   | 174 +++++++++++++++++++++++--------
 include/linux/firmware/imx/ipc.h |  10 ++
 2 files changed, 143 insertions(+), 41 deletions(-)

diff --git a/drivers/firmware/imx/imx-scu.c b/drivers/firmware/imx/imx-scu.c
index d879565dc..553b0d621 100644
--- a/drivers/firmware/imx/imx-scu.c
+++ b/drivers/firmware/imx/imx-scu.c
@@ -7,6 +7,8 @@
  *
  */
 
+#include <linux/bits.h>
+#include <linux/cleanup.h>
 #include <linux/err.h>
 #include <linux/firmware/imx/ipc.h>
 #include <linux/firmware/imx/sci.h>
@@ -14,13 +16,17 @@
 #include <linux/irq.h>
 #include <linux/kernel.h>
 #include <linux/mailbox_client.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/of.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
+#include <linux/spinlock.h>
+#include <linux/string.h>
 
 #define SCU_MU_CHAN_NUM		8
+#define SCU_MU_RX_CHAN_NUM	(SCU_MU_CHAN_NUM / 2)
 #define MAX_RX_TIMEOUT		(msecs_to_jiffies(3000))
 
 struct imx_sc_chan {
@@ -37,13 +43,17 @@ struct imx_sc_ipc {
 	struct imx_sc_chan chans[SCU_MU_CHAN_NUM];
 	struct device *dev;
 	struct mutex lock;
+	/* protects rx_buf, max_rx_size, rx_size, rx_mask, rx_err, and done */
+	spinlock_t rx_lock;
 	struct completion done;
 	bool fast_ipc;
 
 	/* temporarily store the SCU msg */
-	u32 *msg;
+	u32 rx_buf[IMX_SC_RPC_MAX_MSG];
+	u8 max_rx_size;
 	u8 rx_size;
-	u8 count;
+	u8 rx_mask;
+	int rx_err;
 };
 
 /*
@@ -130,44 +140,84 @@ static void imx_scu_rx_callback(struct mbox_client *c, void *msg)
 	struct imx_sc_ipc *sc_ipc = sc_chan->sc_ipc;
 	struct imx_sc_rpc_msg *hdr;
 	u32 *data = msg;
+	u8 expected;
 	int i;
 
-	if (!sc_ipc->msg) {
+	guard(spinlock_irqsave)(&sc_ipc->rx_lock);
+
+	if (!sc_ipc->max_rx_size) {
 		dev_warn(sc_ipc->dev, "unexpected rx idx %d 0x%08x, ignore!\n",
-				sc_chan->idx, *data);
+			 sc_chan->idx, *data);
 		return;
 	}
 
 	if (sc_ipc->fast_ipc) {
 		hdr = msg;
 		sc_ipc->rx_size = hdr->size;
-		sc_ipc->msg[0] = *data++;
+		if (!sc_ipc->rx_size || sc_ipc->rx_size > sc_ipc->max_rx_size) {
+			dev_warn(sc_ipc->dev, "Invalid rx size %u (max %u)\n",
+				 sc_ipc->rx_size, sc_ipc->max_rx_size);
+			sc_ipc->rx_err = -EPROTO;
+			sc_ipc->max_rx_size = 0;
+			complete(&sc_ipc->done);
+			return;
+		}
 
-		for (i = 1; i < sc_ipc->rx_size; i++)
-			sc_ipc->msg[i] = *data++;
+		for (i = 0; i < sc_ipc->rx_size; i++)
+			sc_ipc->rx_buf[i] = data[i];
 
+		sc_ipc->max_rx_size = 0;
 		complete(&sc_ipc->done);
+		return;
+	}
 
+	if (sc_chan->idx < 0 || sc_chan->idx >= SCU_MU_RX_CHAN_NUM)
+		return;
+
+	if (sc_ipc->rx_mask & BIT(sc_chan->idx)) {
+		dev_warn(sc_ipc->dev, "duplicate rx idx %d 0x%08x\n",
+			 sc_chan->idx, *data);
+		sc_ipc->rx_err = -EPROTO;
+		sc_ipc->max_rx_size = 0;
+		complete(&sc_ipc->done);
 		return;
 	}
 
 	if (sc_chan->idx == 0) {
 		hdr = msg;
-		sc_ipc->rx_size = hdr->size;
-		dev_dbg(sc_ipc->dev, "msg rx size %u\n", sc_ipc->rx_size);
-		if (sc_ipc->rx_size > 4)
-			dev_warn(sc_ipc->dev, "RPC does not support receiving over 4 words: %u\n",
-				 sc_ipc->rx_size);
+		dev_dbg(sc_ipc->dev, "msg rx size %u\n", hdr->size);
+		if (!hdr->size || hdr->size > sc_ipc->max_rx_size) {
+			dev_warn(sc_ipc->dev, "Invalid rx size %u (max %u)\n",
+				 hdr->size, sc_ipc->max_rx_size);
+			sc_ipc->rx_err = -EPROTO;
+			sc_ipc->rx_size = clamp_t(u8, hdr->size, 1,
+						  SCU_MU_RX_CHAN_NUM);
+		} else {
+			sc_ipc->rx_size = hdr->size;
+			if (sc_ipc->rx_mask & ~GENMASK(hdr->size - 1, 0))
+				dev_warn(sc_ipc->dev,
+					 "unexpected rx mask 0x%x for size %u\n",
+					 sc_ipc->rx_mask, hdr->size);
+		}
+	} else if (sc_ipc->rx_size && sc_chan->idx >= sc_ipc->rx_size) {
+		dev_warn(sc_ipc->dev, "unexpected rx idx %d 0x%08x, ignore!\n",
+			 sc_chan->idx, *data);
+		return;
 	}
 
-	sc_ipc->msg[sc_chan->idx] = *data;
-	sc_ipc->count++;
+	sc_ipc->rx_buf[sc_chan->idx] = *data;
+	sc_ipc->rx_mask |= BIT(sc_chan->idx);
 
-	dev_dbg(sc_ipc->dev, "mu %u msg %u 0x%x\n", sc_chan->idx,
-		sc_ipc->count, *data);
+	dev_dbg(sc_ipc->dev, "mu %d mask 0x%x 0x%x\n", sc_chan->idx,
+		sc_ipc->rx_mask, *data);
 
-	if ((sc_ipc->rx_size != 0) && (sc_ipc->count == sc_ipc->rx_size))
-		complete(&sc_ipc->done);
+	if (sc_ipc->rx_size) {
+		expected = GENMASK(sc_ipc->rx_size - 1, 0);
+		if ((sc_ipc->rx_mask & expected) == expected) {
+			sc_ipc->max_rx_size = 0;
+			complete(&sc_ipc->done);
+		}
+	}
 }
 
 static int imx_scu_ipc_write(struct imx_sc_ipc *sc_ipc, void *msg)
@@ -215,40 +265,77 @@ static int imx_scu_ipc_write(struct imx_sc_ipc *sc_ipc, void *msg)
 /*
  * RPC command/response
  */
-int imx_scu_call_rpc(struct imx_sc_ipc *sc_ipc, void *msg, bool have_resp)
+int __imx_scu_call_rpc(struct imx_sc_ipc *sc_ipc, void *msg, size_t max_size,
+		       bool have_resp)
 {
-	uint8_t saved_svc, saved_func;
+	u8 saved_svc = 0, saved_func = 0;
 	struct imx_sc_rpc_msg *hdr;
+	u8 max_rx_size = 0;
+	u8 rx_size = 0;
+	u8 max_words;
 	int ret;
 
 	if (WARN_ON(!sc_ipc || !msg))
 		return -EINVAL;
 
-	mutex_lock(&sc_ipc->lock);
-	reinit_completion(&sc_ipc->done);
+	if (max_size < sizeof(struct imx_sc_rpc_msg))
+		return -EINVAL;
+
+	hdr = msg;
+	max_words = min_t(size_t, max_size / sizeof(u32), IMX_SC_RPC_MAX_MSG);
+	if (!hdr->size || hdr->size > max_words)
+		return -EINVAL;
 
 	if (have_resp) {
-		sc_ipc->msg = msg;
-		saved_svc = ((struct imx_sc_rpc_msg *)msg)->svc;
-		saved_func = ((struct imx_sc_rpc_msg *)msg)->func;
+		max_rx_size = min_t(u8, max_words,
+				    sc_ipc->fast_ipc ? IMX_SC_RPC_MAX_MSG :
+						       SCU_MU_RX_CHAN_NUM);
+		saved_svc = hdr->svc;
+		saved_func = hdr->func;
 	}
-	sc_ipc->count = 0;
+
+	guard(mutex)(&sc_ipc->lock);
+
+	scoped_guard(spinlock_irqsave, &sc_ipc->rx_lock) {
+		reinit_completion(&sc_ipc->done);
+		sc_ipc->max_rx_size = max_rx_size;
+		sc_ipc->rx_size = 0;
+		sc_ipc->rx_mask = 0;
+		sc_ipc->rx_err = 0;
+	}
+
 	ret = imx_scu_ipc_write(sc_ipc, msg);
 	if (ret < 0) {
+		scoped_guard(spinlock_irqsave, &sc_ipc->rx_lock)
+			sc_ipc->max_rx_size = 0;
 		dev_err(sc_ipc->dev, "RPC send msg failed: %d\n", ret);
-		goto out;
+		return imx_sc_to_linux_errno(ret);
 	}
 
 	if (have_resp) {
-		if (!wait_for_completion_timeout(&sc_ipc->done,
-						 MAX_RX_TIMEOUT)) {
-			dev_err(sc_ipc->dev, "RPC send msg timeout\n");
-			mutex_unlock(&sc_ipc->lock);
-			return -ETIMEDOUT;
+		unsigned long left;
+
+		left = wait_for_completion_timeout(&sc_ipc->done,
+						   MAX_RX_TIMEOUT);
+		scoped_guard(spinlock_irqsave, &sc_ipc->rx_lock) {
+			sc_ipc->max_rx_size = 0;
+			if (sc_ipc->rx_err)
+				ret = sc_ipc->rx_err;
+			else if (!left)
+				ret = -ETIMEDOUT;
+			else
+				rx_size = sc_ipc->rx_size;
 		}
 
+		if (ret < 0) {
+			if (ret == -ETIMEDOUT)
+				dev_err(sc_ipc->dev, "RPC send msg timeout\n");
+			return ret;
+		}
+
+		memcpy(msg, sc_ipc->rx_buf, rx_size * sizeof(u32));
+
 		/* response status is stored in hdr->func field */
-		hdr = msg;
 		ret = hdr->func;
 		/*
 		 * Some special SCU firmware APIs do NOT have return value
@@ -257,19 +344,22 @@ int imx_scu_call_rpc(struct imx_sc_ipc *sc_ipc, void *msg, bool have_resp)
 		 * should be treated as return success always.
 		 */
 		if ((saved_svc == IMX_SC_RPC_SVC_MISC) &&
-			(saved_func == IMX_SC_MISC_FUNC_UNIQUE_ID ||
-			 saved_func == IMX_SC_MISC_FUNC_GET_BUTTON_STATUS))
+		    (saved_func == IMX_SC_MISC_FUNC_UNIQUE_ID ||
+		     saved_func == IMX_SC_MISC_FUNC_GET_BUTTON_STATUS))
 			ret = 0;
 	}
 
-out:
-	sc_ipc->msg = NULL;
-	mutex_unlock(&sc_ipc->lock);
-
 	dev_dbg(sc_ipc->dev, "RPC SVC done\n");
 
 	return imx_sc_to_linux_errno(ret);
 }
+EXPORT_SYMBOL(__imx_scu_call_rpc);
+
+int (imx_scu_call_rpc)(struct imx_sc_ipc *sc_ipc, void *msg, bool have_resp)
+{
+	return __imx_scu_call_rpc(sc_ipc, msg,
+				  IMX_SC_RPC_MAX_MSG * sizeof(u32), have_resp);
+}
 EXPORT_SYMBOL(imx_scu_call_rpc);
 
 static int imx_scu_probe(struct platform_device *pdev)
@@ -288,6 +378,10 @@ static int imx_scu_probe(struct platform_device *pdev)
 	if (!sc_ipc)
 		return -ENOMEM;
 
+	sc_ipc->dev = dev;
+	spin_lock_init(&sc_ipc->rx_lock);
+	init_completion(&sc_ipc->done);
+
 	ret = of_parse_phandle_with_args(pdev->dev.of_node, "mboxes",
 					 "#mbox-cells", 0, &args);
 	if (ret)
@@ -342,11 +436,9 @@ static int imx_scu_probe(struct platform_device *pdev)
 			return ret;
 	}
 
-	sc_ipc->dev = dev;
 	ret = devm_mutex_init(dev, &sc_ipc->lock);
 	if (ret)
 		return ret;
-	init_completion(&sc_ipc->done);
 
 	/*
 	 * Consumers fetch the handle from their own probe, possibly on
diff --git a/include/linux/firmware/imx/ipc.h b/include/linux/firmware/imx/ipc.h
index 0b4643571..a295179d4 100644
--- a/include/linux/firmware/imx/ipc.h
+++ b/include/linux/firmware/imx/ipc.h
@@ -8,6 +8,7 @@
 #ifndef _SC_IPC_H
 #define _SC_IPC_H
 
+#include <linux/compiler_types.h>
 #include <linux/device.h>
 #include <linux/types.h>
 
@@ -35,6 +36,9 @@ struct imx_sc_rpc_msg {
 };
 
 #ifdef CONFIG_IMX_SCU
+int __imx_scu_call_rpc(struct imx_sc_ipc *ipc, void *msg, size_t max_size,
+		       bool have_resp);
+
 /*
  * This is an function to send an RPC message over an IPC channel.
  * It is called by client-side SCFW API function shims.
@@ -47,6 +51,12 @@ struct imx_sc_rpc_msg {
  * and returns the result in msg.
  */
 int imx_scu_call_rpc(struct imx_sc_ipc *ipc, void *msg, bool have_resp);
+#define imx_scu_call_rpc(ipc, msg, have_resp)				\
+({									\
+	void *__scu_msg = (msg);					\
+	__imx_scu_call_rpc(ipc, __scu_msg, __struct_size(__scu_msg),	\
+			   have_resp);					\
+})
 
 /*
  * This function gets the default ipc handle used by SCU
-- 
2.34.1

