Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121056;
	b=qvHlvifLaEmulc4lhue3R/hGWt9i+U++2huK7THCaA3G8Rw6IOVGjTe+hIuOOd6nKmyS
	 B0ZXrhzl0yqPZQzstVubXotvSd/C3S5yFrM0KSksToStdx9TSUSlK228fOHAjbJeSefly
	 OjeFrrUAGHWJVQ1xVXZoCHjGaQueNBrTpO1nqtjoPtvKUMi+3AT5mlDHiJqB8Zh3K0tDx
	 sU1BgBFKQwXJVwH0N5I2ZoLuDXkPTHE61kuT2KzARpUsLRjAVXaBu+b2zTve/1kyWEt9S
	 rvFBtXtUVA83VMGaLUi2dN96NPxuAkk509N1hQP6Erk9Uol9XEJvOOHccC4r9xRg8Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121056;
	h=Received:DKIM-Signature:Message-ID:Date:From:To:Subject:In-Reply-To:
	 References:Cc:Content-Transfer-Encoding;
	bh=nwmrYboxbQJAPkSsIj665EAWyxbbyws+f6b70aZoEt8=;
	b=OQNVkh8CKl6l4rXSgNMCAZILgQIs/hgkZtOHGMM1Fb/9TjS7eGqWPaVh/s95fOtqC/hj
	 Ct+S4jkt4kSKxXM56cd3lwHoQWpPAgmBWAKw3nPBMQEzxMlpHXFEld7f6wpqIMXYX0tVK
	 9Ke3mPqPLArYu+pnlzknZpkSb1KuSWYuCHWyAdnJw8LCaS9U61lfYaK1yRxOqCraVF77N
	 2YOpkpDuKHOFWFarP9LF6sM2B60Qt2Q3PHcUjTfOGs4NhZmgek62bIoCJ/bzrwpwHOW0J
	 KidvoQylalG0cIINbBleV0QZupjEi8OmN2+S8Ss7hpS7GFi2F6smz7DAbLZpNmixbrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3hH08He;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64620606A336;
	Tue,  1 Dec 2026 10:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3hH08He
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 394EC1F00926;
	Tue,  1 Dec 2026 10:30:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121055;
	bh=nwmrYboxbQJAPkSsIj665EAWyxbbyws+f6b70aZoEt8=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=K3hH08He/3tNivgURg2zJUfRKCc+0RGt03J8yhvr9qxQhHuMBgzp4YVyeinNAR3il
	 bAkCv2Cf3j7cOKIoP54+YF/5VXbkkL/eZH1H18ifjXLD5o62TegS8BMcuGe5QN7vOt
	 SkmE0+8671LuJqCtl2CLYB3O/E8J2ut7/eEiwg3e1349ijMQ6PS0inemFVEK1Sns46
	 xUmpQo1gMeJL9qU6l32g61rqD2Q8hrPqrILbJC8Zl8tSMAvlxlQ3Vmd7lieQsgB8jV
	 eJIlgVb0GJXpRNXzieoHzJljRBXtuGleXWnBhEmdo/eFKbqXYjX+F+sLUx/wTtqyxv
	 gUYgnkKT7G0gg==
Message-ID: <eb7042de2ef20f14fb60e2986281e7ae@kernel.org>
Date: Tue, 01 Dec 2026 10:30:53 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 11/32] drm/bridge: constify
 of_drm_find_and_get_bridge() device_node parameter
In-Reply-To: <20261125-drm-bridge-hotplug-v4-11-822722850492@bootlin.com>
References: <20261125-drm-bridge-hotplug-v4-11-822722850492@bootlin.com>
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

On Wed, 25 Nov 2026 18:50:24 +0100, Luca Ceresoli wrote:
> The @np argument does not need to be modified. Similarly to what
> of_drm_get_bridge_by_endpoint() already does, make it const. This allows
> passing a const pointer.
> 
> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
> 
> [ ... ]

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime
