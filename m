Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938601;
	b=nALJO/CrXHi+Ech2SxphXermHw6xwrxZrISwNq9kYxdXwKwnnDD41PQNf72jxUovquhR
	 LWi5MscgOI/h0+04WCte7nHLXL/VCjOHcJUT7VyuDfbqXhfxsYRcQr0lSzURwDaPZdaNr
	 7F9D34e/yUn1FPGewJ+Yz4GAHtBJ5h7QYT0eUa3oivqU0TTOJnqD6/nFHoQo+qFZp5PYd
	 yGehTD3ruQyJCBVRiErJw5WLZhVX6H1yJerBgRwNG5azQ6iRwGekoA6JUjpJ8YNFxBXQ/
	 J+5P76IJpZ5hyPboRU2YiRAHRX4IG37WUNCthi/viUb3DO80bR4P5Nv+YbEk8HfLeZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IxokIcxWOUTY0GVgyH4bCqae7ByekD5VYobCPkzM9VQ=;
	b=v6l/S4aQWyWIbrZFYYbzK719CtWiTZgWdf1wwKxYUh+Ln+ldG3UFetwdjVON3OEDuGnp
	 81IFWMuZ2VRLr31Z3ZnPOteikSpBsAEAXJunFynG+NUcKAFkr415AK1H/hCVlc1LWPwLk
	 H0wprp/dT9+jECz1jGANOpnvAfDfuISCJ5kxt/j6npnZ8WnrR5CduXOtZjTfstmr06YxV
	 tw/otxu3+zQEJR378Wuh6KKqN973dzxeTWJ6FrYW8tI6IMMixhvXW7f5WAt1ci6ehlirQ
	 4IIyiLX0nbn+QDErXTAzvwUbDA/mqhBa/rSEOdj1mh5fyv9POMsBD4SVAZFAvb2lmLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=esauZAxf;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D78D7606A69F
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 21:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D78D7606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=esauZAxf
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71ac9e15640so312528eaf.3
        for <imx@lists.linux.dev>; Thu, 10 Dec 2026 13:36:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938600; x=1797543400; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IxokIcxWOUTY0GVgyH4bCqae7ByekD5VYobCPkzM9VQ=;
        b=esauZAxf8GRnp6PAIkUgj1P+cmly9Silu1JN3c7MhEdAKUon+qu7qn738/q1atjsLY
         utacFuToecqNTiSiuNr1tehDqIvuW3R2OwioUkxlNiAQ8Q0KwhkfHhbFZNECroSbMg7L
         auMHsnW/KLy6yy2rXsxukGxEHoAYCTTHw5BAthLrsYcLT3XYelW/Pisx8o3zrPrpmUEM
         ygTOHchCV38xzWhHwE1PcgPv0a9N84hayMyNHUV79+TJ7gol9d4ppu/Ouj2cFN4PIMak
         vGaMcZCfJeVy0879vBzLhRuW6bcjA8iZgEh0DZCbvQXUox/+TmxUdEHXbCQVs7oqCmc/
         VD/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938600; x=1797543400;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IxokIcxWOUTY0GVgyH4bCqae7ByekD5VYobCPkzM9VQ=;
        b=SHSFQctV02gFbmcbFk9Ldt5azKFA807NDacmuqdU1ieqvp+fS1ACKk7jNRB1Zd9BlA
         sYU7ZEFG8K4b2PIUYQT8KogGcwaoa1jY8xXF/hlbK1PGl1NimCt1nT8SaXimY7VFzoCO
         56AiKQO4eHd8RbwAc0Mtb+U0kgYEkwXIKu+DM8emGImCXjmYE/+BqHAps74VnhTc0zp6
         3Yc+kwHlWmcycmdoCrUBDXkeuwn2WKoTee9FzgjEzeBVir2NAIWUceHAB6zzFrn4gn6i
         SN0WsWvFi2Iicjfu+GnIUc/NeLN/cyxS+nKrhy0y8BNTV+4C7fuTRQoHu3nWZGXuwxGY
         kyXw==
