Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654799;
	b=DJ2Wwor5gF7c01ZpCckPhj7iEN2dZyegZ/uB5ulqKLJ4BI3iA/nFcEIrvqzWrZimJsQm
	 mO8j9wqUSmwVcNhKRLTmzF1ZeMOScYwWZQ8UkimoHgjAYr6TpJ1NMrFq0EQrWCp9LWrRq
	 VuwSTqPO7o4CjJBo+LHXB5kym6VYSNNOKY7kG1NK1/N66nLlpLycMN5MjxC9420or5w3X
	 6khdKeGrhEwVRXXt0jdySgxqDnhJh/y9ym3/md1p8wmmf4coJalizos/9chXOhjNqof6p
	 fyUnkWUzUG02a9Utw3E0vba2j/92Zt6jp8rNvlTXcCdo/mNup2TFAoyx6xbL9TdQGmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=idLMCzlzczqmwWvbQ4Ii1Vv8rj6Lj96dM4A2C+PHPW8=;
	b=4tsPvBp+W1igCpKCN02Jr+9HN4Cq9OUwgkqKpPZRSY6usGSh5U8jucaOevknKKDj9CRq
	 YDDuWxveEd4QAyn8QZUu4kHVB8Yr63/U5g/hTn1viMvQ8UFcGgSDlrN2J5ZBavmHTDzda
	 2SfDUZVSWazwNOIyBA7EpS3mLlDgwLqpvyTaBlejIO7AicNZyrnH5FtOMnB/cBZzTZHe+
	 CJKnTr/bFj/XT8dCgd1uf474hl5ZqBtwALsr7PWDhrhyrkPBzZquV8Ogl1x6BvX7YpQq+
	 IFu+UD739VuTrUzvyLoqNPMto+dvnyiIkBWoliJs5t+QFsB5g9tfcnnZ3TAYHek191g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZQPsOpd;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA106606A336
	for <imx@lists.linux.dev>; Sat, 19 Dec 2026 04:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA106606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZQPsOpd
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-48e94879f02so1123777fac.0
        for <imx@lists.linux.dev>; Fri, 18 Dec 2026 20:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654798; x=1798259598; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=idLMCzlzczqmwWvbQ4Ii1Vv8rj6Lj96dM4A2C+PHPW8=;
        b=DZQPsOpdeS0+eaQXgL+yOj+Hv4IRh2GCAQEQDuF0wXp8g/3qvWLZk97V/kgeJ430jE
         uBbFLmQhOovHiaRqAPTLMFiGYoTlNZLRL+Fp8MxRVX9vfXfCZN38y3hz5QTO9bUV4A+U
         r5+VR9Khl8Yw8n5miPuDm28oQjeQ4ujdfLkN7vXUP1IGN35M06Sfk3XraXqqn+4H8JAA
         EAsdRUrRvyXCHpOh0ntyZ5CgyaklLFOdaZHeupux2aRrhqQhQJOf4KM8y8nbP8UzQstK
         qvCj/B05Ut8xBwUpyFJH+CbENL0P14qSVHyhvUBvnrakw488UPka7l09lRxNfY9APXXp
         b2Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654798; x=1798259598;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=idLMCzlzczqmwWvbQ4Ii1Vv8rj6Lj96dM4A2C+PHPW8=;
        b=PUq4g85v2WFkYFd9SFbPtP8mpMpFCX0Yd2T9Hzez2beG1S+1g52sNKWBbidbV3UWp1
         QsWN2Rp/QOSivKJpl6tisjtdbbdfw0mHiLEMZqH6JZ5OnBQ8zUzXs81aFnQlQnCDu2ef
         Rg0olSWFtYruTQPh5F90UOPU6az5W55gJ36x2KIiv9Kha5IN+BqVzJdrXgNvVIcC8iPx
         hTH6xSnmAliK0Mx29X4yZjkEubvUWQgr8Vvf6gV3gUgc78LzUnAB0wqEpOkOEALsD6Ax
         q1iMkluMKCGHFJSJ70RC3EmCGcfls7NIVSMNv8kBSqGI6+aHLF2DUpqKR9/ABAazIW+a
         8eUA==
X-Forwarded-Encrypted: i=1; AL+hErHSgxBLognZeK2QFBU/qTaCbcDgHWnSjhvTx7jSkjWP7VnJaDgt387IWJQgqmntVfDSIbo=@lists.linux.dev
X-Gm-Message-State: AB4q+uH7FwtV2l49dLoiuheyIKtaUkWjcwhyaUz8jBDvRH4KBHg3vgQL
	JNpOuxZKRH93PCTLxtm3/GlAcLzAORCYT/9kGMHEWkChiZXddfio4ex2
X-Gm-Gg: AZFdTZeKV6nRrQMzeelY1qHM8s32oAO8vtHgsgj+ZyAaxPjWD3So/D/ycznTQOmfDVG
	5LmCw1UcpcwMc0vBaEDIiSXA77W003c1zWvU0rbanSg0Hlk5dGWNiOWW3UNnIZPCywKCi0sGpfE
	i1esGBRsH8SK8tRkzaO3bElGmgg/wwf6MJuE5kW4HktfgkeIBbE4cYYi7fL5m6lWYk+fI7MMI3z
	cf4gcz1SrXXCwQNBJsGSdASGe0SZrfSSdjgvEn7UjzVERjjvATQDRBfKtGfv1UJUwz7RUFXTLDZ
	DP2en5ZP1KoaJBbT0gcyg61unMVxf3t5MeBf+GdTmLFyEhAKQA/BTTtNUtRw2rFmsweZzc5llyO
	2fBABa2xfohPoFSM1Xl+RgrEJPIxdBNW6Mb73tuxTCc5j3wnLlgkN/oYtR1E5LGOf1t1BstF5Kz
	udelJ/RD9IvRwOx+7rAfF8dNP+7GatpOXjGQskUrSmOaAqLgrVr9AbWOBG4YofzGac3iF3KFQIG
	908OQnl2Ri3J7TTqx3eAy1SuXeZAqu1kGprVhe/1C91pHhuZ034MnsiZRIS4tynSUruYMIDzT6l
	rfpTkUlnRgwts+gztsRcZPELeV9YDhFTa/bR/zkBXS91hqFAmd+yWGvSzdgHnQ6RUto8Dh2iY5S
	y3sgmtFI3J44MFInR14/qs094vFmEtEqE0BQhyz65cEV+5mV7exUsRibWQAd3/oN+to/9U585oo
	RVvpxFCSXkB7jKjW1IYx+Vyb8wDMLDZrMCX5oth2rFGvdLxmPeB+CLH7KP4Q91oNu49eYDiQ7/W
	NZhr3Q22ipsk06O+vHL035NEQ==
X-Received: by 2002:a05:6870:702c:b0:50a:314c:7d74 with SMTP id 586e51a60fabf-512632bbdf7mr315642fac.0.1797654797689;
        Fri, 18 Dec 2026 20:33:17 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:17 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 21:32:56 -0700
Subject: [PATCH v18 06/15] serial: 8250: release the transmit PM reference
 on shutdown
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-6-02f62c3f636f@gmail.com>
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

A hangup can disable TX interrupts before the transmitter-empty path
releases its runtime PM reference. The UART then stays powered after
close. If software RS-485 is waiting for the pre-send delay, the timer
can also start TX after shutdown.

Block new tty TX under the port lock. On suspend, do this in stop_tx()
before serial core drops the lock to wait for the transmitter to
drain. Otherwise a DMA completion or flush worker can start another
transfer during that wait, consuming bytes queued for resume.

Mask THRI in the same critical section so a level-triggered interrupt
cannot keep firing while the handler skips TX. Clear any pending DMA
retry as well. Let a late DMA completion account for the completed
block without submitting another or re-enabling THRI.

Mask any residual TX interrupt when arming the pre-send timer and
keep late or backup interrupts from bypassing it. A live mode change
cannot overlap TX, so a cancelled start has sent no tty data.
Return to idle and release the TX PM reference immediately in that
case.

