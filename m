Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517438;
	b=JB3s2coft6vvHekiI9gQn4AqTM+Mi27eClH1IOVB9dUOVUNkv3Dlq7PExhOprIsTJkR5
	 fCharckoHlJBjJCW7nGVOHQh/62T3UsVTgbp8i4O6QqWyoEpFLj5mF1jgmM/MIdumgMzu
	 juBR8i2FmpTLH7qClFHO57VC/FRQurt3aKwp19ob1Q0Obt/LxiCv9Gw20J7FjYZwZUo2Q
	 6uE16gGBqsCyiZVitUVYHit3tq+vGxd/FUpNjr/94J58vbuBPg366FVn/3t+UJ9nBHEyS
	 7yHz92U1ZsCxhPra5sKQCAyerZw/ELbbN1nxPCQmU65fSIRKG73f3sAeTiA36i3WZAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517438;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=KyGeoSJwH0ZqjuQnd/DRGx3UHg6T2TVH6/rvla5x1AE=;
	b=AenjzTqz01lqd6YWxmdO7sAwMExErGNH9YYb9O6xCf9f+BF1zbOOqwz1x7wt66KYR77W
	 6wJTykPJY6iUXY2P0vclgWJsBxmbyQODkhOTDwmZ3HWoxpBv15zI+kp2Algpt01DqIfr0
	 DzJ5iqYl9gZte42mEceGfoDTGV9oki+qbje4b1etWtFShcDLSLTkFbaHbe3XatGb6zTYL
	 isypYJUkZXkdTjWgZ15ElcGT48cuo1Rq8CD0I7O+nDHYSVU+6wegU7PQYFm3P5ING+KPI
	 5381ly7bKodx9cMB79D4Mk8JuU1euhwTT041IJdSwpmqJae/fRT2Vp9s650cstqxspA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=WgeQwCJr;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A82606A329
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 14:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8A82606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=WgeQwCJr
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 9A7404E419FE;
	Thu, 17 Dec 2026 14:23:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 67FAF604ED;
	Thu, 17 Dec 2026 14:23:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3E156103C110D;
	Thu, 17 Dec 2026 15:23:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517434; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=KyGeoSJwH0ZqjuQnd/DRGx3UHg6T2TVH6/rvla5x1AE=;
	b=WgeQwCJrwxq5YupitkGBWopjSY6TLZI46V12m4ymGGLpED52dds3V1xMTmCqZhMMuzORYV
	uUpmXqVtf04ArjPZ1/2TTDDfR+2yqjqgIsMCePIiWSfspwq6cbs65NO7eJIBsdQDxYnYIR
	O63XggBxzi0CR/q5eVN/lMWSXUdEnadPBqMKDguCg6YG+zWCcB1Dv+UAJcHgtHXYhI02pK
	/ZkM2iOksm7+NFduFE1f5fGgH/du8PPXBYiemQUcFz02iVivSer9LXbqstsxS4VoxdSkUM
	orUT+I0Z9KMzje4vPZaM1h9CKMbtJeemXRr9WyBY/qXbKglGTzOzNZ5dC5SwSA==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 17 Dec 2026 15:21:39 +0100
Subject: [PATCH 20/23] drm/bridge: tc358775: stop using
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
Message-Id: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-20-ef065e26b301@bootlin.com>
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

This allows to remove the @panel_bridge field, whose name is obsolete
because the panel bridge abstraction is now gone.

Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
---
 drivers/gpu/drm/bridge/tc358775.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/bridge/tc358775.c b/drivers/gpu/drm/bridge/tc358775.c
index 203dc738ecef..dd6cec604af0 100644
--- a/drivers/gpu/drm/bridge/tc358775.c
+++ b/drivers/gpu/drm/bridge/tc358775.c
@@ -265,7 +265,6 @@ struct tc_data {
 	struct device		*dev;
 
 	struct drm_bridge	bridge;
-	struct drm_bridge	*panel_bridge;
 
 	struct device_node *host_node;
 	struct mipi_dsi_device *dsi;
@@ -587,8 +586,8 @@ static int tc_bridge_attach(struct drm_bridge *bridge,
 {
 	struct tc_data *tc = bridge_to_tc(bridge);
 
-	/* Attach the panel-bridge to the dsi bridge */
-	return drm_bridge_attach(encoder, tc->panel_bridge,
+	/* Attach the next bridge to the dsi bridge */
+	return drm_bridge_attach(encoder, bridge->next_bridge,
 				 &tc->bridge, flags);
 }
 
@@ -668,10 +667,10 @@ static int tc_probe(struct i2c_client *client)
 	tc->i2c = client;
 	tc->type = (enum tc3587x5_type)(unsigned long)of_device_get_match_data(dev);
 
-	tc->panel_bridge = devm_drm_of_get_bridge(dev, dev->of_node,
-						  TC358775_LVDS_OUT0, 0);
-	if (IS_ERR(tc->panel_bridge))
-		return PTR_ERR(tc->panel_bridge);
+	tc->bridge.next_bridge = of_drm_get_bridge_by_endpoint(dev->of_node,
+							       TC358775_LVDS_OUT0, 0);
+	if (IS_ERR(tc->bridge.next_bridge))
+		return PTR_ERR(tc->bridge.next_bridge);
 
 	ret = tc358775_parse_dt(dev->of_node, tc);
 	if (ret)

-- 
2.56.1

