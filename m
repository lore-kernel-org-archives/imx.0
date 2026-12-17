Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533376;
	b=c3CqHs0c1Gh6YdSkadOwifSUtYi0F3Y7aHgCsO3coeHxFg7Qh35uxROnExKG9jpgR2bk
	 q/XyAVf4StIAKuOwuAo1BkpWJP/nmyrriduR6qNi8cUsMMH6KNqS9GNOR1p8QrF9NYUbB
	 FBade6E9tLW+OQ7P7f+/3zONxuJEzGAu2jpTCdZ9wDvlmymYe9fCv58KxOqxyYZkPOiNi
	 Opxd0/Ls6HC93CxiiHnRPlpLHMaSbovXD6QYQIEhngt6EsHWRpSDNg0yOy9nacl6y2thK
	 2i8Q3mTa9QzcEj9xICj/chV2fII57AsArO+GVK6HtfnhixjPQfXkEYUSZO+GYXqqDmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533376;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=JWxlKzq6r4hY82mkCStFBZF2pgOKCpCpV7sZsIxFzRE=;
	b=MOZG8c2NK5X6IQAYfwrToxLo6qYZEWJAHljubXMT3Vo5ueQHxNxOEbcznuwRru0R5p+G
	 AuAczgaMXGqjacE+GkRf9nIfBVtjAYKsf/xxsdD+u6snB1WulyVGZvbF+XLfU4l4LFldO
	 6BR0vN0rXMNN+4JfyxLdwRcQOCtx81hSlaSypTrarn4Rogwfuof69IzMEI6AC7I57wh2u
	 K5ARNqufD6+LRaiaZWyzS9JgSAx5YTLw+ceup4bNUNROSHf04FlrmVLEZsqQB3+hLrhw0
	 hILwGt7pm4ZRLvoiAmbe4IQAM2+/IHqQxTm6Zds6UUJfjrAznKI6U+FYc/6GbmJcOSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=jDuSP1qt;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03C8360A262B
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 18:49:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03C8360A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=jDuSP1qt
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 715573e55;
	Fri, 18 Dec 2026 02:49:32 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH v2] firmware: imx: scu: validate hdr->size in imx_scu_rx_callback()
Date: Fri, 18 Dec 2026 02:49:31 +0800
Message-ID: <20261217184931.27026-1-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa285568f4403a1kunmc9333a2f9e2e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSk0aVklJQxkZQk9KTB5PH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlPS0hVSktJQk
	1ISlVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=jDuSP1qtdvUAMeG4QMe3oXZfugV4qbRwG1y08vk6H8YY7/+1jQeToAzDTnUNzzNwnw5OL72jGDkx/nand4J6GhN9ZfO24xldcKtLcIF2/zTLX28WcReef4IGj5xo3bFDcOlDSnQLAVG5bqZh7tu8PTuGBxUv9yhnSQhKJqaW+uY=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=JWxlKzq6r4hY82mkCStFBZF2pgOKCpCpV7sZsIxFzRE=;
	h=date:mime-version:subject:message-id:from;

While imx_scu_ipc_write() validates that outbound hdr.size does not
exceed IMX_SC_RPC_MAX_MSG (8 words), imx_scu_rx_callback() trusts the
8-bit hdr->size returned by the SCU firmware in fast_ipc mode and copies
hdr->size 32-bit words into sc_ipc->msg[] without bounds checking.
Because imx_mu_specific_rx() in drivers/mailbox/imx-mailbox.c permits
messages up to sizeof(struct imx_sc_rpc_msg_max) / 4 (31 words), a
malformed SCU response with hdr->size > IMX_SC_RPC_MAX_MSG can write up
to 31 words (exceeding IMX_SC_RPC_MAX_MSG by up to 23 words) out of
bounds past sc_ipc->msg[], and hdr->size == 0 still overwrites
sc_ipc->msg[0] and signals completion.

Similarly, in non-fast_ipc mode, rx_size > 4 only emits a warning and
continues writing sc_ipc->msg[], while rx_size == 0 stalls
imx_scu_call_rpc() until MAX_RX_TIMEOUT. Furthermore, imx_scu_call_rpc()
returns -ETIMEDOUT without clearing sc_ipc->msg and shares sc_ipc->msg
and RX state with imx_scu_rx_callback() without locking, allowing a
concurrent or late RX callback to dereference a freed caller buffer.

Validate hdr->size in both fast_ipc (1..IMX_SC_RPC_MAX_MSG) and
non-fast_ipc (1..4) modes. On invalid size, record -EPROTO in
sc_ipc->rx_err, clear sc_ipc->msg, and complete sc_ipc->done immediately
so imx_scu_call_rpc() fails fast without stalling for 3 seconds. Protect
sc_ipc->msg, RX state, and completion handoff with a spinlock
(sc_ipc->rx_lock) initialized before requesting mailbox channels, and
always clear sc_ipc->msg under rx_lock on error and timeout paths.

Fixes: edbee095fafb ("firmware: imx: add SCU firmware driver support")
Fixes: f25a066d1a07 ("firmware: imx-scu: Support one TX and one RX")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
Changes in v2 (addressing Sashiko AI review feedback):
- Record -EPROTO in sc_ipc->rx_err, clear sc_ipc->msg, and signal
  sc_ipc->done on invalid rx_size so imx_scu_call_rpc() fails fast
  instead of stalling for MAX_RX_TIMEOUT (3s) under sc_ipc->lock.
- Protect sc_ipc->msg, RX state, and completion handoff with a spinlock
  (sc_ipc->rx_lock) initialized prior to mbox_request_channel_byname(),
  and clear sc_ipc->msg on timeout/error to prevent dangling stack
  pointer use-after-free from late or concurrent RX callbacks.
- Correct the fast_ipc upper bound in the commit message from 255 to
  31 words (sizeof(struct imx_sc_rpc_msg_max) / 4 in imx_mu_specific_rx()).
- Add Fixes tag for f25a066d1a07 ("firmware: imx-scu: Support one TX
  and one RX").

v1: https://lore.kernel.org/all/20261215155956.95861-1-hujt25@mail2.sysu.edu.cn/

 drivers/firmware/imx/imx-scu.c | 80 +++++++++++++++++++++++++++++-----
 1 file changed, 68 insertions(+), 12 deletions(-)

diff --git a/drivers/firmware/imx/imx-scu.c b/drivers/firmware/imx/imx-scu.c
index d879565dc..9a3bc41ba 100644
--- a/drivers/firmware/imx/imx-scu.c
+++ b/drivers/firmware/imx/imx-scu.c
@@ -19,6 +19,7 @@
 #include <linux/of.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
+#include <linux/spinlock.h>
 
 #define SCU_MU_CHAN_NUM		8
 #define MAX_RX_TIMEOUT		(msecs_to_jiffies(3000))
@@ -37,6 +38,8 @@ struct imx_sc_ipc {
 	struct imx_sc_chan chans[SCU_MU_CHAN_NUM];
 	struct device *dev;
 	struct mutex lock;
+	/* protects msg, rx_size, count, rx_err, and done handoff */
+	spinlock_t rx_lock;
 	struct completion done;
 	bool fast_ipc;
 
@@ -44,6 +47,7 @@ struct imx_sc_ipc {
 	u32 *msg;
 	u8 rx_size;
 	u8 count;
+	int rx_err;
 };
 
 /*
@@ -129,24 +133,41 @@ static void imx_scu_rx_callback(struct mbox_client *c, void *msg)
 	struct imx_sc_chan *sc_chan = container_of(c, struct imx_sc_chan, cl);
 	struct imx_sc_ipc *sc_ipc = sc_chan->sc_ipc;
 	struct imx_sc_rpc_msg *hdr;
+	unsigned long flags;
 	u32 *data = msg;
 	int i;
 
+	spin_lock_irqsave(&sc_ipc->rx_lock, flags);
+
 	if (!sc_ipc->msg) {
+		spin_unlock_irqrestore(&sc_ipc->rx_lock, flags);
 		dev_warn(sc_ipc->dev, "unexpected rx idx %d 0x%08x, ignore!\n",
-				sc_chan->idx, *data);
+			 sc_chan->idx, *data);
 		return;
 	}
 
 	if (sc_ipc->fast_ipc) {
 		hdr = msg;
 		sc_ipc->rx_size = hdr->size;
+		if (!sc_ipc->rx_size || sc_ipc->rx_size > IMX_SC_RPC_MAX_MSG) {
+			u8 rx_size = sc_ipc->rx_size;
+
+			sc_ipc->rx_size = 0;
+			sc_ipc->rx_err = -EPROTO;
+			sc_ipc->msg = NULL;
+			complete(&sc_ipc->done);
+			spin_unlock_irqrestore(&sc_ipc->rx_lock, flags);
+			dev_warn(sc_ipc->dev, "Invalid rx size %u\n", rx_size);
+			return;
+		}
 		sc_ipc->msg[0] = *data++;
 
 		for (i = 1; i < sc_ipc->rx_size; i++)
 			sc_ipc->msg[i] = *data++;
 
+		sc_ipc->msg = NULL;
 		complete(&sc_ipc->done);
+		spin_unlock_irqrestore(&sc_ipc->rx_lock, flags);
 
 		return;
 	}
@@ -155,9 +176,17 @@ static void imx_scu_rx_callback(struct mbox_client *c, void *msg)
 		hdr = msg;
 		sc_ipc->rx_size = hdr->size;
 		dev_dbg(sc_ipc->dev, "msg rx size %u\n", sc_ipc->rx_size);
-		if (sc_ipc->rx_size > 4)
-			dev_warn(sc_ipc->dev, "RPC does not support receiving over 4 words: %u\n",
-				 sc_ipc->rx_size);
+		if (!sc_ipc->rx_size || sc_ipc->rx_size > 4) {
+			u8 rx_size = sc_ipc->rx_size;
+
+			sc_ipc->rx_size = 0;
+			sc_ipc->rx_err = -EPROTO;
+			sc_ipc->msg = NULL;
+			complete(&sc_ipc->done);
+			spin_unlock_irqrestore(&sc_ipc->rx_lock, flags);
+			dev_warn(sc_ipc->dev, "Invalid rx size %u\n", rx_size);
+			return;
+		}
 	}
 
 	sc_ipc->msg[sc_chan->idx] = *data;
@@ -166,8 +195,12 @@ static void imx_scu_rx_callback(struct mbox_client *c, void *msg)
 	dev_dbg(sc_ipc->dev, "mu %u msg %u 0x%x\n", sc_chan->idx,
 		sc_ipc->count, *data);
 
-	if ((sc_ipc->rx_size != 0) && (sc_ipc->count == sc_ipc->rx_size))
+	if (sc_ipc->rx_size != 0 && sc_ipc->count >= sc_ipc->rx_size) {
+		sc_ipc->msg = NULL;
 		complete(&sc_ipc->done);
+	}
+
+	spin_unlock_irqrestore(&sc_ipc->rx_lock, flags);
 }
 
 static int imx_scu_ipc_write(struct imx_sc_ipc *sc_ipc, void *msg)
@@ -217,22 +250,31 @@ static int imx_scu_ipc_write(struct imx_sc_ipc *sc_ipc, void *msg)
  */
 int imx_scu_call_rpc(struct imx_sc_ipc *sc_ipc, void *msg, bool have_resp)
 {
-	uint8_t saved_svc, saved_func;
+	u8 saved_svc = 0, saved_func = 0;
 	struct imx_sc_rpc_msg *hdr;
+	unsigned long flags;
+	int rx_err;
 	int ret;
 
 	if (WARN_ON(!sc_ipc || !msg))
 		return -EINVAL;
 
 	mutex_lock(&sc_ipc->lock);
-	reinit_completion(&sc_ipc->done);
 
+	spin_lock_irqsave(&sc_ipc->rx_lock, flags);
+	reinit_completion(&sc_ipc->done);
+	sc_ipc->count = 0;
+	sc_ipc->rx_size = 0;
+	sc_ipc->rx_err = 0;
 	if (have_resp) {
 		sc_ipc->msg = msg;
 		saved_svc = ((struct imx_sc_rpc_msg *)msg)->svc;
 		saved_func = ((struct imx_sc_rpc_msg *)msg)->func;
+	} else {
+		sc_ipc->msg = NULL;
 	}
-	sc_ipc->count = 0;
+	spin_unlock_irqrestore(&sc_ipc->rx_lock, flags);
+
 	ret = imx_scu_ipc_write(sc_ipc, msg);
 	if (ret < 0) {
 		dev_err(sc_ipc->dev, "RPC send msg failed: %d\n", ret);
@@ -243,8 +285,16 @@ int imx_scu_call_rpc(struct imx_sc_ipc *sc_ipc, void *msg, bool have_resp)
 		if (!wait_for_completion_timeout(&sc_ipc->done,
 						 MAX_RX_TIMEOUT)) {
 			dev_err(sc_ipc->dev, "RPC send msg timeout\n");
-			mutex_unlock(&sc_ipc->lock);
-			return -ETIMEDOUT;
+			ret = -ETIMEDOUT;
+			goto out_err;
+		}
+
+		spin_lock_irqsave(&sc_ipc->rx_lock, flags);
+		rx_err = sc_ipc->rx_err;
+		spin_unlock_irqrestore(&sc_ipc->rx_lock, flags);
+		if (rx_err) {
+			ret = rx_err;
+			goto out_err;
 		}
 
 		/* response status is stored in hdr->func field */
@@ -263,12 +313,16 @@ int imx_scu_call_rpc(struct imx_sc_ipc *sc_ipc, void *msg, bool have_resp)
 	}
 
 out:
+	ret = imx_sc_to_linux_errno(ret);
+out_err:
+	spin_lock_irqsave(&sc_ipc->rx_lock, flags);
 	sc_ipc->msg = NULL;
+	spin_unlock_irqrestore(&sc_ipc->rx_lock, flags);
 	mutex_unlock(&sc_ipc->lock);
 
 	dev_dbg(sc_ipc->dev, "RPC SVC done\n");
 
-	return imx_sc_to_linux_errno(ret);
+	return ret;
 }
 EXPORT_SYMBOL(imx_scu_call_rpc);
 
@@ -288,6 +342,9 @@ static int imx_scu_probe(struct platform_device *pdev)
 	if (!sc_ipc)
 		return -ENOMEM;
 
+	sc_ipc->dev = dev;
+	spin_lock_init(&sc_ipc->rx_lock);
+
 	ret = of_parse_phandle_with_args(pdev->dev.of_node, "mboxes",
 					 "#mbox-cells", 0, &args);
 	if (ret)
@@ -342,7 +399,6 @@ static int imx_scu_probe(struct platform_device *pdev)
 			return ret;
 	}
 
-	sc_ipc->dev = dev;
 	ret = devm_mutex_init(dev, &sc_ipc->lock);
 	if (ret)
 		return ret;
-- 
2.34.1

