Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517334;
	b=AKDaYNWbARYpZtU3E5Xvq/s83FG0T4DOmiDUjMDNMOIBTgYL+/e9yIamu5MDm6e89gf3
	 cOHhsXGrApHXe51D0ilUOldc44ZvK6uQqqNap8mKHQKfUhwtvL77y4PeO1Tr/iDJ0FdzY
	 62JQ6z6U6C3hclZOgL2QaMyIsIZ9NHAfIXsySWnL7R9VDZUHDPoCjauuESsG2qL5KgQvZ
	 R4aXbRT8H+YL+H/yaZIPAdSFzBtXhZcBI1g4g68pdPCqmrdZqqFrRch+GaTOBiyKnX/Sw
	 l40ZSAg/77FVjqCRsArRYrOOcLdMtW/dvE/VYfd6wpEWOgHK/UMMMpOYXjso5zpZjog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517334;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=pZ5UBZ3AOS1KmgrS3gI7jcIUsFo1daTmQ+eoAARl6Ok=;
	b=hPoCnayjsBJbyFpdc13+unGfSzXgwIVtWp+tDtI4Rb0CQcM5pMq5AbUhe8LkCOl2nwrC
	 c3yn+jSjJTO6Bfrslrl108dI5FfDDAZUlShVMkIgriBwtYWK9T81xac63RpD9IZ0i9W9Z
	 W6AvoFBQxJh0AvA6YbUGIFZw3O3oNZKPHrWaVoI5nweIJGrmYK6wQp9zp20NBElGcm/YW
	 EN7ZBLeIvBIrV5HIIe9sGKerAt8SKYIWiWMhb3WYnYxljvVF+rdvJTJTRwYZ6PqMyIJpP
	 1JkVnEbufsJOuBG405jKj0m1jMeikK1aPukMu0gl0Ts6bV3tjbQ82I3GtO20i+PRxiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Vm9afkQv;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE4A606A31D
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 14:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BE4A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Vm9afkQv
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id BD4621A1AFA;
	Thu, 17 Dec 2026 14:22:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 87100604ED;
	Thu, 17 Dec 2026 14:22:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C20AD103C110D;
	Thu, 17 Dec 2026 15:22:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517326; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=pZ5UBZ3AOS1KmgrS3gI7jcIUsFo1daTmQ+eoAARl6Ok=;
	b=Vm9afkQvv19O7u2xsvT4cKUOicM4HmpVBpJPqYYTOkhu6FcLkr5PwX8aj4N+urDcSIPqkW
	jQolZfxjuxR0+3YiN5L2xvXRBYTnCV7AVfDRQu728SpeLVLagLsXPMDFMe6Aiu2akfnd/4
	WhkBa0Y+gq9yrYeTYtUpcTIqQE974iPl/8Dq/Slush2Ax5RMUMcSs3WjigFT1ckHPRxJ0G
	ijrTN4sntY9CPVkrbz+o2kdVQ19UDoc8nhmDgj7dr/su6ezpu/blmsmiD/J1ma/qT5bsQt
	nJrINWjqvvVD2NGJnI8GvERltXHS4e6u/riZ8qsDomIo/s/0DgE1gfI63hWFWg==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 17 Dec 2026 15:21:22 +0100
Subject: [PATCH 03/23] drm/bridge: aux-bridge: stop using
 devm_drm_of_get_bridge(), handle bridge refcounting
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-3-ef065e26b301@bootlin.com>
References: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-0-ef065e26b301@bootlin.com>
In-Reply-To: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-0-ef065e26b301@bootlin.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>, 
 Jagan Teki <jagan@amarulasolutions.com>, Liu Ying <victor.liu@nxp.com>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Manikandan Muralidharan <manikandan.m@microchip.com>, 
 Dharma Balasubiramani <dharma.b@microchip.com>, 
 Hari Prasath Gujulan Elango <hari.prasathge@microchip.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Douglas Anderson <dianders@chromium.org>
Cc: Hui Pu <Hui.Pu@gehealthcare.com>, Ian Ray <ian.ray@gehealthcare.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

devm_drm_of_get_bridge() is deprecated and does not get a reference to the
returned bridge. Switch to of_drm_get_bridge_by_endpoint() and ensure the
returned bridge is put by using bridge.next_bridge.

Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
---
 drivers/gpu/drm/bridge/aux-bridge.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/bridge/aux-bridge.c b/drivers/gpu/drm/bridge/aux-bridge.c
index 90f76bb529cc..92bcdf3a5b6b 100644
--- a/drivers/gpu/drm/bridge/aux-bridge.c
+++ b/drivers/gpu/drm/bridge/aux-bridge.c
@@ -86,7 +86,6 @@ EXPORT_SYMBOL_GPL(drm_aux_bridge_register);
 
 struct drm_aux_bridge_data {
 	struct drm_bridge bridge;
-	struct drm_bridge *next_bridge;
 	struct device *dev;
 };
 
@@ -101,7 +100,7 @@ static int drm_aux_bridge_attach(struct drm_bridge *bridge,
 
 	data = container_of(bridge, struct drm_aux_bridge_data, bridge);
 
-	return drm_bridge_attach(encoder, data->next_bridge, bridge,
+	return drm_bridge_attach(encoder, data->bridge.next_bridge, bridge,
 				 DRM_BRIDGE_ATTACH_NO_CONNECTOR);
 }
 
@@ -123,10 +122,10 @@ static int drm_aux_bridge_probe(struct auxiliary_device *auxdev,
 		return PTR_ERR(data);
 
 	data->dev = &auxdev->dev;
-	data->next_bridge = devm_drm_of_get_bridge(&auxdev->dev, auxdev->dev.of_node, 0, 0);
-	if (IS_ERR(data->next_bridge))
-		return dev_err_probe(&auxdev->dev, PTR_ERR(data->next_bridge),
-				     "failed to acquire drm_bridge\n");
+	data->bridge.next_bridge = of_drm_get_bridge_by_endpoint(auxdev->dev.of_node, 0, 0);
+	if (IS_ERR(data->bridge.next_bridge))
+		return dev_err_probe(&auxdev->dev, PTR_ERR(data->bridge.next_bridge),
+				     "failed to acquire next bridge\n");
 
 	data->bridge.of_node = data->dev->of_node;
 

-- 
2.56.1

