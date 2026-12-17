Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517400;
	b=VEH3mwq/k/Aq1KMkfYTbIdaLWA5iAo66N96o9oJKIR6CQxr/h/KjzkZLtOV+qbP8Nd0z
	 2whxdlLABl7oMCafGGtpxXXJ9fMu7qHJ7irtSzNe0aphNAJ9Zy2Zjm12stL0rNbfb6tB0
	 VwGn72aE8f6dPHp6Guq9dixHzS+G0LQEVhRXUA8tE5cZBc6cvw1IJP2/n7XSCnXvSEHzR
	 vClxEqhS3j20Y+maqjXvhehO5On4d4QkdMiLpcMuwDZbWDm1Tg8u7Tm3rrsq4fWYnX3uv
	 NW81dp1OQkzD3U3a9Ujnfq3FdEfdeE8H8Tn99yjuCxkVVxLkn529P48jAzBF28myv8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517400;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=t67ueyKOErUjGLVGgTtCkNiNop3sHcXkqKWk/MNbDe4=;
	b=roYbjLRy3Vj+pkjfxlL9FFNvHVTg9LpAsAhq8IMXy3mjACYyfjuXIaaQNvd+HL7mCzkx
	 wMLYPfI3r2W1XLzVzVIO3Qi2IEjfCN/jUw+kJPeFDjS/86lOPa+oBVxgzPBF2J9rmdyaw
	 jYwKjg57LdlBt2YTqDdHhD/POtGV59HCOmQZeYa4c5dtqzIicZefezeIrmFJaaV/W1Ilv
	 Osh75bDU7HN9Sey2gymCrSG66sOZ0z4OnO9YB1GwhQOp0cpmiYtQwqvrbAVJChujYsTpb
	 ENMDlaj12DjF2nJDyKeGqTHY02Bd1auf8SggArYsMWyG5jzENggg2OswvLDaobcfwuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dGX6NYmj;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E63606A323
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 14:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0E63606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dGX6NYmj
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 53A5A4E41A00;
	Thu, 17 Dec 2026 14:23:18 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 26706604ED;
	Thu, 17 Dec 2026 14:23:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 384B8103C1249;
	Thu, 17 Dec 2026 15:23:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517392; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=t67ueyKOErUjGLVGgTtCkNiNop3sHcXkqKWk/MNbDe4=;
	b=dGX6NYmj09u/w0XhRR6hNAHcou6a0vzXka8Acqg1SWrI97r0d01kmNnoXJPEbkghveA1wG
	0Sw00iXLw0WJFbt1eYJaqmDCsjA3qgTqinkuLRp80T4ZM93Q2krIgWFu5Sf7jz75dHIMBa
	oqmo7/3Zy8zCi58x8CeeoSOIiUy3Z9IL0WnreOOec+xPgOtodvaxon69D07DtyJCOGzdzi
	Nowimw15M4ovcnSOLkx4PcrdkEMK2cT5oRhkdm/vZsmuAGr5zX6FIyBE4ZYXP1Yi7roPA/
	rnjcSI28rRVAJ4KXOIAe6mcTml/+drTR09+p9AaefWKmxKfLH5fXRSQbF2W71g==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 17 Dec 2026 15:21:33 +0100
Subject: [PATCH 14/23] drm/bridge: parade-ps8622: stop using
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
Message-Id: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-14-ef065e26b301@bootlin.com>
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
 drivers/gpu/drm/bridge/parade-ps8622.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/bridge/parade-ps8622.c b/drivers/gpu/drm/bridge/parade-ps8622.c
index 3a2ec482037d..68ac1e112b7a 100644
--- a/drivers/gpu/drm/bridge/parade-ps8622.c
+++ b/drivers/gpu/drm/bridge/parade-ps8622.c
@@ -42,7 +42,6 @@
 struct ps8622_bridge {
 	struct i2c_client *client;
 	struct drm_bridge bridge;
-	struct drm_bridge *panel_bridge;
 	struct regulator *v12;
 	struct backlight_device *bl;
 
@@ -426,7 +425,7 @@ static int ps8622_attach(struct drm_bridge *bridge,
 {
 	struct ps8622_bridge *ps8622 = bridge_to_ps8622(bridge);
 
-	return drm_bridge_attach(ps8622->bridge.encoder, ps8622->panel_bridge,
+	return drm_bridge_attach(ps8622->bridge.encoder, bridge->next_bridge,
 				 &ps8622->bridge, flags);
 }
 
@@ -452,7 +451,7 @@ static int ps8622_probe(struct i2c_client *client)
 	const struct i2c_device_id *id = i2c_client_get_device_id(client);
 	struct device *dev = &client->dev;
 	struct ps8622_bridge *ps8622;
-	struct drm_bridge *panel_bridge;
+	struct drm_bridge *next_bridge;
 	int ret;
 
 	ps8622 = devm_drm_bridge_alloc(dev, struct ps8622_bridge, bridge,
@@ -460,11 +459,11 @@ static int ps8622_probe(struct i2c_client *client)
 	if (IS_ERR(ps8622))
 		return PTR_ERR(ps8622);
 
-	panel_bridge = devm_drm_of_get_bridge(dev, dev->of_node, 0, 0);
-	if (IS_ERR(panel_bridge))
-		return PTR_ERR(panel_bridge);
+	next_bridge = of_drm_get_bridge_by_endpoint(dev->of_node, 0, 0);
+	if (IS_ERR(next_bridge))
+		return PTR_ERR(next_bridge);
 
-	ps8622->panel_bridge = panel_bridge;
+	ps8622->bridge.next_bridge = next_bridge;
 	ps8622->client = client;
 
 	ps8622->v12 = devm_regulator_get(dev, "vdd12");

-- 
2.56.1

