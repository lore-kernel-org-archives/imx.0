Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517339;
	b=MRJzrr4gOAs3NdkgESVJQDf9afm+OXJIaiI41t/cuESDWhQlx/Yi5daCYiWBi6antdsA
	 xXJ/2/EbAzMD03x9YYI8HYrSFTZhuVbmrNdTog25aQ8uGbyUye91P1jBrHUjZff/v7v1b
	 l6B1EALJPtIOAZY3YijuRAvnc3iOyT0Ty3hmuIPZERRgG74xqPKHdF4fKNfOSpcqQ6ge2
	 dgDqIKIOXAoxPTIMmslo5fZOg3LkflGZT6bd/emq5qhw0n5tg9qDUjfI9evyPbk5J5tpF
	 r+uNAtaUmADfNcJSrkK6AMU9DSUROjCHdMZhq5Fw4KGkblm7zO74NhCVBKBfCwOuZUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517339;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=MIEQBreaDtfWLv4ixH7+pKPY2NUMEVOdJLP2qaQ4PNc=;
	b=HT3aRYvt7aQD38nWtzh9QjofEpnwqOE6odkVKRas2Am9o3vIIiQtDM0gnz7mxeWNz6+g
	 r02o2xyD2QX/eBlw/QXx8A0t5r5Gx8ZJZ6P8oGcu5QdwYhkR6Z7qHVkkTKqvHoVltz4pf
	 v+jU7aFEkPbeKih4ptTYVLOS4MNvT20dX2P5kz0WPGPa2qw/gcQmaP9Q3Q8VbOWL8WcMQ
	 Q6poabeOX1KWKO+OUgpp1oK3O2j+A7up0jWrBIq1pGGAoa+j7cvLG0TBdo5FGW4b/aLaz
	 aIc8g7ADVgfUDRlx7G9NszEBPepJ1sHeP6ziEUTRG+eQkAjJBeldeA0CYtXCFvz3Fwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2HenO89Z;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 303B1606A323
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 14:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 303B1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2HenO89Z
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 084D8C072A7;
	Thu, 17 Dec 2026 14:22:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6CB88604ED;
	Thu, 17 Dec 2026 14:22:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E257C103C1249;
	Thu, 17 Dec 2026 15:22:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517335; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=MIEQBreaDtfWLv4ixH7+pKPY2NUMEVOdJLP2qaQ4PNc=;
	b=2HenO89ZBeNszJbz1FZsLS7be1CkXXVGHj3XdC9p8fqz7q9E3BgVOiAXHe/bNW2CFv+7Ld
	mbJUPD2cV8VU44QataMFrKR5VLu4zGujfCF0fN7/iSZzppDkt2wXkYhKL4Y+qAyztnvUdj
	2YtuIhucRM2w56Of7z/kXEeorXanfZZCckZYrslFC0VnulUjlZMwIJYvTGg+Np7zQA5YHm
	s1p8wdQV+P2DsDjUOL0oxazxUNdLC8/SGbz+cnTuvjWHiiwL6tW9273dgE3Y4fcaURkVn0
	QTpRRJiIcWYvhGKkfs+PvO2jOSG/1PNlB3L0m4nIdKDchtFolPwrWEG6S81Lfw==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 17 Dec 2026 15:21:23 +0100
Subject: [PATCH 04/23] drm/bridge: cdns-dsi: stop using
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
Message-Id: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-4-ef065e26b301@bootlin.com>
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
returned bridge is put in the DSI unbind callback.

Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
---
 drivers/gpu/drm/bridge/cadence/cdns-dsi-core.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/bridge/cadence/cdns-dsi-core.c b/drivers/gpu/drm/bridge/cadence/cdns-dsi-core.c
index 1e28ea579b06..5fb0f76434d1 100644
--- a/drivers/gpu/drm/bridge/cadence/cdns-dsi-core.c
+++ b/drivers/gpu/drm/bridge/cadence/cdns-dsi-core.c
@@ -1057,8 +1057,8 @@ static int cdns_dsi_attach(struct mipi_dsi_host *host,
 	 * representation, in this case we extract the device of_node from
 	 * this representation.
 	 */
-	bridge = devm_drm_of_get_bridge(dsi->base.dev, dsi->base.dev->of_node,
-					DSI_OUTPUT_PORT, dev->channel);
+	bridge = of_drm_get_bridge_by_endpoint(dsi->base.dev->of_node,
+					       DSI_OUTPUT_PORT, dev->channel);
 	if (IS_ERR(bridge)) {
 		ret = PTR_ERR(bridge);
 		dev_err(host->dev, "failed to add DSI device %s (err = %d)",
@@ -1083,9 +1083,11 @@ static int cdns_dsi_detach(struct mipi_dsi_host *host,
 			   struct mipi_dsi_device *dev)
 {
 	struct cdns_dsi *dsi = to_cdns_dsi(host);
+	struct cdns_dsi_output *output = &dsi->output;
 	struct cdns_dsi_input *input = &dsi->input;
 
 	drm_bridge_remove(&input->bridge);
+	drm_bridge_put(output->bridge);
 
 	return 0;
 }

-- 
2.56.1

