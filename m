Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517456;
	b=A33vq8253OZmO6wM/rrH6gDaI8iMSvQBZh7umPKKRWHGxkVv9lpLKB/ZOr4XEPhOC0Pg
	 lmaFCiQTBdZ09rZPSv9MU0CgnYde+6jMm2OVP6TRmHcohvW5ISgsOoUjgfu/4XpBbt7M4
	 zyLobmUpZk7sQvv0OirJIqBnoFAyW/NIukbx6lwlmpc9djGcMX8RDZCTcBCbDCZPLPHtT
	 7/j1Qmz4ZBmIyG83qE1NPjANygE6yHjzjL7nLJgflFmy0AzU2ZicFc+I9IdYUX/FReQjO
	 37u9AhdkMS46YiUpwWSHOxuQi45DUR+pct73xzY/I1N+9KsZeilRCBORlnZInlocyGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517456;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=GV5EuPJabtttNFC6vM3JhqV6ytLB+nEA9TyeMv/LTUI=;
	b=Dy6uvVCYmkSRKoDb8xtYstlwjDM2O3kqS+W1H+uvv0B6+11nyzQRpzqPHuao0WNQnHRu
	 BY5qyrqEGv4D3KEug830kMI96DL6QmxM/xtTulFEynN4ZJsJZJAaCq5uMbjVmrolKmQDi
	 jRbf4k1ypuzc9oqoHksvAq2GK0OUWs6Vyw4wk1/f/5jMkr0I/s5KR+6FmkGez67oAPnGx
	 HMY8t/YzHsweqlYdFFdzdX3BqCTM9k0EkLOLBrhL9tgpLLSfxqLHOsTMlnITI+SWsOYkz
	 W99J4pIVHtNTPwKdAY7qyjhry5E/MF67FFRhrAgVZTnrUmdhdkqtgliLi91aCNuuZrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=RRWkXgJM;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA51F606A323
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 14:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA51F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=RRWkXgJM
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 6650D4E41A02;
	Thu, 17 Dec 2026 14:24:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3A18D604ED;
	Thu, 17 Dec 2026 14:24:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4FAB6103C1195;
	Thu, 17 Dec 2026 15:24:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517452; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=GV5EuPJabtttNFC6vM3JhqV6ytLB+nEA9TyeMv/LTUI=;
	b=RRWkXgJMUg39nctXPxqknPdWtm+OKI4mBpKreTSPAw0200hsX0EA1fsT9FVMktXtIzWRBE
	GlJBtRAhGtgr3BM0AJ5TZ3AsrQBcRcKlMy+qh44QmYoA1HDn3+Fih8hKq6m2YxetP3UkNx
	tG+s3cEmojEzJtUp/XjwzD2OTy3rCvREFe6NtfavOgkIRc33lX9BmbV217fHnD4b/psSkn
	RR3cUPe+9/LP4QPtWp7z2ZNDB9NbqadLs3JPkGdGVhpbSJELfTmVMlogidG/oBbYPrAsTN
	+1vE+5sYQ8y7D6DmFQ9K/V+Vk3LM4JgXzcPupszPXpC+QyaFWTc0xALS9CKC9Q==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 17 Dec 2026 15:21:42 +0100
Subject: [PATCH 23/23] drm/bridge: ti-sn65dsi86: stop using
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
Message-Id: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-23-ef065e26b301@bootlin.com>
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
 drivers/gpu/drm/bridge/ti-sn65dsi86.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/bridge/ti-sn65dsi86.c b/drivers/gpu/drm/bridge/ti-sn65dsi86.c
index 3d11024bbcc1..a90c9a98ab95 100644
--- a/drivers/gpu/drm/bridge/ti-sn65dsi86.c
+++ b/drivers/gpu/drm/bridge/ti-sn65dsi86.c
@@ -156,7 +156,6 @@
  * @host_node:    Remote DSI node.
  * @dsi:          Our MIPI DSI source.
  * @refclk:       Our reference clock.
- * @next_bridge:  The bridge on the eDP side.
  * @enable_gpio:  The GPIO we toggle to enable the bridge.
  * @supplies:     Data for bulk enabling/disabling our regulators.
  * @dp_lanes:     Count of dp_lanes we're using.
@@ -196,7 +195,6 @@ struct ti_sn65dsi86 {
 	struct device_node		*host_node;
 	struct mipi_dsi_device		*dsi;
 	struct clk			*refclk;
-	struct drm_bridge		*next_bridge;
 	struct gpio_desc		*enable_gpio;
 	struct regulator_bulk_data	supplies[SN_REGULATOR_SUPPLY_NUM];
 	int				dp_lanes;
@@ -761,8 +759,8 @@ static int ti_sn_bridge_attach(struct drm_bridge *bridge,
 	 * Attach the next bridge.
 	 * We never want the next bridge to *also* create a connector.
 	 */
-	ret = drm_bridge_attach(encoder, pdata->next_bridge,
-				&pdata->bridge, flags | DRM_BRIDGE_ATTACH_NO_CONNECTOR);
+	ret = drm_bridge_attach(encoder, bridge->next_bridge,
+				bridge, flags | DRM_BRIDGE_ATTACH_NO_CONNECTOR);
 	if (ret < 0)
 		goto err_initted_aux;
 
@@ -1416,10 +1414,11 @@ static int ti_sn_bridge_probe(struct auxiliary_device *adev,
 	const struct i2c_client *client = to_i2c_client(pdata->dev);
 	int ret;
 
-	pdata->next_bridge = devm_drm_of_get_bridge(&adev->dev, np, 1, 0);
-	if (IS_ERR(pdata->next_bridge))
-		return dev_err_probe(&adev->dev, PTR_ERR(pdata->next_bridge),
-				     "failed to create panel bridge\n");
+	struct drm_bridge *next_bridge __free(drm_bridge_put) =
+		of_drm_get_bridge_by_endpoint(np, 1, 0);
+	if (IS_ERR(next_bridge))
+		return dev_err_probe(&adev->dev, PTR_ERR(next_bridge),
+				     "failed to get next bridge\n");
 
 	ti_sn_bridge_parse_lanes(pdata, np);
 
@@ -1427,8 +1426,9 @@ static int ti_sn_bridge_probe(struct auxiliary_device *adev,
 	if (ret)
 		return ret;
 
+	pdata->bridge.next_bridge = drm_bridge_get(next_bridge);
 	pdata->bridge.of_node = np;
-	pdata->bridge.type = pdata->next_bridge->type == DRM_MODE_CONNECTOR_DisplayPort
+	pdata->bridge.type = next_bridge->type == DRM_MODE_CONNECTOR_DisplayPort
 			   ? DRM_MODE_CONNECTOR_DisplayPort : DRM_MODE_CONNECTOR_eDP;
 
 	if (pdata->bridge.type == DRM_MODE_CONNECTOR_DisplayPort) {
@@ -1465,6 +1465,7 @@ static int ti_sn_bridge_probe(struct auxiliary_device *adev,
 
 err_remove_bridge:
 	drm_bridge_remove(&pdata->bridge);
+	drm_bridge_clear_and_put(&pdata->bridge.next_bridge);
 	of_node_put(pdata->host_node);
 	return ret;
 }
@@ -1477,7 +1478,7 @@ static void ti_sn_bridge_remove(struct auxiliary_device *adev)
 		return;
 
 	drm_bridge_remove(&pdata->bridge);
-
+	drm_bridge_clear_and_put(&pdata->bridge.next_bridge);
 	of_node_put(pdata->host_node);
 }
 

-- 
2.56.1

