Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120452;
	b=fciK1hpmhtgIKIwSa11qNSwC5+h9vpx/JFTV82gkvIzEagl6/lYiAtOwTpczZTbjft/p
	 Q0c6T1y87FIgz/dkpvgOeQRZDthB5pvpb64eRM98QaceEX4wgWeXExwpvSX9LkWBAF8eL
	 lz1WGz/kFKqO8cAZibjZrFvIGkV8FzePWL95ECikjWu3gpqCiClozm20qyZSUvs6dE0ey
	 fOJ35ud8vfhIoEQjMM1zFVBymxvHvO7E3EwbQtY5I4+H3y3+akL4+6uDB6KcHG7rTPTsA
	 16mgk7xXe5InU8VoGM7z0Exp27VGI1DuQZQ+SdJkZQjiFJknzWJnFPpUNBgN8Ky3Diw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120452;
	h=Received:DKIM-Signature:Message-ID:Date:From:To:Subject:In-Reply-To:
	 References:Cc:Content-Transfer-Encoding;
	bh=PIqeubeGN/hJMt1qRh6lrpdqWbjt1/LOhc6jZYilGrA=;
	b=hn//RwLX4jSoQxntx0xujN6pNCB+0+U5ywQaVj0xOPaZHwe38uC/vHzhzSk80HlrTspK
	 LnQc8CawBSy/HSQKe0GUl9gKjSiDq0C4mFZxwiYqXaicnwx0/G98HpZ28+sbmOysUo/NI
	 nB/Rwc5g7m3F0+IcPYwlveuYA+Gw49nI26PpvgscusM0/jTF0dQV6u/Ib+6MXNFmR4od3
	 jqUGbm0gPVT/U9EJRMtAOQ+MCEvzBEhvBLp77hA0RU5rUhy2Kn6e8xc+mrtVtVnbCmDO0
	 OrtoSwQif5uwR/5JAGnhS2C7bzml4LMHcXMjKCT1enm0wvOi36N097H1V3WMD8tIq6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5W9puDT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2FFC606A335;
	Tue,  1 Dec 2026 10:20:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5W9puDT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 221E11F00A02;
	Tue,  1 Dec 2026 10:20:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796120451;
	bh=PIqeubeGN/hJMt1qRh6lrpdqWbjt1/LOhc6jZYilGrA=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=S5W9puDTkPtYXhCxZIbjsL6AMnLQsuN/ghcmxkoynHsxDrehtG6zE+FkDakzVWbxc
	 EWZP0n89kCWYMq1fjuimh+P2Zm/WfJKkWYQDPif3+IOQELqkQGL0M3X079/gk0EjQI
	 sbAZn+52ZSL2tLDbAIaDMaN4YONG48EGE1qI2NiBHjEzCUPBcsfWHwD1kqSpcAXPqW
	 EBQf5Q0jvjQhNxBAG46ziBsO1q530bPnaDQFxhuUoXW/20Ex8QTyRrNZqS5rFdi1Ju
	 KctO9l7RZZTyXL3qK+SVToRbfbjlMrmbhTjLAY7c5SdCq6SKTOkUzaesYaxEMh/tmv
	 3QUcyr79iGCMg==
Message-ID: <71133dbd8b8d3275d7c532c603ee2183@kernel.org>
Date: Tue, 01 Dec 2026 10:20:48 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 01/32] drm/display: hdmi-cec-helper: use drmm_ prefix
 for drmm action
In-Reply-To: <20261125-drm-bridge-hotplug-v4-1-822722850492@bootlin.com>
References: <20261125-drm-bridge-hotplug-v4-1-822722850492@bootlin.com>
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

On Wed, 25 Nov 2026 18:50:14 +0100, Luca Ceresoli wrote:
> For bridge hotplug drmm allocations are not suitable because a connector
> may have to be added and removed multiple times in the lifetime of a card.
>=20
> In preparation to support hotpluggable HDMI bridges (and the
> drm_bridge_connector) we need a non-drmm variant of the CEC adapter
>=20
> [ ... ]

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime
