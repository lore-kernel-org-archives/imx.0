Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654788;
	b=ieNTAT5R6RGhcVmpDiBRqyn5K4PNYEvZ+5cJ2jVqCL0OPhref8TNNjmbsUvvud8kbltB
	 kCuDkesFJOhJ/tJ3ZxdyKsSogXVziSuzyYWgRDVxK3HTqlVYwdlnzQjyHPkoEVY5T7Xa1
	 BGVMRZ6nKjb+m50eEdjBZdQkluWYWjXA0v3k6Mf7pdFHtHJek8T0jpmeUhwsKmi5R0MKN
	 QFWDDNVv0mWpz7InoCR32/s5Blc8pXuMRUp3qT7E6MGWNUABzNp23tOKZfZW33nZRpevI
	 isu50DVAdNy0mJtXndHyw/4gxlnbIF1N4sLZNfooQgPOLnSj1YsqIVS71ET2n5joDRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Gwa8Ld1/r8+0gsj42eguoq8U2cwgtaeX2y6gRDn4dEM=;
	b=TZv5hDQ/1SAzB5fCadpv/la2jE8o9Dqh/r83SfvL851RlIkQCH3mjhjWAWpxMCb7PRk7
	 /9ux5V1nbxBq15VrfdoXzs7KCiBdLe01CcF6p8ffG1xJ/kIn4HumAvhEQG8vdQN4YM08u
	 rPgbPcF2xB/jHU+IZ9JCeTfWsPHkq3pmD7VIdroS0c2eudAp10F/V9fA9M2ZppGc/Agoh
	 RiY9rD5pD+Rzll+EClPxC/8pHqDT7V9Ah9DSa9NE4yiHwiqvPtJ/Bez8pVJsWjt/qYau0
	 9TUMOYGo2dsaOiO4l++u+RVgYxuACHhfh7VEyt2L4+kDq+IGHLCIvdL5akIzqT4Amkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3PNtiLm;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1CA0606A33D
	for <imx@lists.linux.dev>; Sat, 19 Dec 2026 04:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1CA0606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3PNtiLm
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-50a68a295c2so1825802fac.1
        for <imx@lists.linux.dev>; Fri, 18 Dec 2026 20:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654786; x=1798259586; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gwa8Ld1/r8+0gsj42eguoq8U2cwgtaeX2y6gRDn4dEM=;
        b=q3PNtiLmwhy76jp4SrKddPO/lNpJL+w7h237G3JM24R45A169OS79Rv4zpM5yA6rVZ
         8H0OUrxa5tSiBGk8Tf2YJehFwcsweDSrBG3Y8kWpHC9LKE6w5q03OkPmkKcLCtSVQXN+
         GW5mjjMFbZ2UYjo10KQ2ZA8W1NI3P5M3mKaemZ/wZK64BQ2n6k6Rj1QyvhT3tbWyjhqL
         9DcIGZOz3HadBlK5OgbIW28XAznk3SGW+Ej3Ra8Y60oHuJZxigEjmAy7Ff+QB9O+B7+t
         BxXH76ibqLVLDqZ4lkF8IVuDm5bw/sZ6CVC/AZlKPbwCsjGxvYhUjI3RCBdhxw12RYtb
         BYWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654786; x=1798259586;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gwa8Ld1/r8+0gsj42eguoq8U2cwgtaeX2y6gRDn4dEM=;
        b=vxiAXxefEyhOwn5fJuTTHPxCJFJJRzuvr8Zd64YkgLjAC0BqseQxPRg5SWEFps4QOG
         dbWkKemfY+1pO59EtN59x8xKBhlZIJFuOYwo2SP31d5lMVqCxmNqay8uEeOFW4pUXRQr
         rU2p3FGWEJ0XFQgw6nMz+7ehNIYaYUvSmqzj2U6mIeNwfqREZxhIyJZsOsUJrJL+3WIL
         21eW/9IRmjzh8OFSHz4P/FX9m7DAfjW8BATfoc7r4Jpa/8hhzE/eE+8fVe93gA2n+b9j
         wCIDoC3u+cRE6fZm4y3vDiAUjfPl/BgIHQnylOXQtf81dXaMi8Sw0pLtDVGn8DblJo4q
         tpAg==
X-Forwarded-Encrypted: i=1; AL+hErHmmAIPeQfJ8qiZZaOJsw/53is3Xladr8OmA+z3eGpcgVORqc2c8KNNt/ODOy5wt3huYIc=@lists.linux.dev
X-Gm-Message-State: AB4q+uH1kENSQb9omSsDuimOF6Qkce5G6l0OkkzMY4bvexrvm4X6XO21
	8jidGjtpvkpaJKf+LwE7m3DlnXUuowuhrBNiaIQAPeUj0RL3Ioplkoe8
X-Gm-Gg: AZFdTZcfPdxGUjYzfH0Xs7OCm8TnZxVtP+Q2oHZ8zPeSTrr5WvgiDssSpUC7vqxwjaR
	/7Ui8B3KZtFnbDr5CGWIEUWBsskyjvrFQxppQQdxvuqX08df6NU4MqM6IN7SahhKXcvtRbdjJnD
	mQfMuqALUf8//wCxtxGfLoAli1MUb/UbGmX+3TlYFeZz9U1z54CIGeNCLJZzvuV+hyolnq2aNDc
	7PO05FX1hTOs8b6ikXdC9FU1J8OtMVJwJRWGyXX6akz7DQFDMCs3iwYkpkbbT9j7JJzyRnaPoTA
	F+aRqMXIZoqrQjEpnc/RlvJ/iW3dMoGJoxj3YRd1Wok5WhU5nfniwaM1cVlWiyG2AhIX4aUgSR5
	eDCU6y3o0f4mwunezunOejBPDHTp54eCqdyi273jaaZ/ADvLZVU/jl2ATw2iH24quamcJzNaCsg
	zvmSSikpOGEOLN/MxN5rEN9K5o8QDyTV9+erdbKxdanz/lZu2mgmToGSOfM3oxwECwbJaYwBN26
	D0/3ygKH7TgcpRpwRYaFM8T8npSh3xeOG85UphZ7ISW/AwZ/eSn7KlHO6cXlH5P3iRw7h+7EgXH
	jL2+/ipoN8oXKS4jbXPqxq/pADdHJlIK2Ujjuohv7eqpSS35qUfWyoYmYzq1WOvJwQzMrBWjh3i
	M9thBEKTdEUJn5dA/0XSyachhDDYS2fCHkiZPwFhjIZV9pXBrslnilMnAaN/XfyK07VwRsB1Nle
	Kpz3xlxXqiAxxArGb0mjBJOW7ayG1+MOM6zL3nM5CES+AYqrBQYVLt7Ngi+HJu1VQiTI8mFC79R
	oCqu5N1JvOqHqa/4u4XhgR9IQ==
X-Received: by 2002:a05:6808:1a27:b0:54f:c850:fa53 with SMTP id 5614622812f47-5854195b4c0mr661658b6e.17.1797654785857;
        Fri, 18 Dec 2026 20:33:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:05 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 21:32:51 -0700
Subject: [PATCH v18 01/15] dmaengine: mediatek: report unread UART RX bytes
 before the interrupt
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
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-1-02f62c3f636f@gmail.com>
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

A UART switching from DMA to PIO can read newer FIFO bytes ahead of
older data in the APDMA ring. Until the RX interrupt runs, a status
query returns the previous transfer's residue even if the active
descriptor has already received data.

Read the hardware's valid byte count for the active RX cookie. Take
the channel lock across the cookie and residue checks so the caller
sees either the live count or the count saved when the interrupt
advanced the ring's read pointer. Keep an empty interrupt from
completing the descriptor with stale residue.

Clear the active descriptor when terminating the channel, before
freeing it, so a later status query cannot follow a stale pointer.

Fixes: 9135408c3ace ("dmaengine: mediatek: Add MediaTek UART APDMA support")
Fixes: 2537b40b0a4f ("dmaengine: mediatek: do not issue a new desc if one is still current")
Cc: Sean Wang <sean.wang@mediatek.com>
Cc: Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: dmaengine@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/mediatek/mtk-uart-apdma.c | 33 ++++++++++++++++++++++++---------
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/drivers/dma/mediatek/mtk-uart-apdma.c b/drivers/dma/mediatek/mtk-uart-apdma.c
index bf242c4c262f..67666a067819 100644
--- a/drivers/dma/mediatek/mtk-uart-apdma.c
+++ b/drivers/dma/mediatek/mtk-uart-apdma.c
@@ -208,7 +208,7 @@ static void mtk_uart_apdma_tx_handler(struct mtk_chan *c)
 	mtk_uart_apdma_write(c, VFF_EN, VFF_EN_CLR_B);
 }
 
-static void mtk_uart_apdma_rx_handler(struct mtk_chan *c)
+static bool mtk_uart_apdma_rx_handler(struct mtk_chan *c)
 {
 	struct mtk_uart_apdma_desc *d = c->desc;
 	unsigned int len, wg, rg;
@@ -216,8 +216,9 @@ static void mtk_uart_apdma_rx_handler(struct mtk_chan *c)
 
 	mtk_uart_apdma_write(c, VFF_INT_FLAG, VFF_RX_INT_CLR_B);
 
-	if (!mtk_uart_apdma_read(c, VFF_VALID_SIZE))
-		return;
+	/* An empty interrupt must not complete with the previous residue. */
+	if (!d || !mtk_uart_apdma_read(c, VFF_VALID_SIZE))
+		return false;
 
 	mtk_uart_apdma_write(c, VFF_EN, VFF_EN_CLR_B);
 	mtk_uart_apdma_write(c, VFF_INT_EN, VFF_INT_EN_CLR_B);
@@ -236,6 +237,7 @@ static void mtk_uart_apdma_rx_handler(struct mtk_chan *c)
 
 	c->rx_status = d->avail_len - cnt;
 	mtk_uart_apdma_write(c, VFF_RPT, wg);
+	return true;
 }
 
 static void mtk_uart_apdma_chan_complete_handler(struct mtk_chan *c)
@@ -256,11 +258,13 @@ static irqreturn_t mtk_uart_apdma_irq_handler(int irq, void *dev_id)
 	unsigned long flags;
 
 	spin_lock_irqsave(&c->vc.lock, flags);
-	if (c->dir == DMA_DEV_TO_MEM)
-		mtk_uart_apdma_rx_handler(c);
-	else if (c->dir == DMA_MEM_TO_DEV)
+	if (c->dir == DMA_DEV_TO_MEM) {
+		if (mtk_uart_apdma_rx_handler(c))
+			mtk_uart_apdma_chan_complete_handler(c);
+	} else if (c->dir == DMA_MEM_TO_DEV) {
 		mtk_uart_apdma_tx_handler(c);
-	mtk_uart_apdma_chan_complete_handler(c);
+		mtk_uart_apdma_chan_complete_handler(c);
+	}
 	spin_unlock_irqrestore(&c->vc.lock, flags);
 
 	return IRQ_HANDLED;
@@ -324,13 +328,23 @@ static enum dma_status mtk_uart_apdma_tx_status(struct dma_chan *chan,
 					 struct dma_tx_state *txstate)
 {
 	struct mtk_chan *c = to_mtk_uart_apdma_chan(chan);
+	struct mtk_uart_apdma_desc *d;
 	enum dma_status ret;
 
+	guard(spinlock_irqsave)(&c->vc.lock);
 	ret = dma_cookie_status(chan, cookie, txstate);
-	if (!txstate)
+	if (!txstate || c->dir != DMA_DEV_TO_MEM)
 		return ret;
 
-	dma_set_residue(txstate, c->rx_status);
+	/* The IRQ advances RPT and saves the completed count under this lock. */
+	d = c->desc;
+	if (cookie == txstate->last) {
+		dma_set_residue(txstate, c->rx_status);
+	} else if (d && d->vd.tx.cookie == cookie) {
+		unsigned int valid = mtk_uart_apdma_read(c, VFF_VALID_SIZE);
+
+		dma_set_residue(txstate, d->avail_len - min(valid, d->avail_len));
+	}
 
 	return ret;
 }
@@ -432,6 +446,7 @@ static int mtk_uart_apdma_terminate_all(struct dma_chan *chan)
 	synchronize_irq(c->irq);
 
 	spin_lock_irqsave(&c->vc.lock, flags);
+	c->desc = NULL;
 	vchan_get_all_descriptors(&c->vc, &head);
 	spin_unlock_irqrestore(&c->vc.lock, flags);
 

-- 
2.53.0

