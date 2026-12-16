Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400228;
	b=3CJwsi7Z5vCmfBwwS5uOpRbFg/6cNCznkJaZoeWa2VO7e8U+rsmIJoH1z+tXtCCltU7j
	 JAjgw70qCIBlYcaUNcilvWM+dtG6VJW+eNW1DVf6vo04R+wmqnN1w0L3Pn7BMSLEQ1aIp
	 cmIxqeMiiq5JAlsGf0IYrL2fZBROju9PzCRhOK0d41XFgM1JJ77KatGwjbOpdlmkpLcOC
	 sUyVawFI5KxrP2yShvD1NSFxhVZUIiVwAizYWUuqXOuea2+OykqoJi67Yg9YLzXRJHCx5
	 e8t5wDviCCa4uqdO8BA/ckmyToZJhcXb2EFypLEUV0l76EYAcPH0sUzbqfXQCGW0MYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=+NMh6QciUzUpR+0C27C0F80c7GB97hQ0Yn7U3z5WnjU=;
	b=RsS/OXMGv8nCrmZFhYGN2MA/Mg2op3X9lto27Y67T1aAUICLvcva1JBbx3FF3/XW+VPa
	 4/bY0quvtU8aRaKZsGnGtu7EZU+7Zp8+YqKVuueEhXddfrIo70nctM7Xm1p9uJ2CDsgrm
	 Sd/z+T6sE4viYV2KbBkG5WkBvubLK+jMRgjtknqSwCpVKEdsh8s19KkEno/F0mwsPtfnF
	 JWoGTVeeAAlEaMLMLW+oipxfAE99mx2mF609PO/MrYUDhtxnKMzRMQ4lFiCCW4CNMJ65J
	 xulRZy5+aPz9aUGMalD1omhzRnovsz13TvCbgQJi7aPFGWnkmMEjTL5nZOr1pOrcweA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s6HPf9wl;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EFA5606A691
	for <imx@lists.linux.dev>; Wed, 16 Dec 2026 05:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EFA5606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s6HPf9wl
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-4a77761ff8aso879301fac.2
        for <imx@lists.linux.dev>; Tue, 15 Dec 2026 21:50:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797400227; x=1798005027; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+NMh6QciUzUpR+0C27C0F80c7GB97hQ0Yn7U3z5WnjU=;
        b=s6HPf9wl3Oq+WsIqiOO3TWYn4Tsum0MX4Wkaj0Qnd4iYjBqVH7Cuf4s3tnzXGLPCJT
         bJrHGno6I+mAtJ/8WhM8blCtpDnQ28kkWVS28MG2APKw6dpfaBc7vh/2098K80pIWAEt
         C3l+6hoRV0e42w+pSwppcUsFCV353CHQdREMN3Vz9aAOXw8WSdCMbAzxMBR194ptwAfH
         7pE7K48kLsIvnSwNY+a1W9cY4x1rVTMChL2yVR3SQq29+dqZigJKmShhssFXNwBTV7cM
         2iLivPULFrEHoniHEIX8DMyxZRxTFRyLh/hc+0/HfzGikzaN/8AVrMzynj5zUtPBTqlP
         q9LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400227; x=1798005027;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+NMh6QciUzUpR+0C27C0F80c7GB97hQ0Yn7U3z5WnjU=;
        b=yHSCjntC7fQweBjZhjVU192t+wc8DcmrCRycwYdKEKPWwU6MGiH51D8Sx5YlhyPfPR
         tOu9PfqmY+fIUpjnN+DYv5o15ecdRMf92SMeuZjTL7tbQvyEysZCMPII5+4n/ZaAK3CG
         blPlwaxUEaihKSlayhvvoDQ7XM6dN3UG/jBGOBGxaYc+VzXdgYdXh8lE0h8oC6fcJMgY
         0Kl8pxG9/bWgviD9Kcq+hlQbhnPF5I8tzOYH7u0BWw79xn98rAPRZbvbAD291IzW8pPF
         Gx5vN0PkcULMBCaVgMWpTan7xDyx1VJN8OsKzsROJLI6IQHANuPr+51tpRYxVNwqof6m
         8QNw==
X-Forwarded-Encrypted: i=1; AL+hErGrJ816t5yHelmUSTItSUMBSKEqSLC2AgFcXIKCLPLTCqHqlM/5jys3R4Ogv9CbUftbHgM=@lists.linux.dev
X-Gm-Message-State: AB4q+uHcPqGea3/RHyPzRq/hGTk5GEiqz7kuZVMht0EAyUF84GUOIXEF
	tdeES4jno52//CfK+2F6LqHS7XvYIirB+x+gwoRYHul5n+YhcjmNu5TN
