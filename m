Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798734347;
	b=cw9jnWK4VoheSe1rybFl47CpT/uOTAVYkoyHQgpS5uGR9i8Cs71+fIjMU17+2u5cTpOr
	 XYU0LkwJkRAa8a7cRORaA6cGbOceAQNK5ZyXPQw96Y8gc3geDRueb5r74VqJstZ4WbjJm
	 fvT8jq3OQY2hehh/Zpn5W19r8tYk89KoPABr6J5+lOkNZ/dBbCba64QL+vPfFxdcLzzKk
	 hPZ3mzpXhSznwdZXh0GiHeKOfKpSGGILXuzjpTYI7WS0KUhRR40rzEV6iXIOKSF/L04QM
	 SDH1huEkZhlGZ85g8NwmamD0jk8B01rpL09afZqH/FkMxe2emHgOET0GPhBm4GtOtMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798734347;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=pC++ORFBpYgE8LFCl13oJ+Tw44wIZtbyPAPWcTKErfY=;
	b=S8w0HgZkWgt/kBUl2cjWf+Ah/qJ3UlNvvGYNhVD4YJEZF2X4XZecp+eL69jV0esLPY77
	 sGZL+YjnKBHaZX8nfCH9ixCLedwpoD2Crk6Ny+4358AoI5TbFwWoGZQcGghnGW0CY/mIr
	 z5/bIFvJcn34/TPqN2a0v+B8NqoNPtOZSyy2e4ZExBa0ZC5K+QzzMVa30a7DEMNfxpDzz
	 G+sqvFhh3mefYTq1O2ObA6T2l+lrSjnce7mnPwU43N3sXOlo0geNbqQpD1EgLOFy5lqX8
	 vDZTFNMKqyctbn6ETKU70rVXOjWFtg//xRO3258tIpMJa7kaSlsDn2VGBgbuqac080Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yMdljwnJ;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D358606A683
	for <imx@lists.linux.dev>; Thu, 31 Dec 2026 16:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D358606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yMdljwnJ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 934C51A021F;
	Thu, 31 Dec 2026 16:25:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 51A33608A6;
	Thu, 31 Dec 2026 16:25:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B3F6811550051;
	Thu, 31 Dec 2026 17:25:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798734332; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=pC++ORFBpYgE8LFCl13oJ+Tw44wIZtbyPAPWcTKErfY=;
	b=yMdljwnJrtq1vOwKPcsSpYMc9wO0tAq5YUtgiaki4Nrt15uvYHhQkfMXswDMUC2lwVezZa
	Wc6Mu9lX0WiZW1hHfOLip4gC5rWPgD8XZ0QiKZrWMBrvvdF3fVlpu5H7DaxZFNgGx4sfZd
	40/kNi6RNz08Kk0vtrR83h/xU0vgAIaGF4IzxwIdicNtFmIXLdCtaHMIpo0HBtK4YN3iM8
	oHvqpYjD/o2zM9i/GjBL85Cj+5b2fu05fydVAAWRAen233vc/ytm2ZXj/A3j/vPsAD+6i0
	iEDSrf5XUm7ozAsWNlWkRUn1xWsMRJs1uTkYw+WUqiULS2RbhsPP2mokyj1A9g==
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
Subject: Re: [PATCH v3 2/4] drm/bridge: Add THine THC63LVD827 LVDS encoder
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Francesco Dolcini <francesco@dolcini.it>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-bsp@toradex.com
In-Reply-To: <20261223164437.382072-3-francesco@dolcini.it>
References: <20261223164437.382072-1-francesco@dolcini.it>
 <20261223164437.382072-3-francesco@dolcini.it>
Date: Thu, 31 Dec 2026 17:25:20 +0100
Message-Id: <179873432090.741037.4316501106842749011.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

> Add THC63LVD827 DPI to LVDS bridge driver. The driver supports
> configuring the LVDS data mapping. As of now only single link LVDS is
> supported, dual link support can be added if/when needed.
>
> Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

However this v3 does not apply to drm-misc-next. Can you please send a v4
updated to apply?

Thanks,
Luca

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

