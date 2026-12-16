Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400226;
	b=CkqDNwsTd4kKiTs8v52YbfaYFefG8dI9CtwwN6isgnuvtCELBRH5GXJNQqzI9TaLBIvk
	 0t9cXjEBNKVR9YA7jFPhoumCqadX1ppPUhK8mqm75p5twZjzjNp+V3xTDn+kAv39hzl9c
	 kQ0I+p7ru6wpheBC78sfMls0834LnStu4eh2UsKk1fxRYiV3VCWwvaAh5rB/3sP3xcWzI
	 7d0XRjYIm0fmpt/Cu+bSPgbKt4kGjyyW2VMMzHPlpDfXrmdMb1BOxT1S8Sc3rye/wmhR2
	 qGUZB2oDNuYs9U+wwoCN/WCbdPvEzOPSse38IcKBCuVnTNEcd8W53lguL64LXSOk9Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=gT5L0LCZq+hE5v+Xygb6OQjqfZgyAnjsXUzOsqeb60A=;
	b=PJiv9I4G61o985abqrEmSNzH0Mcg1IT+6YyDd+UbuOJj51dUtxqK7Y5KCxT1eXFt0Nfy
	 Dmqtce7lCwta4G9WUDq/52ZMxhDvf1yYCycdheB02d6KK21b6dAXW3qrdesLnoFkvspiK
	 vKdrvlwLozzgE3kE28Mib+Q9sRyF76db03OH7uBW50tPq7N2HzEA3Rut4FixIgknFojQO
	 +Kd7zieS50ozfnWCiiG0RNcVPfZrcl0Q9u6uL0KKip3UlU4pTSDU9kvnZYXKZ7zIQTuEe
	 IytVYerZpMd3GulGeFcRAbfR8oSzFeiiwwXIrJvWUk70D9o+RkBUhbTzom3M19pMqLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vpnGQTcb;
	arc=none smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300A6606A686
	for <imx@lists.linux.dev>; Wed, 16 Dec 2026 05:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 300A6606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vpnGQTcb
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-57ed36fe509so863343b6e.3
        for <imx@lists.linux.dev>; Tue, 15 Dec 2026 21:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797400225; x=1798005025; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gT5L0LCZq+hE5v+Xygb6OQjqfZgyAnjsXUzOsqeb60A=;
        b=vpnGQTcbhpW1y7YpE4FuZqtaIUmnQQJ8vPPAVS5YQwK7m325vDvFIwYati7wXcvGyw
         8Eajq1mtLluhVAe0Q6iVeei9RDp198Sy2h1749tDrGBC2VB+AIBgByQzkxS6dpwsCf6W
         emQkdqnC549QuS5IqubB09QdLqqSF6wuf0Bbsn0Vfy8nii8pVnRJw10682knX6x3r44O
         GUE54aToXAtk1RyUmlXGLh67IKzjkQCTWghlol5DnI/omhGsgZMj3XqxvlU+BUdsyUij
         ko6NJ6hZevZbJwfpo95lAl1cyX4PKMKKBcxhsf7OwYL4Corl7cKBsWUSoTAsDZ/0B2Zh
         slew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400225; x=1798005025;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gT5L0LCZq+hE5v+Xygb6OQjqfZgyAnjsXUzOsqeb60A=;
        b=uunfccoUx7iHFA+1HLgZ05C+L235tjYiF9YhJQyrtOfczMhax8Dk8OqxWDZaKSqYma
         /dBrytl1idVAaFSwsUePBvRfWqNdW6TTjzGGazkB4ThxAfR2ph5vMjWqL0wD6vMaF4Wq
         FT/jKVDsRO1X9Y1fql5CxXd7v9KSWDSNe+/xZndNuQx8PMn79gVz47dRMT2eyH5acWr7
         xnMwq/ZGbrRquP/xEnE21SeoAvmuBRMV2a+7Zi3eNKNKamsOgAnSLWxq6la2MwRC4ye1
         HX5ATlW9jfxIeDiTd967JbFv8DpUjXZeiluuYPBBFOH5piUrR0dtN/dRzzrCOcyu79X2
         mFnQ==
