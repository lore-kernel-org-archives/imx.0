Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676387;
	b=ACw+33RturlzmGUM75atQ5Xy8tahAd2xDjtr9aOoqXeJTHAdizyKT/z85KKQpQ+I3U4h
	 8Tu7xp7ctfimWuXainZl2rsN3Yrz1m47XlVTb4gK/gvFs7+uzSSmWAN4dnNLBgaWOoegD
	 sYhgYiK8YPWuCmZM7Bn8pGXBa3Pjl7SIllPORk75DvgW+t387wUv6CuVv3W5WNbYPkJAZ
	 eBogPKtf6rH5ZaOWbWRM+uN5P+QF4EJUk+OXQDJgKFpyTiDQehi9cJedbzvxyv3KocRwI
	 26yN78qTMkoIU6UlM8a91q2dSAbmFEk53trDwKkb7V78D7/deaqsTnR1AQtFfSHk55g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5v+n5cnT280AElpwf9hIgZ3wkHwnkgTuIk2M6GDAgas=;
	b=4Fdhbth4lOPFe+RufJXQduYXJArnbNJiKdsmcg4cXk74fiz4P6JOhzUvJKQwb28MGFmk
	 BuBumGYBSYUdYYMCwic36jYhu0oP+7a5vZHW4YK+6/R1fIzPwgH8DW6CxP0p/51jst0Jy
	 6NUQDDSlGgpROfJLCCX+86UMne5mDU4L5b2dTO+oXLzOD65BYcJZ+82Uhn3v0e4RpUoTR
	 sM22P+mDX+aj/5bC2Lp4eZfePWX8QK+dbqxzFrrZFEluL6RUi4bSkQ8eHzVQ+qmZ0vT5q
	 Mn/+an5uA5qC674AF0H6lYSgSGdRuLt7AUzoFDpO6JuTpWaqnqwGRPoArtSy0K5S46w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eULITphg;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC72F606A691
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 20:46:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC72F606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eULITphg
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-862a19300b7so1254711a34.2
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 12:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676386; x=1797281186; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5v+n5cnT280AElpwf9hIgZ3wkHwnkgTuIk2M6GDAgas=;
        b=eULITphgHPQgiGU6dEzxJoR7PPjnNXafLQBHWieuLdD/RI09S1FRDzqjJNv7gx+6tq
         jhxHzTZEPCN5SfiTDT7vu0pMdlWWIl8mrjdXoAQeWomHXjpIShyb+GHsOIp48sgkzZFV
         vfel9UlTsYKJ5FOurNR9liBx1IGsMCFnGt6FgGNmBspixjm1PDL9WybSBqsD2v+NpQSy
         01hqhf/8fzuTFQDaRqd298o2TvvRlN6/gZlnY6My8blWNMxV9y6HcDfbAAhbjmDp6j6n
         jOGi68tB2KWK42/G1eVZdyfIb4gv1xZzbGMgH0JVoIg9QT2PIDznvs7OI/7Aa+Tt1soR
         n5Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676386; x=1797281186;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5v+n5cnT280AElpwf9hIgZ3wkHwnkgTuIk2M6GDAgas=;
        b=GZD7pRvn+IVCHSaKZba0WwVlFsCKnZd9CxFICak4bXm9ULMX7S7WQ+ro0H2lEZosLH
         1GH4THjCRx3u+JBd+3O0zOForQ6La+kJXS1SADj74cNKVBODw0dFwxG9TV5IDs0k6aVl
         xifm6R1maxxusO38X2WOu0XOAePo1U1rBYlOkr9ZIeypPDt6STNXMwuW+bL4sDsN50XO
         Vpi7z2is5camZYIG3r5ll6Qj0hEGYu06qfuTZ9OryyGV4MAqqdKd4zMjpOz/YnmS5Ve6
         c5L2acR7BJPXcWIZCpLiiAVe9AAU5t7E9WDKXz4DBgQ7Nu5PCZUGlzn/ljOkY4Zd2j+G
         scWQ==
X-Forwarded-Encrypted: i=1; AL+hErEumpwk8c1wUHAtjHKbpVu1u1TQa4U5iRg7PORI5AFca5F9g/w9CTk9d5DQ2KANZfyx3jk=@lists.linux.dev
X-Gm-Message-State: APuU4Z8aDE48+tWMgPTovc2DtvY3lUbdOQ7P1bK6UuQr5EB8waEIhnb5
	i8M5CBYoxFt3TCoPdX5Vj8h12ppDa9WGdhXrZlIOYtz9TekJgPJcZeXx
