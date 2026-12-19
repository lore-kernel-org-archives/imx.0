Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654808;
	b=nCeWdxCU/bOnFhXZRmlTH3+K2qHB7VqEwNV2hLlxv2sTSnfHpEdj3g161cwOV4Hoy2+0
	 GTp/vtZZagv4laZmcDgUWJZFPmBp+eG5XwtL1wnQP2AQ0UDj3HotteXWT12OCok04qRPV
	 45gWtMDIN/4+2CZ9mA9A6Zoiv/qAzfv5/Er0XcEUSI4SvSNFwnz53c4Z7z8e26XEdn/gw
	 wPwvn0IkiVjl7cLgvr2NLcTo1od9KdXuTmmITFDaCnkEpzpgmGvShLr4jDAxsnYaSpRZR
	 CjCB7UGGS33HEkMAGxMXEul088d1y+p1lnzihwZhVlhItErEz69SJaft6PQG+PmVzwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=bZFgF+3iPeohmqq/9/wO2oKHSEMjsyYfFZAqjmgkiIw=;
	b=CSkJYb7hL/DiOURix9j1KodkzicPlFEwmxqx0kNFk87GZ4ysPeufE4zhriBkmZ8s/hJe
	 gWLn2w4e5zoo7wvVuMydCoOEVZEj7t15oKeNp2e4R/dLglcR5y/xWAKUGqWYh6ElRJj1T
	 hBeLBDhac53ryAkj7KCRkTM3P7V0qP9FmXFDiHdD6ZwkspfPsKSdWq3YEWBUeqt7yA/20
	 H7nJR6kQCjKj7y02NYDI1Slo3QmhPrLqou/Wa9+Qy4tQC4PToVeyA6Mp2seTiFEuF6Tcd
	 ok8VapTfdUqMHONRSwKH/GkGixVa0qR/yjitN6GG9Il7VMOfdi06Rx8k7aVS9fTO5RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btr4fpRt;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38090606A6AB
	for <imx@lists.linux.dev>; Sat, 19 Dec 2026 04:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38090606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btr4fpRt
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-50bbcd8b12fso1657292fac.1
        for <imx@lists.linux.dev>; Fri, 18 Dec 2026 20:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654806; x=1798259606; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bZFgF+3iPeohmqq/9/wO2oKHSEMjsyYfFZAqjmgkiIw=;
        b=btr4fpRthaXZP4sKboMPTXSDLbs8etWA9B0P8ZqssVHfBAu6bu0e3EJfov//oJhwIA
         lkeOhVwEbVJTvj6lDlI+mRx24SeEWKb16/OsmZA61fzqv5/61oKDO3Aj3OkfPENOrmZl
         LrvykB0hl0ud1542Moz9/uD4wscBV9rqGTJiId74hMo14bx7Qq9cujSBoJ1z3L32Dv/+
         cdR9fzS9fOg/hmyldYV2w3vneLDESQHjoL45wzJhW7qasOte2SmL1ECZc6xd8y/V2x2Y
         +zhUvxbYMAyHE9OzNzuIuDwLd+fG0RwbH4P5m31MTtD/oxcYG+pApjvQXcXi5TAQ9IUW
         +8ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654806; x=1798259606;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bZFgF+3iPeohmqq/9/wO2oKHSEMjsyYfFZAqjmgkiIw=;
        b=d+q/oEf0ql04Lx8Xirz7JEGkoZPyrJV6JpM+r/0yLk54ANdjT4k+SsHlcfcCtL9LC0
         dQHeL+ZJdvQcEvxbuoBUQjUYA7a/h61pRao7b8pZGM9s7044tXb+iGM9Npc/Ypt5hgDb
         JShIOByL7qWVT+2iUkpmXaJh5LvtbJOH1piq87CFAVdw5Oy2IBKHKp5yOIsDSm8jb2rY
         o1aj4j0M1Ibz/rGeYJcBdBVpvwfA82ZyyNDbZxEPbLemKrPdvs7SpsKIXE8BQneVF38H
         ri+K/r7qBfzBFRmwekuGFPs1beDhp7QN0Ow1ktKfSGQhkOnD+apErh/4SbZT56uFNiVT
         pLgw==
X-Forwarded-Encrypted: i=1; AL+hErFRF2fiCEN708VCFEBBYOqqmPsYT68yIq3qaFaC3qenJ1WmuoQZWGEB7o5ix17CBYiujUY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHbaaKSr9DDuNK+z911u7Kit3GqjUtPNODuEiCG6JEVtRfdGkoZ
	/7EE7gcOJ1OqNTnIC6+HiU4S9OfS9tcKgjtrBS6FrFi3kfasrhFTV5R4
X-Gm-Gg: AZFdTZcR0PpOcNqwjsQK1Zx7E0MmLkHeNNg3561O4sv99aocIFT3FwRnnZFjkhujW1t
	urGmj+QE3Z5nsxgDmvLetxxTutkkRLAeghLvqNzgJ87APqx5w1a2eV75DQgHbWWk/7JOBUKURjI
	ZMjjYsM827kZeQ9FE2XJzEmnHEjr2VOkynLcImdav8VOyAg8G/oxutdEovP861o4dcasVBSPfO9
	HsmDbHDrErVV83++RGSopqxjE1jfdKqn50HMtdhVj/Ud5Vt4pFgd80F0SdsFEszBPMYQoaRkZt0
	OUfRQtyY37/OP/5AtsRpoWHTPRwCz7uiqFTHtiF7OUxBB5BVhCRKsLdSn7K5SFVpBsPQwJdkmfT
	bRpPGyM/EjiBg0BbmlM6TPvBbVwmbzRHTGFx8Mmw5I7LQRFAomzZzI90E9RSe8xjuAG3pcj5gLN
	4qRcNzaTBj8lyogRNoQKSQI3NswE7zQGbdZNWaXvOmSsPn9errYtjN3vzFBfCZZKCVvB/XiibDt
	wlK+VB1cEvUD1UK/pH1sdoOnop+Ma98a4QhVRuwUA2+uxaQVfzmPq9KYjcD6g4MdmIacEo1UNO2
	NUNX61xQzA1FBN/tEr1C/D7+PmfCOrqs8kE6XQ7V9EhK7pdzxU3rvQocVS9XJJXfu5tZXAS2ess
	1jvBIAbWKXsns5BJO0oIKRe1YHgwMU068fM/mhiJcVGr7BpRIwdEUMKFf/z5LHmljzaIWNL7Zyh
	OJB8UfxXVMou4aDcIYF4oClDESR1ASoeNYSK80clNV1K7o7T9bjwtTGHal96JsNRWypABi+/0DJ
	9T4
X-Received: by 2002:a05:6871:3856:b0:485:d31b:7764 with SMTP id 586e51a60fabf-5121f6e9e78mr460257fac.34.1797654806139;
        Fri, 18 Dec 2026 20:33:26 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 21:33:00 -0700
Subject: [PATCH v18 10/15] serial: 8250_omap: quiesce DMA IRQ handling
 before shutdown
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
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-10-02f62c3f636f@gmail.com>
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

A pending UART interrupt can re-enable receive interrupts or restore
TIMEOUT_BEHAVE after shutdown clears IER and EFR2. Draining the IRQ
before releasing DMA resources does not undo those register writes.

The shutdown gate already blocks new DMA submissions. Check it in
the IRQ handler under the port lock as well, before processing RX
or changing the interrupt mask.

Clear EFR2 after draining the IRQ so an in-flight handler cannot restore
TIMEOUT_BEHAVE after shutdown has cleared it. This also waits for the PIO
timeout workaround, which updates EFR2 outside the port lock.

Fixes: 9e91597f2423 ("serial: 8250_omap: provide complete custom startup & shutdown callbacks")
Fixes: c26389f998a8 ("serial: 8250: 8250_omap: Add DMA support for UARTs on K3 SoCs")
Closes: https://lore.kernel.org/r/sashiko-outbox-206203@kernel.org/
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index dbbba5af69f8..e1fc84cebfb1 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -820,8 +820,6 @@ static void omap_8250_shutdown(struct uart_port *port)
 	flush_work(&priv->qos_work);
 
 	serial_out(up, UART_OMAP_WER, 0);
-	if (priv->habit & UART_HAS_EFR2)
-		serial_out(up, UART_OMAP_EFR2, 0x0);
 
 	/* Synchronize UART_IER access against the console. */
 	scoped_guard(uart_port_lock_irq, port) {
@@ -839,8 +837,11 @@ static void omap_8250_shutdown(struct uart_port *port)
 		serial_out(up, UART_IER, 0);
 	}
 
+	/* An in-flight handler may still be using up->dma. */
 	disable_irq(port->irq);
 
+	if (priv->habit & UART_HAS_EFR2)
+		serial_out(up, UART_OMAP_EFR2, 0x0);
 	/* Discarding RX bypasses the normal end-of-transfer unmask. */
 	if (priv->habit & UART_HAS_RHR_IT_DIS)
 		serial_out(up, UART_OMAP_IER2, serial_in(up, UART_OMAP_IER2) &
@@ -1344,6 +1345,11 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 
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

