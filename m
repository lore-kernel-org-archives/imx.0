Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654812;
	b=p/NPVF53gqO6DVyDBerdQZreN5swlIG4Tzhch/U8KQiE0vm/9c7lLOsjk3pTe8Ktkqxo
	 XgSdhLVOJVACacWmxZdjcSCCdAm8vqpaWjeL6lQ+iLIwMWaKiE5yflBrCXo3/js26cFWG
	 lZfZPM+/WUfWJMCULj8n6tQUS53yRW+2K133SBFyB6HAgi+OV4gxoYIkOQLmIYzJzszKu
	 J1cwjxE40DZZ9Fe/sTny11/H65udJt2/rxrIWz4ysQeRkdEN+1dpTelteD6lwDBVzEj9K
	 kaGBc5nhyEAeZV51zkZMtnewcWc7ZouJyJyZ144shMLohGzljhGyd0jpiyP+5rJ1N9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Lt8pgAnqnHrA/6IMMLIBJzsEBh9mZzCEXC9urqxWLbo=;
	b=hVGnHg/r0a7JJWCHwxTdjy7GC4We5EdZRq8ae2KmRmq3MZ9W+msttgjzZdkpFVwdIgYm
	 o9m2olGytoHlbbCr4qDuuq1fWSD780XYYyogHIfrHpCA/+dhTLEHtbU5S8PQaQo5obug9
	 pBdkye9yprilxqfO3UA8SG7GTzNMQm8gqzjMgXThMT70gBJDEJ40NIBdFdG9YoiDIHY87
	 7HPzE0WnJcdW3G+oq38TXm1pxVU0MXDedmFMR4sSfOLWzsgdrztzNjCCaeER/iYV3FvQU
	 8ALAk49+EjR71vdpFMtUC6uBuHIqS8w9gBFE2E3+vc1zNfRyNK67u9hjWz26IinknZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zeOqJS98;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C952606A68C
	for <imx@lists.linux.dev>; Sat, 19 Dec 2026 04:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C952606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zeOqJS98
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-721abbc688fso978215eaf.3
        for <imx@lists.linux.dev>; Fri, 18 Dec 2026 20:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654810; x=1798259610; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lt8pgAnqnHrA/6IMMLIBJzsEBh9mZzCEXC9urqxWLbo=;
        b=zeOqJS98TSvInnEM9Wn6JO2KsxnJxpEYEb4og2Qf+SDka79wytzsfswGPyqABUvhh3
         mrYhPWj5+NkMYNJHFEYu6IW08lDuSM9FX6CNR4BD47vrYooY9Ikds8CnDBHqfAHTBH+T
         JOT95ChwHkDkYe7sBjilRqWUJC6MrbE9BMh1QK9kbb2oZNpkqxhOb1j9hxDgcV8wSHQl
         4ecQYZ33Yv2hmnh7MljWRWy72oVImQgSYLPlAfgfS3GZWNknypz8p/zDLJMSsDArD70D
         moD5ZyLAdaiAlVNPtza/wDTGhDlLe/5narZAzRt0Ua2XHpgegBGoilhHOvXHmmmX4Hnl
         wn5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654810; x=1798259610;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lt8pgAnqnHrA/6IMMLIBJzsEBh9mZzCEXC9urqxWLbo=;
        b=tKD2T9Ml7Vy+TlXKFMwJtPiT2ZW1o8D7CN7tuxxEs+fKVdtx1gVlxSlohL5dmjOAgZ
         7TG6PF35jMNLMjDBxhw4ZyrMrEtzhosVDuf1uwfO0n/oB/xlUJ9qe+37ijNM31S2qWMd
         8xszoUi8/iaQbMVG+ynMr3kHoL0081XHCn7RMEDfYQdKu/sd+InTDHIFa4IGg773tJ9j
         /sOBbzYGvdrW79M+sldLBsJhjneB5IuK1jWup7gVmsBWIQqGnrenQn1RF5oxK4fjiV9e
         AvwnyqP55ogGmGc1AETjAHUlptO5YR4Jm/UgCpBh36oP7xGiVBhfd/CELzfhj8BviwW1
         hw/w==
X-Forwarded-Encrypted: i=1; AL+hErHOMlagU5Ghm3aMDK/iS+uegHnD0ZnvRE08DGxa8tWlSWscmotrOMPgXFcl1P0jnJ9/ygE=@lists.linux.dev
X-Gm-Message-State: AB4q+uHiRwm6IcF5KFY+HTmwTR1oMjKO6zq8n8dqb3NlhsjX9DO28Wq3
	u/+OPSFDicBzFdhWcOuGspuYtC8ktROBF/HH3/awDYirgJetGn8zU/J3
X-Gm-Gg: AZFdTZdKU3ngppl6Zn5g2rkg+q/EGC6w23JE0eO6oL3e0EQoeijh1kEY/0EB72DOwNi
	QAxMyA8ac7rtc5DfPdKV330k5kU2brMJFNwgXT8dCQkS2G6brDVPQ/+MGGVnO1SrIxkZlYLxSei
	k8ZI62kE+lMJpMyyRMFb7+kmUJQGujvkFELCk9fV7udyqMy0h03k61IUHTGE4juZ1fsxPDJZEbE
	omoCM8569bw3EN5FwrHHQQ9+CY9sK9LGNf16XJ5iXBxXQAQfJIXklEKpTEns8I+IC8IZDjauJUA
	dlvn+G/JhNrW0qRkUAI6ZY+GnoPejl2/iaIu8shPl3D74wL5esR01QWid2+ge2zQN66o37NzqrQ
	+lMcfNtdmqKywNaoOWgoSQi0ydS3yOPkOk+bs2Zw7rCAvXiCn/HJGw1VJ+CTqhP4kHalfVu0ipD
	IE9joJqGJo6E5xJIEjjqwry/Izdv4kiXoeo8g/K4jwbyVmVdP1WqdF6j8y/i8u4CL8UgdB5F28E
	iEljoyL4zdebuQ6iPC5EuCDBUpAlXLWIg2Qoz6JEI23kcQEgiQoTcd1J8+QmhzlvFUyMtRjN53d
	d576pPlIAg9D5+HDXh7ygz6FFvplXWYWJvFL8AP6aeYxUlm8NEpYa8GJt05jT8G/89HPAzJK6f1
	V+hIh4CnKupXfJKifw8lIyMtz1JVjcLoY7diAeXCCwl7HEJCqzTQSVN03rtNCXzghXjxyZYS3cs
	bnAUPR+H2Jh8P2js9stRlfmIXeTSDpyh8N/HTMcinbXZ7D8ixhFRel/+FX9fPhbdFIoz7j/8Zjn
	Jx00VIwwZnY9f1GfSSK8OHqiQ==
X-Received: by 2002:a05:6820:1506:b0:71b:1d8c:af83 with SMTP id 006d021491bc7-72ed6368be5mr267470eaf.0.1797654810338;
        Fri, 18 Dec 2026 20:33:30 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:29 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 21:33:02 -0700
Subject: [PATCH v18 12/15] serial: 8250: drain canceled TX DMA before
 reusing its buffer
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
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-12-02f62c3f636f@gmail.com>
References: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
In-Reply-To: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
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
 John Keeping <jkeeping@inmusicbrands.com>, 
 "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
 Lino Sanfilippo <l.sanfilippo@kunbus.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
 Sean Wang <sean.wang@mediatek.com>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mediatek@lists.infradead.org, 
 linux-rpi-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

A write immediately after a flush can overwrite data still being read
by TX DMA. On ports that do not wait for cancellation, a late callback
can also consume bytes from the next transfer. uart_flush_buffer()
resets the FIFO before calling the driver, and stopping the channel
asynchronously does not drain its callbacks.

N_TTY can sample write_room() before a concurrent flush and submit
the bytes afterwards. Reporting zero room until DMA stops would
break that promise. Allocate a spare FIFO at DMA setup. On flush,
switch to it under the port lock, leaving the mapped buffer alone.
Repeated flushes reset only the current queue. Once DMA releases
the mapping, copy post-flush data back in FIFO order before starting
another transfer.

Use the existing flush worker on all DMA ports. Keep tx_terminating
set until the worker synchronizes the channel. Reuse the restart
path for RS-485 direction control, runtime PM and OMAP register restore.

A failed termination can discard the callback. Retry from delayed
work until termination succeeds or the transfer completes normally.
For providers without a synchronize hook, wait for a tasklet that
detached a completion under the channel lock before termination.
Drain the worker before unmapping the buffer at shutdown.

An unpaused transfer can still write to THR while DLAB selects
the divisor. Check cancellation before a variant changes the clock
or automatic CTS mode. Defer hardware programming and replay the
latest settings, including custom-divisor and clock changes, after
synchronizing DMA. Try the termios and port locks without waiting:
shutdown can hold them while draining the worker. A concurrent flush
switches buffers immediately but delays stopping the channel until
register programming finishes.

Save the first old termios by value across retries. Subsequent
requests can replace an unvalidated speed, and a clock update may
have no old settings at all. Without the original fallback, an
unsupported speed gets clipped to the port limit instead of returning
to the previous baud rate. Recheck DTR and RTS if validation restores
B0, since the original request may have raised both lines.

Check submission before issuing DMA on generic and OMAP ports. On
failure return the mapped ranges to the CPU, clear tx_running and
leave the DMA payload in the FIFO for PIO. On OMAP hardware needing
a kick, the first byte has already been dequeued and is written
separately even if submission fails.

Normal transfers still use the FIFO directly. Synchronize only the
occupied ranges after preparing the descriptor and before submitting
it, when the provider can first start the transfer. Save the starting
offset so completion and cancellation return the same ranges to CPU
ownership even if the FIFO wrapped or a flush reset its indices.

The race was found by inspecting cancellation and restart while preparing
H616 UART DMA support.

Fixes: a424a34b8fad ("serial: 8250: Fix TX deadlock when using DMA")
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  15 ++-
 drivers/tty/serial/8250/8250_dma.c  | 259 ++++++++++++++++++++++++++----------
 drivers/tty/serial/8250/8250_omap.c |  14 +-
 drivers/tty/serial/8250/8250_port.c |  85 ++++++++----
 drivers/tty/serial/serial_core.c    |  65 +++++++--
 include/linux/serial_core.h         |   1 +
 6 files changed, 319 insertions(+), 120 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 24e901a9a6e7..c2002cb89999 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -13,6 +13,7 @@
 #include <linux/serial_8250.h>
 #include <linux/serial_core.h>
 #include <linux/tty.h>
+#include <linux/workqueue.h>
 
 #include "../serial_mctrl_gpio.h"
 
@@ -52,17 +53,25 @@ struct uart_8250_dma {
 
 	size_t			rx_size;
 	size_t			tx_size;
+	size_t			tx_offset;
+	u8			*tx_spare;
 
 	struct uart_8250_port	*port;
-	struct work_struct	tx_flush_work;
+	struct delayed_work	tx_flush_work;
+	struct ktermios		old_termios;
 
 	unsigned char		tx_running;
 	unsigned char		tx_err;
 	unsigned char		rx_running;
 	/* Protected by the UART port lock. */
 	bool			tx_terminating;
+	bool			tx_retry;
 	bool			tx_paused_for_flush;
+	bool			setting_termios;
+	bool			termios_pending;
+	bool			old_termios_valid;
 	bool			shutting_down;
+	bool			tx_flushed;
 };
 
 /* Suspend and live port reconfiguration retain the receiving tty. */
@@ -407,7 +416,9 @@ static inline int is_omap1510_8250(struct uart_8250_port *pt)
 #ifdef CONFIG_SERIAL_8250_DMA
 extern int serial8250_tx_dma(struct uart_8250_port *);
 extern void serial8250_tx_dma_flush(struct uart_8250_port *);
-void serial8250_tx_dma_callback(void *param);
+int serial8250_tx_dma_submit(struct uart_8250_port *p, struct dma_async_tx_descriptor *desc);
+void serial8250_tx_dma_sync_buffer(struct uart_8250_port *p,
+				   struct scatterlist *sgl, unsigned int nents);
 extern int serial8250_rx_dma(struct uart_8250_port *);
 extern void serial8250_rx_dma_flush(struct uart_8250_port *);
 extern int serial8250_request_dma(struct uart_8250_port *);
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 00cbccf0539e..7d7500e3d856 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -4,6 +4,7 @@
  *
  * Copyright (C) 2013 Intel Corporation
  */
+#include <linux/rcupdate.h>
 #include <linux/tty.h>
 #include <linux/tty_flip.h>
 #include <linux/serial_reg.h>
@@ -11,28 +12,110 @@
 
 #include "8250.h"
 
-void serial8250_tx_dma_callback(void *param)
+/* A FIFO transfer can wrap once. Return only the ranges given to DMA. */
+static void serial8250_tx_dma_sync_for_cpu(struct uart_8250_dma *dma)
 {
-	struct uart_8250_port	*p = param;
-	struct uart_8250_dma	*dma = p->dma;
+	struct device *dev = dmaengine_get_dma_device(dma->txchan);
+	size_t len = min(dma->tx_size, UART_XMIT_SIZE - dma->tx_offset);
+
+	dma_sync_single_range_for_cpu(dev, dma->tx_addr, dma->tx_offset, len,
+				      DMA_TO_DEVICE);
+	if (len < dma->tx_size)
+		dma_sync_single_range_for_cpu(dev, dma->tx_addr, 0, dma->tx_size - len,
+					      DMA_TO_DEVICE);
+}
+
+/*
+ * A flush can race a writer that has already sampled write_room(). Keep
+ * the full FIFO available on separate storage until DMA releases its
+ * mapping, then move only the post-flush bytes back, in FIFO order.
+ */
+static void serial8250_tx_dma_restore(struct uart_8250_port *p)
+{
+	struct tty_port *tport = &p->port.state->port;
+	struct uart_8250_dma *dma = p->dma;
+	unsigned int count;
+
+	lockdep_assert_held_once(&p->port.lock);
+	if (!dma->tx_flushed)
+		return;
+
+	count = kfifo_out_peek(&tport->xmit_fifo, tport->xmit_buf, UART_XMIT_SIZE);
+	kfifo_init(&tport->xmit_fifo, tport->xmit_buf, UART_XMIT_SIZE);
+	kfifo_dma_in_finish(&tport->xmit_fifo, count);
+	dma->tx_flushed = false;
+}
 
-	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
-				UART_XMIT_SIZE, DMA_TO_DEVICE);
+static void serial8250_tx_dma_callback(void *param)
+{
+	struct uart_8250_port *p = param;
+	struct uart_8250_dma *dma = p->dma;
 
 	guard(uart_port_lock_irqsave)(&p->port);
 
-	if (dma->tx_terminating)
+	if (dma->tx_terminating) {
+		/* A normal completion can race a failed termination. */
+		if (dma->tx_retry) {
+			p->port.icount.tx += dma->tx_size;
+			dma->tx_retry = false;
+		}
+		return;
+	}
+	if (!dma->tx_running)
 		return;
 
+	serial8250_tx_dma_sync_for_cpu(dma);
 	dma->tx_running = 0;
 
-	uart_xmit_advance(&p->port, dma->tx_size);
-
-	uart_write_wakeup_if_needed(&p->port);
+	if (dma->tx_flushed) {
+		p->port.icount.tx += dma->tx_size;
+		serial8250_tx_dma_restore(p);
+	} else {
+		uart_xmit_advance(&p->port, dma->tx_size);
+		uart_write_wakeup_if_needed(&p->port);
+	}
 
 	serial8250_tx_dma_restart(p, dma->tx_dma == serial8250_tx_dma);
 }
-EXPORT_SYMBOL_GPL(serial8250_tx_dma_callback);
+
+int serial8250_tx_dma_submit(struct uart_8250_port *p, struct dma_async_tx_descriptor *desc)
+{
+	struct uart_8250_dma *dma = p->dma;
+	int ret;
+
+	dma->tx_running = 1;
+	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
+	dma->tx_cookie = dmaengine_submit(desc);
+	ret = dma_submit_error(dma->tx_cookie);
+	if (ret) {
+		serial8250_tx_dma_sync_for_cpu(dma);
+		dma->tx_running = 0;
+		return ret;
+	}
+
+	dma_async_issue_pending(dma->txchan);
+	return 0;
+}
+EXPORT_SYMBOL_GPL(serial8250_tx_dma_submit);
+
+void serial8250_tx_dma_sync_buffer(struct uart_8250_port *p,
+				   struct scatterlist *sgl, unsigned int nents)
+{
+	struct uart_8250_dma *dma = p->dma;
+	struct device *dev = dmaengine_get_dma_device(dma->txchan);
+	struct scatterlist *sg;
+	unsigned int i;
+
+	/* DMA reads the FIFO directly; its occupied ranges remain reserved. */
+	dma->tx_offset = sg_dma_address(sgl) - dma->tx_addr;
+	for_each_sg(sgl, sg, nents, i) {
+		size_t offset = sg_dma_address(sg) - dma->tx_addr;
+
+		dma_sync_single_range_for_device(dev, dma->tx_addr, offset,
+						 sg_dma_len(sg), DMA_TO_DEVICE);
+	}
+}
+EXPORT_SYMBOL_GPL(serial8250_tx_dma_sync_buffer);
 
 /*
  * Some controllers (notably classic DW DMA) can invoke the callback
@@ -152,15 +235,13 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
-	dma->tx_running = 1;
-	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
-
-	dma_sync_single_for_device(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
-				   UART_XMIT_SIZE, DMA_TO_DEVICE);
+	/* The provider may start a queued transfer as soon as we submit it. */
+	serial8250_tx_dma_sync_buffer(p, sgl, ret);
 	serial8250_do_prepare_tx_dma(p);
 
-	dma->tx_cookie = dmaengine_submit(desc);
-	dma_async_issue_pending(dma->txchan);
+	ret = serial8250_tx_dma_submit(p, desc);
+	if (ret)
+		goto err;
 	serial8250_clear_THRI(p);
 	dma->tx_err = 0;
 
@@ -170,17 +251,56 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	return ret;
 }
 
+static void serial8250_dma_synchronize(struct dma_chan *chan)
+{
+	if (chan->device->device_synchronize)
+		dmaengine_synchronize(chan);
+	else
+		/* A tasklet may have detached a completion before termination. */
+		synchronize_rcu();
+}
+
 static void serial8250_tx_dma_flush_work(struct work_struct *work)
 {
-	struct uart_8250_dma *dma = container_of(work, struct uart_8250_dma, tx_flush_work);
+	struct uart_8250_dma *dma = container_of(to_delayed_work(work), struct uart_8250_dma,
+						 tx_flush_work);
 	struct uart_8250_port *p = dma->port;
+	bool replay;
+
+	/* A failed stop may have discarded the descriptor and its callback. */
+	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		if (dma->shutting_down)
+			return;
+		if (dma->tx_retry && dmaengine_terminate_async(dma->txchan)) {
+			dev_err_ratelimited(p->port.dev, "retrying TX DMA termination\n");
+			schedule_delayed_work(&dma->tx_flush_work, msecs_to_jiffies(100));
+			return;
+		}
+		dma->tx_retry = false;
+	}
 
-	dmaengine_synchronize(dma->txchan);
+	serial8250_dma_synchronize(dma->txchan);
+
+	/* Keep TX fenced, but DLAB is safe once the channel is quiescent. */
+	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		if (dma->shutting_down)
+			return;
+		dma->tx_paused_for_flush = true;
+		replay = dma->termios_pending;
+	}
+	if (replay && !uart_try_reapply_termios(&p->port)) {
+		schedule_delayed_work(&dma->tx_flush_work, msecs_to_jiffies(10));
+		return;
+	}
+	serial8250_tx_dma_sync_for_cpu(dma);
 
 	guard(serial8250_rpm)(p);
 	guard(uart_port_lock_irqsave)(&p->port);
+	dma->termios_pending = false;
 	dma->tx_terminating = false;
 	dma->tx_paused_for_flush = false;
+	serial8250_tx_dma_restore(p);
+
 	/* Only direction control and TX runtime PM need a final idle IRQ. */
 	serial8250_tx_dma_restart(p, p->em485 || (p->capabilities & UART_CAP_RPM));
 }
@@ -189,57 +309,31 @@ void serial8250_tx_dma_flush(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
 	bool paused;
-	int ret;
 
 	if (!dma->tx_running)
 		return;
 
-	/*
-	 * kfifo_reset() has been called by the serial core, avoid
-	 * advancing and underflowing in serial8250_tx_dma_callback().
-	 */
-	dma->tx_size = 0;
-
-	/*
-	 * We can't use `dmaengine_terminate_sync` because `uart_flush_buffer` is
-	 * holding the uart port spinlock.
-	 */
-	if (p->rs485_start_tx && !dma->shutting_down && !p->tx_shutdown) {
-		/* A paused channel cannot write THR while DLAB selects DLL. */
-		paused = !dmaengine_pause(dma->txchan);
-
-		/*
-		 * Cancellation can suppress the callback that requests the
-		 * final TX interrupt. Don't change direction or submit more
-		 * data until DMA can no longer refill the FIFO. TIOCSRS485
-		 * can enable emulation after the flush even on a port
-		 * without RS-485 GPIOs.
-		 */
-		ret = dmaengine_terminate_async(dma->txchan);
-		if (ret) {
-			if (paused)
-				dmaengine_resume(dma->txchan);
-			return;
-		}
-		dma->tx_running = 0;
-		dma->tx_paused_for_flush = paused;
-		dma->tx_terminating = true;
-		schedule_work(&dma->tx_flush_work);
-		return;
+	/* The core reset the FIFO indices, but DMA may still read its storage. */
+	if (!dma->tx_flushed) {
+		kfifo_init(&p->port.state->port.xmit_fifo, dma->tx_spare, UART_XMIT_SIZE);
+		dma->tx_flushed = true;
 	}
+	if (dma->shutting_down || p->tx_shutdown || dma->setting_termios)
+		return;
 
-	dmaengine_terminate_async(dma->txchan);
+	/* Keep the divisor latch accessible while cancellation drains. */
+	paused = p->rs485_start_tx && !dmaengine_pause(dma->txchan);
+	dma->tx_retry = dmaengine_terminate_async(dma->txchan) != 0;
+	if (dma->tx_retry && paused) {
+		dmaengine_resume(dma->txchan);
+		paused = false;
+	}
 
-	/*
-	 * The callback might or might not run. If it doesn't run, we need to ensure
-	 * that `tx_running` is cleared so that we can schedule new transactions.
-	 * If it does run, then the zombie callback will clear `tx_running` again
-	 * and perform a no-op since `tx_size` was cleared above.
-	 *
-	 * In either case, we ASSUME the DMA transaction will terminate before we
-	 * issue a new `serial8250_tx_dma`.
-	 */
+	/* Synchronization can sleep, but the caller holds the port lock. */
 	dma->tx_running = 0;
+	dma->tx_paused_for_flush = paused;
+	dma->tx_terminating = true;
+	schedule_delayed_work(&dma->tx_flush_work, 0);
 }
 
 int serial8250_rx_dma(struct uart_8250_port *p)
@@ -365,23 +459,39 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
-	/* TX buffer */
+	/* flush_buffer cannot allocate under the port lock. */
+	dma->tx_spare = kmalloc(UART_XMIT_SIZE, GFP_KERNEL);
+	if (!dma->tx_spare) {
+		ret = -ENOMEM;
+		goto free_rx;
+	}
+
 	dma->tx_addr = dma_map_single(tx_dev, p->port.state->port.xmit_buf,
 				      UART_XMIT_SIZE, DMA_TO_DEVICE);
 	if (dma_mapping_error(tx_dev, dma->tx_addr)) {
-		dma_free_coherent(rx_dev, dma->rx_size,
-				  dma->rx_buf, dma->rx_addr);
+		kfree(dma->tx_spare);
+		dma->tx_spare = NULL;
 		ret = -ENOMEM;
-		goto err;
+		goto free_rx;
 	}
+	dma_sync_single_for_cpu(tx_dev, dma->tx_addr, UART_XMIT_SIZE, DMA_TO_DEVICE);
 
 	dma->port = p;
-	INIT_WORK(&dma->tx_flush_work, serial8250_tx_dma_flush_work);
-	scoped_guard(uart_port_lock_irqsave, &p->port)
+	INIT_DELAYED_WORK(&dma->tx_flush_work, serial8250_tx_dma_flush_work);
+
+	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		dma->tx_terminating = false;
+		dma->tx_retry = false;
+		dma->tx_paused_for_flush = false;
+		dma->tx_flushed = false;
+		dma->termios_pending = false;
 		dma->shutting_down = false;
+	}
 	dev_dbg_ratelimited(p->port.dev, "got both dma channels\n");
 
 	return 0;
+free_rx:
+	dma_free_coherent(rx_dev, dma->rx_size, dma->rx_buf, dma->rx_addr);
 err:
 	dma_release_channel(dma->txchan);
 release_rx:
@@ -397,7 +507,7 @@ void serial8250_release_dma(struct uart_8250_port *p)
 	if (!dma)
 		return;
 
-	flush_work(&dma->tx_flush_work);
+	cancel_delayed_work_sync(&dma->tx_flush_work);
 
 	/* Release RX resources */
 	dmaengine_terminate_sync(dma->rxchan);
@@ -413,7 +523,16 @@ void serial8250_release_dma(struct uart_8250_port *p)
 			 UART_XMIT_SIZE, DMA_TO_DEVICE);
 	dma_release_channel(dma->txchan);
 	dma->txchan = NULL;
-	dma->tx_running = 0;
+	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		dma->tx_running = 0;
+		dma->tx_terminating = false;
+		dma->tx_retry = false;
+		dma->tx_paused_for_flush = false;
+		serial8250_tx_dma_restore(p);
+	}
+
+	kfree(dma->tx_spare);
+	dma->tx_spare = NULL;
 
 	dev_dbg_ratelimited(p->port.dev, "dma channels released\n");
 }
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index e1fc84cebfb1..b3eb78d870a5 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1231,17 +1231,11 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
+	serial8250_tx_dma_sync_buffer(p, &sg, 1);
 	dma->tx_size = sg_dma_len(&sg);
-	dma->tx_running = 1;
-
-	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
-
-	dma->tx_cookie = dmaengine_submit(desc);
-
-	dma_sync_single_for_device(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
-				   UART_XMIT_SIZE, DMA_TO_DEVICE);
-
-	dma_async_issue_pending(dma->txchan);
+	ret = serial8250_tx_dma_submit(p, desc);
+	if (ret)
+		goto err;
 	if (dma->tx_err)
 		dma->tx_err = 0;
 
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 40b831fd1d0c..47396cca52fa 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2792,6 +2792,57 @@ static unsigned int serial8250_get_baud_rate(struct uart_port *port,
 	return uart_get_baud_rate(port, termios, old, min, max);
 }
 
+/*
+ * Check before a variant changes its clock or CTS mode. Flushing the FIFO
+ * still switches buffers immediately, but delay cancellation until the
+ * variant has finished programming the divisor. Otherwise a failed stop
+ * can leave an unpaused DMA transfer targeting the divisor latch.
+ */
+static bool serial8250_begin_termios(struct uart_8250_port *up,
+				    const struct ktermios **old)
+{
+	struct uart_8250_dma *dma = up->dma;
+
+	if (!dma)
+		return true;
+
+	guard(uart_port_lock_irqsave)(&up->port);
+	if (dma->shutting_down)
+		return false;
+	/* A pending full update will also pick up the new UART clock. */
+	if (!old && dma->termios_pending)
+		return false;
+	if (dma->tx_terminating && !dma->tx_paused_for_flush) {
+		/* Later requests replace settings that were never programmed. */
+		if (!dma->termios_pending)
+			dma->old_termios_valid = false;
+		if (old && *old && !dma->old_termios_valid) {
+			dma->old_termios = **old;
+			dma->old_termios_valid = true;
+		}
+		dma->termios_pending = true;
+		return false;
+	}
+	if (dma->termios_pending && dma->old_termios_valid)
+		*old = &dma->old_termios;
+	dma->setting_termios = true;
+	return true;
+}
+
+static void serial8250_end_termios(struct uart_8250_port *up)
+{
+	struct uart_8250_dma *dma = up->dma;
+
+	if (!dma)
+		return;
+
+	guard(uart_port_lock_irqsave)(&up->port);
+	dma->setting_termios = false;
+	dma->termios_pending = false;
+	if (dma->tx_flushed && dma->tx_running)
+		serial8250_tx_dma_flush(up);
+}
+
 /*
  * Note in order to avoid the tty port mutex deadlock don't use the next method
  * within the uart port callbacks. Primarily it's supposed to be utilized to
@@ -2815,7 +2866,10 @@ void serial8250_update_uartclk(struct uart_port *port, unsigned int uartclk)
 		if (!tty_port_initialized(tport))
 			return;
 
-		serial8250_do_set_termios(port, &tty->termios, NULL);
+		if (serial8250_begin_termios(up_to_u8250p(port), NULL)) {
+			serial8250_do_set_termios(port, &tty->termios, NULL);
+			serial8250_end_termios(up_to_u8250p(port));
+		}
 
 		return;
 	}
@@ -2970,28 +3024,11 @@ static void serial8250_set_fcr(struct uart_port *port, struct ktermios *termios)
 	serial_port_out(port, UART_FCR, up->fcr);
 }
 
-/* Keep the settings still used by the UART when DMA prevents a change. */
-static void serial8250_restore_termios(struct ktermios *termios,
-				       const struct ktermios *old)
-{
-	tcflag_t mask = IGNBRK | BRKINT | IGNPAR | PARMRK | INPCK | IXON | IXOFF | IXANY;
-
-	if (!old)
-		return;
-
-	tty_termios_copy_hw(termios, old);
-	termios->c_cflag = (termios->c_cflag & HUPCL) | (old->c_cflag & ~HUPCL);
-	termios->c_iflag = (termios->c_iflag & ~mask) | (old->c_iflag & mask);
-	termios->c_cc[VSTART] = old->c_cc[VSTART];
-	termios->c_cc[VSTOP] = old->c_cc[VSTOP];
-}
-
 void
 serial8250_do_set_termios(struct uart_port *port, struct ktermios *termios,
 		          const struct ktermios *old)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
-	struct uart_8250_dma *dma;
 	unsigned int baud, quot, frac = 0;
 	unsigned long flags;
 	u8 lcr;
@@ -3008,12 +3045,6 @@ serial8250_do_set_termios(struct uart_port *port, struct ktermios *termios,
 	 */
 	scoped_guard(serial8250_rpm, up) {
 		uart_port_lock_irqsave(port, &flags);
-		dma = up->dma;
-		if (dma && dma->tx_terminating && !dma->tx_paused_for_flush) {
-			uart_port_unlock_irqrestore(port, flags);
-			serial8250_restore_termios(termios, old);
-			return;
-		}
 
 		up->lcr = lcr;
 		serial8250_set_trigger_for_slow_speed(port, termios, baud);
@@ -3044,10 +3075,16 @@ static void
 serial8250_set_termios(struct uart_port *port, struct ktermios *termios,
 		       const struct ktermios *old)
 {
+	struct uart_8250_port *up = up_to_u8250p(port);
+
+	if (!serial8250_begin_termios(up, &old))
+		return;
+
 	if (port->set_termios)
 		port->set_termios(port, termios, old);
 	else
 		serial8250_do_set_termios(port, termios, old);
+	serial8250_end_termios(up);
 }
 
 void serial8250_do_set_ldisc(struct uart_port *port, struct ktermios *termios)
diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index c665ef07ba65..c63a8a760280 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -295,6 +295,56 @@ static void uart_change_line_settings(struct tty_struct *tty, struct uart_state
 	}
 }
 
+static void uart_update_b0(struct tty_struct *tty, struct uart_port *uport,
+			   unsigned int old_cflag)
+{
+	unsigned int cflag = tty->termios.c_cflag;
+
+	if ((old_cflag & CBAUD) != B0 && (cflag & CBAUD) == B0) {
+		uart_clear_mctrl(uport, TIOCM_RTS | TIOCM_DTR);
+	} else if ((old_cflag & CBAUD) == B0 && (cflag & CBAUD) != B0) {
+		unsigned int mask = TIOCM_DTR;
+
+		if (!(cflag & CRTSCTS) || !tty_throttled(tty))
+			mask |= TIOCM_RTS;
+		uart_set_mctrl(uport, mask);
+	}
+}
+
+/**
+ * uart_try_reapply_termios - retry programming after asynchronous TX stop
+ * @port: live UART whose shutdown drains the caller
+ *
+ * Use the latest settings, including any custom divisor, and recalculate
+ * CTS after the driver programs flow control. Shutdown may already hold
+ * the port mutex while waiting for this worker, so never wait for it here.
+ *
+ * Return: false if the caller should retry later.
+ */
+bool uart_try_reapply_termios(struct uart_port *port)
+{
+	struct uart_state *state = port->state;
+	struct tty_port *tport = &state->port;
+
+	scoped_guard(tty_port_tty, tport) {
+		struct tty_struct *tty = scoped_tty();
+
+		scoped_cond_guard(rwsem_write_try, return false, &tty->termios_rwsem) {
+			scoped_cond_guard(mutex_try, return false, &tport->mutex) {
+				if (tty_port_initialized(tport) && !(port->flags & UPF_DEAD)) {
+					unsigned int cflag = tty->termios.c_cflag;
+
+					uart_change_line_settings(tty, state, NULL);
+					/* Baud validation can restore B0. */
+					uart_update_b0(tty, port, cflag);
+				}
+			}
+		}
+	}
+	return true;
+}
+EXPORT_SYMBOL_GPL(uart_try_reapply_termios);
+
 static int uart_alloc_xmit_buf(struct tty_port *port)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);
@@ -1876,20 +1926,7 @@ static void uart_set_termios(struct tty_struct *tty,
 		return;
 
 	uart_change_line_settings(tty, state, old_termios);
-	/* reload cflag from termios; port driver may have overridden flags */
-	cflag = tty->termios.c_cflag;
-
-	/* Handle transition to B0 status */
-	if (((old_termios->c_cflag & CBAUD) != B0) && ((cflag & CBAUD) == B0))
-		uart_clear_mctrl(uport, TIOCM_RTS | TIOCM_DTR);
-	/* Handle transition away from B0 status */
-	else if (((old_termios->c_cflag & CBAUD) == B0) && ((cflag & CBAUD) != B0)) {
-		unsigned int mask = TIOCM_DTR;
-
-		if (!(cflag & CRTSCTS) || !tty_throttled(tty))
-			mask |= TIOCM_RTS;
-		uart_set_mctrl(uport, mask);
-	}
+	uart_update_b0(tty, uport, old_termios->c_cflag);
 }
 
 /*
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index c11a1209d86c..09ab1e95ed4a 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -1058,6 +1058,7 @@ enum UART_TX_FLAGS {
 /*
  * Baud rate helpers.
  */
+bool uart_try_reapply_termios(struct uart_port *port);
 void uart_update_timeout(struct uart_port *port, unsigned int cflag,
 			 unsigned int baud);
 unsigned int uart_get_baud_rate(struct uart_port *port, struct ktermios *termios,

-- 
2.53.0