X-Gm-Gg: AZFdTZc15iGMF+hA5+Vk2DakEri9suI0kYFjVHZdx8uAtBaCY7IFIUytT88jT+CRlvN
	KLNIgnp5hs4L6+6+UGbJZXtEMFsqaB0kCsL4Cg9xdMRjR0isPsbGgUWi0JRxxI0BBB5ArLy7Vj9
	eRD6rjm/AZN26vWR8345R35qmFePNpMb87RQotaAuiYs/HFM2xNuAWA5Ywmi70choM/iM8LoTi1
	7jDAT64IgwQY/4cSsXKSqDKSFWVcJzr5oLD8lWz17C+4GhkBebRs37bjjgpcEalmvMi9DRvU3kj
	RSMkTA4KXj1Ha7tc6AZmdHoW4ecSygFiCJCXJsM6R6NAiSskOB0k700GPa0S48lKSDCXRNSKcaq
	Dt3fWd1H7qC04kjxeZAOKw+RHAwhbMd/F7KP2zTqI4UnkTKrsMzLSYq94eLvz9TDw0beMEAGoKL
	7It9Nsk0QuoNOybzx7/NtbWqLi02f078bn+o8Qs1TUjM1iMLYIRDUIp4dqjyD8y2tg9iLPOFYvl
	jmwdHOJ+mxAKBin2SjuG4DmJkXyfzYjs2YgLGnMTUgMcAOPuNZUcaIfePnPDoY11qJOeQw7sBUG
	Zc9RghkoDggraHZokpQNGz/1V+1F5pcnT4krS7MAjD8+vAXxDmzdWlaceSxCnYlsA7kglbaWoHI
	JmSkAuH/31Av2lv192LgIdjOKiQIAgFJ1XrEgh6koPCTOgE38lx4Kz/SsSF4t/UTt0g3Kjw/SIZ
	R8QDYzJTmbDYrri999doGvhUYMUvb/tzrDPqASm7JZVDijDlcYH7sP4g==
X-Received: by 2002:a05:6830:918:b0:829:8a9b:de79 with SMTP id 46e09a7af769-863f8911452mr13494726a34.4.1796676385877;
        Mon, 07 Dec 2026 12:46:25 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e7629sm12553573a34.6.2026.12.07.12.46.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:46:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 13:46:13 -0700
Subject: [PATCH v15 4/8] serial: 8250_omap: quiesce DMA IRQ handling before
 shutdown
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
Message-Id: <20261207-submit-serial-8250-dma-cancel-v1-v15-4-89aa2d4c614c@gmail.com>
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

disable_irq_nosync() masks the UART interrupt without waiting for a
running handler. That handler can have observed up->dma and continue
using it while shutdown releases the DMA channels and clears the pointer.
Synchronizing the IRQ later in serial core does not protect those accesses.

Publish the DMA shutdown gate under the port lock before the final RX
flush and interrupt masking. Have DMA IRQ handling check the same gate
under the lock, so a queued interrupt cannot restart receive processing
after the final flush.

Drain the UART IRQ outside the port lock before releasing DMA state.
The lock excludes competing RX processing during the flush, while
disable_irq() also waits for a handler that observed up->dma before
acquiring the lock.

Clear EFR2 after draining the IRQ so an in-flight handler cannot restore
TIMEOUT_BEHAVE after shutdown has cleared it. This also waits for the PIO
timeout workaround, which updates EFR2 outside the port lock.

Fixes: fef4f600319e ("serial: 8250: omap: Fix life cycle issues for interrupt handlers")
Closes: https://lore.kernel.org/r/sashiko-outbox-206203@kernel.org/
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index cb4b95bf7113..66f277eeb438 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -770,24 +770,24 @@ static void omap_8250_shutdown(struct uart_port *port)
 	guard(serial8250_rpm)(up);
 
 	flush_work(&priv->qos_work);
-	if (up->dma) {
-		guard(uart_port_lock_irq)(port);
-		omap_8250_rx_dma_flush(up);
-	}
 
 	serial_out(up, UART_OMAP_WER, 0);
-	if (priv->habit & UART_HAS_EFR2)
-		serial_out(up, UART_OMAP_EFR2, 0x0);
 
 	/* Synchronize UART_IER access against the console. */
 	scoped_guard(uart_port_lock_irq, port) {
-		if (up->dma)
+		if (up->dma) {
 			up->dma->shutting_down = true;
+			omap_8250_rx_dma_flush(up);
+		}
 		up->ier = 0;
 		serial_out(up, UART_IER, 0);
 	}
 
-	disable_irq_nosync(port->irq);
+	/* An in-flight handler may still be using up->dma. */
+	disable_irq(port->irq);
+
+	if (priv->habit & UART_HAS_EFR2)
+		serial_out(up, UART_OMAP_EFR2, 0x0);
 
 	serial8250_release_dma(up);
 	up->dma = NULL;
@@ -1314,6 +1314,11 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 
 	uart_port_lock(port);
 
+	if (up->dma->shutting_down) {
+		uart_port_unlock(port);
+		return IRQ_HANDLED;
+	}
+
 	status = serial_port_in(port, UART_LSR);
 
 	if ((iir & 0x3f) != UART_IIR_THRI) {

-- 
2.53.0

