Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120466;
	b=jVhiTSbd7CUFZKAs9uyZV0jDgbe+0/dWLaWncEqPrS/Ib2/AGowG96FZ8A6sB0fsUGiD
	 0ChaM57ApaZSw0zaUDIa/cj5HSz6BJSb0ElQaFcNdzU0aZYrBWM7sntAvAD5WCJX/I8os
	 IvkAGfuxJXkb6jiI+m6WIbydpeb7pMYu+fy31cI8H+nSyNK2W/PjYCu7TUyV340ie1QMj
	 t/8KaCTu3x/cLhZ/pDWsypsxZRkKYs6E+xu9EE8uCkBdhhJ4AprUi04sGrS/gEPjTy3Jk
	 X9cRh6XVa7Cy4L0EcFcYEqN8PdZGByKH53TU5WhJ0AEg1bsaxL/bxBPkpWNGEFx39HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120466;
	h=Received:DKIM-Signature:Message-ID:Date:From:To:Subject:In-Reply-To:
	 References:Cc:Content-Transfer-Encoding;
	bh=oisySdCLEvE0Mfj9YrR3wg4YhbyDSS8ofyfanpN9mHc=;
	b=3WROrqdx2N8quDlEsBRkbGkk3TetLis7H1nGF6yD05pwbgAnWFIR/d0fxVbMcye/uuqC
	 csJPFWNVtaGZAEmVLntyvRzZnp2SL+rs5FmAt4Y2vqNLe8cJwB1uVlgLNMgIX0UyK4+O0
	 N7L+oPDvLytsBhylh9C9RC41aJfiC+p4jaoSaA107fyReaJSvb9HqhI1I3DKs7FQrPI2q
	 DtmCyrzdoMe/jYGJpH+B9dwYqxEE9/Fo16sa3jlfvEARyR8a4+XBTYVe6wKen8o/4IaZl
	 haCBBB1mlYUvLWGKfc4lhrgzJfl+o6Au7SNhSUClffNmdjlCG+fYggvJPJjOTyKJpNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItMdvhYU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CEFE606A31A;
	Tue,  1 Dec 2026 10:21:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItMdvhYU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B9BD1F000C1;
	Tue,  1 Dec 2026 10:21:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796120466;
	bh=oisySdCLEvE0Mfj9YrR3wg4YhbyDSS8ofyfanpN9mHc=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=ItMdvhYUBIWTzjkZbmLtkt7hd5V4vT9JvXJnq88D+sXZXHIJFuCLEXFfPaksdlE7f
	 kZVfw0vF8syDS+th/WlTun9gm/rIMqXLIkM8Fdad+Iz06fQJcJjBnrPZcQ4F+8Zkmb
	 EEE7lKiP+jCYdkZi5XM6lLTnE6+UEImOMRCqW+v9UiYZ9+sUodizZLPRKGrxU07v0v
	 TH/BLIIW5B1/4YM1cnD9POMsSCFAlOa/qfEa82oNaOJ0wt6XbCS25v559h68JQhSzs
	 i7fogtGbfKA7EXiVOUyfMLxk4GuIWA5ZsIMGv7GYyy8XhunauddI//8bwQ4zMr9aSc
	 B02dZYyi+KhWQ==
Message-ID: <94aeb32cddcad62a4fdc61adadb750e7@kernel.org>
Date: Tue, 01 Dec 2026 10:21:03 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 03/32] drm/display: hdmi-cec-notifier-helper: use
 drmm_ prefix for drmm action
In-Reply-To: <20261125-drm-bridge-hotplug-v4-3-822722850492@bootlin.com>
References: <20261125-drm-bridge-hotplug-v4-3-822722850492@bootlin.com>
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

On Wed, 25 Nov 2026 18:50:16 +0100, Luca Ceresoli wrote:
> For bridge hotplug drmm allocations are not suitable because a connector
> may have to be added and removed multiple times in the lifetime of a card.
>=20
> In preparation to support hotpluggable HDMI bridges (and the
> drm_bridge_connector) we need a non-drmm variant of the CEC notifier
>=20
> [ ... ]

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime
