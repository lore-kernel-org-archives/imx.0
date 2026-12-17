Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517433;
	b=Vf9p7h2eM92hy4EaExrCH12l/QeprU7pUsqKnIXw/L1Ap+yP5UQupjnOJcfBwuuJYvUb
	 u1wRIKIgU39XGzTGnBe2vtNXDMMCN4MZILB01F67AsshSoHj2ZkM2ZChBrEzCatjTM8Xq
	 OFdZWtHy/UwKWHtnVBatdF86xKwjJVJ3BA3l2HJjtbHXIq3pbArsa+sjcMcyi6aaH1Qew
	 Ltza8CuB9XGyzPoW8uHw+a1OYKSKtdjhzSw2E/OUwgjJyoZak8LIHnSRu01jBdelj+BJ7
	 6TUknlAV/JBAsVyCbJD22iPl1DcsuU4aMl1Za4rKMt9h25rUJ7tK6ZfatXthE20aiKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517433;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=1kAY1qMK4T6dgx+rgRQof9XMvo9mpervzNOrl1LbcdA=;
	b=EuLdjaNoPvQLB4/bj+irDwe208WCmEAeHRxtD1xwzzSDQ4oqjj/LwD8nweRwGIBSprF4
	 SCrp0Cm69Qo9uPYZsR2JPoMtQby3fLAlEOI5rTWzX0Y3Z6d5AqdD+djHcsMJy/vyJek5F
	 QraKbeYnSFvDWHeIlDYauLU8aY0e3GK7GRCa2TzsNYgRscdhoj7vs9eh6Fjd4zrPEFvDl
	 1BpAgb9h6sDArtpyjUtdlg1TLca7G6Ga+FfHI9/g73m+hg4m8p34cTg+LmI3vcvZqr6XG
	 cLOQkxdqkBT4hs5IcqTrM9/+jRKZVtec5OU9fD8gSbsSKWdHZMRluvHSvvuQCKmR8/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=V6CBquhA;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E9F7606A31D
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 14:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E9F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=V6CBquhA
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 367DF4E41A00;
	Thu, 17 Dec 2026 14:23:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0A134604ED;
	Thu, 17 Dec 2026 14:23:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BA89D103C1EC7;
	Thu, 17 Dec 2026 15:23:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517428; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=1kAY1qMK4T6dgx+rgRQof9XMvo9mpervzNOrl1LbcdA=;
	b=V6CBquhAWw0kJX4ID/UYlyiBrGhHoASlWf3TuYi8+Up32Boufa/3ENP8/RkVpx8weeZGkW
	RkACWax4ASnSgQgjz7ehUh49yRiIICPRbAP8ZF7VCTNaNtxIZsKKDh4Vu8lvTTTjjTZF58
	GIFyc3Ppua+UsP281o/pnprko/+5n5W+nhAbU1KQzgCbkIvZuY8sUo9aitfPapphvSTuMh
	olOut/St+pDMTvtCe2fiPVHLlhayOErOpBZmqBdqTy1+lP60dXtw1VEKRQnNlxC6XAqgXy
	u/TEUI3Os2gNPSagpVWTTY+IbVLDgdxmy7IbJsRWtHMGC+tUZ0Sf3bpZv04/GQ==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 17 Dec 2026 15:21:38 +0100
Subject: [PATCH 19/23] drm/bridge: tc358764: stop using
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
Message-Id: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-19-ef065e26b301@bootlin.com>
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
 drivers/gpu/drm/bridge/tc358764.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/bridge/tc358764.c b/drivers/gpu/drm/bridge/tc358764.c
index 049215e65988..ac577472754a 100644
--- a/drivers/gpu/drm/bridge/tc358764.c
+++ b/drivers/gpu/drm/bridge/tc358764.c
@@ -148,7 +148,6 @@ static const char * const tc358764_supplies[] = {
 struct tc358764 {
 	struct device *dev;
 	struct drm_bridge bridge;
-	struct drm_bridge *next_bridge;
 	struct regulator_bulk_data supplies[ARRAY_SIZE(tc358764_supplies)];
 	struct gpio_desc *gpio_reset;
 	int error;
@@ -299,9 +298,7 @@ static int tc358764_attach(struct drm_bridge *bridge,
 			   struct drm_encoder *encoder,
 			   enum drm_bridge_attach_flags flags)
 {
-	struct tc358764 *ctx = bridge_to_tc358764(bridge);
-
-	return drm_bridge_attach(encoder, ctx->next_bridge, bridge, flags);
+	return drm_bridge_attach(encoder, bridge->next_bridge, bridge, flags);
 }
 
 static const struct drm_bridge_funcs tc358764_bridge_funcs = {
@@ -323,9 +320,9 @@ static int tc358764_parse_dt(struct tc358764 *ctx)
 		return PTR_ERR(ctx->gpio_reset);
 	}
 
-	ctx->next_bridge = devm_drm_of_get_bridge(dev, dev->of_node, 1, 0);
-	if (IS_ERR(ctx->next_bridge))
-		return PTR_ERR(ctx->next_bridge);
+	ctx->bridge.next_bridge = of_drm_get_bridge_by_endpoint(dev->of_node, 1, 0);
+	if (IS_ERR(ctx->bridge.next_bridge))
+		return PTR_ERR(ctx->bridge.next_bridge);
 
 	return 0;
 }

-- 
2.56.1

