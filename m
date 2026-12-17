Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517362;
	b=WG5btExwWmwMdn9m4D9Nb8QgIybrV17jjhfYPEIs1ljhGhG69oeCAOwiPA0Vi9w0Tw6x
	 PezHyH3gAaVY67/93P2dOGYSA3xt20QUIYkimRJBEkLP+ts6J/D1RuKr16IjGd1garU10
	 WBODFqISDcZ84IwUn6dvS2w0tkukwL72BcM3ED9YWNpyTPtLNcc6Vdah8mAQ6WoK0mnmh
	 6s/pjS92aho17tBW2E2dtLEhnLWVJus0FRiNTeOOKr3+ZmaI/NVFO2yrF03wL6oriCa+6
	 DHO95I667Mf+pN1bWLfLCly8EHAmdUwIQP2tOea6oWFP4lDDQqPrYUG7l2z9COHumYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517362;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=UIKfFxYPi3KaAowVV5r5NVTQmSbXEfCCBX1SObNjw9Y=;
	b=jZy928XxhCHbh50RKB1QZ7/Q2Kbp+zxYb5+BSRmi9hTEqsU28nNuA3gEu63Cik/baBGv
	 am637gPCatdWyccDXfDhO9BUhb/u52/KuGmBaUG+x5uGP1cW8pti8+B3j17bWEvS3157h
	 Himpm8JnSznlbwfKPVnoeh3Cb+RROsoIKpL/Q8WH85V/6H5eTSB7rXyNuqm0ejpD5CC9N
	 vbKf89FpLg2TrzYbcSPOmS1bIb1IlwAhnLUwv0XokXUC+o9RKS2KNehIj+nDdZS2Kkh55
	 2J15owZxPE7v5ktD9O2cVjRaPOpzyzHXHuEHl3Ua2dM2WF26v+d8u90hJovf/C3a0LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QflPnEuU;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44344606A329
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 14:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44344606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QflPnEuU
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 1988B1A1AFA;
	Thu, 17 Dec 2026 14:22:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DE4C6604ED;
	Thu, 17 Dec 2026 14:22:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3A127103C1EEC;
	Thu, 17 Dec 2026 15:22:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517358; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=UIKfFxYPi3KaAowVV5r5NVTQmSbXEfCCBX1SObNjw9Y=;
	b=QflPnEuUm51ZdLsGV29L+Ajl8gz8P3UitHmPHIaDTjQAR2lwd2hDz4N/B3o8TCx95fhkmH
	Sipv4ETR6ZHc63ijDjDf+FHxL5i5rsUTwYC06DCv3Rp10Cxw9T0TgzE1sfwb69fQy/1x6c
	+a2vzCHgbWi9kzuhPTzkKV37YCIyBTiycroGsPB4aVpsgeS7ePYOWbi1X7iAIlWCYKQj3U
	3CTgyXwhcda6gsmA+i6qwIr08QzTU/1f2e4Fzrae63NJHH8+BQGV5w45w9GcsWhpWo5yUE
	MUKyomWjInDBhLaSYMEd3QeEYlQJdB73dOOhWbBtfXbFLLMuqM3moJ9bjTevWA==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 17 Dec 2026 15:21:28 +0100
Subject: [PATCH 09/23] drm/bridge: ite-it6263: stop using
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
Message-Id: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-9-ef065e26b301@bootlin.com>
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
 drivers/gpu/drm/bridge/ite-it6263.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/bridge/ite-it6263.c b/drivers/gpu/drm/bridge/ite-it6263.c
index e8e0197171e1..ac6004ba3714 100644
--- a/drivers/gpu/drm/bridge/ite-it6263.c
+++ b/drivers/gpu/drm/bridge/ite-it6263.c
@@ -198,7 +198,6 @@ struct it6263 {
 	struct regmap *hdmi_regmap;
 	struct regmap *lvds_regmap;
 	struct drm_bridge bridge;
-	struct drm_bridge *next_bridge;
 	struct gpio_desc *reset_gpio;
 	int lvds_data_mapping;
 	bool lvds_dual_link;
@@ -353,6 +352,7 @@ static int it6263_parse_dt(struct it6263 *it)
 {
 	struct device *dev = it->dev;
 	struct device_node *port0, *port1;
+	struct drm_bridge *next_bridge;
 	int ret = 0;
 
 	it->lvds_data_mapping = drm_of_lvds_get_data_mapping(dev->of_node);
@@ -362,11 +362,13 @@ static int it6263_parse_dt(struct it6263 *it)
 		return it->lvds_data_mapping;
 	}
 
-	it->next_bridge = devm_drm_of_get_bridge(dev, dev->of_node, 2, 0);
-	if (IS_ERR(it->next_bridge))
-		return dev_err_probe(dev, PTR_ERR(it->next_bridge),
+	next_bridge = of_drm_get_bridge_by_endpoint(dev->of_node, 2, 0);
+	if (IS_ERR(next_bridge))
+		return dev_err_probe(dev, PTR_ERR(next_bridge),
 				     "failed to get next bridge\n");
 
+	it->bridge.next_bridge = next_bridge;
+
 	port0 = of_graph_get_port_by_id(dev->of_node, 0);
 	port1 = of_graph_get_port_by_id(dev->of_node, 1);
 	if (port0 && port1) {
@@ -676,7 +678,7 @@ static int it6263_bridge_attach(struct drm_bridge *bridge,
 	struct drm_connector *connector;
 	int ret;
 
-	ret = drm_bridge_attach(encoder, it->next_bridge, bridge,
+	ret = drm_bridge_attach(encoder, bridge->next_bridge, bridge,
 				flags | DRM_BRIDGE_ATTACH_NO_CONNECTOR);
 	if (ret < 0)
 		return ret;

-- 
2.56.1

