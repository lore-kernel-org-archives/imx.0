Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378603;
	b=Systbj1g1L99W4WrOWwACH65gXA8wYtixH61PWYTJnCD7DMQl++o9LcEITcXx0lHKveZ
	 EThQIUiH4/b/3P4/LcgW9tP+wJG5zJ6YJo5e+Rg3S9krJaFcnHLW7p/roukHvChjaUCUg
	 JfVuoqNcO6BWxPGKlBQK5CjRzZ6/P45xU9m7hxt0pt0TuMtnw9axJDUtbpWapfQkDdj41
	 K1FKUQL3tqIGdY8LbD2YkSLX27CfwBsTmja35I6TaRcODhpsEjwzZyKEjRjyiVVa/viwI
	 RLlcooE5QipHk5Fv+u+whjl47Y54HZIvaAmuIHkhnsVD7E3eWJ8gIMGSIwvorwUm0AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=omHqD60FAGwrNKe8TR49n6n3ORjjzDb4BMCf9mwrdH8=;
	b=SuT9hiQhacOQj+rUDaIYECuYRz6xoDMdRWpjhUsm0WcV+quCEpWTrs8XQTITokEoURbP
	 75lL5ynoJbUt39vXgfnfx8v0TT3sVOjrnnJ4QrYODO2sHmDq8SyFDd6nPsFFxjvPFrhZw
	 TVDkZS5JelMzgeDoqIdSoOmEC6iCB3kTuzQ2/v14SdzKFZQg+c1RVz+QrWWDy807XX4Ed
	 Zty2lI2YnYAngYOE543dzLpRbEwxx4mtiGQF5RDAyoBn9lCwA7xdWvKJYrunREmW0H/8o
	 yD+uZU90WSZx/y34Y9l91Le3ny6TWC7RiMoROYi6d4JprXo1BIO9xNjwvbxvYWFMfvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EquD9X1l;
	arc=none smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D652606A685
	for <imx@lists.linux.dev>; Fri,  4 Dec 2026 10:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D652606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EquD9X1l
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-57e468d51b1so336959b6e.3
        for <imx@lists.linux.dev>; Fri, 04 Dec 2026 02:03:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378601; x=1796983401; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=omHqD60FAGwrNKe8TR49n6n3ORjjzDb4BMCf9mwrdH8=;
        b=EquD9X1loKFeJSE1NL/HtK+ATNVttrJ0Q/WMmNQKSwPvGJLMRxbVCw3m4AsxYXxmhV
         G3w+ZS5UkzDOH4pFCjEkEPr2fzlRLpjiBZyn2ieVVSa4814qk0Lh+rttzdrfq/bApPA+
         Ntqexl5+qvNwNr2XCmgDg0SljozYqaqef3mkDXQVFe+4rGc1J3tshw76ncx+vPjpEaj7
         HyBBUed+R32Jwk4KI1aPsq2xN/GKVQBXeL+Y35vTkG/sf7BvOd7zuom/ktRT5VvNW86j
         Cf+pYx1hEJrrOxZevzS6jAmcEPGFWzPplpyGJ7ZnnRoQxK0K/qzzbA2QPj1i27k1SaMV
         xy/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378601; x=1796983401;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=omHqD60FAGwrNKe8TR49n6n3ORjjzDb4BMCf9mwrdH8=;
        b=lXSrC1bSNMyLT3wMymEUhqbxoJO7fpWl45O3ZmSZaRsFGhwvuwWfWau/+k4lSd+K1S
         yigGxfUe4TNQ2lI5RyHQs5K9K+0XIQR8kGngxldPB4tdnC74Ibnyk0Vyf7Y0QftrwxWm
         33MObeVspneg3l+74PsDiJCdzG5nqza+4Li8RpFX30uU9MqpRH7AAyrfSgb8yyzaSEgZ
         b5g0c6BPNQYfv2wp8vMFP+KxSXo6QZV19+AP1MUD8zDLajtGTVluDfnzouC3B8G4DREJ
         m1eQWeNEX2lSbLxa7eGiTdvg6nYdMi1Je50FqoqDoB+d+LJWEk/0kJgNrWE2rcCKCmwN
         xkuw==
X-Forwarded-Encrypted: i=1; AL+hErGxBbyS6nw7qyIQxuEbqpFLOj791BrgAOYjr0Mh8Ok9Rlek2yhaGiaw61JbU4FKLDDFgCQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z/qKtlRLFpjzxI/k9jyi7A6T9XSQXCTRxff9/g8NlfzpNLCXu6F
	vMiY49kAQLUdpfH00fm91I1kxCF4fCoYJTELA2qlmfhaQww4HbRri/VQ4va29pYrb9Q=
X-Gm-Gg: AZFdTZePOleq4yoBlkSTHgItY1b1sH7YLrIiY8PRn9xV4OgFikT7XAqw0luaOlt6Bzx
	1BVJAmH3scUkqFrYBzqtHXWP0oB/svnt91nQGxUckO7HIXWXCpFJb5izI/psB73jzMdUoN9oA66
	isKFW4pj377VkzxathC5ZN7mMq9b/Gi0ZmJILj6qEWD6TnN0Xg2nSirTByWS3cTRvaELfHs59Dy
	JHVXhf1XlflhlI2MzMQVQXJbiNZbaLkWitnhEuQh5k1fsWjr0C5g7o6mFA1/1qWY6v0ae37GNEQ
	D8+Ni3ebUDlP7hOWYwbUMXgBOASA/4p2MdKexiVPPFqx7jfPQ02PXb+iXR5H7YER8fVVxgSf3mV
	V7MH00MR3j79i3zIkGxV0zaPaoq8G3PRy515GHLuszpuPiPDKQEz9kye1dXxN3UqLkZTq/fkI+8
	NL9e+cLpkGDlj0hLHJk3+MlAO0FT+J/Ytlw02FC4yzMmL4R9nNw/Zh1hHxXCLK4FdE7CUI7B4PR
	4+vg8/IhS3PqPh0lasWoKpUEz8ZQW+zNj//1yPib0jKE3bZkvKNf6pJ4jgilI2qtMXssO5pN0Tt
	f8j3fs9+R5vcU/zPaJGgiRB91GWM34eXi745V8a5hQhg2991x2vZY58wadmzK9LXuqYhRuyu+Nv
	+rP0tmV4+GLmSF/CeNsNZ+DyNWhZ1pXwOPIYYUhWnWuVtqey4WTR14IuSIXv8Erv8Pa0GBDK4BU
	3fgWwWpPcWBMY42qP6v8ShPULMYvRdIfa/AjzhlO+M5v82vL5JUsJq9jk=
X-Received: by 2002:a05:6808:c168:b0:567:f784:f939 with SMTP id 5614622812f47-57f2080c652mr1167827b6e.51.1796378601345;
        Fri, 04 Dec 2026 02:03:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f750f13sm1172320b6e.16.2026.12.04.02.03.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:03:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:03:10 -0700
Subject: [PATCH v14 1/8] serial: 8250_omap: separate locked TX DMA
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
Message-Id: <20261204-submit-serial-8250-dma-cancel-v1-v14-1-b691fec8097d@gmail.com>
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

Separate the port-locked completion processing from the DMA callback
wrapper. Keep the shutdown check and locking in the callback, and retain
the existing FIFO accounting, delayed register restore and THRI handling
in the helper.

Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 4f672b037102..d18dca27a4c2 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1080,18 +1080,13 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 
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
-
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
@@ -1123,6 +1118,18 @@ static void omap_8250_dma_tx_complete(void *param)
 	}
 }
 
+static void omap_8250_dma_tx_complete(void *param)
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

-- 
2.53.0

