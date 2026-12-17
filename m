Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517450;
	b=RfBBD7DVIs20GOIU53uJzBG/+u4OUW33/BMJ+2S701PI1rcEgmnqy+geYLIhLFX45eyp
	 dswco1v/iqQL0/jaFlPmEeGeZLYdxjUkXt1a+rp644jrnJdKqPhKvraui6V76U5KHscId
	 8NOWIp1Pjf+XMMk+dJqqEg0/5aHTLNyZM1UkHOnK9kajquoKQ2rBSQ4JmOAuf+cMCC4Gg
	 5wdCBAJOELPh2HbIfa0JfDDHPs3GrGd4gsVMXyR8BfoeDgqlmjAXAskDSxullW6uS1LN3
	 THJzHZBFsLC6Op86k5Q03F+Yq54b4r4A/vTALvNFAZSNKVKnVemp8Wjp5e0pfPskZWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517450;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=K4T6uzvD5PqCQngklZrg5KSSwSMtF+r8bApautUWtm0=;
	b=eMFzLARcGVNQZwrAIquY/6NhUjqzSEIH6vLIJv5BbBF8iMX+ltcl7eyunqq/ttodPGRo
	 wgfcOuudWm5VZ/ZtkPKnY8+x4JbaTxiiwRsP2YAddDC/Y5kP3Fwcsu2SFgo/4V3Qlt9nI
	 7isXTlNoO0hKFTw92J7w+JvTt2rmFtsqhl5bcNs9qjnNGBqZyneP3J9OzrItpDlE/TR4U
	 pSLl9dsZlmHPThvBJC+2cqqan0BQrGm8g3Z39Eg1Fdsd9c61Kf0Ul+o7JLAHmngpZmoxx
	 8keMjyuWYlSfi6ijsA1wjm1qCCUB6YqEbTqJJ3bXQ04ArKNvB4Po3RpIvTdf1MPXrpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=rk1xCH86;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B732606A31D
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 14:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B732606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=rk1xCH86
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id B07A21A1AFA;
	Thu, 17 Dec 2026 14:24:08 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7A87D604ED;
	Thu, 17 Dec 2026 14:24:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1245C103C110D;
	Thu, 17 Dec 2026 15:23:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517445; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=K4T6uzvD5PqCQngklZrg5KSSwSMtF+r8bApautUWtm0=;
	b=rk1xCH86Jdd+VgvEioUYqE8rJLAxZNVhSPz179UF+IUN0bcBAQD2nNaFCz4GfbgiJHxTb+
	b9TzbW7b6EYD+ev1ooUEK+B66uWtwWkN8jv094l8t98v45TtvI5ihaiBOS+1kjB3Rrp4/5
	TQdWZd5UMiRwNAB90f83KKa/yi3MUD3RoT6ZQrH1Qq/ge8QMlisDVRjHv3pvCl/Wzshwrv
	fGHQbgKUZEHyZhaa6dMTn1/Bc1HYmmbC7yTfoyBMlh3EJK/qVIcildo8xYj6v9n6ounWSo
	WOm3wAIz0lGGj7WPqshwVbfp8c+f34aA4eF/k3xAo8V+btUNhpQVvNIN5V1q2g==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 17 Dec 2026 15:21:41 +0100
Subject: [PATCH 22/23] drm/bridge: ti-sn65dsi83: stop using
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
Message-Id: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-22-ef065e26b301@bootlin.com>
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
 drivers/gpu/drm/bridge/ti-sn65dsi83.c | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/bridge/ti-sn65dsi83.c b/drivers/gpu/drm/bridge/ti-sn65dsi83.c
index 77ef1613c5f5..fd2147204b78 100644
--- a/drivers/gpu/drm/bridge/ti-sn65dsi83.c
+++ b/drivers/gpu/drm/bridge/ti-sn65dsi83.c
@@ -160,7 +160,6 @@ struct sn65dsi83 {
 	struct device			*dev;
 	struct regmap			*regmap;
 	struct mipi_dsi_device		*dsi;
-	struct drm_bridge		*panel_bridge;
 	struct gpio_desc		*enable_gpio;
 	struct regulator		*vcc;
 	bool				lvds_dual_link;
@@ -299,10 +298,7 @@ static int sn65dsi83_attach(struct drm_bridge *bridge,
 			    struct drm_encoder *encoder,
 			    enum drm_bridge_attach_flags flags)
 {
-	struct sn65dsi83 *ctx = bridge_to_sn65dsi83(bridge);
-
-	return drm_bridge_attach(encoder, ctx->panel_bridge,
-				 &ctx->bridge, flags);
+	return drm_bridge_attach(encoder, bridge->next_bridge, bridge, flags);
 }
 
 static void sn65dsi83_detach(struct drm_bridge *bridge)
@@ -877,7 +873,7 @@ static int sn65dsi83_parse_lvds_endpoint(struct sn65dsi83 *ctx, int channel)
 
 static int sn65dsi83_parse_dt(struct sn65dsi83 *ctx, enum sn65dsi83_model model)
 {
-	struct drm_bridge *panel_bridge;
+	struct drm_bridge *next_bridge;
 	struct device *dev = ctx->dev;
 	u32 output_port = 2;
 	int ret;
@@ -922,11 +918,11 @@ static int sn65dsi83_parse_dt(struct sn65dsi83 *ctx, enum sn65dsi83_model model)
 		of_node_put(port3);
 	}
 
-	panel_bridge = devm_drm_of_get_bridge(dev, dev->of_node, output_port, 0);
-	if (IS_ERR(panel_bridge))
-		return dev_err_probe(dev, PTR_ERR(panel_bridge), "Failed to get panel bridge\n");
+	next_bridge = of_drm_get_bridge_by_endpoint(dev->of_node, output_port, 0);
+	if (IS_ERR(next_bridge))
+		return dev_err_probe(dev, PTR_ERR(next_bridge), "Failed to get next bridge\n");
 
-	ctx->panel_bridge = panel_bridge;
+	ctx->bridge.next_bridge = next_bridge;
 
 	ctx->vcc = devm_regulator_get(dev, "vcc");
 	if (IS_ERR(ctx->vcc))

-- 
2.56.1

