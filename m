Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120641;
	b=Ou/4yBrxojCFo/0RfuntF6wIM8cFWm0ew1obvHXDTNTtRM6Uvd0aSRHuBOmVz8o68K5j
	 QRNFgR9scG9ZY0H0iQv2k+oGuyeu2PGWfA+0MXctfGzC14cmF+1x/DfAtrLKQmdrIm9e7
	 DwjROsci04R2381bw8xoVLjadHmvUjRYhe4+r+6dkc9XFEN3Q+lBbUAQAJS7knMTSRqBz
	 awoV5M7YTMK2k8t+IQ3lPdrfe3kY5PvjDkzLKTDNCK/xAovrGtywxLAt7jVFvl/BoZQNH
	 oqtZw8vcZZKNUHObxLA2uKL5YlABch0f1qBgTsa9N/xstFnO68JIAVLsNm5vNFxp7Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120641;
	h=Received:DKIM-Signature:Message-ID:Date:From:To:Subject:In-Reply-To:
	 References:Cc:Content-Transfer-Encoding;
	bh=txPs4jkcYOWtGvJFLmAScozHHTtE8xuM2UqmYCNI/l0=;
	b=MrpJTSAJe87wuEx2anrSyGb0OraHU1uZT1aM4fX/8yyjuioRuoZ3CxlGiUDvSB2PlWVO
	 paSJCPRa68pr/2hC9IYcaDSLlPn8NbhDwtOWNrwG8AlmqTnoFiKSbTPbNT7Upc34pk5+Q
	 qWi4PN3mjvYLFpMloEmD7hIJDGrrSHBLPHzWshN9G+tmrdHXcvEz9+AsL9lW5QPPyBt2W
	 uPEyF8GRnTxrrfAfp2B2it/2UEaumoXn8beNibZbgVMQXBSFpRgICpSp1kQedV+MWtUEF
	 P905WJGVe8M4PpCihI9H2drIpGo+TuiLpUrUMCkFObdeByv4lfl2E09ks2jsfgYL1hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9U8jja0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E829606A320;
	Tue,  1 Dec 2026 10:24:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9U8jja0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C3C61F00893;
	Tue,  1 Dec 2026 10:24:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796120641;
	bh=txPs4jkcYOWtGvJFLmAScozHHTtE8xuM2UqmYCNI/l0=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=l9U8jja0ymKxpDuisIhzwUATE/P78HbqjjLMivOyl+wBYg93M206aR1PH8nyRskVN
	 a+91tq7KK3nrIV3X173Di+Ekl+CD9igHuZYcnXdtsKT6s94Rg1ytsDTlj5iLWqThqX
	 rs1+IdL7JYZ2nsLEHdRy483NfDmjeyERX1LjcbfvYsAmOZs1VJNpSxk5Fq6cZfmEIU
	 EI8wmi0rPj12Ng3y1ANpF60s/FLJ8ZG9fePTIPVYrtVtAWkPF9ToLCUqvsxQjhevIR
	 tKUouMncdrZVUbUh2Agna6rV5zwV8LgEPb1cNEFQNAKymjN+VjkFrKSQNmJGna6j96
	 5Rj5Lcd32SzGw==
Message-ID: <5b6e8e55b61644fef9a9fe972b06415e@kernel.org>
Date: Tue, 01 Dec 2026 10:23:58 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 14/32] drm/bridge: ti-sn65dsi86: protect device
 resources on unplug
In-Reply-To: <20261125-drm-bridge-hotplug-v4-14-822722850492@bootlin.com>
References: <20261125-drm-bridge-hotplug-v4-14-822722850492@bootlin.com>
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

On Wed, 25 Nov 2026 18:50:27 +0100, Luca Ceresoli wrote:
> To support hot-unplug of this bridge we need to protect access to device
> resources in case device removal happens concurrently to other code.
>=20
> Some care is needed for the case when drm_bridge_unplug() happens before
> ti_sn_bridge_atomic_post_disable(), so the latter cannot release supplier
>=20
> [ ... ]

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime
