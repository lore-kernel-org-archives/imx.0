Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400236;
	b=mQu1hFa8xp7dZDJ7EJPoxYRPlGIx+by6ueNFWw+VbhRi9wbIjcRtLdE8FDx5doBWOeaJ
	 pQEf0rujP7FN4AbBXLumdgbteOnZfCJJu5SYdIo/85W5tEnkndjTW76MChDCL+dru5kuc
	 t+lLyLr0D1/XpK+s1PnYFBcjawylonOy3f8xdodcOUAphcUBbYmpSMRk7JgD3uWArdk7x
	 BCW70zC7C6u1uwlpvRyBTRipJcN19gkJ7L2OEsraF8O7PxSqlNA8qGplTCLF+33sZmrUj
	 pnpRq3lDn52UswDrWyF7KCmgtKHfVgoY1p3EaSgwXwqnzFWbTctIfR/F5qBoUBirq4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4yC7BxM0iY3kWbU6Q+t8IrqhZ2SUNj0DF0Ivwo3uSgQ=;
	b=czuLnwg62zbwXXMhO622bF5199lqquj1wE68FNUUgqVICqmASv5TTBr8kWm3qp7qLQZq
	 P2szJ234VbPIKQP44baIk2rxjtAR9i40DRMPWxYitsDklBMNr/tlOAMY3cdPI0Zoqwrfv
	 TGwyqWIHZ7CrQv7WpEEffM7xPTHew6KhPr7SqASZb2ToIysWNmRchqui0Y3IQzKX3FDa8
	 3zDSe/TTsNSU6mKszzjVHacT2cbkNhYLcYgNiy7+LOp0kc7TF7aJA3P4AUFrISGR4/eNN
	 GIwFWY2VnDVqjqKVy7o5HNEGiPRFp36+ggEKofuVLXGxS8hH69XVs7M6zxh9jx1x9HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FXTyK15U;
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B74606A334
	for <imx@lists.linux.dev>; Wed, 16 Dec 2026 05:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2B74606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FXTyK15U
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4bd734cf350so1039002fac.1
        for <imx@lists.linux.dev>; Tue, 15 Dec 2026 21:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797400235; x=1798005035; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4yC7BxM0iY3kWbU6Q+t8IrqhZ2SUNj0DF0Ivwo3uSgQ=;
        b=FXTyK15UpCDc9asko3IoQakwSlsUAVEXzKuLHGVABV35n+GQ5LXfwyxU3D7bshUBoa
         rdo3FnSNTB8jRym31MFeikCJbkU4QEq2/A27mb07jgvEC/dpgTET4ZbTsJmEWO5spuZd
         0JxQ0ZwXNBNVSJN/LWQZfcWAgBaq3JIBbwSEbYa2Z4oGpwSYLAc/xsVlXiTnpCtZwauQ
         fv90UMytDMboS54aXI9tvziZFbzBvZNpBK9hYnrWnf1c7BEy1isWdBF5KVDDikWq8hSq
         atYr7mnwuxir3BdE+bEG13xcMaekvxX8qZpeCfb0RRMeoeAUxSkiCE2SAvUbTFX021xw
         qd6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400235; x=1798005035;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4yC7BxM0iY3kWbU6Q+t8IrqhZ2SUNj0DF0Ivwo3uSgQ=;
        b=Dx/Xghc7ZQhjJH6qYqZk+eHyTEfz7+ozSm6EtXn7NOOiEkONeffiSzZGMBM8s2qfVq
         h9cN+6SyvIbKIJmAlnkGVO+EV4dFyjfMkZNagYUeeFlS2RC2TLrZY0ucUk+2PBaDVIVJ
         CSPJ1fnfZ83W6Yv8f6f8AjkhV/psNglPWkUI7lIrOUxWSkqo4jQR+8xwjvlVrvOlqIJ9
         W4fT7WWD5xtqI+tyigKIgYUY8fzVShSmDUh3dYnwANUJVF/zsrOt083VWX+3EsQV2xQl
         a6mkomP83pN1SNrbmDJPKMWgd4ODPuyiQXNg2CnaDK8xOqCO3InELCgthpixybcQg5HO
         l0aA==
X-Forwarded-Encrypted: i=1; AL+hErHlgEyyTd8e/kRk30drO2S9Ac8I5/JIq5ayyHOIVz+0CCSaQqfB5xG8M06HuShLnvCLDrk=@lists.linux.dev
X-Gm-Message-State: AB4q+uFv2QFp6cAbpF9jCrBqw0RRdUlHx/SsB+g3aqEzyTdQUx6jw6VC
	pBBhiCV2WQVo/cNWpzCpW0kFOExISOMQ3jcbFHoLQ/t6oqWd/bFnfF2x
X-Gm-Gg: AZFdTZdp7Z+5pEfCT4KjcIpuVnB29dKi48HmQJ4ik6BJ3AZBFy2AdJb9nIhtp0ZyjE/
	/T+xvHrCJeZVPjNNRW3i8NSSg5ftkLUrhVQHfqg9qfcsQY7P31FDmscDijv0lY8SieyHkxRx9Dm
	4HeUyR/qbFCaM0iXHKVuYI10PGATo7U+5t2+mmUAutnO9bUvrIJSS6hE+9cb6vjdS7J/xlFiMlE
	v3a8D8B+/IDDCy2TNhPweUQAHbISCBFcRu5+KYcjiiCd/xVyuvDhyi0lHHz9kZv+U/CyOwFHHYn
	ZAyU31sPTMdSOslD7WSX28oAHJe2LFcMbPF2FqoVLi2JW7eilvxg1e4j0lKqWGQhh/S6lmbhsSm
	RehFr0hUAuWZE8tXTGj+RGfdscW7YVSTL3DRrdyfda0wc7wWssRyxYhaR5t4tnkOJhwa5osm/An
	B3LX52vfB8sxrxQcuqE+Ay2i3AMxn7GkyUP5BBssALa65fSzZln/Pw1wcNzIxbdI4bDmsjpcvhR
	VJGeW4UClprtMSFgLORqSqd5+BI8TrQ2k7HT59DQR0DfYDqmp/5FBnSEwksCDpnydU8NQYQfZK7
	E626or1pX2aiRRr6nIvysQPS0z3ICSMd9z/gtKl+U4DV95OS/kXBpYT4ncAPIxpBgxkz15PRmOS
	e+MFhwLgV650CwiJf57osUjTVk1pq4GvKd41KuWBbQ3f+9KbVaYhTuzgu6DequSGVujN/ezHOph
	Pwtkws6bmsb+1M2JeCQYBa0SENQjP2kA6/X0AGIU9Mja+VmRJZ3r7wclAemblUEZZYrqjsuGao3
	5k=
X-Received: by 2002:a05:6870:3189:b0:4b6:4d25:7fe6 with SMTP id 586e51a60fabf-508c5483cd8mr1950330fac.24.1797400234703;
        Tue, 15 Dec 2026 21:50:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3795322fac.13.2026.12.15.21.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:50:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:50:17 -0700
Subject: [PATCH v17 8/9] serial: 8250: centralize RX DMA callback entry in
 8250_base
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
Message-Id: <20261215-submit-serial-8250-dma-cancel-v1-v17-8-24b663105f8d@gmail.com>
References: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, "Maciej W. Rozycki" <macro@orcam.me.uk>, 
 Timur Tabi <timur@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mediatek@lists.infradead.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

A DMA descriptor can outlive the low-level driver if channel termination
fails at shutdown. Prepare to disconnect callbacks in one place before
allowing the driver to go away.

