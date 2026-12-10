Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938606;
	b=khd7oVOjcvhPAd6l+pdgL1s4LLr2Xi2fr8bXVTf5GVwn/Zeq4hanV7zzFa9YdyNWd3gJ
	 eLTwlr1aqVn6y2JhxNS+U6n3cvkGluOqpwLDQTHWrmnUcqOyu84vTIIeHEvb5YJcJrm49
	 11bpPb9+K9fulEhjtzzCEEDh0LQ5sEcmYTmApL4SKNAGEVcXR4+3dLCV+EVduCJ+kOwYf
	 mPmaZVYImFD1jZZPslF52YCxP7651BYag5nrwVj2uuyDSB6vyrrsT0f13CEej6GXMQ48S
	 mk7o2OqAH+9yRXWSKAVbjutmacch5S0XaRJirp3KhDU7AYBLKB1nte5izGL4fPcOvbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=nw9e4hHwVhnyhyZLM6SKdDaDG2omeQG2+SSukzHZygI=;
	b=2op3VYfNklz3OMRKVDrof/emlxglnBRE4ENTNMFnUy9mNc60nrkAE052ajcVJ9kZg9C4
	 up3ohoMPoijdtoL1dh8qcyLytcLFswmhQtpFGGvKN2A7ul+SEO/FL4lKvqdjWNCiPcBiz
	 fLwSABpV8YDnjrLYodOQyLVcUKkqlpZlNCNpDqMpRRDLO48+6YjMXBQDcqPByP78bpCbo
	 1lyqhOJ7kXayX29gGksDPwVUNLf9vj115SqleO+0QtuGyWpYc+uSZmrkG00zx9LgkRrXe
	 Z+W7cJV4ABclqiKf2PUV1RF8ohwV/ntNZFmnip4FSbWE0+o6Co/Y+aOh+UM/+EpmKsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xpj5dMcv;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868D3606A698
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 21:36:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 868D3606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xpj5dMcv
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-70059e4dab6so31534eaf.3
        for <imx@lists.linux.dev>; Thu, 10 Dec 2026 13:36:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938604; x=1797543404; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nw9e4hHwVhnyhyZLM6SKdDaDG2omeQG2+SSukzHZygI=;
        b=xpj5dMcvU/MwelwyatHJpqmaEW5X6y03AxmlxWfwJGy0AB/P+k7asT5oJshd07NVjw
         yNM8BR4VY+/SDWK802VSlW5s3vnoaUwp3jXOBEO9IbuAYMBap7tZfDEwzxLetWdWLs22
         fZvVmBIvOOgsgkuVyZpJexlG7VCegkZ8BHlKX3JMlEwd6X5ySVL5ZaEL/LjwP9VCHSoq
         J7aH9BRXcDovggS3EDzJz7gj9uqk4UASrd9IfZ/rvYnBkAsEYvkr3UB37Jhz1ocsPPLH
         2zxJTkUWUSCpwgoPKmsjHaaDIWU29HXQtczEh96e4zSMHvIckSkG2ddF1LVHGhbDCf1y
         +xOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938604; x=1797543404;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nw9e4hHwVhnyhyZLM6SKdDaDG2omeQG2+SSukzHZygI=;
        b=oro+PYGIbM+t8UBv2DO82Mu+KssgRzN6KDb4WEAF5CdqlyUmDpc74Dr4JbYs+r8xMd
         JbVU8/HbYsNtgh5FD3/W5n7saFp7XapEdhBeLOUzzSQzR1oQ35OTL+WZ/gsX5Mpn6qaW
         AtHo7q3d3nbfsCAECaHG9oMGMPchNNhUqGiickOj+PiI9UhSqGqdwhY5pDDWtP3Wo0Le
         qmmMWx40HlyUVq5H1OjF/fvU7PUA1XOQUnyzM29JjceRZ4KvXovFj5izraghgchY3rA9
         kg3YZnbjlEDJEmG01Ibq0PXa4IiiSv8lKMTh7sZDxGrBwLRf33HRjSUzQ2Fyifh3yzCE
         h5vQ==
X-Forwarded-Encrypted: i=1; AL+hErHcujluL5IZkyzZSDTZZ3MQJnUgw2C237dnRULG5brbj2uixp2cmpp8/XTFjuEnr40T+3s=@lists.linux.dev
X-Gm-Message-State: APuU4Z9/h/3m11juFYynXT7NfuRtlTJSy9Q0Vpu8b1VpKJL8yWHeBMzE
	5n49If73E4oclAQ5pQLcWop2gF2HPdGhGl9PR68TMI7a/Bpmcsb01Xz7
