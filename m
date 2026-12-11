Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999743;
	b=a8I5ItCBQ5zwJoraH1nUaLBTRYkQSc0k0/Sa3/Xzp+ebawRVXi7Jkh5he5ryXlvCVbxU
	 UWj6aquZsAP5ZTFCunzG5Zq1di8t9/aPwGRUFIkOOyi8sHD78R7RsCqobVSivsKDv911Z
	 U+f3U1iU0H7G4+cGwfb1TFQMEDEjRYfHCDxdlI2Ay3YmCR9Y01s57Jxg8Tj38G2wHECaZ
	 uwIpa1cOXcnAARmKFKn1g5k/6Hpghbu2fcxC4yLEtmzpQoomYX1Ixc+bXcous6eFdmgQ/
	 dmI3f+s5Qg8OEfEUJDOcuDYsyzKL3iNtlRyy9eB51Am7o1WjDdwODjl51au8/Z2dV7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yuTpockUI/iHTdyYQPyv8PCpeDlBjFrRbQyb0eM4hu0=;
	b=U5mQouMqseuMhLTljYm6kICzbzWf5lMuQWRSC3WfcQ9woQyLq2K3BCAUYaS/Ofj7NmtR
	 8Oc+me4do4W3wuZzZJ1/EThIx3tS3JPfCePGzR4AMkZVM+uI2TuYTagQRm2LxS33f7sOt
	 MD66vSs4xpGR5ZtY1GJVY+Mc9yOPXbYdVe0pxV7qUDZOr/9z9pb7Qxr2Da4nxq6JpPvDj
	 h/Ppg6v0FidlHMd9Xt5PoyFmv8Fx+vfZBAqCA3bKFrmZ9sm+Uu8B1aHMpfjfpqdZbfdQ6
	 YybyeQNjgb67UubxYG2tVj5whkur5Lc+zEk7itbXnB/k39zk4DtFbIKHjSqVNVxVdkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=RSAKv9+i;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF872606A32D
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 14:35:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF872606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=RSAKv9+i
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so8746635e9.3
        for <imx@lists.linux.dev>; Fri, 11 Dec 2026 06:35:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796999741; x=1797604541; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yuTpockUI/iHTdyYQPyv8PCpeDlBjFrRbQyb0eM4hu0=;
        b=RSAKv9+ijPAMYqbvBEFReZWWbVM9jHwz0PaxrWN885bnqBWA3xCMuQQE5Xzm+G3e0j
         qVfxjI0UWx66pVbwzeTqRWvWCkRy3JBHT390RlYqfho/PuVFGs1KsiMFJ7kvw7rBANdT
         1oFvMbR0a7SbjHGzCXSnD8Ku45qgClUysOF9o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999741; x=1797604541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yuTpockUI/iHTdyYQPyv8PCpeDlBjFrRbQyb0eM4hu0=;
        b=Qr51N4ZoFrwyhhydbHNCFCRa4HLOMr7Jo0dbXVUFlZYFwQf5i5ZKX9ssbWS+bqiy06
         FkroJ8BpwoZk1eKtH9T4kbjlhR915aonjBN5TUVShHrt6bXHRyELRgn29PkOMoh8T91p
         iGyftpXD1EU9rEblvltYLml8297LE+CiNVPN003Iz40N8xCWiw9m6YJPo2G/R4zuAq9R
         7AKoLIZZoGXR//jfuH8rS8BPmjAQ1dc538r3pRU7StnaBiYcejwmKx4yKMBDk9qTrGm7
         RRm62XuFrmbFAeWTXI5gXEeJqFO/EfI6tTtdOM2MkiPR/phhm1HD1o8GI0PkQoDWhfCd
         m77Q==
X-Forwarded-Encrypted: i=1; AL+hErEJvoKd5M/pjD3y/Bq6S0tcsSWe99sQLcN+TizglVjQPAPQsyAA9JA8LRIYl50HY9ZkOKw=@lists.linux.dev
X-Gm-Message-State: APuU4Z/fOW82j92in7KcLSdbIz92d2/lPLfKxP7JqaCz8x/+DO6HS3Gv
	N2QuyVB9hMEsSZh1BmyuI0UmCTFGE/eNPTN6+XUDmm4cFt4+rqyUnMshdHbRG4Fj+Lk=
X-Gm-Gg: AZFdTZcmyaepSNkMh1QPOSpvX3o9Uob5L5KECni/dwRDKOJL3pwFjMkISR4Gqtq8B/t
	KOG0+q8GFH1HW0wVXPJwbu1pDfJJ4xQjXeB4RLgFlNlmyV8khQB7MD8g54hHYFxXfUmpYonTzV/
	Vj8f9DReI1TW/nYXvKnYpK6RWVohxPHRE+7aVChepbbXfTNy0rCY5OahPJ0JYz5v8O+Uah54UfH
	GOGFmVQ5PSgB2LwYTGnvYm40CzKeYEDj0AsCT+bfUvR8udtm+O1HEsydYAPzVbMT8C+THLfx2oV
	p3njykwOknhPZdOxXu5l3utNLBe0K3qCDO3uA+kaDMMoktn8uR0iQRYWhSHBvRe18wpIT7vdtVa
	/joJbrMvHQfrW2ucxSVutxIAZhrxqytLRICpZWJW7UPg8RbaR7v327076bM3tCMzOuw20f0MBbi
	smq1Bktr4IgJG/8zipCepLz+7KCKHSbbosNnAA3TYT9h5NiP14RONCV6QBZ7MUHyeS5LVMjZqTE
	baYlsUr9n5Nu63UcFCWNSDQ72RCZi5EGrKWqM3wogkxzaHH8QaHlcoQGYui5t40o+fcyW1SCnFH
	1KBmdSpGFvBX8K2s82nrKoezlXrFkMG0ErVg1BoQ9/YcOqWaj0gSQ8b4RYG03+/roablP1Z594U
	eGmj8r/vk9vMtoJlAqZDxzFX5G1yDMwh4kL/JBP6q9kKTbKj4fJAwrHqwFCqdtST1PLNLktLEzq
	pboSu3BfVuAh1wMV1Z0XrjkP378AWr
X-Received: by 2002:a05:600c:8715:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bc27b5273amr60302885e9.34.1796999741164;
        Fri, 11 Dec 2026 06:35:41 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-82-88-50-146.business.telecomitalia.it. [82.88.50.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm6229904f8f.28.2026.12.11.06.35.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:35:40 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	=?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
	simon.holesch@bshg.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	David Airlie <airlied@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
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
Subject: [RFC PATCH v3 2/6] drm/mxsfb: Use the bridge connector
Date: Fri, 11 Dec 2026 15:35:07 +0100
Message-ID: <20261211143522.1625424-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
References: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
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
The bridges used with this driver have not been checked one by one
for DRM_BRIDGE_ATTACH_NO_CONNECTOR support.

(no changes since v1)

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

