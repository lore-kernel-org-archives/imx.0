Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121081;
	b=fhbdz1dbqBA2UIWXmZtJL6DnjiM35OlGLFGrAwnRHx4wkTKHD/tjlaSUInPM9A4xD3UM
	 xmsR9oQX7ZFTHuLXf0H6xbTj0G2EGTWBpZu6Da9/H6CKBeS5xkzbVUiNdNXdnITgb+UP+
	 Qtrrh6RSni3mUf1dBJB9nEVYk+4+a0IkUr1Cp2VPMOPMJul7qSfGRtAd3oA76oWdn/KK4
	 hOVUgVaMFzgCmGNG3plJxP7Ee8Es18eX6pw76sP0WuHMRSmOiyGiCIqj7zlEpFKWD44QN
	 c21Mb9UpoCjzFlpBOis4uIzeGVcoO7ufowa2ooH8czCjF50ECG54+Ie8CS+jFa+VhFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121081;
	h=Received:DKIM-Signature:Message-ID:Date:From:To:Subject:In-Reply-To:
	 References:Cc:Content-Transfer-Encoding;
	bh=NYB0CLOvYjO5CT+auoR2tCwiZ4gi1xjqfwhNYCEmsKE=;
	b=wtfEPVIN6EUyMCwjgr2Y+q4m9gVzyD2C4kNaAFaogNk0JnNuh+tA2gqPZZRhlEBd+rLe
	 2FUFOSluBmdU52ngOIGtfgM9Dvv9fAUgdsTPo+g6TVA9dPlNP5a+VmZ7vCcHM2pIzR16y
	 2cmcyKdFM2PWFNLuOQ4i/wYfjOt7a30tD+kr9Qhu17Va6cYmdPwHeWE6wySpeA01lG2EJ
	 PSCs/x9Vl64yBdmxJ76YwwevwnWMMjEF7TnoHm+ykyxXMhAUk6CIonuA8MWEtbb+1qjl2
	 v+XzHS/avzmtc7Z8qWFW6Ww7g4+ceJqCiJW+k9NY21Huxn7jKOlyz6rFJaoa86nlitA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRXL6Yin;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A771606A31A;
	Tue,  1 Dec 2026 10:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRXL6Yin
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 374C61F0089F;
	Tue,  1 Dec 2026 10:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121080;
	bh=NYB0CLOvYjO5CT+auoR2tCwiZ4gi1xjqfwhNYCEmsKE=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=YRXL6YinDYaCN87O7qNYein8dLT5v2Pq/DjO0vjWyNQfgQK0GGY0ZfQd2Cxt2giqj
	 ydFbqZ/cl+oLoGkoBGJc91VZRkgs2ecWO9aUX4QG8Plm1BZXYnXU3kmjV4LOVm3W15
	 //dqiyICr7q9oeiWPqR+IgABaZALLUjqKnI/GJSXxJe8PdN22PI/aXnM8WgGZisF2e
	 2OJGB8rGYFG7jb+V5LmyX3YkB6zWDVhWN6tzIakXYs2pHMnwtdRmv1+8oyWybxVTRX
	 f09d8vxItZfyW5UuMaOfenvSAlb9HiT+mmX022uolpEwUvF5e0AKYg3ztDVjlQlToW
	 LbFzU/um3tzHg==
Message-ID: <02dc42a03e97244ed932869f25f6c686@kernel.org>
Date: Tue, 01 Dec 2026 10:31:18 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 12/32] drm/bridge: initialize chain_node list head on
 allocation
In-Reply-To: <20261125-drm-bridge-hotplug-v4-12-822722850492@bootlin.com>
References: <20261125-drm-bridge-hotplug-v4-12-822722850492@bootlin.com>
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
Content-Transfer-Encoding: 7bit
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list

On Wed, 25 Nov 2026 18:50:25 +0100, Luca Ceresoli wrote:
> In preparation to add a check to detect whether a bridge is not yet
> attached, ensure the chain_node list_head is always empty [as in
> list_empty()] since it is allocated, until it is attached.
> 
> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
> 
> [ ... ]

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime
