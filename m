Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400223;
	b=DmQDDObg2s/qartl91PV54pYBTe8l73qdbR+KdPKQaKXi56GzXb1ptNftQai6sbqgIDT
	 LzRMPdPzT3zSsYtMZ8YNY8TKWR/lXMyVCdb8phyvN61GBUbpoysOvzGxIhi+FzXdt7Ghe
	 j3upbsWpGGX4B4UXDFK8ZUFEq4tAzZEeW9q0L9/nkABXaYi4k+rDrkjC5L66oh3gzm71R
	 CEEqyF75n/U14SW5tbl+AMEmarsWw4g+N+/G0IjUbZY+8zQY/cLr08S1waMd9CEFG/58F
	 +ECdpTOwZiH+ydQhxtCbrmfPy4VwN5j3QLSnyEVA8cvs5uQyET7lvfluyIX+/TkfjZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Z1i7eVJZBNCcZfjK5sFAf596LOU2mAsWCc4FL62NRAs=;
	b=ibhcB9gyK+3o1YIfYfYFMXUlUtuGlnu1Q6fTIzgB2bsunltwg6cStufuKA8KiS6FOlXg
	 LQkiO/DaiCeSdDXdh1LXf1OZQQ8TdlAwJbrKLCnBwCIHtSnKVxc6l5Oe3z0Vzl3/P3G+b
	 OYntmwmfC9VbYExWazuUD/cc9cidcOjsvQYTr5xZr6xZZW1WPJL055pl7rHyd5oVJTEnm
	 62cAhf3eKGAByHISDfr8UoVClksZC7JT2Gg63yrsPhfHIglyyxwNaHKJ0gqslJWZGhByJ
	 wsoBTzQCpjb/B16xCFB663kv5hvRp0WubsvMk0/H4sKIlvJ5/s25umIPh3WPVeYsQaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iWZgCmE/";
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D6FC606A332
	for <imx@lists.linux.dev>; Wed, 16 Dec 2026 05:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D6FC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWZgCmE/
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4877837890fso871315fac.2
        for <imx@lists.linux.dev>; Tue, 15 Dec 2026 21:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797400221; x=1798005021; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z1i7eVJZBNCcZfjK5sFAf596LOU2mAsWCc4FL62NRAs=;
        b=iWZgCmE/UaZb0+AV2kK1zj/KsDFZItY7j1XARCxtl2YrgBIpQ88YoWZt4GSQ+rCrzp
         k8RS/2oNpRzIcUIaFNbzUaSdFWA7kypJnwmaZuamKlX1Y6d34wulXIjvtSSvanMeyi2D
         USpIl3guuWZOYkOogJfwqmFXZA62gpOJC+y/EEMSOVThiVqYznqGmMt1kVHvmHuurbAB
         PeQM8XU+vTpFqPshavJLD/ddSvUgXig0uIgxyj18ezX4OjPnVYk4vo4KckmWTiH6eUVL
         6yPTHHhL2fHgLQw1mOLqLSPPbrspvGnZh8Vow0ps+PzFOp3hAQK83sJa2/IjyvaI2QWi
         bEgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400221; x=1798005021;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1i7eVJZBNCcZfjK5sFAf596LOU2mAsWCc4FL62NRAs=;
        b=tKA7ldPsJJd6+W89KhY44t3tZjctucELhLeCWgJwdLhqBlQ35mgNtf3Y4IqoFv8f94
         2ZgaYK2+GDNNSWez85URWwajGdgProAzjXDbKFFZ8YATWrVFpuKi7caPQ0caeUgY1cEp
         5btmzat6YTAiVRg5TizJ76OkiOLbtU60cIc1mjnSL/hkkDIZWi03awRYQoobrbNtKMOu
         lqwc9B+v1sYFANngUUzY4dDtGzoyCExTsBSxZ6Zuk5o1Kao0WprpC9TTRmd2XaWlfn8z
         Hj5lB3a3YduiFgmg9dVobZ7dJlo4BkoTbR5SRX9aMcQGNUBhgrXp0OlLMBWDLJiZkbGk
         D5kA==
X-Forwarded-Encrypted: i=1; AL+hErG5yrSSOjHnV1sPi5m3QxnhKA9J7IoOLnhOigHjbCM1PMpc5k1olMcM6sw02UEjNjVK3Is=@lists.linux.dev
X-Gm-Message-State: AB4q+uEfV6gO33ejvCiYwEUvu2NIpk3bjWhspYOqLt9FQ5AZV6gJdY0u
	ds7sT6vEcxmwLSr0+sMIAjomMNNV8OK2wPIVcz8yauCpJj/w3vCtRHZS
X-Gm-Gg: AZFdTZdrjag0T0otwtMvkT7wfsH0g2k/5I4SBljUikq8IS0Kmb9m90DB03/i8nGY92V
	Rix+ecAmPjjhqfdrhhGgJgXLpRUDsAiq35N7u5zzWvVlkp3M5yiOeKltctSqCbUfe5ww08bEyTj
	Dh/GqbBFBFnna3oZjQFIL9N3SC3Ri6HlLoVZH096gNJkdQz4ySmziWbtXFyU3j7bu95hWuliSEn
	I0FMZBqJ4D8SMD/Bzh/f7O/D9dc+/ntzaQT/15AtA9kLl3snN7TDLyqZHOYdImchaKUInRf26GL
	sp2OeXIZz6OezyzXeFxdS96U6q4VPNwprBCdlhHPZ1Zd7Qj4ZBBP0hPTsxiPzUD4UqrSJach1+a
	rcA4126k1Mg7CcAppzDx5ne6veJuxfd3hQy8zfQ7qUogyOEP1YAQwY7XXHXUJ3TiLHgp2vz7nkB
	OkI+YRU0ziCQnbgbqMGYbW6ZnCx2xcIjgTZhRyxjRMCQP9rtk1uNsM573nE+kzW3YoK7WIs2Buk
	p98kE2agQPdgG9ee/QFHf6nyklje01BYmrN61K54g+vLuJNU0XbHQSp/maGryGlRg7e8ixlbBqh
	v29jgxQTSsSxsMtSjyf4l9s7f5VEBi1R1X8DTbdhfUM/4auovZ5OD3fyIY0+Lp2K6/qUaYQfo50
	UYvaTWU09i0TjtmEUJyPnZmSPQ2QwI7jWj00m/vXPB0oF4fs+q4PyOADrvr8Y0eRm2gXIZTPOnA
	ddHl69mE1aX0z8fl7WUB2Fouw2qfZL7TsFV5sJj37UaM9SMf4aKvOjG7VZyJ8tCNCTxdyxFOhfr
	qEBcxqKUJ5aMMaPxSDAe4TI
X-Received: by 2002:a05:6870:d108:b0:4d3:7a7b:e1ea with SMTP id 586e51a60fabf-508bd494c26mr1909644fac.5.1797400221449;
        Tue, 15 Dec 2026 21:50:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3795322fac.13.2026.12.15.21.50.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:50:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:50:10 -0700
Subject: [PATCH v17 1/9] serial: 8250: share TX DMA completion with OMAP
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
Message-Id: <20261215-submit-serial-8250-dma-cancel-v1-v17-1-24b663105f8d@gmail.com>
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

The generic and OMAP callbacks now use the same restart helper. They
differ only in whether to request a final transmit interrupt when the
channel stays idle. Share a callback in 8250_base so both paths account
for a flushed FIFO in the same place.

Keep the existing interrupt policy: request the final interrupt for the
generic TX implementation and let the OMAP implementation decide when
it needs one.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  1 +
 drivers/tty/serial/8250/8250_dma.c  | 17 +++++++----------
 drivers/tty/serial/8250/8250_omap.c | 30 +++---------------------------
 3 files changed, 11 insertions(+), 37 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index f8378c4b5195..38cd4613752b 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -381,6 +381,7 @@ static inline int is_omap1510_8250(struct uart_8250_port *pt)
 #ifdef CONFIG_SERIAL_8250_DMA
 extern int serial8250_tx_dma(struct uart_8250_port *);
 extern void serial8250_tx_dma_flush(struct uart_8250_port *);
+void serial8250_tx_dma_callback(void *param);
 extern int serial8250_rx_dma(struct uart_8250_port *);
 extern void serial8250_rx_dma_flush(struct uart_8250_port *);
 extern int serial8250_request_dma(struct uart_8250_port *);
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 0ddcfc17b004..e3e99ea5307b 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -11,20 +11,19 @@
 
 #include "8250.h"
 
-static void __dma_tx_complete(void *param)
+void serial8250_tx_dma_callback(void *param)
 {
 	struct uart_8250_port	*p = param;
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tport = &p->port.state->port;
-	unsigned long	flags;
 
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
-	uart_port_lock_irqsave(&p->port, &flags);
+	guard(uart_port_lock_irqsave)(&p->port);
 
 	if (dma->tx_terminating)
-		goto out;
+		return;
 
 	dma->tx_running = 0;
 
@@ -33,11 +32,9 @@ static void __dma_tx_complete(void *param)
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
 		uart_write_wakeup(&p->port);
 
-	serial8250_tx_dma_restart(p, true);
-
-out:
-	uart_port_unlock_irqrestore(&p->port, flags);
+	serial8250_tx_dma_restart(p, dma->tx_dma == serial8250_tx_dma);
 }
+EXPORT_SYMBOL_GPL(serial8250_tx_dma_callback);
 
 static void __dma_rx_complete(struct uart_8250_port *p, bool flush)
 {
@@ -137,7 +134,7 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	}
 
 	dma->tx_running = 1;
-	dmaengine_desc_set_callback(desc, __dma_tx_complete, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
 
 	dma_sync_single_for_device(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				   UART_XMIT_SIZE, DMA_TO_DEVICE);
@@ -179,7 +176,7 @@ void serial8250_tx_dma_flush(struct uart_8250_port *p)
 
 	/*
 	 * kfifo_reset() has been called by the serial core, avoid
-	 * advancing and underflowing in __dma_tx_complete().
+	 * advancing and underflowing in serial8250_tx_dma_callback().
 	 */
 	dma->tx_size = 0;
 
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 4fefe3e30b95..7a1cbdb58e92 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1113,30 +1113,6 @@ static void omap_8250_finish_tx_dma(struct uart_8250_port *p)
 	}
 }
 
-static void omap_8250_dma_tx_complete(void *param)
-{
-	struct uart_8250_port	*p = param;
-	struct uart_8250_dma	*dma = p->dma;
-	struct tty_port		*tport = &p->port.state->port;
-
-	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
-				UART_XMIT_SIZE, DMA_TO_DEVICE);
-
-	guard(uart_port_lock_irqsave)(&p->port);
-
-	if (dma->tx_terminating)
-		return;
-
-	dma->tx_running = 0;
-
-	uart_xmit_advance(&p->port, dma->tx_size);
-
-	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
-		uart_write_wakeup(&p->port);
-
-	serial8250_tx_dma_restart(p, false);
-}
-
 static int omap_8250_tx_dma(struct uart_8250_port *p)
 {
 	struct uart_8250_dma		*dma = p->dma;
@@ -1174,11 +1150,11 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 		 * the DMA transfer. For transfers smaller than four bytes we
 		 * don't bother doing DMA at all. It seem not matter if there
 		 * are still bytes in the FIFO from the last transfer (in case
-		 * we got here directly from omap_8250_dma_tx_complete()). Bytes
+		 * we got here directly from serial8250_tx_dma_callback()). Bytes
 		 * leaving the FIFO seem not to trigger the DMA transfer. It is
 		 * really the byte that we put into the FIFO.
 		 * If the FIFO is already full then we most likely got here from
-		 * omap_8250_dma_tx_complete(). And this means the DMA engine
+		 * serial8250_tx_dma_callback(). And this means the DMA engine
 		 * just completed its work. We don't have to wait the complete
 		 * 86us at 115200,8n1 but around 60us (not to mention lower
 		 * baudrates). So in that case we take the interrupt and try
@@ -1217,7 +1193,7 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	dma->tx_size = sg_dma_len(&sg);
 	dma->tx_running = 1;
 
-	dmaengine_desc_set_callback(desc, omap_8250_dma_tx_complete, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
 
 	dma->tx_cookie = dmaengine_submit(desc);
 

-- 
2.53.0

