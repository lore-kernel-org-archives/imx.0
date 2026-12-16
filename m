Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408107;
	b=X2VvMqDvspZ7PlM2pIaAi607lBlSL6NDZMN3wbN3fXJHFGs08XJ3coE2+ax7b5CgtO10
	 OD8p77l2Ne53RCbBibqIyvb8xsqAjj7IFo1/OOgQ5pU7w3bMAS4/ODyoU5TLoPsA3zIB9
	 JFOajC8GFW4dTc3RW2c4ZLwKNbdanlZE9IrRDw48ndSMGq6v45CkmCgwTdwI5ZKahF9iU
	 PyTJ3M/QTxsELiEdGqC2L817wtrx17dlpaW/68YEZ0GmbWWM9PAN7nUiDRzF4irvPQv13
	 8KUAhZz5elaTyhCjoOf9KtjX7RPmadSNCMc55atSRRHyuvS+pbkli2JD1YZzE2bwz+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=yAsTNtR8cNEYvsGmMkLb+4t6q8DVTVYmXSEi18wS2I8=;
	b=dUj/9PiFWuozS0loLx5/0q4503WEt2xDnlTNb0lL9OzSHIDUHpdEpMX08vMGjpGCcHZi
	 1k+0Q37+ea2ig+QGIxOHCVz6KqTTNiq1r3RXI9zzf+sN7Ih4qWDT2SA4JKJUFaBkmqRe6
	 vbUIZCad+SlFCE30lxKOPbkS8Ze6prGK14p93x/wk98UWLfLN8gyLJOyMr+/0HCl79sqs
	 z6Mce322F5DQAEWlCzB4b5EAkpxlEsCIiJwucTFBJqqwoqCtpoY0w9D9+ecHC+UvG7v0t
	 7B0rVQynWzIVQaue20zYqmcOEyAbOHqnwNMP2HdxMX7ngJRYGqqWVM1JCV/Tl8GG+CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dfnebros;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9FE4606A320
	for <imx@lists.linux.dev>; Wed, 16 Dec 2026 08:01:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9FE4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dfnebros
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-53dbe9b8d6eso1318211b6e.1
        for <imx@lists.linux.dev>; Wed, 16 Dec 2026 00:01:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408105; x=1798012905; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yAsTNtR8cNEYvsGmMkLb+4t6q8DVTVYmXSEi18wS2I8=;
        b=dfnebrostdqwyGsWwE02tVk4MCJX3b0U4PHv4JxAuWAD8Y/CgOi9n+8g9NM5BHxhj4
         KhR7mhyFRxoaMQg3eb6knpnpDw5rjbM5mCDEflea+KoLQ5jHrcQHd9DSbFOeNwHw0upg
         19qoCIyv7uim7wHd22h+BLhr8blie2rYciEimV9DJvc6ton6Y3coE63Mogz6QDO++EzT
         ZKBUhdtccYBnVp8nM+4Si7hgmid+92+2dIu/xJONYVOXk1XL9IkbwXg5QflC9H05LhdB
         m2btRe495CPPsUXjMK98xvViovrYTPuxqpKbekXzj/LuFPO4gjFzbd6hqMkEx8y7U+2e
         AL7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408105; x=1798012905;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yAsTNtR8cNEYvsGmMkLb+4t6q8DVTVYmXSEi18wS2I8=;
        b=RDklWvzW06NLdvc6bR7s3/4RaToLm/1kwWXxpoW3P+wr7F/D3wLH5Pg4ldJ+qmhCwW
         xu9Q+DIWW9+TxqyqxbaeejCfE4pkzJoyCABjmQXcYtBGO9jDm8PrwwzDRMLFcOovl0PU
         4yJEtVDPOImtiIFJ0Td4bwkPmn1bS4P1C6a6QR2oy7miv0mckKDZ/lvzuMiqrPbrH9D+
         ZbwkmolfEWQJHhD7IgIG3ItnVA7C32sAjqJnwLUTsrw5selQw7txq1HAKtcsK8S/9DjN
         B+dscQ26SfRtdo2Z+JZD97dPy0E6B8mwnvEkmcCvBMO22niPKCj0RU5NkkjpDWzmdgci
         ZtvA==
X-Forwarded-Encrypted: i=1; AL+hErG4Q9Xq8eZb6q7WJ8H5V5NF30BFMn95SyYLfsMLsMYuRJxp4F40xHwkUOwN7995/HwM134=@lists.linux.dev
X-Gm-Message-State: AB4q+uHhFJ6Y9Rqa96FrAnBmxNbC2bC4p4pAZMr7bF7SZvxSFBt9GERh
	73pTcP4x8OLawTqTrvV9/rGpNNcecCGqyzR/BZ5r0pWCIG4CLCiA7sux
X-Gm-Gg: AZFdTZeHKooz7zGN6ZHzGLHrhiN7wLvhVX+70fLv5Aw7GZ3FB4Xs4Tmln5MNVLCsfYH
	RCzbjbRRhczz0kALRjDS+yNx7E+YRPOHxzkK4pcvqLVdAvARpb9cK9bFBk4vAunxt62qMEaHfE0
	I02NKvWA9+RaApxzZjLRRzA8w18LsMyCZyqLOyTyxR3q2eF0moAYbTP+DlhubONUX9tljinI73q
	EgBzvXaUj5ru7i//I2/QQskpPbc3mRnWjqrXUtHKkzrIk1m/P12vAjHedL2Ey7XprCJmNSqoOEe
	zfl4jZW5eTSXndX9om+glhbqPIVHdR4j9qA4wahs8HoY49il4Z1jj0NHS4eDIxI9PYXKq/zIKjb
	5t6t4NH8Qd3LlfkpdA8zJD2K7+7Lw5WksTfCLBZM6GGt4ZGzX6xjrCo7zc2Zay/YEY/BuyhuTYk
	NXsbotGyyRUDaNg0RjXIDE0LK5AkiNOUwYDgGJ9HKAX75EQ3jySgoq6zjxG508PzEZ3Q8Lc6hXM
	7SJHWmMxyyI2XSOfU06zxZwUrkM514jXU46c/b+8ovY5U63GMFk6QXg/qacgvM85249iAC8wcgu
	u4udDHfRcEiGz4sNyNLhq0zFS3v1Z0mfRQuUEb0oqLUR2NJIbhdnnbQq6UIsVxxmhdxguVqDWrl
	eVgSIbtb13Wdw9jM4GK8NXCPm+DPRopkN3XUlQjDGmZytXx3DqNTvPjTH9DXkfa40E8nHkuO94Q
	YbADdSzs4yDpCpUSP4MEgI6AxX+bKD+qOZFs6qHSH0ULRkP/CFTNLka1iZdpbAtsfybm7NEeXPU
	INk
X-Received: by 2002:a05:6808:6707:b0:55b:f88d:6e8e with SMTP id 5614622812f47-58242aef9ddmr780888b6e.11.1797408104417;
        Wed, 16 Dec 2026 00:01:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043ecd41dsm3481271b6e.17.2026.12.16.00.01.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:01:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:50:18 -0700
Subject: [PATCH v17 9/9] serial: 8250: defer DMA cleanup if a channel fails
 to stop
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
Message-Id: <20261215-submit-serial-8250-dma-cancel-v1-v17-9-24b663105f8d@gmail.com>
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

If a DMA provider returns an error from device_terminate_all(),
dmaengine_terminate_sync() returns without draining callbacks. Releasing
the mapping, buffer or callback state at that point lets a transfer or
callback access storage that no longer belongs to it. Retrying until the
provider succeeds can instead block close or suspend indefinitely and
stall unrelated UART registrations during removal.

Allocate a callback context per open. Disconnect it before stopping the
channels. A successful stop drains callbacks. On error, wait for an RCU
grace period so even a callback that already looked up the port finishes
before shutdown returns. Later callbacks find no port and return without
calling into the low-level driver.

Release each successfully stopped channel and its mapping. If TX cannot
stop, detach its FIFO storage under the port lock so serial core cannot
free or reuse it. This discards queued output on that error path. Allocate
a replacement buffer on resume if necessary.

Keep the failed channels, mappings, buffers and callback context alive,
along with references to the slave device and the callback module. Retry
once per second from freezable work, outside the serial locks. Refuse
startup on that UART until cleanup completes: falling back to PIO could
race DMA still accessing the same FIFO. A permanent failure therefore
keeps those resources and leaves that UART unavailable.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Suggested-by: Raul E Rangel <rrangel@chromium.org>
Link: https://lore.kernel.org/r/20261029222734.3086943-2-rrangel@chromium.org/
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |   3 +
 drivers/tty/serial/8250/8250_dma.c  | 215 +++++++++++++++++++++++++++++++-----
 drivers/tty/serial/8250/8250_mtk.c  |   2 +-
 drivers/tty/serial/8250/8250_omap.c |   4 +-
 drivers/tty/serial/8250/8250_port.c |  10 +-
 drivers/tty/serial/serial_core.c    |  39 ++++++-
 include/linux/serial_core.h         |   7 +-
 7 files changed, 234 insertions(+), 46 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index d3700b8cfd2f..abe6df93f954 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -25,6 +25,7 @@ struct uart_8250_dma {
 	void (*prepare_rx_dma)(struct uart_8250_port *p);
 	/* Completion processing with the port lock held. */
 	void (*rx_complete)(struct uart_8250_port *p);
+	struct serial8250_dma_ctx *ctx;
 
 	/* Filter function */
 	dma_filter_fn		fn;
@@ -426,6 +427,7 @@ void serial8250_tx_dma_sync_buffer(struct uart_8250_port *p,
 extern int serial8250_rx_dma(struct uart_8250_port *);
 int serial8250_rx_dma_flush(struct uart_8250_port *p);
 extern int serial8250_request_dma(struct uart_8250_port *);
+bool serial8250_dma_busy(struct uart_port *port);
 extern void serial8250_release_dma(struct uart_8250_port *);
 
 static inline void serial8250_do_prepare_tx_dma(struct uart_8250_port *p)
@@ -506,6 +508,7 @@ static inline int serial8250_request_dma(struct uart_8250_port *p)
 	return -1;
 }
 static inline void serial8250_release_dma(struct uart_8250_port *p) { }
+static inline bool serial8250_dma_busy(struct uart_port *port) { return false; }
 
 static inline bool serial8250_tx_dma_running(struct uart_8250_port *p)
 {
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index c9b2bbeae2d7..566107cc14f7 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -7,6 +7,9 @@
 #include <linux/delay.h>
 #include <linux/ktime.h>
 #include <linux/minmax.h>
+#include <linux/module.h>
+#include <linux/rcupdate.h>
+#include <linux/slab.h>
 #include <linux/tty.h>
 #include <linux/tty_flip.h>
 #include <linux/serial_reg.h>
@@ -14,10 +17,35 @@
 
 #include "8250.h"
 
+/* Descriptors can outlive both the port and its low-level driver. */
+struct serial8250_dma_ctx {
+	struct uart_8250_port __rcu *port;
+
+	/* State needed to release each mapping even after port removal. */
+	struct list_head node;
+	struct device *dev;
+	resource_size_t mapbase;
+	unsigned long iobase;
+	struct dma_chan *rxchan;
+	struct dma_chan *txchan;
+	void *rx_buf;
+	size_t rx_size;
+	dma_addr_t rx_addr;
+	u8 *tx_buf;
+	dma_addr_t tx_addr;
+};
+
 void serial8250_tx_dma_callback(void *param)
 {
-	struct uart_8250_port *p = param;
-	struct uart_8250_dma *dma = p->dma;
+	struct serial8250_dma_ctx *ctx = param;
+	struct uart_8250_port *p;
+	struct uart_8250_dma *dma;
+
+	guard(rcu)();
+	p = rcu_dereference(ctx->port);
+	if (!p)
+		return;
+	dma = p->dma;
 
 	guard(uart_port_lock_irqsave)(&p->port);
 
@@ -129,23 +157,35 @@ static int serial8250_rx_dma_try_flush(struct uart_8250_port *p)
 
 void serial8250_rx_dma_callback(void *param)
 {
-	struct uart_8250_port *p = param;
-	struct uart_8250_dma *dma = p->dma;
+	struct serial8250_dma_ctx *ctx = param;
+	struct uart_8250_port *p;
+
+	guard(rcu)();
+	p = rcu_dereference(ctx->port);
+	if (!p)
+		return;
 
 	guard(uart_port_lock_irqsave)(&p->port);
 
-	if (!dma->shutting_down)
-		dma->rx_complete(p);
+	if (!p->dma->shutting_down)
+		p->dma->rx_complete(p);
 }
 EXPORT_SYMBOL_GPL(serial8250_rx_dma_callback);
 
 static void dma_rx_complete(void *param)
 {
-	struct uart_8250_port *p = param;
-	struct uart_8250_dma *dma = p->dma;
+	struct serial8250_dma_ctx *ctx = param;
+	struct uart_8250_port *p;
+	struct uart_8250_dma *dma;
 	struct dma_tx_state state;
 	enum dma_status status;
 
+	guard(rcu)();
+	p = rcu_dereference(ctx->port);
+	if (!p)
+		return;
+	dma = p->dma;
+
 	guard(uart_port_lock_irqsave)(&p->port);
 
 	if (dma->shutting_down)
@@ -346,7 +386,7 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 
 	dma->tx_running = 1;
 	dma->tx_flushed = false;
-	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, dma->ctx);
 
 	dma->tx_cookie = dmaengine_submit(desc);
 	dma_async_issue_pending(dma->txchan);
@@ -428,7 +468,7 @@ int serial8250_rx_dma(struct uart_8250_port *p)
 		return -EBUSY;
 
 	dma->rx_running = 1;
-	dmaengine_desc_set_callback(desc, dma_rx_complete, NULL, p);
+	dmaengine_desc_set_callback(desc, dma_rx_complete, NULL, dma->ctx);
 
 	dma->rx_cookie = dmaengine_submit(desc);
 
@@ -533,6 +573,13 @@ int serial8250_request_dma(struct uart_8250_port *p)
 	rx_dev = dmaengine_get_dma_device(dma->rxchan);
 	tx_dev = dmaengine_get_dma_device(dma->txchan);
 
+	dma->ctx = kzalloc_obj(*dma->ctx);
+	if (!dma->ctx) {
+		ret = -ENOMEM;
+		goto err;
+	}
+	RCU_INIT_POINTER(dma->ctx->port, p);
+
 	/* RX buffer */
 	if (!dma->rx_size)
 		dma->rx_size = PAGE_SIZE;
@@ -541,7 +588,7 @@ int serial8250_request_dma(struct uart_8250_port *p)
 					 GFP_KERNEL);
 	if (!dma->rx_buf) {
 		ret = -ENOMEM;
-		goto err;
+		goto free_ctx;
 	}
 
 	/* Normal TX uses serial core's FIFO; flush reserves it until retirement. */
@@ -573,6 +620,9 @@ int serial8250_request_dma(struct uart_8250_port *p)
 	return 0;
 free_rx:
 	dma_free_coherent(rx_dev, dma->rx_size, dma->rx_buf, dma->rx_addr);
+free_ctx:
+	kfree(dma->ctx);
+	dma->ctx = NULL;
 err:
 	dma_release_channel(dma->txchan);
 release_rx:
@@ -581,41 +631,148 @@ int serial8250_request_dma(struct uart_8250_port *p)
 }
 EXPORT_SYMBOL_GPL(serial8250_request_dma);
 
+static LIST_HEAD(serial8250_dma_pending);
+static DEFINE_MUTEX(serial8250_dma_lock);
+
+bool serial8250_dma_busy(struct uart_port *port)
+{
+	struct serial8250_dma_ctx *ctx;
+
+	guard(mutex)(&serial8250_dma_lock);
+	list_for_each_entry(ctx, &serial8250_dma_pending, node) {
+		if (port->mapbase && port->mapbase == ctx->mapbase)
+			return true;
+		if (port->iobase && port->iobase == ctx->iobase)
+			return true;
+		if (!port->mapbase && !port->iobase && port->dev == ctx->dev)
+			return true;
+	}
+	return false;
+}
+
+/* Release each direction as soon as the provider has drained it. */
+static bool serial8250_dma_stop(struct serial8250_dma_ctx *ctx, struct device *dev)
+{
+	int rx = ctx->rxchan ? dmaengine_terminate_sync(ctx->rxchan) : 0;
+	int tx = ctx->txchan ? dmaengine_terminate_sync(ctx->txchan) : 0;
+
+	if (ctx->rxchan && !rx) {
+		dma_free_coherent(dmaengine_get_dma_device(ctx->rxchan), ctx->rx_size,
+				  ctx->rx_buf, ctx->rx_addr);
+		dma_release_channel(ctx->rxchan);
+		ctx->rxchan = NULL;
+	}
+
+	if (ctx->txchan && !tx) {
+		dma_unmap_single(dmaengine_get_dma_device(ctx->txchan), ctx->tx_addr,
+				 UART_XMIT_SIZE, DMA_TO_DEVICE);
+		dma_release_channel(ctx->txchan);
+		ctx->txchan = NULL;
+		kfree(ctx->tx_buf);
+	}
+
+	if ((rx || tx) && dev)
+		dev_err(dev, "DMA stop failed (RX %d, TX %d), deferring cleanup\n", rx, tx);
+	return !rx && !tx;
+}
+
+static void serial8250_dma_retry(struct work_struct *work);
+static DECLARE_DELAYED_WORK(serial8250_dma_work, serial8250_dma_retry);
+
+static void serial8250_dma_retry(struct work_struct *work)
+{
+	struct serial8250_dma_ctx *ctx, *next;
+
+	/*
+	 * Only this worker removes entries. Shutdown adds at the head so
+	 * each invocation attempts every previously queued channel once.
+	 * Never hold the list lock across a provider operation.
+	 */
+	mutex_lock(&serial8250_dma_lock);
+	list_for_each_entry_safe(ctx, next, &serial8250_dma_pending, node) {
+		bool done;
+
+		mutex_unlock(&serial8250_dma_lock);
+		done = serial8250_dma_stop(ctx, NULL);
+		mutex_lock(&serial8250_dma_lock);
+		if (!done)
+			continue;
+		list_del(&ctx->node);
+		mutex_unlock(&serial8250_dma_lock);
+		dev_info(ctx->dev, "DMA channels released after retry\n");
+		put_device(ctx->dev);
+		kfree(ctx);
+		module_put(THIS_MODULE);
+		mutex_lock(&serial8250_dma_lock);
+	}
+
+	if (!list_empty(&serial8250_dma_pending))
+		queue_delayed_work(system_freezable_wq, &serial8250_dma_work, HZ);
+	mutex_unlock(&serial8250_dma_lock);
+}
+
+/* Wait for the worker which dropped the last 8250_base reference. */
+static void __exit serial8250_dma_exit(void)
+{
+	cancel_delayed_work_sync(&serial8250_dma_work);
+}
+module_exit(serial8250_dma_exit);
+
 void serial8250_release_dma(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
+	struct serial8250_dma_ctx *ctx;
+	bool done;
 
-	if (!dma)
+	if (!dma || !dma->ctx)
 		return;
 
 	cancel_work_sync(&dma->tx_flush_work);
 	cancel_work_sync(&dma->rx_flush_work);
 
-	/* Release RX resources */
-	dmaengine_terminate_sync(dma->rxchan);
+	ctx = dma->ctx;
+	ctx->rxchan = dma->rxchan;
+	ctx->rx_addr = dma->rx_addr;
+	ctx->rx_buf = dma->rx_buf;
+	ctx->rx_size = dma->rx_size;
+	ctx->txchan = dma->txchan;
+	ctx->tx_addr = dma->tx_addr;
+
+	/* A failed terminate_sync() does not synchronize callbacks. */
+	RCU_INIT_POINTER(ctx->port, NULL);
+	done = serial8250_dma_stop(ctx, p->port.dev);
+	if (!done)
+		synchronize_rcu();
+
 	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		dma->ctx = NULL;
+		dma->rxchan = NULL;
+		dma->rx_buf = NULL;
 		dma->rx_running = 0;
 		dma->rx_terminating = false;
 		dma->rx_pause_pending = false;
-	}
-	dma_free_coherent(dmaengine_get_dma_device(dma->rxchan), dma->rx_size,
-			  dma->rx_buf, dma->rx_addr);
-	dma_release_channel(dma->rxchan);
-	dma->rxchan = NULL;
-
-	/* Release TX resources */
-	dmaengine_terminate_sync(dma->txchan);
-	dma_unmap_single(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
-			 UART_XMIT_SIZE, DMA_TO_DEVICE);
-	dma_release_channel(dma->txchan);
-	dma->txchan = NULL;
-	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		dma->txchan = NULL;
 		dma->tx_running = 0;
 		dma->tx_terminating = false;
 		dma->tx_paused_for_flush = false;
-		uart_xmit_unblock(&p->port);
+		if (ctx->txchan)
+			ctx->tx_buf = uart_xmit_detach(&p->port);
+		else
+			uart_xmit_unblock(&p->port);
+	}
+
+	if (done) {
+		kfree(ctx);
+		return;
 	}
 
-	dev_dbg_ratelimited(p->port.dev, "dma channels released\n");
+	/* Keep the DMA slave and callback code alive beyond port removal. */
+	ctx->dev = get_device(p->port.dev);
+	ctx->mapbase = p->port.mapbase;
+	ctx->iobase = p->port.iobase;
+	__module_get(THIS_MODULE);
+	guard(mutex)(&serial8250_dma_lock);
+	list_add(&ctx->node, &serial8250_dma_pending);
+	queue_delayed_work(system_freezable_wq, &serial8250_dma_work, HZ);
 }
 EXPORT_SYMBOL_GPL(serial8250_release_dma);
diff --git a/drivers/tty/serial/8250/8250_mtk.c b/drivers/tty/serial/8250/8250_mtk.c
index 1fe0644aff14..fdbd6e9a8696 100644
--- a/drivers/tty/serial/8250/8250_mtk.c
+++ b/drivers/tty/serial/8250/8250_mtk.c
@@ -143,7 +143,7 @@ static void mtk8250_rx_dma(struct uart_8250_port *up)
 		return;
 	}
 
-	dmaengine_desc_set_callback(desc, serial8250_rx_dma_callback, NULL, up);
+	dmaengine_desc_set_callback(desc, serial8250_rx_dma_callback, NULL, dma->ctx);
 
 	dma->rx_cookie = dmaengine_submit(desc);
 
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 208284ba01fd..a02620dd8ebd 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1077,7 +1077,7 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 		return -EBUSY;
 
 	dma->rx_running = 1;
-	dmaengine_desc_set_callback(desc, serial8250_rx_dma_callback, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_rx_dma_callback, NULL, dma->ctx);
 
 	dma->rx_cookie = dmaengine_submit(desc);
 
@@ -1190,7 +1190,7 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	dma->tx_running = 1;
 	dma->tx_flushed = false;
 
-	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, dma->ctx);
 
 	dma->tx_cookie = dmaengine_submit(desc);
 	dma_async_issue_pending(dma->txchan);
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index b26a722520af..5be415a1c084 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2370,12 +2370,6 @@ int serial8250_do_startup(struct uart_port *port)
 
 	guard(serial8250_rpm)(up);
 
-	/* The previous shutdown has drained DMA and its callbacks. */
-	scoped_guard(uart_port_lock_irqsave, port) {
-		if (up->dma)
-			up->dma->shutting_down = false;
-	}
-
 	serial8250_startup_special(port);
 
 	/*
@@ -2464,6 +2458,10 @@ static int serial8250_startup(struct uart_port *port)
 	struct uart_8250_port *up = up_to_u8250p(port);
 	int ret;
 
+	/* Even PIO must not race an old transfer on this UART. */
+	if (serial8250_dma_busy(port))
+		return -EBUSY;
+
 	if (port->startup)
 		ret = port->startup(port);
 	else
diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index b626b65a3cee..86844b037a6e 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -155,7 +155,8 @@ static void uart_xmit_enable(struct uart_port *port)
  * write_room() reports zero and write()/put_char() accept no data meanwhile.
  * Line-discipline write wakeups are deferred until the reservation is released.
  *
- * The driver must unblock after retiring the transfer, including on shutdown.
+ * The driver must unblock after retiring the transfer, or detach the
+ * buffer during shutdown if termination failed.
  * Serial core separately gates writes and wakeups until startup or resume
  * has made the port ready.
  * Repeated calls are idempotent, not nested reservations.
@@ -362,6 +363,33 @@ static int uart_alloc_xmit_buf(struct tty_port *port)
 	return 0;
 }
 
+static u8 *uart_take_xmit_buf(struct tty_port *port)
+{
+	u8 *buf = port->xmit_buf;
+
+	port->xmit_buf = NULL;
+	INIT_KFIFO(port->xmit_fifo);
+	return buf;
+}
+
+/**
+ * uart_xmit_detach - take ownership of TX storage still in use by DMA
+ * @port: UART being shut down
+ *
+ * If shutdown cannot stop DMA, discard queued output and keep the old
+ * storage out of both the close and resume paths. The caller must kfree()
+ * the returned buffer after DMA has stopped and the mapping is released.
+ *
+ * Context: driver's shutdown callback with @port->lock held.
+ */
+u8 *uart_xmit_detach(struct uart_port *port)
+{
+	lockdep_assert_held_once(&port->lock);
+	port->state->xmit_blocked = false;
+	return uart_take_xmit_buf(&port->state->port);
+}
+EXPORT_SYMBOL_GPL(uart_xmit_detach);
+
 static void uart_free_xmit_buf(struct tty_port *port)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);
@@ -376,9 +404,7 @@ static void uart_free_xmit_buf(struct tty_port *port)
 	 * can end up in printk() recursion.
 	 */
 	uport = uart_port_ref_lock(state, &flags);
-	xmit_buf = port->xmit_buf;
-	port->xmit_buf = NULL;
-	INIT_KFIFO(port->xmit_fifo);
+	xmit_buf = uart_take_xmit_buf(port);
 	uart_port_unlock_deref(uport, flags);
 
 	kfree(xmit_buf);
@@ -2657,7 +2683,10 @@ int uart_resume_port(struct uart_driver *drv, struct uart_port *uport)
 			/* Protected by port mutex for now */
 			struct tty_struct *tty = port->tty;
 
-			ret = ops->startup(uport);
+			/* Shutdown may have detached a still-mapped TX buffer. */
+			ret = port->xmit_buf ? 0 : uart_alloc_xmit_buf(port);
+			if (!ret)
+				ret = ops->startup(uport);
 			if (ret == 0) {
 				if (tty)
 					uart_change_line_settings(tty, state, NULL);
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index dcd908dd0ffc..f6d49c5bcaa5 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -215,9 +215,9 @@ struct gpio_desc;
  *	storage until the driver calls uart_xmit_unblock().
  *
  *	Release the reservation only after the transfer and its callbacks have
- *	retired and any required DMA synchronization has completed. Shutdown must
- *	also retire the transfer and release the reservation before returning,
- *	since serial core then frees the transmit buffer. Serial core separately
+ *	retired and any required DMA synchronization has completed. Shutdown
+ *	must also release the reservation or take ownership of the buffer
+ *	with uart_xmit_detach() if termination failed. Serial core separately
  *	gates writes and wakeups until startup or resume has made the port ready.
  *
  *	Locking: @port->lock taken.
@@ -942,6 +942,7 @@ static inline void uart_write_wakeup_if_needed(struct uart_port *port)
 
 void uart_xmit_block(struct uart_port *port);
 void uart_xmit_unblock(struct uart_port *port);
+u8 *uart_xmit_detach(struct uart_port *port);
 
 /**
  * enum UART_TX_FLAGS -- flags for uart_port_tx_flags()

-- 
2.53.0

