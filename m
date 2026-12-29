Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561098;
	b=u7sT/GgvRxvaHcaH01vrss84NX5v1NpIqsdhQkmQDCCOcAersak4CNU2c8UAgAFssN72
	 ADWvudkwI53BgvtIUhOYIendUOjP34E0lw9JOjOFdG06B0h0dt2uBoiIFulFL/7hGLKvd
	 vL/6YnZWOPsHKMDtlhm12v5z/AvKnznq8r49CWqWBtNb6JddubcBimI2JRF/cpMV9tcp5
	 WabVI1aWamnejL290dLb6Li2/zC6ISIV9nXa/15WRekzll6Xszpk4YMUxzEJXLjzOnZ2u
	 geFgwC2wlsY0iQbSEtTMW2Nuc+whfE/31aknECBPKK80IRRd8vyx7ulst1vBbWq2Nzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0/1mCv4Cw1pzUwqmpHyjtJw195I3gHjyz1BimZGjrBM=;
	b=hQ3fHM70Ry2CQKU91yzyZ0b484+8LJrYx/uYhjFOhiIlsjprnQFxTOdxsFqo6aLqEtDd
	 t89oLomNtiaWREkxTpwR+lgF6xWO6uuaIlq2Xr150ltW5J8kp1Yg+mvryiY+WAYtxrx8j
	 /qA3yaGMv15sVTOMjB3crRE2mjiJSVNiYOjSt012jXJJN07hkif6k01+aHIW5y2EK87fH
	 /E1IvfEK27Q18/IEK8wxAPXRfiRjTAIlpv38nZy2rUOTkd5qGZcg9zCuUNKENE9fUa68o
	 lK7hDGTpdnT2mi8urE1zHq+9e5FlB7tpG7ckCsigpArVeFz/Wv3oRYYkIoWyrI93MKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=ngCg+cX5;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09E97606A68E
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 16:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09E97606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=ngCg+cX5
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eff4679153so5441014f8f.2
        for <imx@lists.linux.dev>; Tue, 29 Dec 2026 08:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798561096; x=1799165896; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0/1mCv4Cw1pzUwqmpHyjtJw195I3gHjyz1BimZGjrBM=;
        b=ngCg+cX5OIwVQC401yM2FvXp/OHk/tYMlaO3oClVXl0c1D3awGEV+6DK/oSL7J+trv
         FDxWy5gpxqO/GdFlEPT2BdKc1G4ZTBpqZUEy7iWP9lMSdjHWp9i//hYk8WckPo8N+XH2
         q61k5yrn0tcAHcLt+PlBBaNjB35ieL1hy4htU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561096; x=1799165896;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0/1mCv4Cw1pzUwqmpHyjtJw195I3gHjyz1BimZGjrBM=;
        b=NQRWiEGt2zuw3gHdHm5RtjnU7UehbPN5XjOux9xT7TSzBrJUaVdPA4pRQrar5DQmzQ
         CI7VuigLMxCPjBSuvO8kFXu64Kw3XQvSIKo3R4XDMJYTIQ1n4xCy3J5AH9xcKQ/1vrKE
         zj3sq72aEzNywMKdovNHI/eSxpVY3I0m0kE4XJBQbvHv1JYQ4BlvLuQs1+uHlY39ILNu
         TZXNBPcCVVw889PiNn0Z1HpJMzjnw464voCzD/abg8JSHG8WOc7uE0eLlcUz1tWUVj55
         KZUaiXmZ0CGvc5UXETRbCAGmvExFdZCqLAT+fgf8Ch4QaxC9iYqnvYmQvWId2BFlDFfw
         6qrg==
X-Forwarded-Encrypted: i=1; AL+hErFporF1ktB3I7gBF04bvUoXkUJKnxPaa4R349m1q9V9PAZzR5N2hK93J6mJkVovzsT9Ri8=@lists.linux.dev
X-Gm-Message-State: AB4q+uH+H6ypNbC8++2ufinkDoLoteY8M5Frw2dC71Brv/+iRpnG2BZv
	NhL8Evd9kAbmkI7+UHlzBSuE3fh5E/D1BA+Xq+ge3uovFlMtpOo7JCY9zp0TJVbqINY=
X-Gm-Gg: AZFdTZciJgXlFv85eq8y9+sukVSOmDs/h1hXFl9J6BuobXC9ims0hXbxU4celeTdxv2
	zHYdZWQv5DqcE2DFzYwdIjYD5t7qFSTyeoK3PUwzriyoUtIAHf98+8XhcyYMDKqVc+7Ht/73VN2
	VN7v85m0odBjUVbE0mQpTgLbWYfMeTSQpOq62a28YnNe5+M2GbVnBhRr1gmBCMUXJsGyJ7hB2Er
	Al0JcKHBE+XEYjiqi6RmrNkFcNUlrZy9laRnOWJ2M9NvHfE48UxOYOSKOtDkLqlaWtAY+lR6Bv0
	2jeV3OX6LxVzy4HqilycSVhRjEzSYYRRCdO8RoIKAIX2zy7wCpwd4Zyh9xPz/JsiiqUxI7uM16c
	4Ut8arlhnyjF3qFbckFZFUnAlMWLn0K5s2RIrHYEs6mjzJ7z1PD+0cKS9OGBWgu5jaDGsqTyCwz
	9QZXujNwN9Ntbj1BMU71lXaqALQLtvkm6wU+Bvd96vRdeK1yRr6kOnIqyCsAyP3u4ZLI0mbaO/H
	gToTQE+0OZ/rxyS4HLC2kdxrQ0BOBuscQHIblsO1acit73/n8SXRcT+0gBBIqhy1B0k2MkKUEVu
	pKhLS1ifOXFYD7EhWgdjtC2X8/K2U+nWh+XQAklw24X8h4xVRTZM0D6Im3yjRIRYSWWJsjOKtvc
	icpw071CJO6Pu5xTusI+TfZGNWX8vIWmUpTLJbJCwfsGChL/seaWTpTLPTX1o2IUkHBppKqGPZo
	KTVAVG7PgYG1yxK9neJvY45Ilj3QALKP0gxnwmUJwwr8zqRw==
X-Received: by 2002:a05:600c:1d01:b0:4bc:39de:955 with SMTP id 5b1f17b1804b1-4bdcf8d6685mr391971865e9.23.1798561096410;
        Tue, 29 Dec 2026 08:18:16 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm651180005e9.1.2026.12.29.08.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:18:16 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	=?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
	simon.holesch@bshg.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	David Airlie <airlied@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Marek Vasut <marex@denx.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Simona Vetter <simona@ffwll.ch>,
	Stefan Agner <stefan@agner.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v4 2/6] drm/mxsfb: Use the bridge connector
Date: Tue, 29 Dec 2026 17:17:58 +0100
Message-ID: <20261229161806.384921-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229161806.384921-1-dario.binacchi@amarulasolutions.com>
References: <20261229161806.384921-1-dario.binacchi@amarulasolutions.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The state readout of a connector is implemented by the bridge
connector helper. Use it, as the LCDIF driver already does, in place
of the connector each bridge creates on its own.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>


---
From reading the code, all the bridges connected to this driver in the
in-tree DTs handle DRM_BRIDGE_ATTACH_NO_CONNECTOR. Only samsung-dsim
with a panel was tested.

Changes in v4:
- Update the note on the bridges used with this driver

 drivers/gpu/drm/mxsfb/Kconfig     |  2 ++
 drivers/gpu/drm/mxsfb/mxsfb_drv.c | 20 ++++++++++----------
 2 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/mxsfb/Kconfig b/drivers/gpu/drm/mxsfb/Kconfig
index 31db7a824a93..78e983b71ec0 100644
--- a/drivers/gpu/drm/mxsfb/Kconfig
+++ b/drivers/gpu/drm/mxsfb/Kconfig
@@ -15,6 +15,8 @@ config DRM_MXSFB
 	select DRM_GEM_DMA_HELPER
 	select DRM_PANEL
 	select DRM_PANEL_BRIDGE
+	select DRM_DISPLAY_HELPER
+	select DRM_BRIDGE_CONNECTOR
 	help
 	  Choose this option if you have an LCDIF or eLCDIF LCD controller.
 	  Those devices are found in various i.MX SoC (including i.MX23,
diff --git a/drivers/gpu/drm/mxsfb/mxsfb_drv.c b/drivers/gpu/drm/mxsfb/mxsfb_drv.c
index 30eefcc5cfdd..43d5590b1829 100644
--- a/drivers/gpu/drm/mxsfb/mxsfb_drv.c
+++ b/drivers/gpu/drm/mxsfb/mxsfb_drv.c
@@ -23,6 +23,7 @@
 #include <drm/clients/drm_client_setup.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_bridge.h>
+#include <drm/drm_bridge_connector.h>
 #include <drm/drm_connector.h>
 #include <drm/drm_drv.h>
 #include <drm/drm_fbdev_dma.h>
@@ -118,7 +119,7 @@ static const struct drm_mode_config_helper_funcs mxsfb_mode_config_helpers = {
 static int mxsfb_attach_bridge(struct mxsfb_drm_private *mxsfb)
 {
 	struct drm_device *drm = mxsfb->drm;
-	struct drm_connector_list_iter iter;
+	struct drm_connector *connector;
 	struct drm_panel *panel;
 	struct drm_bridge *bridge;
 	int ret;
@@ -138,19 +139,18 @@ static int mxsfb_attach_bridge(struct mxsfb_drm_private *mxsfb)
 	if (!bridge)
 		return -ENODEV;
 
-	ret = drm_bridge_attach(&mxsfb->encoder, bridge, NULL, 0);
+	ret = drm_bridge_attach(&mxsfb->encoder, bridge, NULL,
+				DRM_BRIDGE_ATTACH_NO_CONNECTOR);
 	if (ret)
 		return dev_err_probe(drm->dev, ret, "Failed to attach bridge\n");
 
-	mxsfb->bridge = bridge;
+	connector = drm_bridge_connector_init(drm, &mxsfb->encoder);
+	if (IS_ERR(connector))
+		return dev_err_probe(drm->dev, PTR_ERR(connector),
+				     "Failed to init bridge connector\n");
 
-	/*
-	 * Get hold of the connector. This is a bit of a hack, until the bridge
-	 * API gives us bus flags and formats.
-	 */
-	drm_connector_list_iter_begin(drm, &iter);
-	mxsfb->connector = drm_connector_list_iter_next(&iter);
-	drm_connector_list_iter_end(&iter);
+	mxsfb->bridge = bridge;
+	mxsfb->connector = connector;
 
 	return 0;
 }
-- 
2.43.0

