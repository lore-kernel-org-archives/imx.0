Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016046;
	b=XvLC/VdLWJeAZeDIjZGqVfnAGm/k/u3NnJveqDWzSSmYllvx2wXiKAVodC1aiOwFYMZE
	 xz33mTxSpBES+9qpdj/Yg6JxV3u5oKAxKCwYWFAATdHiE/VtCTrP6bfV96cq5XQe7E8v8
	 mFuckexll6tF/tyMZdJK96oPdVTTcXGerR1TivRc225hVO7j1JLOB4JFfvEQxhNiKWXsI
	 UDzrhIFvhBdrfG/Tj+TwHHs1Ho8BfFQTuWR0e5eHNGtZ7fWZRZQMWdcq4sgKbRrsPzUHX
	 Tmw/J+Ic1/rYu/wVz3sV2XdWiVhN/KJPlsFlHLa/Zmu7JqZPw9jFrq7K5PyNI9IfdoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016046;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=6cjR+pEFKNS7RvM60FAwOeW7CSAyJsJ958Rahm5OS6I=;
	b=45GqzeNk3cgZ6pypuT9YacgtJbu9bHKAocZM8jGcWJny42pr6o2m8gt7EghnGa40RPZQ
	 4sBeYthGCgY6FgdIp4S5rc5GVPEx78cQI1Ulxw+PvwSaoNwQgMm45LuKj2qWpoHBoqKdj
	 tmiJgtildanxAp5KQqs9JFqMXFlQnj5qKePM4oufXd8cazDuNmFyfNSrs9SzSMfyzf9lw
	 mdPTq4N+ApknIB+vlWnAh5xKeiZ06bTUc8GCmmIwfNl1Le477F8biz4NOF+JlAmYh/gxB
	 WvFyZFk28avdEl/jA6jFDascg/I2ZBWrTRIIK8voAfZI78OgpaXTnK179lf3g7VxGDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HUwGPJLd;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897FA606A334
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 08:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 897FA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HUwGPJLd
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 8E0174E41A87;
	Wed, 23 Dec 2026 08:53:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6402C6088F;
	Wed, 23 Dec 2026 08:53:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C55F1103C1941;
	Wed, 23 Dec 2026 09:53:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798016035; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=6cjR+pEFKNS7RvM60FAwOeW7CSAyJsJ958Rahm5OS6I=;
	b=HUwGPJLd9WMWDKsMIERqNRrkcmz6V9OXlol/zQ45Nuw0eQFgMr6WuNcCquc+4gbXKu8VOV
	/UzMpjP7hUfUjVMnT5Vk9Sak2T0+gScUqmWWn/vvlyHF/3ZhpYMIpx7bmTj33wXmeJkRF2
	1kwfQNPOuBhhqF+RlOhp3+omDrktQb5VVAM+ieC0W32QH39mfoixft5Y27kN9JPL9+aMA2
	jYVW4rLT6ld1IZ4EIx7o/9y6wLRXtUP17MJYQEbe29jGslZwafGlP5SH+on7vOS7hdlxRI
	AugbP9zyGTvypUNdIFoBmdGLI5AOEkXAbo/VkrTdT/I8vr5DjlBav3iK4p3DEg==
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
Subject: Re: [PATCH v2 3/4] ARM: dts: imx7d-colibri-emmc: Add Toradex
 Capacitive Touch Display 10" LVDS
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Francesco Dolcini <francesco@dolcini.it>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261005095006.20290-4-francesco@dolcini.it>
References: <20261005095006.20290-1-francesco@dolcini.it>
 <20261005095006.20290-4-francesco@dolcini.it>
Date: Wed, 23 Dec 2026 09:53:25 +0100
Message-Id: <179801600544.362218.4135479306664276361.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 05 Oct 2026 11:50:03 +0200, Francesco Dolcini <francesco@dolcini.it> wrote:
> Add a device tree overlay for the Toradex Capacitive Touch Display 10.1"
> LVDS connected through the DPI to LVDS transmitter on the Iris v2 carrier
> board. The panel is a LogicTechno LT170410-2WHC 10.1" WXGA IPS LCD and
> the touch input is provided by an Atmel MaxTouch capacitive touch
> controller.
> 
> The LVDS transmitter, panel, backlight and LCDIF description is kept in
> a separate dtsi shared between the Colibri iMX6ULL and Colibri iMX7
> modules, so that it can be reused by the Colibri iMX6ULL overlay. Only
> the LVDS transmitter control GPIOs and the Atmel MaxTouch controller
> wiring are SoC specific and are described in the overlay itself.
> 
> [...]

Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

