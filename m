Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121137;
	b=qXWEs1P15qClq8vLOQxVAOhhyC3v3T3mcDhsz22kd6wr1Fnw2H9iOIHeN61U2TeFBJ8u
	 wji41qmGV+CrOHBJDP3Jq698F3QhnaIOPAQ3zZtRuEWFPTFPQoRd8Fs4+gv6hVnkZIWux
	 xCt8WYIW/8Zv3rg/hLZt6g8H0rdyaFVJD+/78FkB6mDhtydXi8ayoP23aHNOGHnM4nouT
	 sjQ4PuWuG1kNMSmaOsxUGN7kHtSiOnoCwdwQI2zWNeKtI++6jOswGMMR1GUeWJRmEWwQV
	 o0bqSICoM3MDjcYjlkzyp/WqrOhns8wUdvkhCLH/NqYBEzugUYl1NGg8apAGBPz+3Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121137;
	h=Received:DKIM-Signature:Message-ID:Date:From:To:Subject:In-Reply-To:
	 References:Cc:Content-Transfer-Encoding;
	bh=Hs63th6Fi/0CHvS+nxagY2ru+A5aPGGuIZbCdVCX/2w=;
	b=xfWHBmbvpU2qRSSHCAYZ0gKrJodJ79E3bOPty7chHWk56cYaatJ0K/8SpcOcQ7kOUVcY
	 NFNi/CkHEsmlBmwKe3Gy3VLzCmN1JD5pVztcE8v91wrMt2PyuW5uqdaWfOLguClplhdn6
	 7WTCniMt28asKW3oYl3cuhLc//EqKfjy808oe99RfHR6qdpEYYqOkXwNnWGuDqXiaiAz4
	 l36iWqJ7Gms0axkHpJEqA8IarfOThcSYEM5UJOkXQJSNBL7dEtsBDu4alX6+akCvhTH2D
	 VQ4sGNKOXFuprDVexMXPHtBzsWlJeDB3RAVsuJ+fXBLdL+RQJxjLeQqamnwnXwQCllQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jik8IOtg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E30606A32D;
	Tue,  1 Dec 2026 10:32:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jik8IOtg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31FAA1F00893;
	Tue,  1 Dec 2026 10:32:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121136;
	bh=Hs63th6Fi/0CHvS+nxagY2ru+A5aPGGuIZbCdVCX/2w=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=jik8IOtgTAqqOHy9PiWfndR8zNh7wAHOVIAk+PxVQz75h1gBnGHHw9W9ZKMTJ/ubv
	 SSJpNHkUUI1LhLASaS3X5czkx0hDJ0EKrpnF9HRHqSu1yqUj5cOKefmAdpKzFrBmVq
	 U5tBuSUeGGqM/WmwNDkgQQg3q+tHH/nLiPelhG1Co+Ul0YAD5l2lVDlNHFCyWqHlHf
	 uSpHqqXWeexVQ7ocZhLdSlpv9NdB1fnOAQDNjzi7bnW5APJsQSQ4uJMXVEZ4ggMKGf
	 Ud+0ZFLZ3+3g3OaDKYjU380epQuzVP2g+rdt/hWr0+HyCaZY2soV4TeGugrPfECQvL
	 4JjSU+vZeQbeA==
Message-ID: <7aba37598d4850a088d008768f78ae46@kernel.org>
Date: Tue, 01 Dec 2026 10:32:14 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 16/32] drm/probe-helper: add per-connector polling
 enable/disable
In-Reply-To: <20261125-drm-bridge-hotplug-v4-16-822722850492@bootlin.com>
References: <20261125-drm-bridge-hotplug-v4-16-822722850492@bootlin.com>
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

On Wed, 25 Nov 2026 18:50:29 +0100, Luca Ceresoli wrote:
> With the upcoming DRM bridge hotplug support, drm_connectors will be added
> and removed at any time after initial card probing.
>=20
> This means the existing calls to drm_kms_helper_poll_init() at probe time
> will not enable HPD on connectors added later on (and potentially not sta=
rt
>=20
> [ ... ]

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime
