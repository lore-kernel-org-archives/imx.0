Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328538;
	b=HIkJ6BBRr1QVXh5PzOrZOv14swPi/E2jp7iaS7ih/neskx8xuSXgAj7LY1044ECNNPqW
	 HyJbxOdy8pJd5CGV3xeSAl1SwvvT0iwWgR7+80LyJ5aQQ8H9QgdK3a6NeBf3IEKbg516Z
	 kbCX1QiV0txVnt5GN+z+B16MbrHSNxx5Z+Bpc+FQs5WePJbNYf9aaq3nH6kn5j73Fs7Ny
	 WeSN8/8P9cn5hUOU0Q1V5Nkbp6pf6h4VUm8h5kbyZimTwLyECBaXkuhsh5IMTwwCZBmPF
	 EMzhskbcSaHxIUsibp2sDVFuh1JKFF8G45Eh7TZYJLo6pbgmpHhgCaF28HcADqxOYog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328538;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=zX6WbciQ260amNLVVFOCqxNUzhuCaRIZ3SNw1FPivnE=;
	b=3m7OzFO3WtL8XdFNrvYLzRaGPViAf9G3nH03x24iHoI7ad8mLwDcAqRvaTA15Ug8s9P3
	 Z5w3JQPEUjaMGF+0EC+o3Ao1xDlo89wF/Lk7xkvjBjnvx4pI7KIbGO6mxEsi48QvfydyH
	 aSlOYWxS5nADRvFgFfwY1oY0+fdlwg4bdBtT5IBmZ9geyJlJw9BxJskJpXl7G1DqFluI5
	 P7cLB2RdX4WpFGDIiC/VJAnqCCLG3sdTBu/Jhn9+wmlwWCTCh5DFdymN5WJP/cK540n5B
	 k9cwsVJgVskgYxfGLyL9dMdHgVwzquzR66LTjKAwnIIE8Rb2rBQuznQMITd0lkLoTvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=G7iVYdo+;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A97C4606A322
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 09:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A97C4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=G7iVYdo+
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 67159C08CA6;
	Tue, 15 Dec 2026 09:55:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BE3A160080;
	Tue, 15 Dec 2026 09:55:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2C9FE103C1C3A;
	Tue, 15 Dec 2026 10:55:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797328533; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=zX6WbciQ260amNLVVFOCqxNUzhuCaRIZ3SNw1FPivnE=;
	b=G7iVYdo+cpN8oKhFfXvtD5tA13g4TjA0pC41tzbQaiG+Kz7Kn4RuiIVjFOMIfc24F+/Wog
	nn2nMQTxboE5G70S4E9HY8y68uZi2P/ZEJjDnjMRw//ikBtn1EKuYv3rLNFYK8DJDEp+a2
	FXLrV/nQwIM+y0A8c0HJvmGJ4mGkbABE7WEYCAf0zglOwoeVdvB0FRumyNJBs660wmOu4D
	qVL+3WO5fxhdYdyxcL6IUgg0cCwElxHJ2ZfMY08mKfMnhznkhf9045iq6TRNjR0yNh2NVQ
	6xOa64JB2Q9UCzmAsNeA3I8aOP7WZRHxi0atlWbhBrG1onf+o8qSnNdkA3d1RQ==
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
Subject: Re: [RFC PATCH v3 2/6] drm/mxsfb: Use the bridge connector
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Maxime Ripard <mripard@kernel.org>, linux-amarula@amarulasolutions.com, 
 michael@amarulasolutions.com, 
 =?utf-8?q?M=C3=A0xim_Pedraza_Padilla?= <maximpedraza@gmail.com>, 
 simon.holesch@bshg.com, David Airlie <airlied@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Marek Vasut <marex@denx.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Sascha Hauer <s.hauer@pengutronix.de>, Simona Vetter <simona@ffwll.ch>, 
 Stefan Agner <stefan@agner.ch>, Thomas Zimmermann <tzimmermann@suse.de>, 
 dri-devel@lists.freedesktop.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261211143522.1625424-3-dario.binacchi@amarulasolutions.com>
References: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
 <20261211143522.1625424-3-dario.binacchi@amarulasolutions.com>
Date: Tue, 15 Dec 2026 10:55:25 +0100
Message-Id: <179732852525.298758.15646485013440395581.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Hi Dario,

On 2026-12-11 15:35 +0100, Dario Binacchi wrote:
> The state readout of a connector is implemented by the bridge
> connector helper.

Even if you didn't need SRO, this patch would definitely be worthwhile! :)

> Use it, as the LCDIF driver already does, in place
> of the connector each bridge creates on its own.
>
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
>
> ---
> The bridges used with this driver have not been checked one by one
> for DRM_BRIDGE_ATTACH_NO_CONNECTOR support.

Thanks for clarifying that. I'll be glad to add by R-by when that is done.

Thanks for converting yet another driver to the drm_bridge_connector!

Luca