X-Forwarded-Encrypted: i=1; AL+hErHABfsL3ZJJl0dTXjnHYE4VgZ70clUt6WghUAUJxKPwSvF8IFJDFy8U0zP8UUb2V4lNsL0=@lists.linux.dev
X-Gm-Message-State: APuU4Z+VA1DenbqNtl5awrWlznBvF59kOvDPi2H9LqpPF5vt/9Ac5wD5
	fp0dm2vVipAf7stiqR5UHYw9QsPgxqP2Vl6K8mx5rcLG9dQ8jgzk06TU
X-Gm-Gg: AZFdTZc3JNXgYbB77bXwBA7XpittE8qVEgtzU2GbSAHQ90aWNTAZN0D+tGZLkNDIYgS
	SlSui8QS6RZdXOitEYVo3DSJmzj8yp+/By0nA6batVsNV3HR4wzKL2QjVBoAjicHlOEQkHhWbkI
	K80yzlnIKM1shJ6qc5R9hok2qyWHFx4eetZl8rFZM7Fq9q9LyCw4B92F2gE6ksjb2pfNOFrMmZW
	ZWJ0Cp9g5fGOGOMk5dEQkwlV4M5K+vi6nTEC4glw9sv+QjToozzAt3nNfRB4Jyv6cLHwWvMEzMZ
	H1/bisimZD1Cf5yitgRccy0hFethZH5eADpE7FPjolC5ctbSWU0l7WluTZYQutQ/oKylJYrR8/i
	Li8Om0W3RdX9hYOkL72seTiih6mLDVaipeo17mAH/63ZgYNw+4brINSvS9yIrQR3dZxenLXKkgN
	C3HU2+yB1gsQfslFU36G8Q4pusR6WC/Gf758xZl5p0P+4h4mWMe5dh2pgN1APPVTbpkvht6dP3L
	Gfszn3F4d2Fcs7vgd+AXIk8XRerTx+E6GFG2nTRNvy7+YheKg3hfuoi49ri2a/1NOqCoUIAoEPf
	oY3w0DvAEa+gRX9tf/4vFPC+bLwsPud5lNYnDvNKZUr2MRedXOV2fexL6WpBkDP2xV0pOCEyqch
	5Yyomf5Yb3LlpwkOnKf0lSLL9+pvyMLiI+FT5+vNR4nmS+8jzF1qimWI3BVvHt9f8gdR3iq08qA
	63UjWN0RwtrrSXhEfxcXYw9yfQWPdj9VPUrqh2u3/9Prx8i1dq76br9de+01YbdAepTHK7eWXx4
	Tpx4eT/Nh7Qi8SDiG4/5q0Esw==
X-Received: by 2002:a05:6820:290f:b0:71c:483c:8e51 with SMTP id 006d021491bc7-71c4cfdbb18mr297991eaf.89.1796938599739;
        Thu, 10 Dec 2026 13:36:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c4d400549sm173286eaf.1.2026.12.10.13.36.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:36:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 14:36:28 -0700
Subject: [PATCH v16 5/8] serial: core: allow drivers to reserve flushed
 transmit storage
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
Message-Id: <20261210-submit-serial-8250-dma-cancel-v1-v16-5-1c9fbfa68c5e@gmail.com>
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

uart_flush_buffer() resets the transmit FIFO before calling the driver's
flush callback. An asynchronous DMA transfer can still access that storage
after the callback returns, while a new write can immediately reuse it.

Add uart_xmit_block() and uart_xmit_unblock() so a driver can reserve the
flushed storage until its transfer and completion callbacks have retired.
Serialize the reservation with FIFO producers using the port lock.

While the storage is reserved, write_room() reports no space and write()
and put_char() accept no data. Defer write-ready notifications until the
reservation is released, preserving one-shot TTY wakeups. Keep the flush's
write-ready notification under the port lock so it cannot race another
reservation.

Wake tty->write_wait after flushing even when writes remain blocked.
tty_wait_until_sent() waits for the logical FIFO to empty, independently
of whether its storage can be reused. Notify these drain waiters without
invoking the line discipline's write_wakeup() callback, so a reservation
does not prevent a completed logical flush from waking a drain waiter or
consume a one-shot write-ready notification prematurely.