Move the OMAP and MediaTek RX callback entry points into the
same module as the channel lifetime management. Keep the generic RX
callback separate so descriptors submitted by the generic receive path
still use its own accounting. Serialize the MediaTek RX shutdown flag
with the callback under the port lock.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  3 +++
 drivers/tty/serial/8250/8250_dma.c  | 12 ++++++++++++
 drivers/tty/serial/8250/8250_mtk.c  | 20 +++++++++-----------
 drivers/tty/serial/8250/8250_omap.c | 11 ++++-------
 4 files changed, 28 insertions(+), 18 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 47c5fd704af4..d3700b8cfd2f 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -23,6 +23,8 @@ struct uart_8250_dma {
 	void (*prepare_tx_dma)(struct uart_8250_port *p);
 	void (*finish_tx_dma)(struct uart_8250_port *p);
 	void (*prepare_rx_dma)(struct uart_8250_port *p);
+	/* Completion processing with the port lock held. */
+	void (*rx_complete)(struct uart_8250_port *p);
 
 	/* Filter function */
 	dma_filter_fn		fn;
@@ -416,6 +418,7 @@ static inline int is_omap1510_8250(struct uart_8250_port *pt)
 
 #ifdef CONFIG_SERIAL_8250_DMA
 extern int serial8250_tx_dma(struct uart_8250_port *);
+void serial8250_rx_dma_callback(void *param);
 extern void serial8250_tx_dma_flush(struct uart_8250_port *);
 void serial8250_tx_dma_callback(void *param);
 void serial8250_tx_dma_sync_buffer(struct uart_8250_port *p,
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index d53ee4d525d4..c9b2bbeae2d7 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -127,6 +127,18 @@ static int serial8250_rx_dma_try_flush(struct uart_8250_port *p)
 	return ret;
 }
 
+void serial8250_rx_dma_callback(void *param)
+{
+	struct uart_8250_port *p = param;
+	struct uart_8250_dma *dma = p->dma;
+
+	guard(uart_port_lock_irqsave)(&p->port);
+
+	if (!dma->shutting_down)
+		dma->rx_complete(p);
+}
+EXPORT_SYMBOL_GPL(serial8250_rx_dma_callback);
+
 static void dma_rx_complete(void *param)
 {
 	struct uart_8250_port *p = param;
diff --git a/drivers/tty/serial/8250/8250_mtk.c b/drivers/tty/serial/8250/8250_mtk.c
index c6809c02383d..1fe0644aff14 100644
--- a/drivers/tty/serial/8250/8250_mtk.c
+++ b/drivers/tty/serial/8250/8250_mtk.c
@@ -91,22 +91,20 @@ enum {
 #ifdef CONFIG_SERIAL_8250_DMA
 static void mtk8250_rx_dma(struct uart_8250_port *up);
 
-static void mtk8250_dma_rx_complete(void *param)
+static void mtk8250_dma_rx_complete(struct uart_8250_port *up)
 {
-	struct uart_8250_port *up = param;
 	struct uart_8250_dma *dma = up->dma;
 	struct mtk8250_data *data = up->port.private_data;
 	struct tty_port *tty_port = &up->port.state->port;
 	struct dma_tx_state state;
 	int copied, total, cnt;
 	unsigned char *ptr;
-	unsigned long flags;
+
+	lockdep_assert_held_once(&up->port.lock);
 
 	if (data->rx_status == DMA_RX_SHUTDOWN)
 		return;
 
-	uart_port_lock_irqsave(&up->port, &flags);
-
 	dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
 	total = dma->rx_size - state.residue;
 	cnt = total;
@@ -129,10 +127,7 @@ static void mtk8250_dma_rx_complete(void *param)
 
 	tty_flip_buffer_push(tty_port);
 
-	if (!dma->shutting_down)
-		mtk8250_rx_dma(up);
-
-	uart_port_unlock_irqrestore(&up->port, flags);
+	mtk8250_rx_dma(up);
 }
 
 static void mtk8250_rx_dma(struct uart_8250_port *up)
@@ -148,7 +143,7 @@ static void mtk8250_rx_dma(struct uart_8250_port *up)
 		return;
 	}
 
-	dmaengine_desc_set_callback(desc, mtk8250_dma_rx_complete, NULL, up);
+	dmaengine_desc_set_callback(desc, serial8250_rx_dma_callback, NULL, up);
 
 	dma->rx_cookie = dmaengine_submit(desc);
 
@@ -217,8 +212,10 @@ static void mtk8250_shutdown(struct uart_port *port)
 	int irq = data->rx_wakeup_irq;
 
 #ifdef CONFIG_SERIAL_8250_DMA
-	if (up->dma)
+	if (up->dma) {
+		guard(uart_port_lock_irqsave)(port);
 		data->rx_status = DMA_RX_SHUTDOWN;
+	}
 #endif
 
 	serial8250_do_shutdown(port);
@@ -508,6 +505,7 @@ static int mtk8250_probe_of(struct platform_device *pdev, struct uart_port *p,
 			return -ENOMEM;
 
 		data->dma->fn = mtk8250_dma_filter;
+		data->dma->rx_complete = mtk8250_dma_rx_complete;
 		data->dma->rx_size = MTK_UART_RX_SIZE;
 		data->dma->rxconf.src_maxburst = MTK_UART_RX_TRIGGER;
 		data->dma->txconf.dst_maxburst = MTK_UART_TX_TRIGGER;
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index a8b8ec7d4f06..208284ba01fd 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -992,17 +992,13 @@ static void __dma_rx_do_complete(struct uart_8250_port *p)
 	tty_flip_buffer_push(tty_port);
 }
 
-static void __dma_rx_complete(void *param)
+static void omap_8250_rx_dma_complete(struct uart_8250_port *p)
 {
-	struct uart_8250_port *p = param;
 	struct omap8250_priv *priv = p->port.private_data;
 	struct uart_8250_dma *dma = p->dma;
 	struct dma_tx_state     state;
 
-	/* Synchronize UART_IER access against the console. */
-	guard(uart_port_lock_irqsave)(&p->port);
-	if (dma->shutting_down)
-		return;
+	lockdep_assert_held_once(&p->port.lock);
 
 	/*
 	 * If the tx status is not DMA_COMPLETE, then this is a delayed
@@ -1081,7 +1077,7 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 		return -EBUSY;
 
 	dma->rx_running = 1;
-	dmaengine_desc_set_callback(desc, __dma_rx_complete, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_rx_dma_callback, NULL, p);
 
 	dma->rx_cookie = dmaengine_submit(desc);
 
@@ -1563,6 +1559,7 @@ static int omap8250_probe(struct platform_device *pdev)
 		dma->tx_dma = omap_8250_tx_dma;
 		dma->finish_tx_dma = omap_8250_finish_tx_dma;
 		dma->rx_dma = omap_8250_rx_dma;
+		dma->rx_complete = omap_8250_rx_dma_complete;
 		if (pdata)
 			dma_params = pdata->dma_params;
 

-- 
2.53.0

