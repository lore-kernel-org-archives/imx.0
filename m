Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016048;
	b=GY0V0EV4ydtB70fVv+Bvl6EuxohvTYSOrApyrgys/SxwpM9hyBEjiefrQbwh1ydqVMSt
	 vDAghtgP+PwSlw+53TBkNg3LZCpAab/K0DyEdvAN90s+eqTUDTCMPqhRqRwFpk0CZX0mI
	 B5YdFtTLO0sxhe270Ki2rFaUueoIeruhPHSPjAz73mV+Mo9/3L5b20wK5qiUzs2yoRQjs
	 1Vj8+ssFSokVWWnzzjLjj0arQhPSTjz6iaxGdiww7OzfYvLeZSTW3XpA51aehC//43MH8
	 OCXQO81b/1HA+aY1rm22yXq6hntbYYY3le37oTGg2cTt2XXm+i6fjTKzQC3oIo+JfsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016048;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=aVCDzZfdubTMrazAULn99l2QPoEGNsN+rlwQ8/4NI0o=;
	b=G7kJZndJsuz4iD82o9m7iBMZ7oS7+ZHW0hd4xm4izmkxnTPS95qNm/1jgP1wFZ7spG7e
	 JhT/uNIojIlsG4ZjXtxEYoD1hDem3fZ1Pml29hcaUkd2RGvom2J4NEOg2SvlBtwLPk3Th
	 ht/L+f10apPyre2PRFshQ7SJNmBUzNFciKTvkQNaShh9zWS1KExb8v7QP2KhUQtn0Q1/i
	 0GxdOKi39Rg3hHktQDVVKG/Bb43IE9Iy2jeiLbaw0Kbd7nQE+9BPOYLeAuIAKuHkG6nrK
	 +GI60pYGpUegiIv0AOokkGbA3JBgrKDuygtXnlnKxdQmVBH8TVtmqAMaxKPr8tdroLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=aa23I6+z;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE6F606A33F
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 08:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EE6F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=aa23I6+z
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id D1982C0D605;
	Wed, 23 Dec 2026 08:54:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8F15E6088F;
	Wed, 23 Dec 2026 08:54:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F10CE103C1306;
	Wed, 23 Dec 2026 09:53:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798016044; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=aVCDzZfdubTMrazAULn99l2QPoEGNsN+rlwQ8/4NI0o=;
	b=aa23I6+zH/+my6mGhsmtGjJ0gNeCV0ytX1xUtm+UsKbS0L7WpkwFztnTIOEF/TyEN0Q1xH
	aa24jlz4LgVXr+W/OiFuSl1ThSI775v152ogOAFkfRvVn8eqCNcxY5fIY9JKqPmZLVaQU6
	ShESU2+9Ph6trb0s08XPI/w0CPG+azpP0So0FE5KFsDhZJWe2j4r/zBMZkKmdUkzrtswIf
	Aw+OQpVG5/hlQADJ4v94BQHZ7TGJpVUrxdyqkcFEJZZ/a8jMWr3okXOMnvYiqpgReHBJhe
	Khd9e5SAUnV0owIVW3XP0GUDBk20KPVlWSRctymAsYIaqqtMALh/6h9vRpEAAg==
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
Subject: Re: [PATCH v2 4/4] ARM: dts: imx6ull-colibri-emmc: Add Toradex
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
In-Reply-To: <20261005095006.20290-5-francesco@dolcini.it>
References: <20261005095006.20290-1-francesco@dolcini.it>
 <20261005095006.20290-5-francesco@dolcini.it>
Date: Wed, 23 Dec 2026 09:53:25 +0100
Message-Id: <179801600546.362218.14065403140750118829.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 05 Oct 2026 11:50:04 +0200, Francesco Dolcini <francesco@dolcini.it> wrote:
> Add a device tree overlay for the Toradex Capacitive Touch Display 10.1"
> LVDS connected through the DPI to LVDS transmitter on the Iris v2 carrier
> board. The panel is a LogicTechno LT170410-2WHC 10.1" WXGA IPS LCD and
> the touch input is provided by an Atmel MaxTouch capacitive touch
> controller.
> 
> The LVDS transmitter, panel, backlight and LCDIF description is shared
> with the Colibri iMX7 overlay, only the LVDS transmitter control GPIOs
> and the Atmel MaxTouch controller wiring are SoC specific.
> 
> [...]

Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

