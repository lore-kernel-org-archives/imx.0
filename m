Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207952;
	b=COBbrn8N5YzU7185NqfpdnHqHS3iWRduMF7NjKAgy+h6etjUSDbtmJNh1poxVwMP76Og
	 0E1le+RBtjRY0shMF++WmDMl7vKTO1iNyJB8k+l1g9llOBrOSMYj873Hr5zgxaas5DJxm
	 HDOFC+lVoA+RYLr9+Azkz6aXD+PY0uE04n75xO1dYYVuwFGq7gzNf4gmarwEGQyGvUx7w
	 bG/iwOo4yXPXGZHjDEfMUhed/pCgCXYHAxYulehx5FnfESPcHZHpBaSbuJlLsMmubIjzj
	 A+eGjt68z85PrEvFj8fv5Hr8tWwfPB7b3KeV4njh15ELJ9mdFBLOKdN+rgJUzwqH8Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yuTpockUI/iHTdyYQPyv8PCpeDlBjFrRbQyb0eM4hu0=;
	b=0Na3pjnGSHEE/1LCUPUXYW8UEiVFJbtnrt6B4zO94JmOuW0lSDEFFAPDsoJSoEAF63bJ
	 DCTcqNYGi1vyiVDG/UOiNpBebHDA7KhyTMn08o5id6dodETp5UGczs7Tj8NYYpeA5ic4G
	 Bfes0bq2a8c5YuHX/E4VTATaDCjdSpGqijqnQ3rOd/RZXh1+Cb7q0tMsZkUQqcRGonHqB
	 0+M2PDN/E2SYsQZgb5o7M18IyHpguLaYSLSRgX6AB2/p7BrPkyogzDOCxJ9AX8izb3Jl6
	 p7JKsTnzerM28Zxcv475CwdccaQnOsQQth/FeTjViPaOCckyFv5X/1gFhQD/ybAPxIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=OEQ8Hnp7;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA4D3606A32C
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 10:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA4D3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=OEQ8Hnp7
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so11544413f8f.1
        for <imx@lists.linux.dev>; Wed, 02 Dec 2026 02:39:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796207949; x=1796812749; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yuTpockUI/iHTdyYQPyv8PCpeDlBjFrRbQyb0eM4hu0=;
        b=OEQ8Hnp7E3FELuyiGH4LZlJ8kKfwZbLVitj9fspt9YOahBPEHG2TlznmddEzGA97g3
         5rd4a4OHUOupuFhzf+s7PKUSLZvXmXR0+WiQHLWmvY+hhUnpN5pg+j9/G0cxMyq39JQ3
         lZEd66x8SOi2fhpq+5oYnp9C8n+LrAk6yPpKM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207949; x=1796812749;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yuTpockUI/iHTdyYQPyv8PCpeDlBjFrRbQyb0eM4hu0=;
        b=ab88OH65nDxK6q1IETwYXbCwsMwrZ8NKHta9eJ0/TOrM4Gt8CDIBEKInBQXUavmzgS
         Nw7Ap1LlMxiLZDa9WqzpeU4uD3nGNYaf9/s87w1nKyPy6UstTRP1ZGEVacL3GB8z36sd
         1JxB7oBptXj9xsAx5EzWvHIeLf0wKSiZYmiqyRDeuj3mo2Q4AOMDkZvHazBBbu/JE6cL
         2TGcTZfsTduy2gksF2AqFbOYA3DMBkQW3LI+HRNVpyfnqCNRNUB6A0vJl+UJNR5f4pGJ
         JmkfeFr9T0GNv+FuCvGbL9nPgbWEzLl1Tf9D9Uup4vSokbNgPGSLF8DyilQtxlvKux7L
         oIEQ==
X-Forwarded-Encrypted: i=1; AL+hErG59BtBUYgj4EUF/U5+TVEFxSbuvBINx7RbDRpjo/VIrOcSZQmGEPFJQx4S54eu1xJUQr0=@lists.linux.dev
X-Gm-Message-State: APuU4Z99baCP4CS7Xo5Qp/Vn5WEsJspvPoFh3dG1NniyWkJ7fmPCYnwk
	FyxSHRJZ04oir4Z+0ImvDYb56+rQ2SpuqHtIhUbb6YHCWK7Oi2+jUrs/5/pPQ1LHhJo=
X-Gm-Gg: AZFdTZd9mma3mmvd0bFUxOyL6i0HlN3BXKKfKpZuFoYY/N47Qk7QnmREnHu6Q1OEbCv
	gahlFEg3nRg8kl1JCxoMw0quBbbqlBcgWaLFMOQiLjTCiIiHaNyFnM9r/9CeWYuhVo3ObUNdqSt
	I/78sPI63MUgfXVs113SDZbrekzxUbmS46y+eFXHJvuSjlNrkwrIOAuGjOIhgMostSRkzj2mBQ5
	a2bG6o98+HAx4pMGJExXNQxPhhFR+JRtNKgV6/Zrzsx4vr5gtOCWXnCXsWUKzo4tu+tA1WrJ8IG
	4IaTRPisf02vhgEaDkGfYsDOnhxtQpZ0gpAMVyWXqARgvyVstPENsaic5XDqxG4uF2KPXxWmgVg
	AbR//426B0ZYT78Y4P1WA3Lu2jzVVlW2FVmkNHW2HM74G+c3OvJDXY/rae3GChOe3gB781Ygmt7
	1DfNhefX/pdbpe8wpvFkaVB+qxRHkK6w2q9sZr7BtYRnPyejBqmtyAPymA12qBbQT1VHdjXfF5J
	gFNbU08qWVuAhOubQ/JsWo3A0MrpqSZH6DwvqMpLrtvhxetbBo7F/6coRrQWBkDJsRXDGLJ7/mM
	KyyixZ5T0JP6OzGG9pxsRutRFt+fUrZEWCQ3whD9E3bgAo1HG2s3dDDV5+exNI/iUZxJkuXKU7j
	1sPEd6QrY8dvrzwLuyHA4
X-Received: by 2002:a05:6000:26ca:b0:4a6:4687:2ce9 with SMTP id ffacd0b85a97d-4abad5ac73dmr77139276f8f.4.1796207949129;
        Wed, 02 Dec 2026 02:39:09 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm79130701f8f.11.2026.12.02.02.39.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:39:08 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: Valeriy.Yatsenko@bshg.com,
	simon.holesch@bshg.com,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Leonhard Hesse <leonhard.hesse@bshg.com>,
	=?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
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
Subject: [RFC PATCH v2 2/6] drm/mxsfb: Use the bridge connector
Date: Wed,  2 Dec 2026 11:38:50 +0100
Message-ID: <20261202103901.577431-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
References: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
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

