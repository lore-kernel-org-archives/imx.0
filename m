Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357835;
	b=a5glHZeymGTq8y8TiYPCscqwU6viohXy2U99csb7rI/QZLCEBhlfAhn6r08m4RepEJhf
	 +p4jzxCg9uLrsXhYLF5kfouvrIfnQPuGELLFVrFX3Hq1J3/hTvFePwC4VYFNbHJ3RRFez
	 NHj54Ws5+0pOpn55HVIZF6EJjqvxHsCvBY8fAGQ2uupBvSaTEQLAcm3KcuVORWSrgvgJ4
	 LaH5lqUs0YecCnN3M/eR4jtW2lqPPvRxilwUoWLDxOKdonj1EzEPPV51K7B53/Ts/dXge
	 wlA0DdFxEftVuJlOr6IJeu0aNIJfOhh+/9ViHYK9vZTPUWQqXHuHOeBEqSizkzk6xwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357835;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=bien3ze7dkCqIupimOpTximwyxkJ3aLPwMd83e7RSiA=;
	b=IRwDg+V69/o/r9ds2k81Tp2QiWJ1el2WiLF8aoX3MS+PQstjPTsu+fA6kQFwTmk0AY+6
	 u/S703eWvi1bV35ATbX74BhaTAW8o09wEZcJayENV+0+xSdfYo9hCVfE/BBN06bRW7mwH
	 q8mq60vpL7Z8U2peSXpxx6aF8s3pEnl52NFOj7UqVtMmf3feOtzcPmrB93vPYktVORnj2
	 2ZfBfgmfHGgQact4IIn1ymxXZo0cTU/eRNuajI0N5caP6sBfMgw/bPO0SGgun+VY0KOt6
	 fcD0tB9l3J9pLv1ntgXjfHP985z7YRG+r4XUgFB7MSlxTTJVJ1slRig+gRzLpCH7n7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=g6WkI0Ws;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E4E3606A31D
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 18:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E4E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=g6WkI0Ws
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 4C47B4E41954;
	Tue, 15 Dec 2026 18:03:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1C19D60498;
	Tue, 15 Dec 2026 18:03:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C3771103C1589;
	Tue, 15 Dec 2026 19:03:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797357831; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=bien3ze7dkCqIupimOpTximwyxkJ3aLPwMd83e7RSiA=;
	b=g6WkI0WslRyC2c3ws5xCqyTk63OBtNKqePi+zK3RNDL6HOCo1mC6Rsi4c/9A+K4nbWgKly
	XRxFOaBe8097/LHpe9UpM3qAMIQuuzlBXCkgepj1w4Z0FjtVfdtVPc05T6VDv4EK7uCcxz
	LeV12UnrMqy1vl0/+NWLpPU6sG3En1GwPPiS1Rn+cuTLBDkfzJU/ovfHJn8nXV3aODySK4
	1hyxUhlYtRlWvzIaiRSfiU3azNZ9eZkhBPLkv490Foaz95hNGS1VAW+AdhYO0a1UFtEZrD
	nj5z9wKZMgtBkHeYXQQgdfhS2g028DwvGbDWQfItL5lz4O9zsU56hssfViyJUA==
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 19:03:38 +0100
Message-Id: <DNLI674LV440.1H70PVO8UOBAO@bootlin.com>
Subject: Re: [PATCH v4 20/32] drm/bridge: add drm_bridge_get_next() and
 supporting func
Cc: "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Thomas
 Zimmermann" <tzimmermann@suse.de>, "David Airlie" <airlied@gmail.com>,
 "Simona Vetter" <simona@ffwll.ch>, "Andrzej Hajda"
 <andrzej.hajda@intel.com>, "Neil Armstrong" <neil.armstrong@linaro.org>,
 "Robert Foss" <rfoss@kernel.org>, "Laurent Pinchart"
 <Laurent.pinchart@ideasonboard.com>, "Jonas Karlman" <jonas@kwiboo.se>,
 "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Inki Dae"
 <inki.dae@samsung.com>, "Jagan Teki" <jagan@amarulasolutions.com>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, "Jessica Zhang"
 <jesszhan0024@gmail.com>, "Douglas Anderson" <dianders@chromium.org>,
 "Marek Vasut" <marex@denx.de>, "Stefan Agner" <stefan@agner.ch>, "Frank Li"
 <Frank.Li@nxp.com>, "Sascha Hauer" <s.hauer@pengutronix.de>, "Pengutronix
 Kernel Team" <kernel@pengutronix.de>, "Fabio Estevam" <festevam@gmail.com>,
 "Javier Martinez Canillas" <javierm@redhat.com>, "Dmitry Baryshkov"
 <dmitry.baryshkov@oss.qualcomm.com>, "Hui Pu" <Hui.Pu@gehealthcare.com>,
 "Ian Ray" <ian.ray@gehealthcare.com>, "Thomas Petazzoni"
 <thomas.petazzoni@bootlin.com>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <imx@lists.linux.dev>,
 <linux-arm-kernel@lists.infradead.org>
To: "Maxime Ripard" <mripard@kernel.org>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
X-Mailer: aerc 0.22.0
References: <20261125-drm-bridge-hotplug-v4-0-822722850492@bootlin.com>
 <20261125-drm-bridge-hotplug-v4-20-822722850492@bootlin.com>
 <aw6jSCngU3hWVUsD@houat>
In-Reply-To: <aw6jSCngU3hWVUsD@houat>
X-Last-TLS-Session-Version: TLSv1.3

On Tue Dec 1, 2026 at 11:40 AM CET, Maxime Ripard wrote:

>> +	DRM_BRIDGE_OP_GET_NEXT_BRIDGE =3D BIT(11),
>
> Acked-by: Maxime Ripard <mripard@kernel.org>
>
> Note that it's going to conflict with https://lore.kernel.org/all/2026112=
7-drm-state-readout-v10-23-0259582d45a8@kernel.org/

Ah, I see, your patch is adding a different new op using BIT(11). I'll use
BIT(12) in v2, OK?

Luca