X-Gm-Gg: AZFdTZcqVS+6E6bUqZDgs3/vbcMroiLiSPQz/BziOJlDbqmvANdrUTooyufTyE+8Oez
	/jRPHojnZ+5D52Rb2k9c0lG2301E06rZd8yaxCr/aHOrX2lk5wWlqn+hCW4yiC9v7ovwhQtSkUg
	R3gzFXzkZS4ktxMKV910gL2z3RnUWsHcx1Lw6vLUMRoYdlPnqJz0tkdAwcTxbGmZgskOZHeoQOd
	AO1G35BhiOUiLW57/yQK5QHjAsjfr6WGgaDw6TvdckgebijOkA2mJHZsrzG96nG2dTeW9JCZ7wv
	Ul8wBTuYI+sp9/7IRoNhmohZLT96b25qGfSco9xXFIJRNz1LLiEgHF4y5INmCNEqbSbm6EB91B2
	o4xqhgUZj/7f6KEiqd2oGeJ9QNVeMxkiu9rDTRV5tU8pPdtqzwAqq0vJukUunBkZ5iExplxRNGC
	xpXIIEZU7FEAKNBWV4UychLujqAOpQnPizwOzB0yUBYxOuWyxAhTojE05hZaVJ0LDdYQQlfvF5l
	nHMxE0Z7ZN+O7ky950DW75SjcxWf0NEZ9KEV1WRqWe+vwN6+aESg4KOSuPCojoi34u5pOHnPvny
	i0bMIJasQh7xfxOxCb8P1JaNiT3DZp+CEAcisU5+H0IsPYWZHbeejwSNzbwRYCBi47fD9NAZ7sq
	+EPgWzHyJI1MXWcujn2RUWfX1IbXhC/WIlK4GuJzVsLpZVM8G7j32rzk+rnWG1uOSWkNXYF5Ueb
	xfEMa23TIfDnbj7m44vMHe1+Kq3CdflPLE93AZiaKLhpPY+m3ikCZEnMgxI/JJGySWNKdP69VU5
	t8V
X-Received: by 2002:a05:6820:1889:b0:71b:7a02:9597 with SMTP id 006d021491bc7-71c4cf62d7emr297355eaf.50.1796938604425;
        Thu, 10 Dec 2026 13:36:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c4d400549sm173286eaf.1.2026.12.10.13.36.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:36:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 14:36:31 -0700
Subject: [PATCH v16 8/8] serial: 8250: retain DMA resources when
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
Message-Id: <20261210-submit-serial-8250-dma-cancel-v1-v16-8-1c9fbfa68c5e@gmail.com>
References: <20261210-submit-serial-8250-dma-cancel-v1-v16-0-1c9fbfa68c5e@gmail.com>
In-Reply-To: <20261210-submit-serial-8250-dma-cancel-v1-v16-0-1c9fbfa68c5e@gmail.com>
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

A channel that never stops can block close, hangup or system suspend. If
this happens during unregister, the caller also holds the serial port
registration mutex, so unrelated UART registrations can block. Returning
after a timeout would let the caller free the TX FIFO, power down the UART
or reuse the port before DMA and its callbacks are finished.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 48 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 46 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 768193845734..bad7a0a3e5c7 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -577,6 +577,51 @@ int serial8250_request_dma(struct uart_8250_port *p)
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
+	 * close can free the TX FIFO and removal can release port-private data.
+	 * Retry outside the port lock. A permanent failure can block system
+	 * suspend or, during unregister, other serial port registrations.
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
@@ -586,9 +631,9 @@ void serial8250_release_dma(struct uart_8250_port *p)
 
 	cancel_work_sync(&dma->tx_flush_work);
 	cancel_work_sync(&dma->rx_flush_work);
+	serial8250_terminate_dma(p);
 
 	/* Release RX resources */
-	dmaengine_terminate_sync(dma->rxchan);
 	scoped_guard(uart_port_lock_irqsave, &p->port) {
 		dma->rx_running = 0;
 		dma->rx_terminating = false;
@@ -600,7 +645,6 @@ void serial8250_release_dma(struct uart_8250_port *p)
 	dma->rxchan = NULL;
 
 	/* Release TX resources */
-	dmaengine_terminate_sync(dma->txchan);
 	dma_unmap_single(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 			 UART_XMIT_SIZE, DMA_TO_DEVICE);
 	dma_release_channel(dma->txchan);

-- 
2.53.0

