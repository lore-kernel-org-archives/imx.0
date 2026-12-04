Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378609;
	b=E47vbzbD0bevOHw62bEC3x4uaYhCy0LYvtVNHV5OsrXnKy5onvY70FDKxmqinqiIaNrO
	 RGbzYjth4gG6LHRugHAdZBXLId/WyP6/1LXrqBSnIlb7HJvNItg0yaCvCq4iD6eym50Jk
	 IGCeo+vfRpJuR3F7hFEMYnMGPo9BMLapwDMkWYY7XB+k42HL/y0sjYljmvFNAcOeoX3XY
	 Tr76c0rBa+tPkijGlLBfnf8Ih9XmNPLaNm+QMc0XYdp3zPyMTjk0UOYeJPR/3pu6dkxlM
	 h0JPchao9WQnEa9lrodxn+9syB0NtUZm1jW6bDagaEXFil8faAuiDCgDxxrxQBrdNQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=8JWDW9mst+xMefWJ5yU0vm48caQYfX+fUYS/IM/RK4U=;
	b=UqQjEUZNu+yik8Gr0PHh9eI4tYKwvzKqcOp5/b+B4RyrrXtWvm2NTWO39Wh/i8U87X3T
	 0tDmiAx/GQI+quQAOgupUtTjlZ+P1BLDgQOmoyXg6zOhfvRTgb0j4v7naJ7xrvg26xD47
	 NYxI5MEyuZs+bbHiavEpNnUWLgjIbQ/fMeSKJ1yz9e+LSYhO0oqJpi3hNXTSrRnZBz07t
	 V3jrvVJiTqhx+ejiWQ4EolVn6XoVLer200NuGwCB3VdB00Eo+LvK8lXlH2aCFyk1saFA8
	 4D4q1l7CdrcSCdMtFF9LJ4/hnJb84psaq/bsxxD7kzsa2NK2krrYiFkRpcfufBX4CtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T09TOrWd;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 442B1606A6A7
	for <imx@lists.linux.dev>; Fri,  4 Dec 2026 10:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 442B1606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T09TOrWd
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-57309bd40b1so246942b6e.3
        for <imx@lists.linux.dev>; Fri, 04 Dec 2026 02:03:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378607; x=1796983407; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8JWDW9mst+xMefWJ5yU0vm48caQYfX+fUYS/IM/RK4U=;
        b=T09TOrWdfjle6aJWLxxB4dWnCBSZcb3FA5PujpAQdX9xx9Q/xrgS+Kw0ydeWFR8mzC
         EtDYSb1sSKTQ299k6tuO7hjfx2aJloqe7cBHuptZumAGvr0qfFIX7tUFu9ykDhIHSVgu
         ABzmpwX9flf9jyqDGZTsJPD1M1Ww0IK2wUQtGrcBilf90lbhWJUml49jIozOuX7LWGRf
         Avbkw4QKjmGsIZEzO6uJplQeXnVv2jlya6n8t2gU3T74WhcWtsNOxxPvHucejZijvRfo
         UOnaepJsDYQIpL70Atnz0qTRb2yAfjg7jfMniCNBkN2Dbbl+L/+S3kFspXcZsJFMqdci
         QmIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378607; x=1796983407;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8JWDW9mst+xMefWJ5yU0vm48caQYfX+fUYS/IM/RK4U=;
        b=pSeWcCLFtIjdghlyKJqqB2TA0Dx4IkU5jMT6pJ/oww16XMp1ryJD/4C39wh1LNUqPS
         6GaCL5/AmKbVvoema8lAig7D4MKi5DalFIu+WZqDBXarlHo0MnOg1VdeIu7iAl4Seyu3
         7JKKZDIINktRVRhZ7/Ha6xYofUjn+WRih5YzUpz5xMV0Y96t0MpycwhuZPzMPL3vF+QU
         TkxOZBQYEth2YC/Nxwk/VCHFfIq5adQ7ucTEtFZYl36wyQ8Ec6x+eIrNbU2p0IVc90XD
         i1ZCM8A0bgneNF8LlEYBLlFFxWrGr5foUHE4Sl32e9N9f9RFagEf9o5Jui1rzVOjzQuF
         7LWw==
X-Forwarded-Encrypted: i=1; AL+hErFqRt8AWIy9j8d2qHmC9sAKqgOtzq0Idwz+39z7BFuTyAWoGT3OSoGJY83CRNd3xyso0zk=@lists.linux.dev
X-Gm-Message-State: APuU4Z+gUYlYSEzvW1A7H3CvjmqRwz31cKLXR+sIwZpViG4QWP4BeTuZ
	4yZ0A8AAZwRkG4HplkEkfwSlHVDYmAYc+vSK/LBZCC3lhm84gVbet1LJ
X-Gm-Gg: AZFdTZempZ+d3EJ/UcSQTnXBBh8AI5mjjVR+p4Rjt3f7Zmaa7bJoNP0BOhPU5Bt8DD4
	otJeDihtXu9WyjO+5xU7rvuQw312fljnHuVCwZyIX349Vc9cG4SNHindhQ1HcxNfr66/sD7ujzW
	innmEUEro4iyRdqZWiivZSL/99PqdByYcQtDrDyxi0FOLnhPG0ZaIFCaCtTl5dpcmItnytJp/OO
	6nLDfvmdn56qt2NDbCdNlo0W2LF5CNcfLAf9noIqEB9nolJTLvz1Z80HLoQFZEkPJAB75LzO3/2
	Nt5YA8g/S1BJ7R+1fOWzYGayPv7ZPhPEfybi26v7B6GnP6VzeuVg00geiwSKf0PJj5kN+VK4p4d
	g+QPuqRxJXwyFoVo0d7s1VUxLCwOPW2f+ty5Hz+u9WULwbyXipagencMj5Qlcz4cK3BpcxWKL/Y
	MsC96vydgj0lCE5h/B59kGQQTD0SHtEvRIldaeMgyb1h72sk6TvJzOfwfsiX3j840QGHHSZrHco
	MMb6IOFlA2rw8uUKH+h1vRRnXQNayTxwGbqj/G6Hii3McPIPvSHrsGwwVJeUsdWgjap53+mv2C/
	YQSqdWColwC0QSbD2yyb1afNX1dJWqDFdrnSNUtH91TMeTG0U7lYzknSkQcvdQNq1U8RxZCOqK9
	+5XOuPgiInv89JOF0glOmaQd3WD5LN7bbnxr2C4290jrY/wrH8s/tojgV4qcVXpeVtoUiBanw3R
	88bbfvSLBiOHGLVLpm9O56iB1/ajE5SpZxRb5v5bjAIMzOKiI8o/94QMxg
X-Received: by 2002:a05:6808:4fe4:b0:573:2541:17fe with SMTP id 5614622812f47-57f20706156mr1530057b6e.25.1796378607229;
        Fri, 04 Dec 2026 02:03:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f750f13sm1172320b6e.16.2026.12.04.02.03.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:03:26 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:03:13 -0700
Subject: [PATCH v14 4/8] serial: 8250_omap: quiesce DMA IRQ handling before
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
Message-Id: <20261204-submit-serial-8250-dma-cancel-v1-v14-4-b691fec8097d@gmail.com>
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
index 5e8a5aafdb6d..12a68f295b51 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -771,24 +771,24 @@ static void omap_8250_shutdown(struct uart_port *port)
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
@@ -1330,6 +1330,11 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 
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

