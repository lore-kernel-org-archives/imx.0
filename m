Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517444;
	b=Fj0Rh/lOldN9OUTqtqUqoOnDbWyeJl3P8uFEohIg1yRMPRT513a/+WKek+K6uz+xKmbr
	 azkxH1pUpW01mv38UlNsC2DGmH8z8o++segkbjVBqPpGoYkTVvMpbuZUw2foOi5s+LLgD
	 Oezyl5fvwXTSn95oWjoo4nDPHwj5gdARkW2vyEOdTpz0ykewnoNllZZPWHHOHWzAwRpwb
	 hSrr7N3pKg9gMkALJTftwtPT+h0he4S8fApcZIyfl+3cS5PR49rWWiEKhP1FzKHHNZVEs
	 gdi/NU4y5PnL8y19ADLA/eB3nTDdEnFgZhh8maSJ/ldKnmraTUdpK4tpC70ek4ljW2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517444;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=5wk3brpZYgZ4Trshrpo4W+wNi/o/MBel81xJGKde1Tw=;
	b=1q22uH5KbvI6KJqV3MeH5VJfj6HpoFG17/lvbmyfbJl7hUH2umZhBX+fYufuwDhtaWOo
	 0aGtHhaumY9DLCVPstpcaO1ffcxBjb3yEIxUz469zymOJSUhgiPetPoA7WV874gMpI3tb
	 13MGOoj9OOkuaBvIsh35WB2V2u1vpfwEPsI/tLU+XERoSWflF0djTkWA1C52ntQN+1zOa
	 fWyamCahrcUpDYg4vqNls2ZTYPBQHqOnT27lHD3OE/VBbSXcys+YdNUunem74lqQuWuH7
	 la7HrqnEjGgxrkR2I7UzqN72yy426KyRVEafEHtA9Ga/e0bWqjZdbvu6ZbXxL315Dxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="Zz+Y/HHH";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6845606A31D
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 14:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6845606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Zz+Y/HHH
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 879D01A1AFB;
	Thu, 17 Dec 2026 14:24:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 536A1604ED;
	Thu, 17 Dec 2026 14:24:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A94A5103C1C62;
	Thu, 17 Dec 2026 15:23:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517439; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=5wk3brpZYgZ4Trshrpo4W+wNi/o/MBel81xJGKde1Tw=;
	b=Zz+Y/HHHKqIxHU81jlbZx8whMAh13ZDorF34OWN6ffp8ZQyj1wRY1raNzKiF7Jp8AoJNnJ
	J2OTYcLOxF5SwJCjDZ/RUr+Qny1PX5K4ZF9Hm5P2pXXpGOSBzARrreRXeMaqfwWEP6iMib
	4z1CXPgEcOnYACNv7hZ6GEUBjYYA2P2B3WRQPoQaYhuSkS+JapQk8RDSnoX4FfZkqr2Tv8
	d7M4iQjI7BkM8N8OrC3Z20Fs+8avNTnUV/u/Ygq/hnmlMRanVXqNd0nqjh7L00BGZsMQHL
	G+F5R1kP11e6YrBRIXMKAH9I5yJ5lAnWlSvxmKCqNdtsUxCq+CvKL/Vn1AZy1w==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 17 Dec 2026 15:21:40 +0100
Subject: [PATCH 21/23] drm/bridge: ti-dlpc3433: stop using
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
Message-Id: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-21-ef065e26b301@bootlin.com>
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
 drivers/gpu/drm/bridge/ti-dlpc3433.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/bridge/ti-dlpc3433.c b/drivers/gpu/drm/bridge/ti-dlpc3433.c
index a0d376b0d646..57fd9b2fc633 100644
--- a/drivers/gpu/drm/bridge/ti-dlpc3433.c
+++ b/drivers/gpu/drm/bridge/ti-dlpc3433.c
@@ -55,7 +55,6 @@ enum input_source {
 struct dlpc {
 	struct device		*dev;
 	struct drm_bridge	bridge;
-	struct drm_bridge	*next_bridge;
 	struct device_node	*host_node;
 	struct mipi_dsi_device	*dsi;
 	struct drm_display_mode	mode;
@@ -244,9 +243,7 @@ static void dlpc_mode_set(struct drm_bridge *bridge,
 static int dlpc_attach(struct drm_bridge *bridge, struct drm_encoder *encoder,
 		       enum drm_bridge_attach_flags flags)
 {
-	struct dlpc *dlpc = bridge_to_dlpc(bridge);
-
-	return drm_bridge_attach(encoder, dlpc->next_bridge, bridge, flags);
+	return drm_bridge_attach(encoder, bridge->next_bridge, bridge, flags);
 }
 
 static const struct drm_bridge_funcs dlpc_bridge_funcs = {
@@ -281,9 +278,9 @@ static int dlpc3433_parse_dt(struct dlpc *dlpc)
 		return dev_err_probe(dev, PTR_ERR(dlpc->vcc_flsh),
 				     "failed to get VCC_FLSH supply\n");
 
-	dlpc->next_bridge = devm_drm_of_get_bridge(dev, dev->of_node, 1, 0);
-	if (IS_ERR(dlpc->next_bridge))
-		return PTR_ERR(dlpc->next_bridge);
+	dlpc->bridge.next_bridge = of_drm_get_bridge_by_endpoint(dev->of_node, 1, 0);
+	if (IS_ERR(dlpc->bridge.next_bridge))
+		return PTR_ERR(dlpc->bridge.next_bridge);
 
 	endpoint = of_graph_get_endpoint_by_regs(dev->of_node, 0, 0);
 	dlpc->dsi_lanes = of_property_count_u32_elems(endpoint, "data-lanes");

-- 
2.56.1