X-Gm-Gg: AZFdTZfEyEYb56p8EvDw93eQu0Cdr/r84J3x0c7sWI51jun+Buwx4E1P/T0bCzvKHln
	yoVgE1c4sRbkWg798XmOEhMeAAQYkSDCqBHMl2KTFqiyhx9qU6cI/gml0D/JwNYotsIKJXyNO3e
	4caEWbr4uWuno4/P70BVpsqUNdXPyADu1m1fMcn3G06RKnOHcLOgFg9OkIa/shUcKzv49gmJUii
	L46zwQh+lalpQWfsuI5tFnGRjgNU6t+MScHXop/0YvOmAicLBJycO0WcFGhXe3y4n3D6NCkPG3X
	fvBkMlohIQTOuW0kzWr8aVsVNj0/AwxK99bb1HM6v57a7vU+nuKogB61LJPOsYRPz6WssFXXErE
	xL33D9KHvavrhag9p24tI/Wn4DHv2W0eHULg7erVdnaHCAUwQrl+/jHVCv3Jzu24rG49iLNlRqD
	KQIKXBtQ+sg6DlNJedyLy1VhU+YGTdMCUlAx/44LouYY324IetyFYbBAjN+ZD2885y970DxM/QV
	nmwcuuauK4oUtPcxoSCEnWCS/BWj39wwhbWQd7h3gKk4AQXNCiNvB6dEcn4kMX9G3dgd7ecrv9o
	hKDkOPOBu0WytxLmMY+TAVAcq6mfH2tF6kZuecVMondFUcfB5faezgRrV+m6pAmPf0vB2jPAFgR
	ZQ5q+oxp3P3wcvVhss8E5yF18rA1biFU2qJqOIHlGx6X14X8HgHC7zoCtLFPYnHWGTc3Dk0Pmth
	mR201jxLk4r5k1rAaI2pvfTgcK6AP/UTApxRCHQfWOBRP0ocQHRQiz1lBlqN4QEHultVcth3MnL
	ts=
X-Received: by 2002:a05:6870:d40c:b0:4a7:4a7a:1e27 with SMTP id 586e51a60fabf-509288cd091mr1431151fac.48.1797400227084;
        Tue, 15 Dec 2026 21:50:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3795322fac.13.2026.12.15.21.50.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:50:26 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:50:13 -0700
Subject: [PATCH v17 4/9] serial: 8250_omap: quiesce DMA IRQ handling before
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
Message-Id: <20261215-submit-serial-8250-dma-cancel-v1-v17-4-24b663105f8d@gmail.com>
References: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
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
 Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mediatek@lists.infradead.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

A pending UART interrupt can restart RX DMA after the final flush or
restore TIMEOUT_BEHAVE after shutdown has cleared EFR2. Draining the IRQ
before releasing DMA resources does not undo those register writes.

Check the existing DMA shutdown gate under the port lock in the IRQ
handler so a queued interrupt cannot restart receive processing after
the final flush.

Clear EFR2 after draining the IRQ so an in-flight handler cannot restore
TIMEOUT_BEHAVE after shutdown has cleared it. This also waits for the PIO
timeout workaround, which updates EFR2 outside the port lock.

Fixes: fef4f600319e ("serial: 8250: omap: Fix life cycle issues for interrupt handlers")
Closes: https://lore.kernel.org/r/sashiko-outbox-206203@kernel.org/
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 818524da0d7c..6bc147769682 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -789,8 +789,6 @@ static void omap_8250_shutdown(struct uart_port *port)
 	flush_work(&priv->qos_work);
 
 	serial_out(up, UART_OMAP_WER, 0);
-	if (priv->habit & UART_HAS_EFR2)
-		serial_out(up, UART_OMAP_EFR2, 0x0);
 
 	/* Synchronize UART_IER access against the console. */
 	scoped_guard(uart_port_lock_irq, port) {
@@ -804,8 +802,12 @@ static void omap_8250_shutdown(struct uart_port *port)
 		serial_out(up, UART_IER, 0);
 	}
 
+	/* An in-flight handler may still be using up->dma. */
 	disable_irq(port->irq);
 
+	if (priv->habit & UART_HAS_EFR2)
+		serial_out(up, UART_OMAP_EFR2, 0x0);
+
 	serial8250_release_dma(up);
 	up->dma = NULL;
 
@@ -1302,6 +1304,11 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 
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

