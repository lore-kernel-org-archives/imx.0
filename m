Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138669;
	b=HP43YeP3Fk9cC/wjUtQcj/vw0EX1SzVbLRxazGsCBdjLlPeXm1QrT6d9oKN/sHHPvreU
	 OleNun/BQjMc334XVBPkuKBxDUY6Enntp3yJfv5FZzwXyMDPsAIw8UxyeVUL+aK46T8m5
	 E1EcjrbpI5hQAn/2Ans0MOOe6gDWYF+HC+XR/NhRB9dapZYZLMDLU1i/CDyuKz/O1q777
	 9F/qRE9V0yOyVDxkrs/F3VlGGpAzygkAlxvVV/+VF99SOYujro7qybdMTmk9LcTaJ12SV
	 VeywI7mT2Vl3Sx6+o3R0k+kypkYL+C1NuzpVw4ctlmYKrt9AGTXIPtnFOmmaPMYJXEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138669;
	h=Received:DKIM-Signature:Message-ID:Date:From:To:Subject:In-Reply-To:
	 References:Cc:Content-Transfer-Encoding;
	bh=A+fouN+FHirPfyMrqTTIlukNNg1m3Ghlh9esiRb/pH0=;
	b=VeHll0sFJfnZptgvWOENG6EMzQmrszGd9FkTGrE2VzubFjdM5v/rdfmHOBqCiWSNhhtr
	 V95fzF8dyJg9DCZ3rasfqFzalPbXsa9erRiZJDqK4O+G5QXA2EZ7+C/aKcqSqLWFiAQGK
	 9+PN3aAp/zVoNeiIlODLMO7BHorjj5uZt+mwiFdIy9eWT53wTwC27nz91C6bCMATyjEzb
	 YJS8akGCw3u/pFNb2PhaOqqI1bdWDDegMhjcWmYzwctEu7cA2bCdFovc4rAtgiJ2vYj6x
	 pCbXjwn4B/UZtmFIeT5HPVNhkULPfEsRncXRDdkIANkjJic6Qze+5SOKJix+YypCqHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PX+US10u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E508606A31A;
	Tue,  1 Dec 2026 15:24:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PX+US10u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6721E1F00899;
	Tue,  1 Dec 2026 15:24:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796138668;
	bh=A+fouN+FHirPfyMrqTTIlukNNg1m3Ghlh9esiRb/pH0=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=PX+US10udgsBS5Jh2S7Ck/RghUfGWzE2xgHkIYoL8Vm50nue3bxnB3QGONBjDsoMc
	 cixbsu1GvzGwf39MV8UWvt/N4rHiHNVY+EVZNdRmP27h75RyOQgCtdIvkzJu7DaA7d
	 MU2BHZFRMz6Acx1+ZBt31/z0ljts1gP+zzXSnzja43Uc4NeMs67OVjGngCBoxApHHl
	 1nON5MC2eGmWk6AUfjmX25K5X8I8eEunHv8kfxgE/NE8kR2dz1eMYky39ZjYODxcGN
	 M7OB4a6zP5WNqZr6DXbP1tLzWFk9vVLMFEGwlgsX2rUAmPALa5MteF6RmTHrXjgVzK
	 Lk5sx2q0SOLYg==
Message-ID: <e060b62979964ff9432a75c2daf1172f@kernel.org>
Date: Tue, 01 Dec 2026 15:24:26 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 29/32] drm/bridge: clear bridge->encoder on detach
In-Reply-To: <20261125-drm-bridge-hotplug-v4-29-822722850492@bootlin.com>
References: <20261125-drm-bridge-hotplug-v4-29-822722850492@bootlin.com>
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

On Wed, 25 Nov 2026 18:50:42 +0100, Luca Ceresoli wrote:
> Attaching a bridge to an encoder rightfully sets bridge->encoder to point
> to the encoder. It also sets it to NULL in the error management path.
>=20
> However drm_bridge_detach() does not set bridge->encoder to NULL.
>=20
>=20
> [ ... ]

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime
