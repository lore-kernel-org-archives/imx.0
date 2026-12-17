Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517416;
	b=WMSSAIQ2100gI9FACwCxgCUcyiavxE3qvo4Ybx4Kjh2wA9lVUcGpS7AqjVlL9AmWaLnl
	 BZJGw/7w/2Jgf9aDyO0HYxoLWCc26NbHidRJ5OQ+rmi/kHmATaxWkjXQO7pdB8sQ58M32
	 elvgBldglwg6TXkri1mKkStiXB+6Dp+L1ClmtSPhvxC7Tx//0K5xfFEPBHbil4YQmjs1j
	 mwBCIvL1mrxO2oEN7y/2bKb4BFcHh+Hfv7T1KP+oKXgZBFu6yYaMdv1aFsAKC+GYWlNcz
	 Poy2zVwrZ9iObKpylMZUPTRtOKdJhRuQMhjlSfqiQAQUeYWjWb2d5ciVaB9JvNfF1sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517416;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=yEEUCKIdXb2IdcMyeOo90ihrtLRvi+a+n3DhyUmOvIM=;
	b=4JUPio0j9L9+Yc8gxs2HoZHNWzXPcZ0kEa5yNz6am3Rfzt88paSfqiRsQKQQB9zX6F/w
	 Z7s+YaNNqmaDvXfQg5NF6xP+AaErxlYu+6uH/b6ZgvQXTJhBZ5RMvMjrfuZ8g7ReiTMKT
	 y9Mq3Qzdx7qlnu6m79ml+LzUNt2mArMjnv0NmG+0zlkcoTd8wrejoU+QfmlgxuS8PqA8H
	 bMfEBfvo4UyaC2qJHu7sXzgZWOq/wN+wLa1GNkKRGQzPWhVBKFDp2MaKSJZerFVOB15yp
	 KJGI11Mg6fdMFfARAvk7MWAyDn9pIvv35M0u8uiNOEJQKIpqXosn69uHQNZ87pLLAEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YnKcuM34;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369C6606A32D
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 14:23:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 369C6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YnKcuM34
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A8AAD1A1AFA;
	Thu, 17 Dec 2026 14:23:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7587B604ED;
	Thu, 17 Dec 2026 14:23:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 46A30103C1EEF;
	Thu, 17 Dec 2026 15:23:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517411; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=yEEUCKIdXb2IdcMyeOo90ihrtLRvi+a+n3DhyUmOvIM=;
	b=YnKcuM34a8ccjw2/wnty8KrawGmQfR1wbMUJqm3Xaf4hMhjnLjhZ7ciiDgdRDM5QrQAULe
	yyambI/jJoiSPCKK4Z1NmY8GKv/yJS8hAZidiTdocoMZ164A21WC4mVqIzmX5s6h9ru3sj
	DII4oDDfn+x0xAMVeiLAaB2EXgNSUNw0COo6zGVJ9CmyXwpFapGMW6/S1GDklI1fpM2DoJ
	xd4LeuyS5tbdYJy1QVxiAjEhWN5DNEkRJXZNa5lo0iW8Qeo6knd0Rmy0MkOWktM/8w1ZSU
	y7Zd7tjq7CcQy5qOXhfXCfJsr1GWA2cBNv2rcyCnYgKFYdWIoVNzt+fodC2vng==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 17 Dec 2026 15:21:35 +0100
Subject: [PATCH 16/23] drm/bridge: parade-ps8640: stop using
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
Message-Id: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-16-ef065e26b301@bootlin.com>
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

Many other renames from "panel [bridge]" to "next bridge" are due, but left
to a following patch to keep the diff more readable here.
---
 drivers/gpu/drm/bridge/parade-ps8640.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/bridge/parade-ps8640.c b/drivers/gpu/drm/bridge/parade-ps8640.c
index 9a3c235ededa..9e8948e24d95 100644
--- a/drivers/gpu/drm/bridge/parade-ps8640.c
+++ b/drivers/gpu/drm/bridge/parade-ps8640.c
@@ -95,7 +95,6 @@ enum ps8640_vdo_control {
 
 struct ps8640 {
 	struct drm_bridge bridge;
-	struct drm_bridge *panel_bridge;
 	struct drm_dp_aux aux;
 	struct mipi_dsi_device *dsi;
 	struct i2c_client *page[MAX_DEVS];
@@ -534,8 +533,8 @@ static int ps8640_bridge_attach(struct drm_bridge *bridge,
 		goto err_devlink;
 	}
 
-	/* Attach the panel-bridge to the dsi bridge */
-	ret = drm_bridge_attach(encoder, ps_bridge->panel_bridge,
+	/* Attach the next bridge to the dsi bridge */
+	ret = drm_bridge_attach(encoder, bridge->next_bridge,
 				&ps_bridge->bridge, flags);
 	if (ret)
 		goto err_bridge_attach;
@@ -651,9 +650,12 @@ static int ps8640_bridge_link_panel(struct drm_dp_aux *aux)
 	}
 
 	/* port@1 is ps8640 output port */
-	ps_bridge->panel_bridge = devm_drm_of_get_bridge(dev, np, 1, 0);
-	if (IS_ERR(ps_bridge->panel_bridge))
-		return PTR_ERR(ps_bridge->panel_bridge);
+	struct drm_bridge *next_bridge __free(drm_bridge_put) =
+		of_drm_get_bridge_by_endpoint(np, 1, 0);
+	if (IS_ERR(next_bridge))
+		return PTR_ERR(next_bridge);
+
+	ps_bridge->bridge.next_bridge = no_free_ptr(next_bridge);
 
 	drm_bridge_add(&ps_bridge->bridge);
 	ps_bridge->bridge_registered = true;

-- 
2.56.1