X-Forwarded-Encrypted: i=1; AL+hErGEIj4dZ0hRLQSD0kTszMPyfPJM5TmVFJjTGeho/Z21cOTCJAz6o45x07UYXh+Plk3oQm4=@lists.linux.dev
X-Gm-Message-State: AB4q+uGtCu0506lHjbAViArg5dqNLpPbmSxD28LRYB7J00MxQFcJCkCW
	aSKnfjfDoDBOAmOPI+5DOqDduKJ0EW0pLkQHskN/RZj3fhUk2CYP7GXu
X-Gm-Gg: AZFdTZdsAm3x7g0UDiSRC90KGCbKawZoiSk8WPP1dFMLAYg+O66elDBI7hA8WTMsnVY
	t/zG9lSt5P3VZ1jL4QCC8BxrfOIgHPx04q68/V3k+hQU69zaMz1OS3iRpQ3lLtnBJnf2gUhMb3o
	dkGuhH/sRmFKxt7qyCmWLmeGMhEzA8+l9mno/wbHxY93Xpnyk/FCpm/upM91v8rzCBU0ZdZxRfZ
	Gmutb6XWSkOa0DSx9LkTNXRCesfGLiBgHE7YTHjib5isjNduijrdNtf7ks9SlDfeGc8DbQrKapl
	l+NqCVI7mGUaNL/DGfg7nATRmOWoskuRaWMxA5KR1XwJK8S0T6g8Di94tAlGJ7CpMI/Fd7K2/IG
	gwwwzwRERtmf6kqlUxrP+ISZntf3PJqMYxZXrKdyQMre6JMmpMwqKwDZwk1JTxM02O+4x5e2Cwo
	3sRaayGzMFklQbK5klFPGZIW2MHTjpoNcsnlJbgiqu+w93I1PxvxdEzcfzDA8SXV8lHldyRKE3x
	wAN7HYyZSywDbId/Wuf0LGo0wJVH9mPHoTsNfAXxna7uDZz/cUjDZufcDb9h+ny055vVm5dcatI
	vPCP2542JkAnp4RkoqqO89KAKFBdt1edjEHoVCMMgUVNR8rxff/tExpG4mYYYc9tynKAFkxBOIM
	m+Z4C0v03ER2sXY4t/C+xV+eqL0GiROwJ/sFbdtY2B379UcqsNmKnQBf70aJFDeNcj/7U0VsqkR
	MpOMvPjy7zR045//DgWP2Ru/OW1ZlfUiTieqpkwTiVl6NwP/Bz48l0XAJpKSTSrjncjttfJiIkJ
	GQ=
X-Received: by 2002:a05:6808:518a:b0:573:3cbc:9775 with SMTP id 5614622812f47-5824266fb73mr1023619b6e.27.1797400225127;
        Tue, 15 Dec 2026 21:50:25 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3795322fac.13.2026.12.15.21.50.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:50:24 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:50:12 -0700
Subject: [PATCH v17 3/9] serial: 8250_omap: serialize RX DMA completion and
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
Message-Id: <20261215-submit-serial-8250-dma-cancel-v1-v17-3-24b663105f8d@gmail.com>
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

When runtime suspend flushes RX concurrently with the DMA callback,
both can account the same transfer and insert its bytes into the flip
buffer. The callback holds the port lock, while runtime suspend relies
on a private RX DMA lock that the callback no longer takes.

Use the port lock for completion, submission and all flushes, and remove
the now redundant RX DMA lock. During runtime suspend, try the lock
before resetting the UART or changing its wakeup state: a port-lock
holder may already be waiting for this PM transition. If the port is
busy, leave the hardware active and queue a delayed autosuspend attempt.
With a zero delay, returning -EBUSY alone does not schedule a retry.
Disable the retry work and drain it before unregistering the port.

Fixes: 789898416749 ("serial: 8250: 8250_omap: Move locking out from __dma_rx_do_complete()")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 64 ++++++++++++++++++++++---------------
 1 file changed, 38 insertions(+), 26 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 7a1cbdb58e92..818524da0d7c 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -146,8 +146,8 @@ struct omap8250_priv {
 	u32 calc_latency;
 	struct pm_qos_request pm_qos_request;
 	struct work_struct qos_work;
+	struct delayed_work suspend_retry_work;
 	struct uart_8250_dma omap8250_dma;
-	spinlock_t rx_dma_lock;
 	bool rx_dma_broken;
 	bool throttled;
 
@@ -630,6 +630,14 @@ static void omap8250_uart_qos_work(struct work_struct *work)
 	cpu_latency_qos_update_request(&priv->pm_qos_request, priv->latency);
 }
 
+static void omap8250_retry_autosuspend(struct work_struct *work)
+{
+	struct omap8250_priv *priv;
+
+	priv = container_of(to_delayed_work(work), struct omap8250_priv, suspend_retry_work);
+	pm_runtime_autosuspend(priv->uport->port.dev);
+}
+
 #ifdef CONFIG_SERIAL_8250_DMA
 static int omap_8250_dma_handle_irq(struct uart_port *port);
 #endif
@@ -922,7 +930,6 @@ static int omap8250_rs485_config(struct uart_port *port,
 #ifdef CONFIG_SERIAL_8250_DMA
 static int omap_8250_rx_dma(struct uart_8250_port *p);
 
-/* Must be called while priv->rx_dma_lock is held */
 static void __dma_rx_do_complete(struct uart_8250_port *p)
 {
 	struct uart_8250_dma    *dma = p->dma;
@@ -935,6 +942,8 @@ static void __dma_rx_do_complete(struct uart_8250_port *p)
 	int			ret;
 	u32			reg;
 
+	lockdep_assert_held_once(&p->port.lock);
+
 	if (!dma->rx_running)
 		goto out;
 
@@ -1016,15 +1025,12 @@ static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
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
@@ -1033,16 +1039,13 @@ static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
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
@@ -1054,8 +1057,6 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	if (priv->rx_dma_broken)
 		return -EINVAL;
 
-	spin_lock_irqsave(&priv->rx_dma_lock, flags);
-
 	if (dma->rx_running) {
 		enum dma_status state;
 
@@ -1068,16 +1069,14 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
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
 	dmaengine_desc_set_callback(desc, __dma_rx_complete, NULL, p);
@@ -1096,9 +1095,7 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	}
 
 	dma_async_issue_pending(dma->rxchan);
-out:
-	spin_unlock_irqrestore(&priv->rx_dma_lock, flags);
-	return err;
+	return 0;
 }
 
 static int omap_8250_tx_dma(struct uart_8250_port *p);
@@ -1516,8 +1513,7 @@ static int omap8250_probe(struct platform_device *pdev)
 	priv->calc_latency = PM_QOS_CPU_LATENCY_DEFAULT_VALUE;
 	cpu_latency_qos_add_request(&priv->pm_qos_request, priv->latency);
 	INIT_WORK(&priv->qos_work, omap8250_uart_qos_work);
-
-	spin_lock_init(&priv->rx_dma_lock);
+	INIT_DELAYED_WORK(&priv->suspend_retry_work, omap8250_retry_autosuspend);
 
 	platform_set_drvdata(pdev, priv);
 
@@ -1609,6 +1605,7 @@ static int omap8250_probe(struct platform_device *pdev)
 
 	return 0;
 err:
+	disable_delayed_work_sync(&priv->suspend_retry_work);
 	dev_pm_clear_wake_irq(&pdev->dev);
 	pm_runtime_put_sync(&pdev->dev);
 	flush_work(&priv->qos_work);
@@ -1622,6 +1619,7 @@ static void omap8250_remove(struct platform_device *pdev)
 	struct omap8250_priv *priv = platform_get_drvdata(pdev);
 	int err;
 
+	disable_delayed_work_sync(&priv->suspend_retry_work);
 	err = pm_runtime_resume_and_get(&pdev->dev);
 	if (err)
 		dev_err(&pdev->dev, "Failed to resume hardware\n");
@@ -1775,13 +1773,22 @@ static int omap8250_runtime_suspend(struct device *dev)
 {
 	struct omap8250_priv *priv = dev_get_drvdata(dev);
 	struct uart_8250_port *up = priv->uport;
+	bool flush_rx = up && up->dma && up->dma->rxchan;
+	unsigned long flags;
+	int ret = 0;
+
+	/* A port-lock holder may be waiting for this PM transition. */
+	if (flush_rx && !uart_port_trylock_irqsave(&up->port, &flags)) {
+		/* With zero autosuspend delay, -EBUSY alone does not arm a retry. */
+		if (pm_runtime_enabled(dev))
+			queue_delayed_work(system_freezable_wq, &priv->suspend_retry_work, 1);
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
@@ -1791,8 +1798,13 @@ static int omap8250_runtime_suspend(struct device *dev)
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

