Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938599;
	b=qfn2ljse1rr4VG8VSaM4l8nemRwuw1bM+LixpIvJcnxCvIaaGX0ENKmIwjo1yBLSMENl
	 WXy7HXMV7rGfau26snZ/f2VxHMYuZP1XfB+nRkyyfYv3m55mP/z5Omo7M1sQgo0s7K9Um
	 w0J09pGR8Tk8y81ekVTr6sTV/GXr25yA6raJMCTE1Rx4otw8mFn1dz8A1nurHWvAwYEvh
	 cIpo8omcx/fxUiwMOAtRMuiBsFn2I8IwB52ngUskDvtxT97qgCrCQBWKf3fwkuCGFLhqS
	 zdv74UujMTWRvzcy1AwKvmYEL5rL/nhmTCj2t7C0bweR9LyWrZ+eJctbKuGZBT+qh5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=BP0L7EwPCRfUGLjaKpPMuYbDKdinw7xuyVUEBXYiQcY=;
	b=ERt7N1LGJ+cCO/BoCH0PECd0WL0sDwSwMrrrHUVjxdR0UsJC4ptX+zuPPt9D85G1U8kE
	 I1uftWyNXF/4ysbeYV6RhNZX0no5fdsThnxPyA3duKJV3XgOPv+wN+udyKJfTA7CDaSmv
	 ugsEyPhgMC2XiSvP4q9AwqTx4sfsvIP5mKgswWz4wAZ3PHBOtH4YebRaU04lb2JwJRd4c
	 TYPLIa49CxKf9lpWZ3FnFvLBb9cR0Xsh/KCfZHNGeethohKCvRdk1yIPcOYYwCVOO84CS
	 /KJXVIRTZugexVunryZOrlULSgCyl3Ev4aN3u0UZ1lkA9O/N9ZAypbW5lgmGxn+j0rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XAUtvAy/";
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88769606A327
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 21:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88769606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XAUtvAy/
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71bb0f27587so209576eaf.0
        for <imx@lists.linux.dev>; Thu, 10 Dec 2026 13:36:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938598; x=1797543398; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BP0L7EwPCRfUGLjaKpPMuYbDKdinw7xuyVUEBXYiQcY=;
        b=XAUtvAy/xXJAKeMqY9uiBGqbiXwwTy2zjUwWZ0GRAKwGtcoYvYL1G5T/XCcl8vF9oN
         KImWI1DvKXFP1mNNcpZzhx7Drk2+1RqfzTM6ey94I2u9xaxqc3ofGX6NSJA2p352VfUc
         En7iRDDJ5i8w8o/vLPiMXnOodQ3oPiM0SOltt5dv4rEd4QpxtJ2Uy0JvaqsXLHl8J/LT
         iN57qVnd7o3G2n5bPp8eu4064d/3itTkRwXWHo8caJ/ZLxOqzIg1nVCRaYP1KrT7ZdDd
         AM/tL91a1iIfBzWUy5kIyZLbdaq4tq3AruVmY6SV2lV9rl7WjmpT2/Clz6FjO4dee9Sa
         UcHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938598; x=1797543398;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BP0L7EwPCRfUGLjaKpPMuYbDKdinw7xuyVUEBXYiQcY=;
        b=YqRoQ6xmRHy1jvG8XWWMiNynmh2qGEC00sBFdvEghZUX661KqNuQqtzOnXQBUnlKZc
         4FpN8MTYJb3XrvIYYbpIOjIybMzYEcSk/pd0vzT5qYyKxWQxnxBdlSuGMSqg3ie7qR8A
         BScuT7Qfe2oKdXFHyNM9a+Hav/4Pn5Qp3mtJzOsYV26ocMaqZHWfn9oSDRP1vsJ0uBLg
         WVwCrJmJvVWC+jE0yCvd2RSZUpWuO9AX2+w5QZnecvbs83vb3vCTvmxLIBXt0Qk/E+aU
         k8zhYxL5a0rY/wm81B8PgcFfiQAWSW7vOMPf2MQzLvOrfZF6goOhcsgQuagqIwZjSswn
         4zUA==
X-Forwarded-Encrypted: i=1; AL+hErHPnG5uYHB9m2vr2uIGE09tlju5WhjUJMyIALzuiasoZPwhcQYMIl+91U3M7Iu/NkvnbhQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z8Cmym7L3CFM+jTzSAIsrOOLVOZjJ85kESjUO/TN+KZ2ORinuLW
	coMnX9GMg5b8w/KlkD2FrrKKVy/tBcug3pbWsTK6gAo76faGcKueTN/G
X-Gm-Gg: AZFdTZedopuTasKVxpSXMgmV08ttE6PL4TCjr3tWhVk+UHFj+lCAripBT5IhR80Bwk3
	K2LhnEgiz62HKR9yXdlAPpB/GLo4+s/qoSw5SbJPfr/EaCBQB+sLxIDFRrWrbCPtLld5sldDg2x
	xj7TG0du/Ax7F/rvbaJFI3qfaZBm02GRt44jJpmlvVWBkKJrvekRaCRSSG7uHHKXxhrblPpPLeu
	9AxN3kWI2diYI8wKvw8UK+qoA7bir4Ne/tS0YXTlesjpVYgPDiNAfZXMEoqHIh3QAFqus/2PnmT
	62nYVpa2uoP7vnzXAqwu4aJnXnfNUWOwZma3ujQA3f8IVsd3Gmm6U96rBzqGIdph7wE6yviN2OW
	u1jQW11fctquuKMae+sw8vlN41+48LHjr1FtjGjKP/AxikeeBHdGCmANnbvB9V7m7YhxFsBNya3
	bnouTlz5mIIzUzIYSo4bdLyel5f6Hgvjp1/ZlkwZ31UXBf0iPnTQTtlBh+1YlJlrOQcYq5woI3E
	Z3HRINDe9X+GwsO5fKBi97YTLgWuzRXo33891FO91lg5eeRoh7WFWp+0MFb1k06mE9hqNFG3ZpS
	wbEPaYRaXFjY+rgisVh+8ZM009uYT25zhPGxlddLD9IkRIUoLRoroNzYSN/K6hzK9vAJCnDEL8e
	HgXHOiKMoR3OrTFFLeUDvWFIO681Mzv7GrtFQRHhx9jrz48LnXGBJaoYicZdAzwOqE2OGI7uQmt
	C2Y2xF+iJ5q1lHu617+0t6Pwd6TNL+bUBcS5pTopfeVVOwajuds79M5ESoa15lg3nWgvkGC+u+M
	I4w
X-Received: by 2002:a05:6820:4de4:b0:71a:cf71:ead2 with SMTP id 006d021491bc7-71c4cf2ae98mr281118eaf.42.1796938598427;
        Thu, 10 Dec 2026 13:36:38 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c4d400549sm173286eaf.1.2026.12.10.13.36.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:36:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 14:36:27 -0700
Subject: [PATCH v16 4/8] serial: 8250_omap: quiesce DMA IRQ handling before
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
Message-Id: <20261210-submit-serial-8250-dma-cancel-v1-v16-4-1c9fbfa68c5e@gmail.com>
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
index 8f328246fac3..a05b5f6fae4f 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -779,24 +779,24 @@ static void omap_8250_shutdown(struct uart_port *port)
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
@@ -1323,6 +1323,11 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 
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

