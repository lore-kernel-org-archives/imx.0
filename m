Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121673;
	b=nFoQRindl4a6h97ZVD64b3VL8MLlyzWW0PoArnE1w4EdsH/layCfolBIeW9pZk89g6ba
	 sGsi56a5Z/QtVzktROKIRvLavSXVJgBUh1ri/y0EYatIbNjQtIAnuh4VDup7rzzOJ9aL0
	 OcobcvVVzjriBXYui0S1Y0uhSx8tlqY/xmt4yjiO1cSA1akaJbwbKw6Kbdn+97eacKGFu
	 QNgaIyNpTeGg6PDrpS7vx6JhkHhdAcTVuNCnRYVp664nXuKIZ665VSWrEU/SftwdqWEmF
	 u429NIIHz0/JOCUMzV5IOpwxviOH1tpx/jWNlGXOQrUAER5w1VLhotTxMZQwmhwmrvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121673;
	h=Received:DKIM-Signature:Message-ID:Date:From:To:Subject:In-Reply-To:
	 References:Cc:Content-Transfer-Encoding;
	bh=0uu9cbH0nmH+hxltPIWr8SnMtnfsHDuCD+OnWB40IPQ=;
	b=XBZHqQpciMEWWsQxoegK8MrcU4sTbk+SpFICvsg/PliygWYEAALyZct96lrc3e1LXkh/
	 mYjCgWdwhSJUfsEk1wvDG15T1Xx2WPTH75xu84fZaBOp2/6rNuhTgNheOHxGqSoEw1LcW
	 A8VbJYKIy/CRlK4yOBxtKj5wFI4M+76SdHUlyuyVB0gYQf0lK3rv+2XnYilpFPJrk1sYF
	 2Pk4+rX5edkXl+/ttvKX2L8AnT3WhMngUBjAERbw5yBa5w9bw3KLuGxmkqMKILBXuQEnx
	 pjjiDtkWkWhd4K7SAQSwgGpHPaQzOYR2kvNgqRSTWgbF/7zROGU5fGC+6zOs2OoIqEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5tWDsbt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7594606A327;
	Tue,  1 Dec 2026 10:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5tWDsbt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACE101F000C1;
	Tue,  1 Dec 2026 10:41:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121673;
	bh=0uu9cbH0nmH+hxltPIWr8SnMtnfsHDuCD+OnWB40IPQ=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=P5tWDsbtqX+HX5W8LnicObMiFdetlCgBHLIANRBJULgaoCE494BuVI9tDSFg8LcrB
	 6dEOOoM9Nj6Kr1ogZ8yONPGf5+JwTMtGKs7o2DL79ZCvkLC8tU2cmCSz+0nL3QG2lH
	 xs1bHqJTf6m3wyqk3cAv2QRJ9ko2GJ21Okzbte5sTBxqnRC/qN8nzb5Pukqqojk2Mp
	 y55HXdPb5OGiveeXtiEkaMtQpxnmiWJODYb/CvKrRuGLtHyIfmOXz1CLJLLKo1TNlr
	 J7BvDf60GbXTICDoAhKfvZVxqoI5DJP4ZHqjRQTFigtRx25S3TqrbaFhFCrGwpq5UH
	 U5fuBSDiS2t/w==
Message-ID: <e0354267d60dc8b557593945300f8f3f@kernel.org>
Date: Tue, 01 Dec 2026 10:41:10 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 22/32] drm/bridge: display-connector: implement
 .get_next_bridge
In-Reply-To: <20261125-drm-bridge-hotplug-v4-22-822722850492@bootlin.com>
References: <20261125-drm-bridge-hotplug-v4-22-822722850492@bootlin.com>
Cc: dri-devel@lists.freedesktop.org, imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, "Andrzej
 Hajda" <andrzej.hajda@intel.com>, "David Airlie" <airlied@gmail.com>, "Dmitry
 Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "Douglas Anderson" <dianders@chromium.org>, "Fabio
 Estevam" <festevam@gmail.com>, "Frank Li" <Frank.Li@nxp.com>, "Hui Pu" <Hui.Pu@gehealthcare.com>, "Ian
 Ray" <ian.ray@gehealthcare.com>, "Inki Dae" <inki.dae@samsung.com>, "Jagan
 Teki" <jagan@amarulasolutions.com>, "Javier Martinez Canillas" <javierm@redhat.com>, "Jernej
 Skrabec" <jernej.skrabec@gmail.com>, "Jessica Zhang" <jesszhan0024@gmail.com>, "Jonas
 Karlman" <jonas@kwiboo.se>, "Laurent Pinchart" <Laurent.pinchart@ideasonboard.com>, "Maarten
 Lankhorst" <maarten.lankhorst@linux.intel.com>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Marek
 Vasut" <marex@denx.de>, "Maxime Ripard" <mripard@kernel.org>, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Pengutronix Kernel Team" <kernel@pengutronix.de>, "Robert
 Foss" <rfoss@kernel.org>, "Sascha Hauer" <s.hauer@pengutronix.de>, "Simona
 Vetter" <simona@ffwll.ch>, "Stefan Agner" <stefan@agner.ch>, "Thomas
 Petazzoni" <thomas.petazzoni@bootlin.com>, "Thomas Zimmermann" <tzimmermann@suse.de>
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list

On Wed, 25 Nov 2026 18:50:35 +0100, Luca Ceresoli wrote:
> This bridge never has a next bridge. Add get_next_callback func to expose
> this.
>=20
> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime
