Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676393;
	b=lW5PRkMT6c6RMkYtAXM3DOFTmnNcqPghCrmHGxthH1BVYkScxfmAEWXWLC3SUZeaqH2b
	 FsdFJiCIBOkfpL6UKuU1B83AgPbfOAc5SzSjt8WYBreOY+dm0hbGFvYoqfxLfXaoXkagR
	 +waRJcVsvSb6VG/Ppi1oeifXW1sRAEdjQFP/2Q3IP+Jpp52Wwtd1Py8DdckznFW3Xys7W
	 MyS6hzpi/7JQ08rsTzSlmGOEXgLH9l9y0FTXlWD//DpLotviMADYTvqYQrjxE13Hbetkv
	 b7z7GU+Cno9f7MfXkMoQ8SDU5GfO+6to1MTlsjjj+OnL0MuOkCjQXGMGRnNmWKxdL8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=sLNs+GTGaCJ5FKzlZo2JLkR8rGNjbvSXbyP5lTJePk0=;
	b=cBx8XVJYS9gkqYYEb+LzrlPfH3FGW2PojSnBh57MsYxmyjn0CV8TaYymhnOsLJ/mDoIs
	 Fy4kTosU5W7QP35CaviIbw88dB3WwE0XQyaovrprk0o2hXC5C5k/zYfKxz0twdguPmzNR
	 5M8klBvCL4KjN25XW7pZJBXVdNDCrmcgng80vNHrk59U4OPeL8Yz618Ozp/kaBTKTk98C
	 0JAjz6+JJcfFp0GyCwAyZQjlV+VSBu2INdA203dnd4L5Ox44bH6wpHi65VaW0UqQBBhAe
	 FSB+1RKzDz1grOlHC7BKfGa1DgIBJjVlp1AN72hehVkubJtf6dgXiZqzChKQ+pvI8bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aG9fmNWs;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8CD4606A68F
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 20:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8CD4606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aG9fmNWs
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-86408192288so201996a34.0
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 12:46:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676391; x=1797281191; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sLNs+GTGaCJ5FKzlZo2JLkR8rGNjbvSXbyP5lTJePk0=;
        b=aG9fmNWsS3Z/HDktgd+HPBBSgr4LOJ0mB0YOHxeyxL4q3kfiBxSTxMDCt/A+McOxYa
         ANADd7bVj6X5KprlvBVN6ZwZSkAKQ5spGtd2ZiXYz2knwShbSZpqA9Egbdbp4FpXGuRe
         h1onjpD0vWilfOcAH3rDzTw735lhdK4qrWwyPSYh75le6ggrscLFkjM9kq1lsT6bOc5u
         v/XyT48okHdhVv/QJIigpGMArHDAYoD0ijUxtLBmrIDMXk2JU/76tuezRVjsMYtW+LGa
         rS85IaZIhQ7a5+19jlsUOZWEFcTuoiXUISYTG4h9omHF3WMxBFqBJR2X0goPjY7LraWh
         OsGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676391; x=1797281191;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sLNs+GTGaCJ5FKzlZo2JLkR8rGNjbvSXbyP5lTJePk0=;
        b=h7jNVIPq53joXrSvzh++9e3dyzh+BgdyZ/wjHrPkdSLTMt84x0qS9+dgsf1OSBRvsM
         CZD8yOAJx1uwtD7mMhzhbvT4kR+3Rx/OtoyuBRjJNSjli+4gJOiFU2gVXBPJPyiTTNMj
         GqMKJvSvMjnu298fabB5gVex9Cuy721z6xZd8KlBT9CyRSjKEuhGviqgZrF1IqEIbyaX
         Xbm/wuuBUpGYXaLHk/Vf3Op2cHA6g77adJhSJUrJtLSbDdSb0ClL8YpX2qh7BUikZgBb
         UPo3B4rOQKu4IFgPKNeA5wNV0p1CcxVs486jRmcqJObkBvIMdZM0kVxMdBreRJGYQWw7
         RZ3w==
X-Forwarded-Encrypted: i=1; AL+hErHxEupnQ/lduxCtNnU2ajlSMSZH7DiZAucNdFoxCq7bRScFsXWCaJzsRMooaWIbkEnUMKY=@lists.linux.dev
X-Gm-Message-State: APuU4Z82pUTEmKTcZ4KOuKzya3f5Xx6EBEWq3GvcTvJ6xCHTPq4hRy1j
	D0UTWhOA7vwsCORDFWz6tQjQURKKqO4opIfyGa/2j7GnrfMLhiWEyB3Y
X-Gm-Gg: AZFdTZexedjldIJ1k0vy1cTM0BLJzX7AkKICU1C64FTh3CwIdKbl7SxARbvPRAAygv3
	44hb945+UO+w3flL8qyU8PJivihDSmlrElmeABYsEaT90WKN9hhztgsBPId0u0vT6MlAFmByhiw
	wLQfPY8qxjH9zdwEOsF2WlUFUP2X+CvyKUc9zcXhSOgoUYguT+/EfuX2I7TmaBXiQPQoXLVeNqx
	w+bdhkLHckDG9ryXYNgxQJj2T5DV/Ga5zainoSCbQLu0p+NYtIgepw/AnZ/wpXft1Y67abDVBs5
	eLiWuMkRqh/mCd9PzzLRxZUq6wXE7ER4bLIyIosNO61lIwqzXlYlo7XD9bqQUnzhB/SFImwLjY5
	n16+DmVOSblos6aLeluQ3tEFRuTEuUE4FwWjQ+sfUC6SuM7riWXKCP4yrzcvIeRon5GgwP1IXdM
	ybaUyDKMvjBwERVvlqAo+M83Su03yTugBQakHr3vGwhKQtUAMo7TXDYrKN8Xq8KlihRIj/KKGWG
	QOOtF0oWPVY6o7u5F+9/AQYgoQ2ZmkHlI1dqpQZgT3O1VuTmhNfkakm0tFUxgiF90aFuy9sLWWy
	ZjDtAGtWCtIK3dAQ+APN9Lq6pCotLQpdLNJPRekkKdtyBxffDsxOyaYafSgowGJ5orpEsfY9gkn
	M4HCVdUVscOACMhKtRihbBYqYP0pkpBl+jZwPxfKCbG6DIsO+qO0OKTbV8hm8b4nhWeRLsUIdPq
	Zhv+sUsHY/t9VTqm7aujJGtdRmgHVakUlyJf1Eagb9S2r8ubCaAp/BSw==
X-Received: by 2002:a05:6830:44a0:b0:862:a9cc:75cb with SMTP id 46e09a7af769-8642a2f19f1mr576180a34.34.1796676391551;
        Mon, 07 Dec 2026 12:46:31 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e7629sm12553573a34.6.2026.12.07.12.46.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:46:31 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 13:46:17 -0700
Subject: [PATCH v15 8/8] serial: 8250: retain DMA resources when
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
Message-Id: <20261207-submit-serial-8250-dma-cancel-v1-v15-8-89aa2d4c614c@gmail.com>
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
index 768193845734..fad00d510652 100644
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

