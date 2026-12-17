Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517352;
	b=4EElQIKkxQOUz3rox/Lll9/QZtie2kezm1yzyd1T0DfNiUiVlU3k2zkNss/dtAuObIOn
	 SoIQeHG4vZXYgNmzw+l7v7QD3FQCw0s+FkmoMxnBU0f4GZbNhDaEVkuntlcs+XvTbCEJ7
	 1OoeFzSRE8gvt3hzsgGVdKpVgyZnk2w0J6MTDYSTQxev9MLD91xeG9QxlnoQgiqVX782h
	 aZVRe7vbuvSy3ZfIZlHN1CL70sKqRFiILEIIhhW4khRz9lcjkzYjcHQEXM9ZjvtRdYjNp
	 NbQgxvDfR4teEDutpmA46rBTX7L/NaFobptMAOkI0pfnsB9J+WdWtgfrM/TIX8C3Lqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517352;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=APkX6iXjQ+i9+j2pPKuvVo1LfD3h9qTBZrRjJHVRQfA=;
	b=RUvck4j1vgaKSGm1Vd8um7D0/T92mJkbqbO7jPW6DkajTmU7Bk7biZ2ALF0sQ/z4lUFg
	 KuaMxPwHvoCSFOQIiPMSDiL78+UkLk23SUU32oDmHo5vZh6EZSnZvTxkKTul9ztlImnFi
	 NopRkOxafoJdPukZc+TCTxMKbAXedQ2csWn95JdPFZa+b0YfOO58MvOL/R2UvAobmqVn8
	 sDzlzt68l+XHCCHNtsrZZH97+AwP5bHKf7hdAqB2U8OWU/aiXpS2baEdad6zKRnjYXTSA
	 8wcVw8mvdxOE9M55lBeIzAtGRnj1DCwygbH/m/wvdtMErg8uIIQjPxlYAOpTKZ1fx1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DUe0KYzo;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D4C606A32C
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 14:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44D4C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DUe0KYzo
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 609F6C072A5;
	Thu, 17 Dec 2026 14:22:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C79DD604ED;
	Thu, 17 Dec 2026 14:22:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CB1E7103C110D;
	Thu, 17 Dec 2026 15:22:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517349; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=APkX6iXjQ+i9+j2pPKuvVo1LfD3h9qTBZrRjJHVRQfA=;
	b=DUe0KYzoh0IMuhJkkbQuRkEdg5qQkms2CMctr43Yyoxrl/ceq/fvJWPvWZoJm4hjjDaWA3
	YHljwOoiMynOQ5ZBWj5kV1XkScAiIASLcvCBsfNHsXGziG5HGoEPTRCbF+cVOkR+Dvv2fl
	zmerXb+VCCobYte+3erK8RUT5PiIBV8cO1I39PgxtqwilsOJO/6vBex60oBwT9zfmf073Y
	xrUZsH4hI0y3db0ZJQFFmwxMIMQVcDc1E6SL5zr9byPbprOcUpNDIgeA1+0HHzQ70hgLtX
	P0JyYqzu4VIzWwKT1D162NGhl2ReFkWad9a+p288uDJjWR8j+oSN4EaOzVL6KA==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 17 Dec 2026 15:21:26 +0100
Subject: [PATCH 07/23] drm/bridge: imx8*-ldb: simplify and improve error
 logging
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
Message-Id: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-7-ef065e26b301@bootlin.com>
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

Use dev_err_probe() to log an error and return in a way simpler way, while
saving the error message in case of probe deferral.

Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
---
 drivers/gpu/drm/bridge/imx/imx-ldb-helper.c | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/bridge/imx/imx-ldb-helper.c b/drivers/gpu/drm/bridge/imx/imx-ldb-helper.c
index 2002179382fb..55bbb50d01a7 100644
--- a/drivers/gpu/drm/bridge/imx/imx-ldb-helper.c
+++ b/drivers/gpu/drm/bridge/imx/imx-ldb-helper.c
@@ -166,7 +166,7 @@ int ldb_find_next_bridge_helper(struct ldb *ldb)
 {
 	struct device *dev = ldb->dev;
 	struct ldb_channel *ldb_ch;
-	int ret, i;
+	int i;
 
 	for (i = 0; i < MAX_LDB_CHAN_NUM; i++) {
 		struct drm_bridge *next_bridge;
@@ -177,14 +177,9 @@ int ldb_find_next_bridge_helper(struct ldb *ldb)
 			continue;
 
 		next_bridge = of_drm_get_bridge_by_endpoint(ldb_ch->np, 1, 0);
-		if (IS_ERR(next_bridge)) {
-			ret = PTR_ERR(next_bridge);
-			if (ret != -EPROBE_DEFER)
-				DRM_DEV_ERROR(dev,
-					      "failed to get next bridge: %d\n",
-					      ret);
-			return ret;
-		}
+		if (IS_ERR(next_bridge))
+			return dev_err_probe(dev, PTR_ERR(next_bridge),
+					     "failed to get next bridge\n");
 
 		ldb_ch->bridge.next_bridge = next_bridge;
 	}

-- 
2.56.1