Freeze the timer state under the port lock, then cancel both timers
outside it. Reuse an armed stop deadline. If shutdown masked the last
interrupt before the timer was armed, wait for IRQs and DMA to quiesce
and poll for up to two FIFO timeouts. At low baud rates this can take
minutes, so cap the drain, including any remaining shifter time, at
one second. Apply the same budget on suspend: the core's earlier
wait can expire with bytes still in the FIFO. Allow the configured
post-send delay even on timeout.
An idle port or a cancelled start needs no wait.

Return an active RS-485 transmitter to its idle direction after masking
interrupts and releasing DMA, but before the final FIFO reset: the stop
callback can clear and re-enable the FIFOs.

Console output can run while shutdown waits to drop RTS. On the mini
UART, THRE means space is available, so even a byte-at-a-time write
can leave a full FIFO. Give the RS-485 console writer time to drain
the FIFO before its own post-send delay, even when the tty owns RTS.
Take the port lock for the final FIFO reset so it cannot discard
output from a later console write.

Release any remaining TX runtime PM reference under the port lock and
allow TX again on successful startup. On removal, hang up the port
before freeing its RS-485 state.

Fixes: d74d5d1b7288 ("tty: serial: 8250_core: add run time pm")
Fixes: e490c9144cfa ("tty: Add software emulated RS485 support for 8250")
Reported-by: Raul E Rangel <rrangel@chromium.org>
Closes: https://lore.kernel.org/r/20261022152019.1621716-1-rrangel@chromium.org
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |   3 +-
 drivers/tty/serial/8250/8250_core.c |   4 +-
 drivers/tty/serial/8250/8250_dma.c  |   2 +-
 drivers/tty/serial/8250/8250_omap.c |   8 +-
 drivers/tty/serial/8250/8250_port.c | 194 +++++++++++++++++++++++++++++-------
 include/linux/serial_8250.h         |   1 +
 6 files changed, 171 insertions(+), 41 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index cb6cdd364036..2620f3408955 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -271,6 +271,7 @@ int serial8250_em485_config(struct uart_port *port, struct ktermios *termios,
 void serial8250_em485_start_tx(struct uart_8250_port *p, bool toggle_ier);
 void serial8250_em485_stop_tx(struct uart_8250_port *p, bool toggle_ier);
 void serial8250_em485_destroy(struct uart_8250_port *p);
+void serial8250_em485_finish_shutdown(struct uart_8250_port *up);
 extern struct serial_rs485 serial8250_em485_supported;
 
 /* MCR <-> TIOCM conversion */
@@ -441,7 +442,7 @@ static inline void serial8250_tx_dma_restart(struct uart_8250_port *p,
 	struct uart_8250_em485 *em485 = p->em485;
 	struct uart_port *port = &p->port;
 
-	if (p->dma->shutting_down)
+	if (p->dma->shutting_down || p->tx_shutdown)
 		return;
 
 	/* Apply deferred register changes even if TX stays idle. */
diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 1f983729d64c..2f01b34974a7 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -965,12 +965,14 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 {
 	guard(mutex)(&serial_mutex);
 
+	/* Hang up the port before freeing timers used by its shutdown path. */
+	uart_remove_one_port(&serial8250_reg, &uart->port);
+
 	if (uart->em485) {
 		guard(uart_port_lock_irqsave)(&uart->port);
 		serial8250_em485_destroy(uart);
 	}
 
-	uart_remove_one_port(&serial8250_reg, &uart->port);
 	uart->gpios = NULL;
 	uart->port.get_divisor = NULL;
 	uart->port.set_divisor = NULL;
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index b00475335635..accdd112bc19 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -209,7 +209,7 @@ void serial8250_tx_dma_flush(struct uart_8250_port *p)
 	 * We can't use `dmaengine_terminate_sync` because `uart_flush_buffer` is
 	 * holding the uart port spinlock.
 	 */
-	if (p->rs485_start_tx && !dma->shutting_down) {
+	if (p->rs485_start_tx && !dma->shutting_down && !p->tx_shutdown) {
 		/* A paused channel cannot write THR while DLAB selects DLL. */
 		paused = !dmaengine_pause(dma->txchan);
 
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 1ddaa022c0df..45ab1ea5f505 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -810,9 +810,10 @@ static void omap_8250_shutdown(struct uart_port *port)
 	serial8250_release_dma(up);
 	up->dma = NULL;
 
-	/*
-	 * Disable break condition and FIFOs
-	 */
+	serial8250_em485_finish_shutdown(up);
+
+	/* Serialize the final FIFO reset with console writes. */
+	guard(uart_port_lock_irqsave)(port);
 	if (up->lcr & UART_LCR_SBC)
 		serial_out(up, UART_LCR, up->lcr & ~UART_LCR_SBC);
 	serial_out(up, UART_FCR, UART_FCR_CLEAR_RCVR | UART_FCR_CLEAR_XMIT);
@@ -1921,3 +1922,4 @@ module_platform_driver(omap8250_platform_driver);
 MODULE_AUTHOR("Sebastian Andrzej Siewior");
 MODULE_DESCRIPTION("OMAP 8250 Driver");
 MODULE_LICENSE("GPL v2");
+MODULE_IMPORT_NS("SERIAL_8250");
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 949eed84fdf7..6c16a7854907 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -24,6 +24,7 @@
 #include <linux/platform_device.h>
 #include <linux/tty.h>
 #include <linux/ratelimit.h>
+#include <linux/sched.h>
 #include <linux/tty_flip.h>
 #include <linux/serial.h>
 #include <linux/serial_8250.h>
@@ -666,6 +667,8 @@ static void serial8250_rpm_put_tx(struct uart_8250_port *p)
 {
 	unsigned char rpm_active;
 
+	lockdep_assert_held_once(&p->port.lock);
+
 	if (!(p->capabilities & UART_CAP_RPM))
 		return;
 
@@ -1343,7 +1346,8 @@ static bool serial8250_em485_consume_timer(struct uart_8250_em485 *em485,
 	lockdep_assert_held_once(&em485->port->port.lock);
 
 	/* The same timer may have been rearmed while we waited for the lock. */
-	if (em485->active_timer != timer || hrtimer_is_queued(timer))
+	if (em485->port->tx_shutdown || em485->active_timer != timer ||
+	    hrtimer_is_queued(timer))
 		return false;
 
 	em485->active_timer = NULL;
@@ -1372,6 +1376,27 @@ static void start_hrtimer_ms(struct hrtimer *hrt, unsigned long msec)
 	hrtimer_start(hrt, ms_to_ktime(msec), HRTIMER_MODE_REL);
 }
 
+/* Always supply the post-send delay, even if the shutdown drain times out. */
+static bool serial8250_em485_stop_delay(struct uart_8250_port *p, u64 *delay)
+{
+	u16 lsr = serial_lsr_in(p);
+
+	*delay = (u64)p->port.rs485.delay_rts_after_send * NSEC_PER_MSEC;
+	if (!(lsr & UART_LSR_THRE))
+		return false;
+	if (lsr & UART_LSR_TEMT)
+		return true;
+	if (!(p->capabilities & UART_CAP_NOTEMT))
+		return false;
+
+	/*
+	 * Without a TEMT interrupt allow one more frame for the shifter.
+	 * THRE can precede the end of the stop bit, so add roughly one bit.
+	 */
+	*delay += (u64)p->port.frame_time + DIV_ROUND_UP_ULL(p->port.frame_time, 7);
+	return true;
+}
+
 static void __stop_tx_rs485(struct uart_8250_port *p, u64 stop_delay)
 {
 	struct uart_8250_em485 *em485 = p->em485;
@@ -1379,8 +1404,6 @@ static void __stop_tx_rs485(struct uart_8250_port *p, u64 stop_delay)
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&p->port.lock);
 
-	stop_delay += (u64)p->port.rs485.delay_rts_after_send * NSEC_PER_MSEC;
-
 	/*
 	 * rs485_stop_tx() is going to set RTS according to config
 	 * AND flush RX FIFO if required.
@@ -1400,38 +1423,22 @@ static inline void __stop_tx(struct uart_8250_port *p)
 	struct uart_8250_em485 *em485 = p->em485;
 
 	/* A repeated stop must not start or extend a post-send delay. */
-	if (em485 && !em485->tx_stopped &&
+	if (em485 && !p->tx_shutdown && !em485->tx_stopped &&
 	    em485->active_timer != &em485->stop_tx_timer) {
 		u64 stop_delay = 0;
-		u16 lsr;
 
 		/* DMA can still refill an empty transmitter. */
 		if (serial8250_tx_dma_running(p))
 			return;
 
-		lsr = serial_lsr_in(p);
-		if (!(lsr & UART_LSR_THRE))
+		/* Reconfiguration cannot overlap TX, so a cancelled start is idle. */
+		if (em485->active_timer == &em485->start_tx_timer) {
+			__stop_tx_rs485(p, 0);
+			serial8250_rpm_put_tx(p);
 			return;
-		/*
-		 * To provide required timing and allow FIFO transfer,
-		 * __stop_tx_rs485() must be called only when both FIFO and
-		 * shift register are empty. The device driver should either
-		 * enable interrupt on TEMT or set UART_CAP_NOTEMT that will
-		 * enlarge stop_tx_timer by the tx time of one frame to cover
-		 * for emptying of the shift register.
-		 */
-		if (!(lsr & UART_LSR_TEMT)) {
-			if (!(p->capabilities & UART_CAP_NOTEMT))
-				return;
-			/*
-			 * RTS might get deasserted too early with the normal
-			 * frame timing formula. It seems to suggest THRE might
-			 * get asserted already during tx of the stop bit
-			 * rather than after it is fully sent.
-			 * Roughly estimate 1 extra bit here with / 7.
-			 */
-			stop_delay = p->port.frame_time + DIV_ROUND_UP(p->port.frame_time, 7);
 		}
+		if (!serial8250_em485_stop_delay(p, &stop_delay))
+			return;
 
 		__stop_tx_rs485(p, stop_delay);
 	}
@@ -1440,12 +1447,27 @@ static inline void __stop_tx(struct uart_8250_port *p)
 		serial8250_rpm_put_tx(p);
 }
 
+static void serial8250_quiesce_tx(struct uart_8250_port *up)
+{
+	lockdep_assert_held_once(&up->port.lock);
+
+	up->tx_shutdown = true;
+	/* Mask level-triggered THRE interrupts while TX is blocked. */
+	serial8250_clear_THRI(up);
+	if (up->dma)
+		up->dma->tx_err = 0;
+}
+
 static void serial8250_stop_tx(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
 
 	guard(serial8250_rpm)(up);
-	__stop_tx(up);
+	/* Suspend drops the port lock to drain TX before calling shutdown. */
+	if (READ_ONCE(port->suspended))
+		serial8250_quiesce_tx(up);
+	else
+		__stop_tx(up);
 
 	/*
 	 * We really want to stop the transmitter from sending.
@@ -1517,6 +1539,8 @@ static bool start_tx_rs485(struct uart_port *port)
 		up->rs485_start_tx(up, true);
 
 		if (up->port.rs485.delay_rts_before_send > 0) {
+			/* A previous transfer may still have a final TX IRQ armed. */
+			serial8250_clear_THRI(up);
 			em485->active_timer = &em485->start_tx_timer;
 			start_hrtimer_ms(&em485->start_tx_timer,
 					 up->port.rs485.delay_rts_before_send);
@@ -1550,7 +1574,8 @@ static void serial8250_start_tx(struct uart_port *port)
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&port->lock);
 
-	if (!port->x_char && kfifo_is_empty(&port->state->port.xmit_fifo))
+	if (up->tx_shutdown ||
+	    (!port->x_char && kfifo_is_empty(&port->state->port.xmit_fifo)))
 		return;
 
 	if (port->rs485_configuring)
@@ -1704,7 +1729,8 @@ void serial8250_tx_chars(struct uart_8250_port *up)
 	int count;
 
 	/* A late or backup interrupt must not bypass RS-485 setup. */
-	if (port->rs485_configuring)
+	if (up->tx_shutdown || port->rs485_configuring ||
+	    (up->em485 && up->em485->active_timer == &up->em485->start_tx_timer))
 		return;
 
 	if (port->x_char) {
@@ -2448,11 +2474,74 @@ static int serial8250_startup(struct uart_port *port)
 		ret = serial8250_do_startup(port);
 	if (!ret) {
 		guard(uart_port_lock_irqsave)(port);
+		up->tx_shutdown = false;
 		up->rx_stopped = false;
 	}
 	return ret;
 }
 
+static ktime_t serial8250_em485_drain(struct uart_8250_port *up, ktime_t deadline)
+{
+	unsigned long timeout = jiffies + 2 * uart_fifo_timeout(&up->port);
+	u64 delay;
+
+	for (;;) {
+		scoped_guard(uart_port_lock_irqsave, &up->port) {
+			if (serial8250_em485_stop_delay(up, &delay) ||
+			    time_after_eq(jiffies, timeout) || !ktime_before(ktime_get(), deadline))
+				return ktime_add_ns(ktime_get(), delay);
+		}
+		usleep_range(1000, 2000);
+	}
+}
+
+/* Call after stopping TX IRQ and DMA, before disabling the FIFOs. */
+void serial8250_em485_finish_shutdown(struct uart_8250_port *up)
+{
+	struct uart_8250_em485 *em485;
+	ktime_t stop_time = 0, deadline;
+	bool drain;
+
+	scoped_guard(uart_port_lock_irqsave, &up->port) {
+		em485 = up->em485;
+		if (!up->tx_shutdown || !em485 || em485->tx_stopped)
+			return;
+
+		/*
+		 * Keep the original stop deadline. With neither timer active
+		 * shutdown beat the last TX interrupt. Reconfiguration cannot
+		 * overlap TX, so a cancelled start has sent nothing.
+		 */
+		if (em485->active_timer == &em485->stop_tx_timer)
+			stop_time = hrtimer_get_expires(&em485->stop_tx_timer);
+		drain = !em485->active_timer;
+		em485->active_timer = NULL;
+	}
+
+	/*
+	 * Two FIFO timeouts can be minutes at low baud rates. Limit the
+	 * drain, including any remaining shifter time, to one second.
+	 * uart_suspend_port() only polls for a short time on suspend, which
+	 * may not cover the remaining bytes at a low baud rate.
+	 */
+	deadline = ktime_add_ms(ktime_get(), MSEC_PER_SEC);
+	if (drain)
+		stop_time = serial8250_em485_drain(up, deadline);
+
+	/* Allow the configured post-send delay even on timeout. */
+	stop_time = min(stop_time, ktime_add_ms(deadline, up->port.rs485.delay_rts_after_send));
+
+	while (ktime_before(ktime_get(), stop_time)) {
+		set_current_state(TASK_UNINTERRUPTIBLE);
+		schedule_hrtimeout(&stop_time, HRTIMER_MODE_ABS);
+	}
+
+	guard(uart_port_lock_irqsave)(&up->port);
+	up->rs485_stop_tx(up, false);
+	em485->tx_stopped = true;
+}
+EXPORT_SYMBOL_NS_GPL(serial8250_em485_finish_shutdown, "SERIAL_8250");
+
 void serial8250_do_shutdown(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
@@ -2482,6 +2571,8 @@ void serial8250_do_shutdown(struct uart_port *port)
 	if (up->dma)
 		serial8250_release_dma(up);
 
+	serial8250_em485_finish_shutdown(up);
+
 	scoped_guard(uart_port_lock_irqsave, port) {
 		if (port->flags & UPF_FOURPORT) {
 			/* reset interrupts on the AST Fourport board */
@@ -2496,9 +2587,10 @@ void serial8250_do_shutdown(struct uart_port *port)
 		lcr = serial_port_in(port, UART_LCR);
 		lcr &= ~UART_LCR_SBC;
 		serial_port_out(port, UART_LCR, lcr);
-	}
 
-	serial8250_clear_fifos(up);
+		/* A console write can still start after the RS-485 drain. */
+		serial8250_clear_fifos(up);
+	}
 
 	/*
 	 * Read data port to reset things, and then unlink from
@@ -2519,10 +2611,26 @@ EXPORT_SYMBOL_GPL(serial8250_do_shutdown);
 
 static void serial8250_shutdown(struct uart_port *port)
 {
+	struct uart_8250_port *up = up_to_u8250p(port);
+	struct uart_8250_em485 *em485 = up->em485;
+
+	guard(serial8250_rpm)(up);
+	scoped_guard(uart_port_lock_irqsave, port)
+		serial8250_quiesce_tx(up);
+
+	if (em485) {
+		/* tx_shutdown freezes active_timer until the final drain. */
+		hrtimer_cancel(&em485->start_tx_timer);
+		hrtimer_cancel(&em485->stop_tx_timer);
+	}
+
 	if (port->shutdown)
 		port->shutdown(port);
 	else
 		serial8250_do_shutdown(port);
+
+	guard(uart_port_lock_irqsave)(port);
+	serial8250_rpm_put_tx(up);
 }
 
 static void serial8250_flush_buffer(struct uart_port *port)
@@ -3313,9 +3421,9 @@ void serial8250_set_defaults(struct uart_8250_port *up)
 }
 EXPORT_SYMBOL_GPL(serial8250_set_defaults);
 
-void serial8250_fifo_wait_for_lsr_thre(struct uart_8250_port *up,
-				       struct nbcon_write_context *wctxt,
-				       unsigned int count)
+static void serial8250_fifo_wait_for_lsr(struct uart_8250_port *up,
+					 struct nbcon_write_context *wctxt,
+					 unsigned int count, int bits)
 {
 	unsigned int i;
 
@@ -3332,7 +3440,7 @@ void serial8250_fifo_wait_for_lsr_thre(struct uart_8250_port *up,
 		if (wctxt && !nbcon_enter_unsafe(wctxt))
 			return;
 
-		tx_ready = wait_for_lsr(up, UART_LSR_THRE);
+		tx_ready = wait_for_lsr(up, bits);
 
 		if (wctxt)
 			nbcon_exit_unsafe(wctxt);
@@ -3341,6 +3449,13 @@ void serial8250_fifo_wait_for_lsr_thre(struct uart_8250_port *up,
 			break;
 	}
 }
+
+void serial8250_fifo_wait_for_lsr_thre(struct uart_8250_port *up,
+				       struct nbcon_write_context *wctxt,
+				       unsigned int count)
+{
+	serial8250_fifo_wait_for_lsr(up, wctxt, count, UART_LSR_THRE);
+}
 EXPORT_SYMBOL_NS_GPL(serial8250_fifo_wait_for_lsr_thre, "SERIAL_8250");
 
 #ifdef CONFIG_SERIAL_8250_CONSOLE
@@ -3560,6 +3675,15 @@ void serial8250_console_write(struct uart_8250_port *up,
 
 	__serial8250_console_write(up, wctxt, use_fifo);
 
+	/*
+	 * A console write can run during shutdown's post-send delay.
+	 * Drain our own bytes before returning ownership, even if the
+	 * shutdown path owns RTS. On the mini UART, THRE means room
+	 * for another byte, so even the byte path can fill the FIFO.
+	 */
+	if (em485 && !use_fifo && (up->capabilities & UART_CAP_MINI))
+		serial8250_fifo_wait_for_lsr(up, wctxt, up->tx_loadsz, UART_LSR_BOTH_EMPTY);
+
 	/*
 	 * Re-enter an unsafe section in order to perform final actions
 	 * (such as re-enabling interrupts). If ownership was lost, this
diff --git a/include/linux/serial_8250.h b/include/linux/serial_8250.h
index dd3a00553b7a..9c0418436b37 100644
--- a/include/linux/serial_8250.h
+++ b/include/linux/serial_8250.h
@@ -133,6 +133,7 @@ struct uart_8250_port {
 	unsigned char		mcr;
 	unsigned char		cur_iotype;	/* Running I/O type */
 	unsigned int		rpm_tx_active;
+	bool			tx_shutdown;	/* TX stopped across shutdown */
 	bool			rx_stopped;	/* Preserve an explicit stop_rx() request */
 	unsigned char		canary;		/* non-zero during system sleep
 						 *   if no_console_suspend

-- 
2.53.0

