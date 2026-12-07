Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676383;
	b=cLFM1SInYkV8GBES5MOyOxHsVBpVK7zN1b4uqun/lZpv7yxCH2PcCX/faO97QTqUUgue
	 XgJ7aognMb1WenJ/DmpxyN0g/LY2YzVZPfzQhxMFHSePGr3dzHLk9p8cPa3AKSsO/T1Bi
	 WSiQ7jFFUj5ICGtpgzOdGLaHlOUdzAdAlg1wFl443vJmDieanMSRZSZYSzy5sJsGYKbe/
	 JdFTKO1hroTRKURbHSaOW5EQY4nTPfz92kIQuFVIVnM9bwg0+ynprqqTXNNua/+Kc8OlC
	 O5MLOWaxah3dCujhLmCsQGCCF268M3jVvsZQN4lluIMMYeOqpLNWM6nl2aFCf+vpS4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4lUFOS0EpDqqPp2A1k4lUhb7TCjldsQ9k9BlKslpSto=;
	b=TO/66QzVZIhRRI4js1KPj2Op8cXE5+du/oElbNyr9xXODqOCGteva+K/j50LJe1mD27x
	 fZwJ++u6kagTEkgaFEiiG7p5gSSZsQ3FzAKoD2ZYvGpKk+H6jvGsPkG9uggAnwAL5ZUmS
	 PT2pGVSwOVyYVd6EfdXQk2aLHE08u/WRRmP8d7oYf37ehS7e04t5RH9Q0qQqLr0RyVyOy
	 Wsvlqq4iv8TqyKQvoiALwBAWS6sFGSmF61Um4CQ2NL9gKneleFTRrw6MC6lTUUmw0odeK
	 Qcqbx7LAHF5oIb+5HSgcMAdHCrB7DRpqgIzq5piFTSfFmRhfRYrlI1EPMnGaAWR3utA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dgrUotyI;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C8B3606A33B
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 20:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C8B3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dgrUotyI
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86408192288so201852a34.0
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 12:46:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676381; x=1797281181; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4lUFOS0EpDqqPp2A1k4lUhb7TCjldsQ9k9BlKslpSto=;
        b=dgrUotyIm2W5rduxRmLfJpbzMbYxK299jhuBGJIWSjvY19M+rQQ/ynTnGZxYTmJZCv
         2pCzMZNeM7jaRUZMFUhE7ZPLaFZenLqV0aIPe8tZA+WAzMT7z2Mhlmi5ppbSceFxrD0w
         SyDwRlSR1PbilmZGRKb+QdHVm0oAVVZIoOMwiJccxFk1owzky1GJTc5vUvF9t9Pkq4ty
         7R4nIt5+ZlnaUE0318kmzx5maL/XWsmYUJ3A2RJZgPptgQsiv+0kHZo8mQXwMfsvdXd5
         w4y56lGbI7lpfOgcn+lsGcTq1f0LiMjLRTtBGGd4BAUUHw01Ri0K8nEa0PDt7rBAZmlq
         w3kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676381; x=1797281181;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4lUFOS0EpDqqPp2A1k4lUhb7TCjldsQ9k9BlKslpSto=;
        b=iOU+zydGSjG6hFSPM91rXqxtxl5fouEVAF5RZIKnP7GTvYbXTaaFW2Tr1rvtMPVcLj
         x4VToEu5+vjYb/vw2WIIdY0plKGn1OWdq7YBTwICyXuqkWWLqBGQML4MGK6G80fOKu0y
         tHHEVQ2+ba8QXXQpGLSQs1EHtSqLnn98k5+0gx6IcX8HoOyzMa03u5+Ov47ahQ8Dq2sJ
         QBiwMp+/PacqFB6isG/KdHcpVfZR1qwFWwtO40DEMABiUto7vl7tPEmlapGg1V912U9D
         WupYezjvHexa+urduEVLUKDnxqrNpDRlv+RveXkYL0Pn8GaOCrHPENL/kiLAE+1M65eE
         HlJw==
X-Forwarded-Encrypted: i=1; AL+hErFxxUDoFO+IE7qzr28kMWx5cmb8gbz2kGZ2rU3v4LvtL4UrodBeJMCjIYNtwyARj7jufxc=@lists.linux.dev
X-Gm-Message-State: APuU4Z9UBXj5PZ0G6UUQQU9gdN4TLxH5nv5GuxRhNa1uwJAAebjDtqf3
	nftExG0+3dXhfem4Bj7tpZ8ky5d47TtfeUGjV4RkvoXicpZZtQWjVOhe
X-Gm-Gg: AZFdTZe+zrRaHRN+OD+Oj3xjiSWclT4N6ID4ZVPJMipZNoRiKzmy1AmrVxdWUMb3jdr
	dKx0ULAXr4juI8tYp7zluYh7lb/AI/VHPP6PgNfvAhvlY6x1KuCgAVDNY1xF3zRcDjcCdInLk5a
	wsuMC5ZmhzcxZcoP7wgB8CnQc4tEdMxxyqzcLb/HxOZaaDrphmBxTQMUGubn79t66t0Tm1JtmAb
	/clCDrPHODXKQR6Rb4K6f+3bM1eOfgYWugfFO3t62P2pNlFJm/9WupjXto/N7A+cOKV7Q9brFqA
	Hr3NMQKjKXHIUwaRbf0yo4nb4SJAC7eHtwcKG8HJLr8EWi+163arC/E066wPjrO7kahnAgng76N
	URldjaEzZBI8c7fDdDWGAtUlmKcsqjcf7qtebM2hohh0EdALKwbXxdQ9+qsH2k4F3wRf/HrBmCH
	4wtm8NZme1LAnqtRUtGyyhiHgULskXKHByiHZuAgI92C7h9FkQK0x1il3bIuGvfcuWP4khN0o2h
	ETkNwJ3yjHpQPJEo3LjOyv6srdLdp005BhOgGy2y4nFKS1oowFSWl7r/YxuwZ4G2LLemreV1FKz
	E2cvtiAGwZoRIJg5hiRLKHZZIaggX6jlSIEi8PoJM/0bfNIJNkedUUJFk2Vxn/IoGEdwog34C1M
	vXPb1J2a2ZkmCwdEGcCFg2RcWIagoHPLxKo+Q1gKvbu95w7ZGF1V1qqR2dbBEofZw81k6C6L/WE
	dJXv/dhcqaXNKZrrCPZ1WgaEJg3aSZQFfy0atVaGkgMk+rsJfB7TjCb9I=
X-Received: by 2002:a05:6830:4ac9:b0:862:c9e8:5781 with SMTP id 46e09a7af769-8642a1eb6famr654113a34.1.1796676381407;
        Mon, 07 Dec 2026 12:46:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e7629sm12553573a34.6.2026.12.07.12.46.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:46:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 13:46:10 -0700
Subject: [PATCH v15 1/8] serial: 8250_omap: separate locked TX DMA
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
Message-Id: <20261207-submit-serial-8250-dma-cancel-v1-v15-1-89aa2d4c614c@gmail.com>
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

