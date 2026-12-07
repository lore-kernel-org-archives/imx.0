Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676386;
	b=ZcheYHUTO6FH20VudgJ4JNyhTuit7ZgmCqM+dOa5FmPM7gZcpcxEd6qA+tDMck5pJemV
	 O9S6wALHaHUFtKSyns5Yz+CWoKpbWV5l9MVnH1OtCZyZthQy/VOrKZoTCPxFpHmMLsRBQ
	 Cdtror6TdxXSjiwff/Kauu0ea4uOZZ5Oh/4RM2ucp2jNIwvy3IfVHCTd5Isq02umy9cEb
	 eql/vdSm3qbwjJwZRNG4XPzG3bTR/n7oFKCpdtuI6tiVyf0OcszKCqJlTJktBaI880owX
	 IxGOW/KyVNujtZZ1kcQeVmJCDCScnZqPauHoxmosJyVS3bzvLwPEZ76c9j/yR4STI9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=GY1V7kkIQ/MtJsYzajairsHIZxZm3okPi+bqkldrKSg=;
	b=cxHwGmfcCFmYBFOdv3gGdr0UDn3Az6gWPPhHaTVMZFnlvzR5uosSyQGDwrxsHlBCWDXd
	 KktXOFcAJnWBGnx2t+HiW1XBj1blwUYZsABN3jqfN9JXlulFjvt89nEveapvvU5wjHTjg
	 fxTSrYxpOtB3/Q0sHI7hjootrXBx6V1JtnHrzH5jWF6RasXE0bnOMp5g1rW7aCqT02THG
	 ejMem5F2m8Jkhy/1lKpO2GdSQXF/mUbmJriU0UTBo7oDE/1M55jvsY4OABMMty/VEn3N+
	 hB4aaBJCTAFFysv5t9eEx9G0HXQC2BHD5lrovtHf6OjocUziwAYxV+0N1MLzaZV1ePw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSt6EmIs;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE34606A688
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 20:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AE34606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSt6EmIs
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-6d290b10a35so1638083eaf.2
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 12:46:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676384; x=1797281184; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GY1V7kkIQ/MtJsYzajairsHIZxZm3okPi+bqkldrKSg=;
        b=MSt6EmIsdLuXnRbvBfLYX5gH8fpsOQFTzHTl6MJ+KaRgnFhuiPMwZe87CcgHrwe1Fc
         JTPeSQcLPoDg8zL6UelQgh3z9XbN/a01HOqKjQpHizPOp1qHui4rU/qt+BUNp321aYKw
         U/KmHiFJg8ED5Om29R8plQRyFU7R4mtvio3JYa5ZnEYANKkGoQOG0Xss8m0/7oQs7VE2
         oDLFDX2DY7WkDBcfJtBxxLJqn8WFfPDc7ZynSQmZYhXqSSdbsJoaVirherup8TBzBLJe
         L7bWfWHsKzz2NYOV4dt8nBgRhmTDJ+NLwyrN8Jha0nIfptJtSjY5a/G9TrtNk7K9blRM
         l5eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676384; x=1797281184;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GY1V7kkIQ/MtJsYzajairsHIZxZm3okPi+bqkldrKSg=;
        b=R1p9x3Xa0DVjmRuIgy2R0giVoB4rxvh/GMjl+xKG1SUXoviQzcp5eEitw3v0EGD0OB
         eErmP4Mivgt38fh+iy/wstx8CiDbX69+NJ2+vzAO0CJlUsQerc5twjdh3D3tSSrzT1ZR
         yoJ3zs6GoFDTN8CeDAmyjNy6s5ZqsWlqsWIhIsiFIdWM0rUD4ToKqNLGCNAu1ukTVsCd
         usiyqNNeRL5GyJN+YfInmzEWyuLqg0Fjon2MrynG5SxUgx+rBUCG+FIT6pYzU397aXdq
         sCw0hy6aHJ9gSWQGSn1iQbSlnaIRwUuBd0V1belTTFAI2glAEFHSyadJthuUkLuMr5kU
         v2Aw==
X-Forwarded-Encrypted: i=1; AL+hErEZoqK7ASCY41CPvPTObcn10dpNHlDmFJvLnKnyJ2j61w1tIVeGp60hUpj2GH/NDYM7YSw=@lists.linux.dev
X-Gm-Message-State: APuU4Z/PTV7djtZSWCnRsW1xsaVLMA+RPYnh1LBqO4tM/Hc2H5pz1Wfk
	XzeKNjzkQfnwGy6hNEbNg5clnRsUrDTlPuQMBqWGf3D+wTLfjfaaTDXR
X-Gm-Gg: AZFdTZdkveS35/FnTNaWQANKPY2tbWvFiUUfALWNyyRpvrDLY6bkCu4F/zXpKBVXvvq
	SRoeahKKarjhlxtULHVRftYCda6QjjaPBW+dfnsro5fzaCLUGXJ5T5MNFdErQH2sJBGWTYU6aMh
	zNwVSYmmSp+FG+Zqc5WbJqkzHX1OSKkgSw1CabjN74Eao7raTBbDvk7NiGmbHQdjRWVwr4RNbK/
	aiFey8H6NL3Xt5MHjMC16W53+8UsCeu+ukdgP+NJEeWj9XMqcqtKYAnB/lLNQ9NyuwMf3rb/wCs
	zc0TnzJMng3fMrJKKoawZHzQYxV332XHqkFZfNEu22+6MHc+l9F4+JR1/dI8pdWnN3CjK3IlWtU
	Vx+hj3L7zHQiKHFGGTT+mv5ozmwVHLXlPpTA86bKs4dJpBJzAydupWi691fd9a0l1LXV6nk+xDS
	ym5X4IipQUTi9QwXi+2v2towVlR8GMBOVxjMZjE63EgChmi1dWPxJjlHbl2rNHd6Iq90+cKh3/V
	K1hI9dUuBpSHQE5Njggl7obXLOEvlpLeacVz4fP47WN9fs29V3Xief8Vjpnlgnsno5K7imUlvoq
	1auPS+7qiDn6JMaFDUT21K9x9DKqepxLTY9XRvaaXue8OGEM9M9pL1er2LQX+bOSeraCZwUhIHc
	16lsOK/ILvSPJqwcpfeFSHQlARhJKzWYsAwfPGg+AHZrkxRuaeeBkjr/uOyuW6j1eH0J/+5cQG8
	oCucVi2HZI0XyQROWcixAqdvdCAwPZMWEG+JDs9seKLwkczu1CpafZX1w=
X-Received: by 2002:a05:6820:c751:b0:71b:7d6f:d400 with SMTP id 006d021491bc7-71bf2038cd2mr6061039eaf.22.1796676384293;
        Mon, 07 Dec 2026 12:46:24 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e7629sm12553573a34.6.2026.12.07.12.46.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:46:23 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 13:46:12 -0700
Subject: [PATCH v15 3/8] serial: 8250_omap: serialize RX DMA completion and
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
Message-Id: <20261207-submit-serial-8250-dma-cancel-v1-v15-3-89aa2d4c614c@gmail.com>
References: <20261207-submit-serial-8250-dma-cancel-v1-v15-0-89aa2d4c614c@gmail.com>
In-Reply-To: <20261207-submit-serial-8250-dma-cancel-v1-v15-0-89aa2d4c614c@gmail.com>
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

When shutdown or runtime suspend flushes RX concurrently with the DMA
callback, both can account the same transfer and insert its bytes into
the flip buffer. The callback holds the port lock, while the flush paths
relied on a private RX DMA lock that the callback no longer takes.

Use the port lock for completion, submission and all flushes, and remove
the now redundant RX DMA lock. During runtime suspend, try the lock
before resetting the UART or changing its wakeup state: a port-lock
holder may already be waiting for this PM transition. If the port is
busy, leave the hardware active and let autosuspend retry.

