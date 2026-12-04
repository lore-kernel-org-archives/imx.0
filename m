Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378617;
	b=jDzoG1JXZcGUWi3SH+PkFQRpXhsFGmChtFfWZMWwHqD1UmKgGfzoMzw6ve5KMAn1PnZG
	 atm4MThmZVY/X4Oc3RIKdjVsramjZdR3/bcZnUD+O0bT5zu0SqBZ9zh2iH08tBV/oiSZj
	 pf/fgKXSyLF+UX5bw8K04mOpzWr/+7nYjvuqYnTV8dgZnSdVo+wx7NVD0eiLRuJee69UB
	 WVIoDcEPU3wXQfXhEGCXDVPCJcoJyHxGpDdzy9FxprZXiiY2BbSqvjl2t4NvGk6odsTeu
	 vnGecyQGwYMvtBspusG5B1xRCkkN4GrTFMu+qGIaqB+jXxppfvs1f3BxcbtalTQSiZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dRytX3F5tAzuXH2gsqH5nJKv4e1kapdlvBn371p6lp0=;
	b=CgnSUrgPxHV1IzDMab9he7Qxtuer3YHk5VZ4EendVMsXs7C8Q+YoUxpnirHJ9MkKRiUK
	 /dLVX+KgDagGZEMxG6WnMt+DxmSHRYRWnxM6ojLi+BfRMaG6JD8/JB8GweqGXR29nUar3
	 cC+NS6MEAXjOr4cawh2CZyK5CmFaVL/aakM1PjOT123AuFDZqT4DX8PZMZS430GpAcT+7
	 O8ca1V80Mxcdf9NHPDYN4W7LVFUcAAPy7gaeUgcuCNQ/iir9ML1PUfINlurVQsXU8E3LH
	 0E5RfuZRnK/vuc+EGHPG06i/d+3DZmHTofB6y8rGCfDBBIC+EIeyJogMmVb8Qrgi6BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="h+/Y4qwx";
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A4860A2600
	for <imx@lists.linux.dev>; Fri,  4 Dec 2026 10:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80A4860A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+/Y4qwx
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-57e4bd7fb1eso289266b6e.0
        for <imx@lists.linux.dev>; Fri, 04 Dec 2026 02:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378615; x=1796983415; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dRytX3F5tAzuXH2gsqH5nJKv4e1kapdlvBn371p6lp0=;
        b=h+/Y4qwxAKCvMyghHn8NGZgUy2AJYh9vyqTMk0C/XMhC93x+YS8BiRVtPAFeHINH8/
         20DkSo+3+L1LmYcFUtAOapBZePo3X46ZWm6i/rrjzSXlTCLNN4z9ZEqHDNe8kALclYXg
         m5KPadSsMHz+hTtPaLhEcKsFuQl/K4ahmdOV2cbaKfA2i20+3Kny2VOf6dc39T6gRKTn
         jcsdVKbFxU3FmZwIDaJqkc9VV2Ucg6ICDLhfH/R45d8UHyAC59XYkqEnli5MnkUWOlop
         saRnD78n/3ojaq66yqZjuBDZGT3RR1aJnCHWiFs/OkPHhIi+W8J17oztzk1GuybMoNok
         mlLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378615; x=1796983415;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dRytX3F5tAzuXH2gsqH5nJKv4e1kapdlvBn371p6lp0=;
        b=xR95glr+kVWhgiVnu99Z0QQ9FaqmtEWHszB4IIJjWorJOIXPrADVb/N1Y0yocjU+Th
         ZPU8LvDRJV68TzLfsUiWLCQCjezAQkuXjOCDWbnT/K7sGkilq9XJoRxXjNQgIpVSBKCT
         S1GObbcgz3TSu8XQ5KR0eRZcIHXVZzy8LvyKDKfguLdYaSYAgS+3eY5Qo9IkxXaWlYFi
         oO3GE/b3vFPQCIOQBW0ra6ckcaxk/Mx1zI6WDHHltYH/gGCpXqcfrnQgnlektvnjlglY
         PlAdIAn/UrNt3dp5rzEsi1CIw7Sq3N5t2b5ZBjpwGMc1pH+4kWdRTBZ8ebaLgYZ+f3IH
         q6Hg==
X-Forwarded-Encrypted: i=1; AL+hErFuHEVZkTem6SywsrqFXcpMd237bOIxbO0R7+iHxTe0neO1mNbfxUf1QwYv5SMCojWS+bA=@lists.linux.dev
X-Gm-Message-State: APuU4Z/exJ5cb5VpECKVMw8VU2Mq4+cHtaci2azqFkJ9zAUMBRTAtfN3
	z0sgWngourrBEBYnTnyQb+gN4FH0REKCuKUNlrlQavAlFrk56+FCjZ2d
X-Gm-Gg: AZFdTZcGvdiEB4tWLH30zuelzysZXC75K6cGmISMT1BtcSbPCgkg+0rVYrubAafBxvM
	fJYTIaOmhVdCX9WPhCF3kI+y9zsqcAT3GEXuQlfg5E9dOLNBAuqMWWODGAM0EkmV4++MiWP2q0V
	67P7/g0mvxGtIdAyX4kiB3O0VF1rvZT3nrgeWeYH2vX38oOUvxhwFa3br2Zap2fiPMufTVsM0Lu
	54zsEBc1jFwxbUDCRPzFqI8nD5SvR5RFKMZnbt9P5of5klNkuCUUW6WQ3Mk6bGU2aRxnfMMcwca
	ADNUyUHDWR0hRJ3h30It3P/gAE6f7KQZwerBkYNGcOUJ6rTkeqEmqLFFV67knwxvE9XKG6wydUM
	v86AD8ADYdoq/yRWKzkXWtBisIVI8ONcL1d99t6oxBN+gg2j8vLE34C0zTnQ6YGjUa8v+vbcVKw
	6LO1oqTSCO4j0xjaBVpwkX1hNvH3y0Ftd7fjbMFvDmftZfJWYPR9suyMUIodMEEO25sGcIUG0gc
	IVIcoNLTi8O2/X7VehEdmCRHPtrCeWCCeLD2oS0PMhO9ElyDa1PRLRRjrYxfVzmJL7RQSwIAQ+H
	Xp02oH6TdiVraKqtD7plebAdg8y2bNDxhhhfwbCCPgfJblewOoGGiAA+ZrVeV8e1Zwm+meHVC+9
	B+yFB6eEsIpR716xzxbmSeMH91x9AXNv6Edd6Ik/LbFFpT0jHphgmpR2fOH/7VOQa1NI3F+xxP/
	2FzA2QBbpmJ5PRVnBDohwOM3SnZ5j+S+qMsfmpvDY19BZGE3x8xzUywJg=
X-Received: by 2002:a05:6808:124e:b0:4f5:7723:4c9c with SMTP id 5614622812f47-57f207134b3mr1303912b6e.30.1796378615302;
        Fri, 04 Dec 2026 02:03:35 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f750f13sm1172320b6e.16.2026.12.04.02.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:03:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:03:17 -0700
Subject: [PATCH v14 8/8] serial: 8250: retain DMA resources when
 termination fails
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
Message-Id: <20261204-submit-serial-8250-dma-cancel-v1-v14-8-b691fec8097d@gmail.com>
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

serial8250_release_dma() ignores the return from dmaengine_terminate_sync()
before freeing the coherent RX buffer, unmapping the TX FIFO and releasing
the channels. If the provider fails to stop a channel, the DMAengine
wrapper returns the error without synchronizing its callbacks. Hardware
or a detached callback can then access the released storage and state.

Checking the error and returning early would not preserve their lifetime:
serial core frees the TX FIFO after the driver's shutdown callback returns,
and port removal can then release the callback context as well.

Require successful synchronous termination of both channels before
releasing any DMA resources. Retry failed channels after a sleep outside
the port lock, leaving channels that have already stopped and drained
alone. Keep the shutdown gate and storage reservation in place throughout
the retries.

Start retries with a 1 ms sleep and double it up to one second. This
makes short-lived failures responsive while bounding sustained retry
activity; neither delay is a hardware timeout. Report the initial failure
and ongoing failures with the elapsed time and current RX/TX error codes.
Track the five-second progress-report interval separately for each
teardown, so failures on different ports are reported independently.
Report recovery once both channels have stopped and drained.

A permanently failed DMA engine blocks close or removal. This deliberately
retains the buffers, mappings, channels and callback context until the
provider can establish that they are no longer in use.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 48 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 46 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 1d7c3c5b7564..0719fd4c3129 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -578,6 +578,51 @@ int serial8250_request_dma(struct uart_8250_port *p)
 }
 EXPORT_SYMBOL_GPL(serial8250_request_dma);
 
+static void serial8250_terminate_dma(struct uart_8250_port *p)
+{
+	struct uart_8250_dma *dma = p->dma;
+	unsigned int delay_us = 1 * USEC_PER_MSEC;
+	ktime_t start = 0, last_report = 0;
+	bool first = true;
+	int rx_ret = 0, tx_ret = 0;
+
+	/*
+	 * Shutdown cannot return while DMA owns storage or callback state:
+	 * serial core frees the TX FIFO afterwards, and removal frees the port.
+	 * Retain both channels and retry outside the port lock. A permanently
+	 * failed DMA engine therefore prevents teardown from completing.
+	 */
+	do {
+		if (first || rx_ret)
+			rx_ret = dmaengine_terminate_sync(dma->rxchan);
+		if (first || tx_ret)
+			tx_ret = dmaengine_terminate_sync(dma->txchan);
+		if (rx_ret || tx_ret) {
+			ktime_t now = ktime_get();
+
+			if (first) {
+				start = now;
+				last_report = now;
+				first = false;
+				dev_err(p->port.dev,
+					"DMA termination failed: RX %d, TX %d; teardown blocked\n",
+					rx_ret, tx_ret);
+			} else if (ktime_ms_delta(now, last_report) >= 5 * MSEC_PER_SEC) {
+				dev_err(p->port.dev,
+					"DMA termination still failing after %lld ms: RX %d, TX %d\n",
+					ktime_ms_delta(now, start), rx_ret, tx_ret);
+				last_report = now;
+			}
+			fsleep(delay_us);
+			/* Retry promptly at first, then limit sustained retry activity. */
+			delay_us = min(delay_us * 2, 1 * USEC_PER_SEC);
+		}
+	} while (rx_ret || tx_ret);
+	if (!first)
+		dev_info(p->port.dev, "DMA termination recovered after %lld ms\n",
+			 ktime_ms_delta(ktime_get(), start));
+}
+
 void serial8250_release_dma(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
@@ -587,9 +632,9 @@ void serial8250_release_dma(struct uart_8250_port *p)
 
 	cancel_work_sync(&dma->tx_flush_work);
 	cancel_work_sync(&dma->rx_flush_work);
+	serial8250_terminate_dma(p);
 
 	/* Release RX resources */
-	dmaengine_terminate_sync(dma->rxchan);
 	scoped_guard(uart_port_lock_irqsave, &p->port) {
 		dma->rx_running = 0;
 		dma->rx_terminating = false;
@@ -601,7 +646,6 @@ void serial8250_release_dma(struct uart_8250_port *p)
 	dma->rxchan = NULL;
 
 	/* Release TX resources */
-	dmaengine_terminate_sync(dma->txchan);
 	dma_unmap_single(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 			 UART_XMIT_SIZE, DMA_TO_DEVICE);
 	dma_release_channel(dma->txchan);

-- 
2.53.0

