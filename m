Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517369;
	b=F81kS+Z5OopQi1+lewPHrXXQx1tW6LfJG4O0NKQwZ4KvRod+9tk5RfzPNuyTjWUDx9R8
	 I0oes1SzHiQ0o7XStToKeTL3ZziHUC8z7z2wHP0vyZ2tsBDXbWm3ptFfh8bdVjqBAXVmH
	 oKlpHkgw0fNcfGJFPUMywD8m6B9yaRqNn+wBY9SDTEKoTHMsVskP4queH2jgb9SWsq6Ac
	 4vknLZMktROq1zQEusBYbvuDP1mKcALXOKVEiucorA527SrQlPeVL9p82qVZDjbz/mC/l
	 CKQ7JugxITu0MiayzVyQfEEJaLiwkCLcNeGawEektJwq0bclR4VALz37ayB/cvXtOvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517369;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=SDdQUMotZDQayTYcsxaCMVI7rwZQBinmfw0NM+N7scM=;
	b=FqCJ9XPFdY1XDNnZdwjNQBpgmSCN6D+qHnmUIG/25ouLUGX5hj+yJ/dfyUUh7uxPcnJm
	 iaJZInRVYXwwbj63gwEMnFY8852N59yRQYwHkuM/3QWdy6EL3T0BN96Jvz7drnZLm2MDn
	 ywdLj/I7hR+2wrnEMrNhqk8RdS2W+HzYVrH5AmySzBbMPancE8q1Db42Y0i76FZZ6/XFl
	 2ahy00KlERqA3NfQvJfUoipELvmw9AkUq3ZulWgj2E8BB1bM9QBuurOIU+g33iMwMrgo5
	 D/IXm2hb/gLihfvUVcrF3TRqvW7bFJKahG4wN4guPbC/DiGTVGiEaI5n+E4QMGPD0gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cuR9BJwO;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92663606A323
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 14:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92663606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cuR9BJwO
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 234A04E419FF;
	Thu, 17 Dec 2026 14:22:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E3FD3604ED;
	Thu, 17 Dec 2026 14:22:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 78E97103C1277;
	Thu, 17 Dec 2026 15:22:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517363; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=SDdQUMotZDQayTYcsxaCMVI7rwZQBinmfw0NM+N7scM=;
	b=cuR9BJwO687hQ67VdMFJOvnej8FzAZYoo9xkcU7j8W1AMCPMoTN5aDVyTv5py+cAlDU//s
	SXzM2vKUFPQCmN0qsGKpScUQ9VWILJIHKHyLEVzROLVWwMq+WNd/YuxhC/uhJYX55j1Vf8
	v3h6PLEZ0NBAB0NgEKNO3iBn13+RpyxHy9iX2G8vthJzG213dBIGyEqL5Xo8GV7q7umpf9
	7UQJVZKTETE5faYdfGCuhIT5d6t5NO/qUno3YjBcEN8b4KoEEbQXm8tVb4mdn1d5PbtZxq
	psoQTBc6S9k6v4hZ7J3fSzIlWcQQQuHBoXl17gq2+1ib8mBAAtiXr8vHjwIPww==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 17 Dec 2026 15:21:29 +0100
Subject: [PATCH 10/23] drm/bridge: microchip-lvds: fix missing bridge
 removal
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
Message-Id: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-10-ef065e26b301@bootlin.com>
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

The probe function adds the bridge, but no code removes it.

Fix by using the devm version of drm_bridge_add()

Fixes: 179b0769fc5f ("drm/bridge: add lvds controller support for sam9x7")
Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
---
 drivers/gpu/drm/bridge/microchip-lvds.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/bridge/microchip-lvds.c b/drivers/gpu/drm/bridge/microchip-lvds.c
index 39d5ec051627..8b28dbde1178 100644
--- a/drivers/gpu/drm/bridge/microchip-lvds.c
+++ b/drivers/gpu/drm/bridge/microchip-lvds.c
@@ -214,9 +214,7 @@ static int mchp_lvds_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	drm_bridge_add(&lvds->bridge);
-
-	return 0;
+	return devm_drm_bridge_add(dev, &lvds->bridge);
 }
 
 static const struct of_device_id mchp_lvds_dt_ids[] = {

-- 
2.56.1

