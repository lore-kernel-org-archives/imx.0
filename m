Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517391;
	b=PZKFDNQjvH2mhqSCg4fSDQPZ5lxG7FZ4Ehs0E0QFoz0tUWUnaVX7OqDR8A8JP1XmLliY
	 EW5NHy7V7wrpb0GXwCL6NiW35wlWuC+ECGUzC+3tn3qMkj3TnQggroc2m6n/scKz0yw/h
	 HNGUxqtuJr0QdiP6KOEpgLye85GtY/R8ij3ayvr+1Z20ZS6fNwZnr9NrsdtSIPIjN6ufQ
	 ggdS2RCtI/CZPJYQTm7gS+yzYp21Uua7rlzaaVywUM9mfAKahIRLdNJGMk5Rq2QE9TihC
	 gnlqTUXPBYBclfpUgizEIH3VvW1XNFobpshPO/l5JuA2vDOEJyFzyrB9JL1y4zNEMKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517391;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=mhShA8Hxz/vWPegjUT7OqD1M9tJHHZU8Ka3yx4MavCk=;
	b=p4ZHX9nw3Gm9lcbPRCgvDpmnYoutLRTU1boztIpPdmjuwXjQzL6DT3SrTXACeIThJ+cN
	 +pVJkudQK3NDhoxNOzBrOHPbebVfFLKitFEFs8r5v0eIVDmwPv84KFZvyH6gj9x4o7WDW
	 ntzmj8SsTPRr53j1rxRGk3BYUgs2QMm5XMkt5OpTfzZPZbT8rYhmruqYPb89Vryn+M/o0
	 4tQ1O3JXbxIqnjyxAtaLLPgKaqLAhf4u93maI1tBCSvyGxsVNWVY+wzWrwE7nwCqpRf5e
	 sJDXaWmV7GG630Cg0/wyrDvasxOnfHYhgKRBpjbuopoGJ6+fZ0A+1F8aHgQTkjvrz7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=F32Lulwp;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA9A1606A323
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 14:23:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA9A1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=F32Lulwp
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 2254B4E419FF;
	Thu, 17 Dec 2026 14:23:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id EA31C6088F;
	Thu, 17 Dec 2026 14:23:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 18687103C1EC7;
	Thu, 17 Dec 2026 15:22:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517382; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=mhShA8Hxz/vWPegjUT7OqD1M9tJHHZU8Ka3yx4MavCk=;
	b=F32LulwpfLiMVFqQm1UlfqS0uY+qQfm05SUZ6sJdc9BtqE5yX6PwjDabWujW76iJNsU3UM
	4GJz6a/Rpkjbs9n8jLVLQUUhIBdFuE8ET6D2XdqmFGQOfxfpFcFapYL3xLDApw5Qq+6EFv
	47PsXmFLq98Lv3a4DI/l2ldwllN/QVcQ/nBeS4vPFc6YVdAY7lFFPjvxHcQtxqBAFbUVPR
	q377XtpbCIm86przBeRtcorbTSRyECdE0NOwAVR/cyVJJ89zF6vd1iYPhxqqGCVu9wiGuC
	o86181RWsxBvDlgMC9s4fwm/duBDwh8HAwXGU7sjl/s5QANbAd1sqGesSYUpJQ==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 17 Dec 2026 15:21:32 +0100
Subject: [PATCH 13/23] drm/bridge: nxp-ptn3460: stop using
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
Message-Id: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-13-ef065e26b301@bootlin.com>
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
 drivers/gpu/drm/bridge/nxp-ptn3460.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/bridge/nxp-ptn3460.c b/drivers/gpu/drm/bridge/nxp-ptn3460.c
index be6a06130ba9..e1a883389eb6 100644
--- a/drivers/gpu/drm/bridge/nxp-ptn3460.c
+++ b/drivers/gpu/drm/bridge/nxp-ptn3460.c
@@ -28,7 +28,6 @@ struct ptn3460_bridge {
 	struct drm_connector connector;
 	struct i2c_client *client;
 	struct drm_bridge bridge;
-	struct drm_bridge *panel_bridge;
 	struct gpio_desc *gpio_pd_n;
 	struct gpio_desc *gpio_rst_n;
 	u32 edid_emulation;
@@ -223,7 +222,7 @@ static int ptn3460_bridge_attach(struct drm_bridge *bridge,
 	int ret;
 
 	/* Let this driver create connector if requested */
-	ret = drm_bridge_attach(encoder, ptn_bridge->panel_bridge,
+	ret = drm_bridge_attach(encoder, bridge->next_bridge,
 				bridge, flags | DRM_BRIDGE_ATTACH_NO_CONNECTOR);
 	if (ret < 0)
 		return ret;
@@ -263,7 +262,7 @@ static int ptn3460_probe(struct i2c_client *client)
 {
 	struct device *dev = &client->dev;
 	struct ptn3460_bridge *ptn_bridge;
-	struct drm_bridge *panel_bridge;
+	struct drm_bridge *next_bridge;
 	int ret;
 
 	ptn_bridge = devm_drm_bridge_alloc(dev, struct ptn3460_bridge, bridge,
@@ -271,11 +270,11 @@ static int ptn3460_probe(struct i2c_client *client)
 	if (IS_ERR(ptn_bridge))
 		return PTR_ERR(ptn_bridge);
 
-	panel_bridge = devm_drm_of_get_bridge(dev, dev->of_node, 0, 0);
-	if (IS_ERR(panel_bridge))
-		return PTR_ERR(panel_bridge);
+	next_bridge = of_drm_get_bridge_by_endpoint(dev->of_node, 0, 0);
+	if (IS_ERR(next_bridge))
+		return PTR_ERR(next_bridge);
 
-	ptn_bridge->panel_bridge = panel_bridge;
+	ptn_bridge->bridge.next_bridge = next_bridge;
 	ptn_bridge->client = client;
 
 	ptn_bridge->gpio_pd_n = devm_gpiod_get(&client->dev, "powerdown",

-- 
2.56.1

