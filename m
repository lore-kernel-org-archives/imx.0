Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517359;
	b=wp1WtplEGgUl9lwAmlCnaEatpu9KHXYlqn1keJN4V1D0++hsgILeDQL5UMmVdUxeEyGM
	 v3GvUDgXphAjiem/R5TvrOVV8Om/s2hYTtEfKjv2We6ckAnt8XFU2E+x5XtSD1Ieg0lMP
	 MFcY5IG3kuhzIGoOkZDv2Nx0wO58z1jn22vDNrvlFFXR9sAE1k7U5QwLLZF1m3LkV1fa2
	 Ejj+9091juTtWyOxQNg94r9y2Vw4Xo3SriJU3zy0c53J+cjua4Y9Bx3zq6NQAsowUdrCL
	 xNfNn1X+iwHvdoX1DrAc1bsAktY3yjYhLxcPjYy6RjcTwJW09DHo+atwh9I5rvK15lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517359;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=b4SL4lCGYHBNshmGu22t4ipVjc8P7oy/hyPRz/RHoBQ=;
	b=ThOSt8o9WYJ0f7O5u0TynVw2jzUQIJ1yt9gwIcXKw+eLk4ojSAh9XTbR2D9KsR5l+47H
	 VJCbK7aVPRvBYWOQswB58v/U0QRgazstFFXb6ppQ9iMJbVQ0iuh9zIL7XR0lU4Wr66Lwc
	 Q/B7W905uWMznT981YeZsjnGFqF0TembXi28Ld8A4EEndEncR/h1VBZEMG/wlj6/LooUt
	 XdTs1rtcNEAaQhC+9Qcu/wPyk5CrZ53yOwIaWFttH9AQd5LE2nHkEYNd00HQzlb+xq4IK
	 uDwKF5Wl8negHKvsqGPSnA7wvfNiU9wxOeTZ+TkgXztEGqzwto4ro7x70ionImM2UTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=IGH2hPn+;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 334CD606A329
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 14:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 334CD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=IGH2hPn+
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 3D307C072A7;
	Thu, 17 Dec 2026 14:22:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A19A5604ED;
	Thu, 17 Dec 2026 14:22:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A4AA3103C1249;
	Thu, 17 Dec 2026 15:22:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517353; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=b4SL4lCGYHBNshmGu22t4ipVjc8P7oy/hyPRz/RHoBQ=;
	b=IGH2hPn+npjKQ+w7ULJZ6iqIg8yGUDLTmthWBm6IbyI0p5Ys3LCgKm6AazkYSgBFVIG1B5
	/mkAYtH4MXeLVhbpfrZQUTqxs4C6dR8+i+YztQicnY52GdSOYrjzCXYxtXetyn8ba7uCK8
	TpUBhQPUfgHiakNevod1fcypRJ+WCdjKETR6CV23AjTRfCtNrijXDtJYKlYhqQKLgMaIZZ
	fean8u8DQooiyIWhjxQxhut1wNgq164M81/Hj8VTAh7DyaJl8rzRsh2oOzTCrgBhKgUmt9
	8DLcUN2Qi5tef6veBr76pDD/bznCsAy7ygmaxhDC8tVcEHW9LrzOX4pM3frKWQ==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 17 Dec 2026 15:21:27 +0100
Subject: [PATCH 08/23] drm/bridge: imx93-pdfc: stop using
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
Message-Id: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-8-ef065e26b301@bootlin.com>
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
returned bridge. Switch to of_drm_get_bridge_by_endpoint(), which allows
avoiding the short window where the returned bridge is not refcounted.

Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
---
 drivers/gpu/drm/bridge/imx/imx93-pdfc.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/bridge/imx/imx93-pdfc.c b/drivers/gpu/drm/bridge/imx/imx93-pdfc.c
index 2e5019ed951a..880b746be4b0 100644
--- a/drivers/gpu/drm/bridge/imx/imx93-pdfc.c
+++ b/drivers/gpu/drm/bridge/imx/imx93-pdfc.c
@@ -16,7 +16,6 @@
 
 #include <drm/drm_atomic_state_helper.h>
 #include <drm/drm_bridge.h>
-#include <drm/drm_panel.h>
 
 #define IMX93_DISPLAY_MUX_REG		0x60
 #define PARALLEL_DISP_FORMAT		GENMASK(10, 8)
@@ -190,14 +189,14 @@ static int imx93_pdfc_bridge_probe(struct platform_device *pdev)
 					     "failed to query bus-width\n");
 	}
 
-	next_bridge = devm_drm_of_get_bridge(dev, dev->of_node, 1, 0);
+	next_bridge = of_drm_get_bridge_by_endpoint(dev->of_node, 1, 0);
 	if (IS_ERR(next_bridge))
 		return dev_err_probe(dev, PTR_ERR(next_bridge),
 				     "failed to get next bridge\n");
 	pdfc->dev = dev;
 	pdfc->bridge.of_node = dev->of_node;
 	pdfc->bridge.type = DRM_MODE_CONNECTOR_DPI;
-	pdfc->bridge.next_bridge = drm_bridge_get(next_bridge);
+	pdfc->bridge.next_bridge = next_bridge;
 
 	return devm_drm_bridge_add(dev, &pdfc->bridge);
 }

-- 
2.56.1