Suppress ordinary TX starts while the FIFO storage is blocked. XON/XOFF
characters use separate storage. If one is queued before startup, or CTS
drops before the UART sends it, restart TX when the port becomes ready
or the CTS stop is lifted. A software stop still applies to ordinary
output, not to the pending flow-control character.

Releasing the reservation wakes writers through the existing TTY wakeup
path. This preserves immediate logical flushing while applying write
backpressure until the storage is reusable.

Track port readiness separately from DMA ownership. Retirement releases the
reservation even during startup or shutdown, while writes and wakeups stay
gated until successful startup or resume. Reopening or restarting a port
wakes deferred writers with either a new or retained FIFO. Restart queued
output when reusing a FIFO after suspension. Keep its write-ready
notification pending until the retained output drains below the normal
wakeup threshold. Share that threshold check with generic 8250 and OMAP
TX DMA completion through uart_write_wakeup_if_needed().

Publish resume readiness under the same port lock as the TX restart,
without clearing any reservation. A concurrent flush can then reserve a
new transfer without resume releasing its storage prematurely.

Assert the port-lock requirement at uart_write_wakeup(), alongside the
reservation helpers, so callers cannot inspect readiness or release a
one-shot notification concurrently with a reservation change.

Check the same readiness and reservation at CTS restart and when runtime
PM actually starts the transmitter. A failed port reference reports no
write room without touching the FIFO.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c  |   4 +-
 drivers/tty/serial/8250/8250_omap.c |   3 +-
 drivers/tty/serial/serial_base.h    |   7 ++
 drivers/tty/serial/serial_core.c    | 131 +++++++++++++++++++++++++++++++-----
 drivers/tty/serial/serial_port.c    |   2 +
 include/linux/serial_core.h         |  35 +++++++++-
 6 files changed, 157 insertions(+), 25 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 57fc7915adac..43c55cb991a5 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -15,7 +15,6 @@ static void __dma_tx_complete(void *param)
 {
 	struct uart_8250_port	*p = param;
 	struct uart_8250_dma	*dma = p->dma;
-	struct tty_port		*tport = &p->port.state->port;
 	unsigned long	flags;
 	int		ret;
 
@@ -30,8 +29,7 @@ static void __dma_tx_complete(void *param)
 
 	uart_xmit_advance(&p->port, dma->tx_size);
 
-	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
-		uart_write_wakeup(&p->port);
+	uart_write_wakeup_if_needed(&p->port);
 
 	ret = serial8250_tx_dma(p);
 	if (ret || !dma->tx_running)
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index a05b5f6fae4f..0da804b92a78 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1100,8 +1100,7 @@ static void omap_8250_tx_dma_complete(struct uart_8250_port *p)
 		omap8250_restore_regs(p);
 	}
 
-	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
-		uart_write_wakeup(&p->port);
+	uart_write_wakeup_if_needed(&p->port);
 
 	if (!kfifo_is_empty(&tport->xmit_fifo) && !uart_tx_stopped(&p->port)) {
 		int ret;
diff --git a/drivers/tty/serial/serial_base.h b/drivers/tty/serial/serial_base.h
index 0d50db5b660b..724d53243d7a 100644
--- a/drivers/tty/serial/serial_base.h
+++ b/drivers/tty/serial/serial_base.h
@@ -25,6 +25,13 @@ struct serial_port_device {
 	unsigned int tx_enabled:1;
 };
 
+/* High-priority flow-control characters do not use the transmit FIFO. */
+static inline bool uart_xmit_can_start(const struct uart_port *port)
+{
+	return port->state->xmit_ready &&
+	       (!port->state->xmit_blocked || port->x_char);
+}
+
 int serial_base_ctrl_init(void);
 void serial_base_ctrl_exit(void);
 
diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index 98c78e2c7e87..699b644f872a 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -100,6 +100,11 @@ static inline struct uart_port *uart_port_check(struct uart_state *state)
 	return state->uart_port;
 }
 
+static bool uart_xmit_writable(const struct uart_state *state)
+{
+	return state->xmit_ready && !state->xmit_blocked;
+}
+
 /**
  * uart_write_wakeup - schedule write processing
  * @port: port to be processed
@@ -114,15 +119,77 @@ static inline struct uart_port *uart_port_check(struct uart_state *state)
 void uart_write_wakeup(struct uart_port *port)
 {
 	struct uart_state *state = port->state;
+
+	lockdep_assert_held_once(&port->lock);
+
 	/*
 	 * This means you called this function _after_ the port was
 	 * closed.  No cookie for you.
 	 */
 	BUG_ON(!state);
