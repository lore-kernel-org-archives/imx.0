Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378607;
	b=sudqOs2Cw4DVIA6sKE0WoYZnzjQeYnnCda7xtXYhmSoGbomJMgKyamHpy6EqDHMOZfSv
	 I57Hv7qeUIBLH8G40kTN0obzYVqvhq80lnuRLD+3p2wdJpINI4axZLyvUg1tZ5r9fFH0N
	 i6J2Dae1TkFmSpJ98xJOo0SPthYJO1TvuTV6cyde2i8AuNmuk5BULHudjPbnPZ84eydg4
	 kH5Ap9xIRgijGC6bspUjaoXZ+TmyokQWUzydzvBK75narCyQwOwQhAtTeXrT6QRcn4Udu
	 5TvBfiw+H7EdYpYSL+gojLZzrQ+0534JJNNS4Cnx2Nt348LwgzUWRnv7yoEYNy62TYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=yOfgauObaf3xbUacdNW+xyygUkdWPJwVUp38uCIB70E=;
	b=akacDPaP9nujEmk/X4YXdWg+OUllNWUz2ZiHyV5ktSpbHFWhBh5NCz/hjfFWY0NZC8md
	 ov5owDOsGj9JLDVRZvMvAE/ZD0pYwcOwIxHchq6EoMCNIhied9McwHP8EQuJy28OfUZ8S
	 r25P/bqVYNKOL2V4dA0hdd9lnwIrwOq8tluPgUVewtNH5befHYVwszlLsG1cSd0QnqfVm
	 Yq9y+pROvdMkt86+GHzcW1YZSh9EQffAuiSmD+svjSrhSBpg5dyM3Eu4FoT9zlzL9lLKU
	 spRj/dvAig/96SNbian0FyF8pz8lnEY6fLqS3OeQmTwWkgt+SYE5CFz4NP9FbRPW1jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nKSztU8q;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63227606A33F
	for <imx@lists.linux.dev>; Fri,  4 Dec 2026 10:03:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63227606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nKSztU8q
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-4af81963f35so552201b6e.0
        for <imx@lists.linux.dev>; Fri, 04 Dec 2026 02:03:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378605; x=1796983405; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yOfgauObaf3xbUacdNW+xyygUkdWPJwVUp38uCIB70E=;
        b=nKSztU8qd0qgifAbK9N4+UHNlsKcvgDcOEgqaLzS0ryQii3VyUBTH1HH0fJ4yIMpXc
         srp1wO2AhwDRf/hfMBsSL+c/WK+kI0zSthI2eGWEBDDN2p/SNSkRIqfQ52ZF+9Ot2EJd
         DdI0mmm849nAKcV2Js2DjrH28zQgxzJnUvtH5oCT8C6CGTRT08jL7hgfUqsQzkx9It0/
         3oovNqJUAeDoZjjfoe7757yPDUPx/oG2olMXnoj0cylBVxE1WuuNyIk5KieWoFHDtK24
         zBP9lgL11oktMJOpb1JPQYyKU0rg8AO7arySFnXZlM8PQGLYRmoyULvv+jih8g6hmhVz
         twdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378605; x=1796983405;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yOfgauObaf3xbUacdNW+xyygUkdWPJwVUp38uCIB70E=;
        b=Nd9NT/+GGDusxf2g+WVPsWeFAVujUTXjCi4JKkOjisaV5t35eZ5uFUeG+ho7rjYO2n
         JLexbzJRT7mGYm7+SB7yPvbneo0ceY2xupPFiqWw4cnJXntF5iAPrt+FFS2lir8SAlh/
         Ls7AikbGGZX+omT5FzZg8WrthxQ3TQhB4qMglWeKZx4rHTBUTs8HrWDJQRlPs+VzedsN
         Z3MCVmT/1R11iJurbpDfYhJUszBmXAB1sNDwOS/rbGcyTDm1tTOge9FIF9YxZyV0LDbJ
         BFqRp5Mz3A4Koh0HdOawXUIWIJxiSzz0/JXkRSXeliqqZ3ULYjwl4hc/e7+JwIYr1qBE
         xVhA==
X-Forwarded-Encrypted: i=1; AL+hErGrGjbSHFjYqBBq2iFSrWim07pcZyiKqkbG037vw81EJw7ZnTltSFDu2W24J7AST6vyn0Y=@lists.linux.dev
X-Gm-Message-State: APuU4Z9BV6qyFM8jlL4i3u4i7vo4IF+yP3sLPQxn7WK7V4EoS8eJohUq
	DmEPSx4x7XKoCpRD1vnfIi6PVMA4pWOOBd2SMYU6ejByh8cgsCf6bk4X
X-Gm-Gg: AZFdTZchrep4BHDdq7rliZyfq+XeF6GFseEslcOGQqryOaxzfEH+4YM6y/qKf7GaWPs
	8ZVYFzQduM8bFUCkg1yjpAumsrOuvi+zjvatL2Bs9EmgHV84i/VyiMXTf8AXSC1oBvUSEYrP8rP
	nT8A3R8GsNU0M9GmAgD2Sw9stWnW5Duq3pnjeyCXyvT1FXHtVrtPeAAJLClvwODNAZfo//KKugm
	mUIr90tXkySwoOz5N/4hKg+AZ7W91g2TU0WekYCC3P5KP9QJkGCp62rh5Kj4JAi9IbScwN4n3y5
	RoYlgwb8wrJmugLK+5qrOZPpRjEj/dF91fTB+5YyoP55RZwQl8YSwDt9Ima0v/7O9GK0HnbUHLq
	tWNJGDyqjmYnj2MlHKkIX7pP1Zhv8bsuUurgxiZXB0ugDzU/atx+JDVnUWgPvCF3onGyi13Q2/i
	Jx6DFglu61XftywE6Lhr1xe6vK5ZMNWYnXBxmq/9X7zrLeZ5wS5HzAfYWcKZ5AXsJoza+/OJVTk
	YQ7h43lBX/9dEyew9yceB143I12xHob9R8ktEFudshoye4dg6zlMsPQUldw3AykLEGE8ylRaGVg
	Pl8DhTN5vvWbScgv9BnZ4yKFGFL5Sbb4nuKPFNJPleP+gRj3WIhWA1uC4sEsEOGIRuJXgmkQiSg
	rIcT2egs7XJM4chbKDflz7ZAg3VKjb1FS7rrxwKYS6G5lkePBueR6H0gz6UceV7MpKdfNAEVzmV
	LCfOGuVep1DJFJ14ajn65T38WMcrAnUTdpjHUT75adX/zYaICpGEHXymU=
X-Received: by 2002:a05:6808:4481:b0:572:8f69:6b0b with SMTP id 5614622812f47-57f206020a4mr1321728b6e.25.1796378605313;
        Fri, 04 Dec 2026 02:03:25 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f750f13sm1172320b6e.16.2026.12.04.02.03.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:03:24 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:03:12 -0700
Subject: [PATCH v14 3/8] serial: 8250_omap: serialize RX DMA completion and
 flushing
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
Message-Id: <20261204-submit-serial-8250-dma-cancel-v1-v14-3-b691fec8097d@gmail.com>
References: <20261204-submit-serial-8250-dma-cancel-v1-v14-0-b691fec8097d@gmail.com>
In-Reply-To: <20261204-submit-serial-8250-dma-cancel-v1-v14-0-b691fec8097d@gmail.com>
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
 Timur Tabi <timur@kernel.org>, Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Moving RX DMA locking out of __dma_rx_do_complete() left the DMA
completion callback calling it without rx_dma_lock. Shutdown and runtime
suspend flush RX under rx_dma_lock but without the port lock, allowing
these paths to overlap the callback's buffer accounting and flip-buffer
insertion. RX submission and UART interrupt handling also require the
port lock.

Take rx_dma_lock inside the port lock in the completion callback. Hold
the port lock around the shutdown and runtime-suspend flushes, matching
the existing interrupt-path lock order. Assert both locks in the common
completion helper and the port lock at the flush entry point.

Fixes: 789898416749 ("serial: 8250: 8250_omap: Move locking out from __dma_rx_do_complete()")
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index d18dca27a4c2..5e8a5aafdb6d 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -771,8 +771,10 @@ static void omap_8250_shutdown(struct uart_port *port)
 	guard(serial8250_rpm)(up);
 
 	flush_work(&priv->qos_work);
-	if (up->dma)
+	if (up->dma) {
+		guard(uart_port_lock_irq)(port);
 		omap_8250_rx_dma_flush(up);
+	}
 
 	serial_out(up, UART_OMAP_WER, 0);
 	if (priv->habit & UART_HAS_EFR2)
@@ -898,7 +900,7 @@ static int omap8250_rs485_config(struct uart_port *port,
 #ifdef CONFIG_SERIAL_8250_DMA
 static int omap_8250_rx_dma(struct uart_8250_port *p);
 
-/* Must be called while priv->rx_dma_lock is held */
+/* Context: port lock and priv->rx_dma_lock held. */
 static void __dma_rx_do_complete(struct uart_8250_port *p)
 {
 	struct uart_8250_dma    *dma = p->dma;
@@ -911,6 +913,9 @@ static void __dma_rx_do_complete(struct uart_8250_port *p)
 	int			ret;
 	u32			reg;
 
+	lockdep_assert_held_once(&p->port.lock);
+	lockdep_assert_held_once(&priv->rx_dma_lock);
+
 	if (!dma->rx_running)
 		goto out;
 
@@ -977,7 +982,8 @@ static void __dma_rx_complete(void *param)
 	if (dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state) != DMA_COMPLETE)
 		return;
 
-	__dma_rx_do_complete(p);
+	scoped_guard(spinlock, &priv->rx_dma_lock)
+		__dma_rx_do_complete(p);
 	if (priv->throttled)
 		return;
 
@@ -995,6 +1001,8 @@ static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
 	unsigned long		flags;
 	int ret;
 
+	lockdep_assert_held_once(&p->port.lock);
+
 	spin_lock_irqsave(&priv->rx_dma_lock, flags);
 
 	if (!dma->rx_running) {
@@ -1811,8 +1819,10 @@ static int omap8250_runtime_suspend(struct device *dev)
 		}
 	}
 
-	if (up && up->dma && up->dma->rxchan)
+	if (up && up->dma && up->dma->rxchan) {
+		guard(uart_port_lock_irqsave)(&up->port);
 		omap_8250_rx_dma_flush(up);
+	}
 
 	priv->latency = PM_QOS_CPU_LATENCY_DEFAULT_VALUE;
 	schedule_work(&priv->qos_work);

-- 
2.53.0