Fixes: 789898416749 ("serial: 8250: 8250_omap: Move locking out from __dma_rx_do_complete()")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 53 +++++++++++++++++++------------------
 1 file changed, 27 insertions(+), 26 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index f89eaf9962e5..cb4b95bf7113 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -147,7 +147,6 @@ struct omap8250_priv {
 	struct pm_qos_request pm_qos_request;
 	struct work_struct qos_work;
 	struct uart_8250_dma omap8250_dma;
-	spinlock_t rx_dma_lock;
 	bool rx_dma_broken;
 	bool throttled;
 
@@ -771,8 +770,10 @@ static void omap_8250_shutdown(struct uart_port *port)
 	guard(serial8250_rpm)(up);
 
 	flush_work(&priv->qos_work);
-	if (up->dma)
+	if (up->dma) {
+		guard(uart_port_lock_irq)(port);
 		omap_8250_rx_dma_flush(up);
+	}
 
 	serial_out(up, UART_OMAP_WER, 0);
 	if (priv->habit & UART_HAS_EFR2)
@@ -898,7 +899,6 @@ static int omap8250_rs485_config(struct uart_port *port,
 #ifdef CONFIG_SERIAL_8250_DMA
 static int omap_8250_rx_dma(struct uart_8250_port *p);
 
-/* Must be called while priv->rx_dma_lock is held */
 static void __dma_rx_do_complete(struct uart_8250_port *p)
 {
 	struct uart_8250_dma    *dma = p->dma;
@@ -911,6 +911,8 @@ static void __dma_rx_do_complete(struct uart_8250_port *p)
 	int			ret;
 	u32			reg;
 
+	lockdep_assert_held_once(&p->port.lock);
+
 	if (!dma->rx_running)
 		goto out;
 
@@ -992,15 +994,12 @@ static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
 	struct omap8250_priv	*priv = p->port.private_data;
 	struct uart_8250_dma	*dma = p->dma;
 	struct dma_tx_state     state;
-	unsigned long		flags;
 	int ret;
 
-	spin_lock_irqsave(&priv->rx_dma_lock, flags);
+	lockdep_assert_held_once(&p->port.lock);
 
-	if (!dma->rx_running) {
-		spin_unlock_irqrestore(&priv->rx_dma_lock, flags);
+	if (!dma->rx_running)
 		return;
-	}
 
 	ret = dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
 	if (ret == DMA_IN_PROGRESS) {
@@ -1009,16 +1008,13 @@ static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
 			priv->rx_dma_broken = true;
 	}
 	__dma_rx_do_complete(p);
-	spin_unlock_irqrestore(&priv->rx_dma_lock, flags);
 }
 
 static int omap_8250_rx_dma(struct uart_8250_port *p)
 {
 	struct omap8250_priv		*priv = p->port.private_data;
 	struct uart_8250_dma            *dma = p->dma;
-	int				err = 0;
 	struct dma_async_tx_descriptor  *desc;
-	unsigned long			flags;
 	u32				reg;
 
 	/* Port locked to synchronize UART_IER access against the console. */
@@ -1030,8 +1026,6 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	if (priv->rx_dma_broken)
 		return -EINVAL;
 
-	spin_lock_irqsave(&priv->rx_dma_lock, flags);
-
 	if (dma->rx_running) {
 		enum dma_status state;
 
@@ -1044,16 +1038,14 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 			p->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
 			serial_out(p, UART_IER, p->ier);
 		}
-		goto out;
+		return 0;
 	}
 
 	desc = dmaengine_prep_slave_single(dma->rxchan, dma->rx_addr,
 					   dma->rx_size, DMA_DEV_TO_MEM,
 					   DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
-	if (!desc) {
-		err = -EBUSY;
-		goto out;
-	}
+	if (!desc)
+		return -EBUSY;
 
 	dma->rx_running = 1;
 	desc->callback = __dma_rx_complete;
@@ -1073,9 +1065,7 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	}
 
 	dma_async_issue_pending(dma->rxchan);
-out:
-	spin_unlock_irqrestore(&priv->rx_dma_lock, flags);
-	return err;
+	return 0;
 }
 
 static int omap_8250_tx_dma(struct uart_8250_port *p);
@@ -1535,7 +1525,6 @@ static int omap8250_probe(struct platform_device *pdev)
 	cpu_latency_qos_add_request(&priv->pm_qos_request, priv->latency);
 	INIT_WORK(&priv->qos_work, omap8250_uart_qos_work);
 
-	spin_lock_init(&priv->rx_dma_lock);
 
 	platform_set_drvdata(pdev, priv);
 
@@ -1795,13 +1784,20 @@ static int omap8250_runtime_suspend(struct device *dev)
 {
 	struct omap8250_priv *priv = dev_get_drvdata(dev);
 	struct uart_8250_port *up = priv->uport;
+	bool flush_rx = up && up->dma && up->dma->rxchan;
+	unsigned long flags;
+	int ret = 0;
+
+	/* A port-lock holder may be waiting for this PM transition. */
+	if (flush_rx && !uart_port_trylock_irqsave(&up->port, &flags)) {
+		pm_runtime_mark_last_busy(dev);
+		return -EBUSY;
+	}
 
 	if (priv->habit & UART_ERRATA_CLOCK_DISABLE) {
-		int ret;
-
 		ret = omap8250_soft_reset(dev);
 		if (ret)
-			return ret;
+			goto out_unlock;
 
 		if (up) {
 			/* Restore to UART mode after reset (for wakeup) */
@@ -1811,8 +1807,13 @@ static int omap8250_runtime_suspend(struct device *dev)
 		}
 	}
 
-	if (up && up->dma && up->dma->rxchan)
+	if (flush_rx)
 		omap_8250_rx_dma_flush(up);
+out_unlock:
+	if (flush_rx)
+		uart_port_unlock_irqrestore(&up->port, flags);
+	if (ret)
+		return ret;
 
 	priv->latency = PM_QOS_CPU_LATENCY_DEFAULT_VALUE;
 	schedule_work(&priv->qos_work);

-- 
2.53.0