+	if (!uart_xmit_writable(state))
+		return;
 	tty_port_tty_wakeup(&state->port);
 }
 EXPORT_SYMBOL(uart_write_wakeup);
 
+/* Publish readiness without releasing any transfer's storage reservation. */
+static void uart_xmit_enable(struct uart_port *port)
+{
+	struct uart_state *state = port->state;
+
+	lockdep_assert_held_once(&port->lock);
+	if (state->xmit_ready)
+		return;
+	state->xmit_ready = true;
+	uart_write_wakeup_if_needed(port);
+}
+
+/**
+ * uart_xmit_block - reserve flushed transmit storage
+ * @port: port whose transmit storage is still in use
+ *
+ * A driver may call this from ->flush_buffer() if DMA still owns the old
+ * transmit data. The logical FIFO has already been emptied, but writers
+ * must not overwrite its storage until uart_xmit_unblock() is called.
+ * write_room() reports zero and write()/put_char() accept no data meanwhile.
+ * Line-discipline write wakeups are deferred until the reservation is released.
+ *
+ * The driver must unblock after retiring the transfer, including on shutdown.
+ * Serial core separately gates writes and wakeups until startup or resume
+ * has made the port ready.
+ * Repeated calls are idempotent, not nested reservations.
+ *
+ * Context: @port->lock held.
+ */
+void uart_xmit_block(struct uart_port *port)
+{
+	lockdep_assert_held_once(&port->lock);
+	port->state->xmit_blocked = true;
+}
+EXPORT_SYMBOL_GPL(uart_xmit_block);
+
+/**
+ * uart_xmit_unblock - release reserved transmit storage and wake writers
+ * @port: port whose storage is available again
+ *
+ * The old transfer must no longer access the FIFO storage, and any required
+ * DMA synchronization must have completed before this call.
+ * Retirement is recorded even while the port is inactive. Writes and wakeups
+ * remain deferred until startup or resume has made the port ready.
+ *
+ * Context: @port->lock held.
+ */
+void uart_xmit_unblock(struct uart_port *port)
+{
+	lockdep_assert_held_once(&port->lock);
+	if (!port->state->xmit_blocked)
+		return;
+	port->state->xmit_blocked = false;
+	uart_write_wakeup(port);
+}
+EXPORT_SYMBOL_GPL(uart_xmit_unblock);
+
 static void uart_stop(struct tty_struct *tty)
 {
 	struct uart_state *state = tty->driver_data;
@@ -140,6 +207,9 @@ static void uart_port_start_tx(struct uart_port *port)
 	struct serial_port_device *port_dev = port->port_dev;
 	int err;
 
+	if (!uart_xmit_can_start(port))
+		return;
+
 	/* Increment the runtime PM usage count for the active check below */
 	err = pm_runtime_get(&port_dev->dev);
 	if (err < 0 && err != -EINPROGRESS) {
@@ -168,6 +238,18 @@ static void __uart_start(struct uart_state *state)
 	uart_port_start_tx(port);
 }
 
+static void uart_restart_tx(struct uart_state *state)
+{
+	struct uart_port *port = state->uart_port;
+
+	if (!port || port->flags & UPF_DEAD)
+		return;
+
+	/* A pending XON/XOFF may restart TX even if the FIFO is stopped. */
+	if (port->x_char || !uart_tx_stopped(port))
+		uart_port_start_tx(port);
+}
+
 static void uart_start(struct tty_struct *tty)
 {
 	struct uart_state *state = tty->driver_data;
@@ -175,7 +257,8 @@ static void uart_start(struct tty_struct *tty)
 	unsigned long flags;
 
 	port = uart_port_ref_lock(state, &flags);
-	__uart_start(state);
+	if (port)
+		__uart_start(state);
 	uart_port_unlock_deref(port, flags);
 }
 
@@ -242,7 +325,7 @@ static void uart_change_line_settings(struct tty_struct *tty, struct uart_state
 		if (!old_hw_stopped)
 			uport->ops->stop_tx(uport);
 		else
-			__uart_start(state);
+			uart_restart_tx(state);
 	}
 }
 
@@ -379,6 +462,11 @@ static int uart_startup(struct tty_struct *tty, struct uart_state *state,
 		return -EIO;
 
 	serial_base_port_startup(uport);
+	scoped_guard(uart_port_lock_irq, uport) {
+		uart_xmit_enable(uport);
+		if (uport->x_char || !kfifo_is_empty(&port->xmit_fifo))
+			uart_restart_tx(state);
+	}
 
 	return 0;
 }
@@ -401,8 +489,11 @@ static void uart_shutdown(struct tty_struct *tty, struct uart_state *state)
 	if (tty)
 		set_bit(TTY_IO_ERROR, &tty->flags);
 
-	if (uport)
+	if (uport) {
+		scoped_guard(uart_port_lock_irq, uport)
+			state->xmit_ready = false;
 		serial_base_port_shutdown(uport);
+	}
 
 	if (tty_port_initialized(port)) {
 		tty_port_set_initialized(port, false);
@@ -592,12 +683,7 @@ static int uart_put_char(struct tty_struct *tty, u8 c)
 	int ret = 0;
 
 	port = uart_port_ref_lock(state, &flags);
-	if (!state->port.xmit_buf) {
-		uart_port_unlock_deref(port, flags);
-		return 0;
-	}
-
-	if (port)
+	if (port && state->port.xmit_buf && uart_xmit_writable(state))
 		ret = kfifo_put(&state->port.xmit_fifo, c);
 	uart_port_unlock_deref(port, flags);
 	return ret;
@@ -623,12 +709,12 @@ static ssize_t uart_write(struct tty_struct *tty, const u8 *buf, size_t count)
 		return -EL3HLT;
 
 	port = uart_port_ref_lock(state, &flags);
-	if (!state->port.xmit_buf) {
+	if (!port || !state->port.xmit_buf) {
 		uart_port_unlock_deref(port, flags);
 		return 0;
 	}
 
-	if (port)
+	if (uart_xmit_writable(state))
 		ret = kfifo_in(&state->port.xmit_fifo, buf, count);
 
 	__uart_start(state);
@@ -644,7 +730,7 @@ static unsigned int uart_write_room(struct tty_struct *tty)
 	unsigned int ret;
 
 	port = uart_port_ref_lock(state, &flags);
-	if (!state->port.xmit_buf)
+	if (!port || !state->port.xmit_buf || !uart_xmit_writable(state))
 		ret = 0;
 	else
 		ret = kfifo_avail(&state->port.xmit_fifo);
@@ -686,8 +772,12 @@ static void uart_flush_buffer(struct tty_struct *tty)
 	kfifo_reset(&state->port.xmit_fifo);
 	if (port->ops->flush_buffer)
 		port->ops->flush_buffer(port);
+	/* Serialize the wakeup with reservation changes, including another flush. */
+	uart_write_wakeup(port);
 	uart_port_unlock_deref(port, flags);
-	tty_port_tty_wakeup(&state->port);
+
+	/* Drain waiters observe FIFO emptiness, not write readiness. */
+	wake_up_interruptible(&tty->write_wait);
 }
 
 /*
@@ -1760,8 +1850,10 @@ static void uart_tty_port_shutdown(struct tty_port *port)
 	if (WARN(!uport, "detached port still initialized!\n"))
 		return;
 
-	scoped_guard(uart_port_lock_irq, uport)
+	scoped_guard(uart_port_lock_irq, uport) {
+		state->xmit_ready = false;
 		uport->ops->stop_rx(uport);
+	}
 
 	serial_base_port_shutdown(uport);
 	uart_port_shutdown(port);
@@ -2402,9 +2494,10 @@ int uart_suspend_port(struct uart_driver *drv, struct uart_port *uport)
 		unsigned int mctrl;
 
 		tty_port_set_suspended(port, true);
-		tty_port_set_initialized(port, false);
 
 		scoped_guard(uart_port_lock_irq, uport) {
+			state->xmit_ready = false;
+			tty_port_set_initialized(port, false);
 			ops->stop_tx(uport);
 			if (!(uport->rs485.flags & SER_RS485_ENABLED))
 				ops->set_mctrl(uport, 0);
@@ -2508,9 +2601,11 @@ int uart_resume_port(struct uart_driver *drv, struct uart_port *uport)
 				scoped_guard(uart_port_lock_irq, uport) {
 					if (!(uport->rs485.flags & SER_RS485_ENABLED))
 						ops->set_mctrl(uport, uport->mctrl);
-					ops->start_tx(uport);
+					if (!state->xmit_blocked || uport->x_char)
+						ops->start_tx(uport);
+					tty_port_set_initialized(port, true);
+					uart_xmit_enable(uport);
 				}
-				tty_port_set_initialized(port, true);
 			} else {
 				/*
 				 * Failed to resume - maybe hardware went away?
@@ -3473,7 +3568,7 @@ void uart_handle_cts_change(struct uart_port *uport, bool active)
 		if (uport->hw_stopped) {
 			if (active) {
 				uport->hw_stopped = false;
-				uport->ops->start_tx(uport);
+				uart_restart_tx(uport->state);
 				uart_write_wakeup(uport);
 			}
 		} else {
diff --git a/drivers/tty/serial/serial_port.c b/drivers/tty/serial/serial_port.c
index a78862536cc1..fa714a564a42 100644
--- a/drivers/tty/serial/serial_port.c
+++ b/drivers/tty/serial/serial_port.c
@@ -23,6 +23,8 @@
 /* Only considers pending TX for now. Caller must take care of locking */
 static int __serial_port_busy(struct uart_port *port)
 {
+	if (!uart_xmit_can_start(port))
+		return 0;
 	return port->x_char || (!uart_tx_stopped(port) &&
 		!kfifo_is_empty(&port->state->port.xmit_fifo));
 }
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index ca8d009e5c36..9be585d63321 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -208,8 +208,17 @@ struct gpio_desc;
  *	Flush any write buffers, reset any DMA state and stop any ongoing DMA
  *	transfers.
  *
- *	This will be called whenever the @port->state->xmit circular buffer is
- *	cleared.
+ *	This is called after the transmit FIFO has been cleared, with @port->lock
+ *	still held. A driver whose asynchronous transfer can still access the
+ *	flushed storage must call uart_xmit_block() before returning. This keeps
+ *	write_room() at zero and prevents write() and put_char() from reusing the
+ *	storage until the driver calls uart_xmit_unblock().
+ *
+ *	Release the reservation only after the transfer and its callbacks have
+ *	retired and any required DMA synchronization has completed. Shutdown must
+ *	also retire the transfer and release the reservation before returning,
+ *	since serial core then frees the transmit buffer. Serial core separately
+ *	gates writes and wakeups until startup or resume has made the port ready.
  *
  *	Locking: @port->lock taken.
  *	Interrupts: locally disabled.
@@ -832,6 +841,9 @@ enum uart_pm_state {
  */
 struct uart_state {
 	struct tty_port		port;
+	/* TX readiness and storage ownership; protected by the UART port lock. */
+	bool			xmit_ready;
+	bool			xmit_blocked;
 
 	enum uart_pm_state	pm_state;
 
@@ -908,6 +920,25 @@ struct uart_driver {
 
 void uart_write_wakeup(struct uart_port *port);
 
+/**
+ * uart_write_wakeup_if_needed - notify writers when queued output is low
+ * @port: port to be processed
+ *
+ * Keep one-shot write-wakeup notifications pending until fewer than
+ * %WAKEUP_CHARS remain in the transmit FIFO. This also applies to output
+ * retained across suspend and resume.
+ *
+ * Context: @port->lock held.
+ */
+static inline void uart_write_wakeup_if_needed(struct uart_port *port)
+{
+	if (kfifo_len(&port->state->port.xmit_fifo) < WAKEUP_CHARS)
+		uart_write_wakeup(port);
+}
+
+void uart_xmit_block(struct uart_port *port);
+void uart_xmit_unblock(struct uart_port *port);
+
 /**
  * enum UART_TX_FLAGS -- flags for uart_port_tx_flags()
  *

-- 
2.53.0

