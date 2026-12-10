Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938595;
	b=dbC7BySE6L4KAY2vUaTYHudnOsGWiuo6R2ZEr/OmyTR4ylC6flJYk8u/7jQ+xXMq2eHi
	 +SRZOn+aSUWaoAEpxYXdItJQDs0W1FMrXxmLTWeEdCCrgb0MChC6vzemzdSNz04uGGV86
	 2PoQo9n0Dtl+sqXfPKDRyKTILOEM7SlOw+DmyxfVVLUsvoQ/d+8gI9wnt6qmuV4uSP/43
	 nYC3aYH99DzuN7kLz9iMoWEAYYaTA+3SRKvPbxHE/InooXMsK8E1Nq58jiBkdbw5qy2wT
	 PN+WxFjCu7c5MvqZ3kvFv7RZsZOkeCZaFR1naQxIG7JafjoetkNJD4H5zVwz6MT5lvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4lUFOS0EpDqqPp2A1k4lUhb7TCjldsQ9k9BlKslpSto=;
	b=lWLHeOfPIx77ARO8tJaQ9mdTSo593YAosMJE3hgZIFnQ5YLpc4YaPrk0SBcvB24WUSgb
	 2r41CBnaJByPmBoaoxZI9DLZ3fkBac1NFawv7+pcGoQriln+TppxZbFBDaR4EFgWrYQD/
	 z1XvX0ZGx1QZdRLRnqXPW3kFaEdxFUjbE4GBBRj3PtxgMzqEGe3G5FkbVPiLIv2xQW9J+
	 AmTet08ndDUuBehofadfadzTSQ1pXP5f5nOtKD65LX6ijuXuRvBRDWMnQCUTfMflOGpul
	 P9ctNbGFm9X5FZWB1dZM33qwXPRHRQ/z7vK5b0Otg3YLKJXwufYSgrjGbUx1IhUnJcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yAcFyWGp;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B2B6606A334
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 21:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B2B6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yAcFyWGp
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-717080a2d50so360887eaf.0
        for <imx@lists.linux.dev>; Thu, 10 Dec 2026 13:36:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938594; x=1797543394; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4lUFOS0EpDqqPp2A1k4lUhb7TCjldsQ9k9BlKslpSto=;
        b=yAcFyWGpPTjywURGW3bRj453b5uG9eev9nUmMPEU6Gq6SJlA+lop24UFCPEFQl+KKD
         dnjW/J0Rtr33vSX8AFZqTrDqHZO33AikzFf8T9ov/622i3oUJaG9Uw5FOS1JTBdoW6jf
         hi9zrOMjzE1FeF2/hDstgQf5Kth+Ey6tHgm/p5fKbGNGq5+vyL2LErcQvwJ+uMmtddyr
         SSWo1E4Fih4jM46oC88jZCoKC9p7/FLe1OnK3/IyCET58y3VQ8PqzCh60cTqlqknwpLp
         kbteoE/n+rqf2GfBwtEYDwSbBrNr87RM//kM8Xey+IvmwqwdflkOuoBC+yI8goDRHX4H
         yeyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938594; x=1797543394;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4lUFOS0EpDqqPp2A1k4lUhb7TCjldsQ9k9BlKslpSto=;
        b=tbEkADvMU0/oXLM3f9ZyPpFd5b39E86nJeH6PO+Rs8qgrBZGuAiZapc1dVzRpNVaN2
         Skqpn7srrwJD64QnLnoZ4XG6aRNwFycm5TlztdP6xCCqUteZSIsztpAsOzrX7jOCMbGi
         hB0326G8dkXf6/rAdB5NH2BtC4y0iswuTltnQq1Zp8bRzGfIIB+zPu/L1MSvPJn31hjg
         6HS4gPvxsQJQGyiAdpdEs9gurHc/H+BbCK9bkem5tmh0Ht8gRsVskDxW1VBQtdCZHrs0
         dgmtXF/lB0G+oaNNg+/bbOdLvFdVCSZD5KG137mrsvRA/FpT3dOr0KxuYyyLw2fXvCfn
         X7sQ==
X-Forwarded-Encrypted: i=1; AL+hErGBH4jr1onv6ymzsjpkTEVN7Xr7y1DKWjhmKx70lpPE2k/XtI95rEm3b4gozFvW5g7T9YA=@lists.linux.dev
X-Gm-Message-State: APuU4Z8uXJ/G+OVCc3RLzKvYFwCvqWx0urW4OYG8MATrxgYtkvyBV8kt
	L1s8qx9OzBAb+aiTLNJOjfvjqcqtJJNBDlI6+jTR0znXrSnuoBqwzDGk
X-Gm-Gg: AZFdTZcSPQX3WS3leLp1lFyby5XnJyam/zJibs5RLqwGS9qe7Ga5nP6ymyWSFge3QCS
	IPemYmkDhYAnZzQUayIK9UwEKYWJ39aYl7IAF3XqhZqgGvr4sNeYVEanfI/u3t6prZ6TZBF1m/9
	Dtt7KVhMIRdbkFctSnXXCdMEuyu0W0sNWXiWsXzVPXUQ0OS+0g87H0aOacTv/TV7zMGyqBlojHt
	v6M0mXXDssEisKYq5LUa4majaE6N5G4XUspI9TxAI+N43+t4jiYwluApBRndTtJvsB8w8kd6E0T
	k2eNVG/2zbcaaUdkpIVTHe8U/OW0PHCsVvOcoYvreg7sczTph5WrMfjL8khho+IxES3uavG/QT0
	6eC+H9ty9QU71K1Bhi5dADEuVhPnWwkL3gN9Ur316ehmPMbWQpo2xa8fN/dOSv3KADPiY7kYM2A
	7NOG9cbXX4JzYVmDoWGDE0klJtKBYGYIPdCFTVlyRIsIYsxPNPzr/J8rXST7+Fxau5P+JtoXF6i
	TRU76VmKKDV9S4rQZIqF4YtGnKlMvwE8iwEF1N3rNG0AuibEAGQJCIMaBLQ/YlDGzqx6XS7W1VH
	t833AIvah3R4M//ynwO3IhpJsbwirdk0kjO8cn9R4HqWfChsjwYuaaLX+2POiBjye2CdFaD5iaK
	JZ2ZuBeE5TB/1mO8blzp+euDRjHcF2DbkHZ3F8ba7SmRvDFdB+v68BTvSmYHme1rEg1cXtPsyrB
	kbag+DAlqHOF7DunDJbRBY/1W5CCQQhYKjBhZtZ/MMaOt4WBK3Kn8wM0gFEouCT2XbpgpnkuNUY
	XCybZrSMX1RGMWapM24ZQpctg==
X-Received: by 2002:a05:6820:290a:b0:71a:ed81:a2e4 with SMTP id 006d021491bc7-71c4cd5986fmr355956eaf.12.1796938594127;
        Thu, 10 Dec 2026 13:36:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c4d400549sm173286eaf.1.2026.12.10.13.36.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:36:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 14:36:24 -0700
Subject: [PATCH v16 1/8] serial: 8250_omap: separate locked TX DMA
 completion processing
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
Message-Id: <20261210-submit-serial-8250-dma-cancel-v1-v16-1-1c9fbfa68c5e@gmail.com>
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

TX cancellation will need to finish a flushed transfer from process
context with the port lock already held. Calling the DMA callback
there would acquire the same lock a second time.

Move FIFO accounting, delayed register restore and THRI handling to a
typed helper and assert that the caller holds the port lock. Keep the
lock acquisition and shutdown check in the DMA callback.

Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 4484bc25df66..f89eaf9962e5 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1080,17 +1080,14 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 
 static int omap_8250_tx_dma(struct uart_8250_port *p);
 
-static void omap_8250_dma_tx_complete(void *param)
+static void omap_8250_tx_dma_complete(struct uart_8250_port *p)
 {
-	struct uart_8250_port	*p = param;
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tport = &p->port.state->port;
 	bool			en_thri = false;
 	struct omap8250_priv	*priv = p->port.private_data;
 
-	guard(uart_port_lock_irqsave)(&p->port);
-	if (dma->shutting_down)
-		return;
+	lockdep_assert_held_once(&p->port.lock);
 
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
@@ -1123,6 +1120,18 @@ static void omap_8250_dma_tx_complete(void *param)
 	}
 }
 
+static void omap_8250_tx_dma_complete_cb(void *param)
+{
+	struct uart_8250_port *p = param;
+	struct uart_8250_dma *dma = p->dma;
+
+	guard(uart_port_lock_irqsave)(&p->port);
+
+	if (dma->shutting_down)
+		return;
+	omap_8250_tx_dma_complete(p);
+}
+
 static int omap_8250_tx_dma(struct uart_8250_port *p)
 {
 	struct uart_8250_dma		*dma = p->dma;
@@ -1159,11 +1168,11 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 		 * the DMA transfer. For transfers smaller than four bytes we
 		 * don't bother doing DMA at all. It seem not matter if there
 		 * are still bytes in the FIFO from the last transfer (in case
-		 * we got here directly from omap_8250_dma_tx_complete()). Bytes
+		 * we got here directly from omap_8250_tx_dma_complete()). Bytes
 		 * leaving the FIFO seem not to trigger the DMA transfer. It is
 		 * really the byte that we put into the FIFO.
 		 * If the FIFO is already full then we most likely got here from
-		 * omap_8250_dma_tx_complete(). And this means the DMA engine
+		 * omap_8250_tx_dma_complete(). And this means the DMA engine
 		 * just completed its work. We don't have to wait the complete
 		 * 86us at 115200,8n1 but around 60us (not to mention lower
 		 * baudrates). So in that case we take the interrupt and try
@@ -1202,7 +1211,7 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	dma->tx_size = sg_dma_len(&sg);
 	dma->tx_running = 1;
 
-	desc->callback = omap_8250_dma_tx_complete;
+	desc->callback = omap_8250_tx_dma_complete_cb;
 	desc->callback_param = p;
 
 	dma->tx_cookie = dmaengine_submit(desc);

-- 
2.53.0

