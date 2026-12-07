Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639720;
	b=GHCIxmRQmHfm1jKSSqN2vdsOyvfsfzc7wOsXmlGv5S2JxlJyEfIAErdm001WxWAqQ61G
	 Jf5q+dKYltc0K7dFZnuPLfAWCFJXaiYDjDIpjJERZQHaBNDSMt58klUo4tuTnC1cMGLDp
	 zvSZ8+FtBMm3zsaf9G/mwUHo9NK7mWYyTUryAx9q2hebTvELsvdOOU1T2GH9RBO68i/Pd
	 /PyVQkJJgcAg53wMOksiMD0OGxfyVoDJMg+zqlGr86F9oQWntC9L37ZfPYvynNwh8GNDo
	 T+0umO0L1WMksTdoMdfaJCmDcLs9fNRfMQdOgGuadhDwSbudenaFWwdi1cejQ4tk61w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639720;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=0Kt0SOLkNyfISf7Istdv3oqV7QN8uVXzD8qIZE5sofQ=;
	b=sVA6vCjitpREdjv7u+LtGALfAYvFaezBZj0HMQ6pqudwSCIU4VNZZoA19bU6f2S3ACok
	 Nel7muyKq9Bwa4Y7PPt7FacHZGjoD1aHAJtDC4BCBXo6MHN4j4rXvRVsEsE8FwGTgMJ28
	 WHvcAOucNbchsY9xWr/ZGm6KktI7RKunHUD9RYWaJlym9EEpMcWmDy/7SiLAzwg9hdnjo
	 OQW9yCrQW6QRq3sYRcJTOXXFU78SFtZi4vxbqlcSaiM9igesjRwkQLumBimMOjrmH7+oc
	 VuDhG98cDy9IA2mfWDpI7uMHhUhtRWIP/fywTB7Py3t+pqXp2RkiyZ0cNI17Zxr6xYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=josMcs9B;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2E8606A31D
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 10:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E2E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=josMcs9B
Received: from francesco-nb (xcpe-178-82-167-143.dyn.res.sunrise.net [178.82.167.143])
	by mail11.truemail.it (Postfix) with ESMTPA id 0ABCF1FC02;
	Mon,  7 Dec 2026 11:35:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796639710;
	bh=0Kt0SOLkNyfISf7Istdv3oqV7QN8uVXzD8qIZE5sofQ=; h=From:To:Subject;
	b=josMcs9BYKsG0SY1kTuDap+JibOE5yRlch7tJEnshsxskB/QZBsCQoEVjQIPb/YDg
	 RgvbMXKrYz7NC2PofKeyQMzS9JiHwyPBZwtDyLBE8heIma24OnqKXpc3U07nFAC+Io
	 o/DdTm1wXKzke6yt87+HgEcdeqrxdxKpHgPnqaHrU3OEMf4SVwhud3z3QDf+5qa6VU
	 ex/zv548FCWBWoEiLUe6HF9K6EJUw718e1OyhLcmTNUqDska3yyLxlyvju8s7OapkV
	 lV6xyAvUUgLvzZrXx1DYhcIfdDrkgUYMWYcuWmPUy2IoJMKXW/RMSMk9oTpHjPuvE8
	 szbqCq9iOhkjw==
Date: Mon, 7 Dec 2026 11:35:06 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 2/4] drm/bridge: Add THine THC63LVD827 LVDS encoder
Message-ID: <20261207103506.GA185934@francesco-nb>
References: <20261005095006.20290-1-francesco@dolcini.it>
 <20261005095006.20290-3-francesco@dolcini.it>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261005095006.20290-3-francesco@dolcini.it>

Hello,

On Mon, Oct 05, 2026 at 11:50:02AM +0200, Francesco Dolcini wrote:
> From: Francesco Dolcini <francesco.dolcini@toradex.com>
> 
> Add THC63LVD827 DPI to LVDS bridge driver. The driver supports
> configuring the LVDS data mapping. As of now only single link LVDS is
> supported, dual link support can be added if/when needed.

This is in the list since a couple of month, any chance someone can have
a look? The binding was acked by the DT maintainers.

How can I help moving this forward?

Francesco

