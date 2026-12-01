Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120512;
	b=2vKk5CgonE4DoN3PDH4JpriDabRSRZzNr8rqSCuNrtOI8k7nc0QzEbSzvJoai6SUc+w6
	 2+65sC0TYg/4nQLcq4dmIsyYERFd0T6qFFHY/xaY9IEJxYSRRCaB7wg5dyRRyeUvCnrhJ
	 s/D+CyDNslhEvgOP2tk4jlYOrP/eQWpA+GOsxunWeXfRPjfhB0FS0T7mpogSepJnvu6Bj
	 2oYSFelA7kW2EuWWyNlo6GQvSlpSI3xm77iOuXQllxvxY1awpJA23Lr9i8aBjOxeRTXku
	 56hhuVr/fFWisXesk7FV6jMqRQgZHEJEif5cG6DZO0olkBFGMm1Wcql55xTMypGvhNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120512;
	h=Received:DKIM-Signature:Message-ID:Date:From:To:Subject:In-Reply-To:
	 References:Cc:Content-Transfer-Encoding;
	bh=2S2G+eFuByHsgzTiaV8A1rr7FLy7bHaj6wNsMsokav4=;
	b=DB7E9E8lf1kEc+QD1lvChgnhb/J5QGsQ+m44W43GdwILnJ6R7wWP6NiFNEdAWHW6EvqP
	 39UrLJ5ZrmfGSvwxHbdgAdzI06xgaquv7YxogWYJI64bHv/HaOjdrmr2fl0KYZPkoU0GD
	 CNwfQmNImdeaM8kwv/xF/ECzKoM89hmR+Hcqe3ZK2PVmpkG2jocHB/HYpRXTcthDKp+7k
	 xQ89ebKUn8K0jMgy3yVX8BIpj1FYQIfsLQPjm1lVODkS/56sYWJMN5G8wEDJEd+56HHx5
	 X5iCDUk7hL02eU+y3gcAcBpHj6Htz7nBJNzvyB6c2e+SscBEjlfqZeluH/MSg73I9ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SagPiM7D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 414BD606A32F;
	Tue,  1 Dec 2026 10:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SagPiM7D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A4B41F00897;
	Tue,  1 Dec 2026 10:21:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796120511;
	bh=2S2G+eFuByHsgzTiaV8A1rr7FLy7bHaj6wNsMsokav4=;
	h=Date:From:To:Subject:In-Reply-To:References:Cc;
	b=SagPiM7DIuVd5On1MvLYo8MA0uaLNGyzMdgYWUbIWcQny4WQVppmlV/XFj9pgKR/t
	 udKBJAcRwAnoIH/rWpbnIqW8sgWwS/IrYXUWxjz3QXG2cUauBCQ6yZxGbTIBUiCtOp
	 1Gll4K8mvoBgiP3VZ1aMHqdQF7SGdS8vtHIVoSPs0MincbSA/USImcwr9iFIs2c56a
	 /zjNRt7RSyonmVzMCbIr6cHOtcW3EI0qzZuavVXBAtn3m7h4GBI5u2G3KGhf8qV7ZB
	 JLSTbC+qy+Rnd5DJ9BWmFYv5zuCgmkIkqg0S61C//cOiKtvhpjg6kNSOf/2YVAdUzY
	 4mUhM3avR4JQA==
Message-ID: <72b500074ebaee3637f855d791cd05ec@kernel.org>
Date: Tue, 01 Dec 2026 10:21:49 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v4 02/32] drm/display: hdmi-cec-helper: add non-drmm API
 variant
In-Reply-To: <20261125-drm-bridge-hotplug-v4-2-822722850492@bootlin.com>
References: <20261125-drm-bridge-hotplug-v4-2-822722850492@bootlin.com>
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

On Wed, 25 Nov 2026 18:50:15 +0100, Luca Ceresoli wrote:
> For bridge hotplug drmm allocations are not suitable because a connector
> may have to be added and removed multiple times in the lifetime of a card.
>=20
> In preparation to support hotpluggable HDMI bridges (and the
> drm_bridge_connector) add a non-drmm variant of the CEC adapter
>=20
> [ ... ]

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime
