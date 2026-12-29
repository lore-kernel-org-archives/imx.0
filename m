Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561100;
	b=ikYPUzE93gVdjxetVLUpZ3qPE+Tq5CD46iXN64uIsagtNYusllji6XzW7yo+iwhQL+u5
	 76rboKCy1hIVLePdXafMFipi0bsfT8dgeHzG+yX6tuqufivCE1V39yR+C/t+QaP+bbqmj
	 wdCpj9bNtylWEaEl/YpHyhQM9WRkGgtFRa5eOtIdAf00/kScWMPnnZ5sKhH/ZB6tBuevL
	 pD8t/gNIXiirC8k6kropDjJEH9t/CQfijKOeb6yedxmkMcr69U0Kk6a5iW5kjQE9hKzHo
	 M3iriU0Ww2SnimaJ/f65PJBmFyOVWjaNfyCuNq0cap/tag3eOFXiLU2IWvXwkWUYZcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=;
	b=sY/OX+pXMcnp0IFooDmUT9WuwJeplZpTTP7t5jsK8X4KgHcig9q3HhkUHkv/usJI20K8
	 kOo6VxUlkLMaeAGO6zIc9T2Km85pLS2cKjIUs8sRMif3UWWUB8UdjHS2svrt2Z3jIMeAn
	 Z+zYbQU/gLW3d0TjSW0LDc/FdfatLnSfzSs/yPjH/bnncf+GK9z+Wz0ap4E2LMeONGHR1
	 yH3fDtWcFiRyrZAutnNyC0tMgVtpZSOT4Im811tc9N0V+3enGiQSgeNjNgbMCAf76WowY
	 pRwZ+Cuzs86+24YRgZaqrTrqTPeE9/hZtG7abhqWR27isemKScP6vd+g6aGTR6IIFpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Qp5HAgu0;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2D93606A68C
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 16:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2D93606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Qp5HAgu0
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bf34cbec06so14267755e9.1
        for <imx@lists.linux.dev>; Tue, 29 Dec 2026 08:18:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798561098; x=1799165898; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=;
        b=Qp5HAgu0J7KwiDBrb1qK23CAg2wIjSElvRKW3n0U2KjzsC9wgDYNt8Kg+R4L2MmHPD
         99vqI5XCyFGUMtz07t7QA7MO/L7Hl4OqnWTg0iy9dILFDQxrLimzgVSlmT8fZRuMh2mW
         vDEAYweHeG9+85lHhkjHAFP8mkTGsPmrcaiZQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561098; x=1799165898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=;
        b=DJ2u0NuM69slhY+xK0o39QL4YbQ6CEGP1WLhG1hXCBRV3egB6z/w6UdRYmTcNuSS4h
         iYBG4ivM+vQSj5eJO7jV0VtezMJGjwOeIfGH8fd96hcu5JqbeByO1ldQHg7ltyMarbmU
         lB5DHC/zFjTeLDYbyALdXtYEFw0ilM0kKeE4wpCPz51haqX5bG0kJsygB57u304zdbro
         re5FZrmn9pPj4FVmDmBpMY9PeCkuA5AXAoXYuZEB9kQzUMXf3ShDiV8H8SeTbicW1NWT
         xVfjDZwtEVdYVLB9qAHFzKriZ31AwTVL0PqJtlGHHhtRNhodB2Ce0L1VjO7Ap1tly3tf
         chPw==
X-Forwarded-Encrypted: i=1; AL+hErGhyXW+/iGVXxiZvmISdMgeFTv9qfRAZOvDr4MbaWGCr+f7oSjpjS+2re0TALhu/rCC+6I=@lists.linux.dev
X-Gm-Message-State: AB4q+uFm6ObiQXl+YDFEqFHq0MBoUgdGFv5RhWHitkTmoGpdrfEvL1ZD
	MN6VOrdTkWBs1+bP1S1yD2AGNanG7EnopQwA05elfHMias5N4pFyccsF+/me80f+HHw=
X-Gm-Gg: AZFdTZcWnnfubux8AptDAKJAxdvcRgyOV7eFxtq4lWMpUflOL8NHy8rNMrbHYGP6gUE
	wBx+Of2KVMsHZVo3NwL8cjlN+bjCi0ZK1GHns0/PiXxckNzxuA1g8tNN4sFShPlks/U7UxZnkVo
	9TtsCsfUurLv5LkcF2j9eSa2yaQvYqeqMtVrkcp4syJIKy18pZdD3U1qw6403jaycTy2SO5eRb9
	4XKABEFKO0qb3K9s9tBJbW2b2f60LqMh31Y3LFOcC9ru5SxGRaMAj8YOR3nICrmuEWFekVa119I
	O3cnYW5Fj6L6k1kDdKdb/lnv/3wc9Lf1n8351DTF0/sMoQoOtUxLerNNrTuz76KiGiCwMpZDr/j
	QK8Gy/FVxVHsNppds6KIijL0lyD9K1+q82uJ5znUHLqBVahHpbia3JQyDD3yIQzgAzhT/z0GVCt
	8d0iJzDBViTaWR229aUJyHcdZhHO7DfnwhMX2b6Wu4ZHnYx/2LUFNlX/PWP1JKdKOgviKXPim52
	c35Y7eZX8XDdWy/0okL8V/OSv/VpiE9QgiXqpBXB1kHVdimdxEAK+893DTD/YGGAV9oDBRdSnT8
	7BgoklUXRbgzvSuNGFa3+saqNkBvgAUSBZAq/xcVdR3iDruu4l1e8H4Ww86Rx4oWuGe3Q48yX5J
	B3icZfobWef9oAwOKFL0qhpOZ2ZVdJGvCn6IFyMrfDyEDL43Tvqpcq0+E0AWfOXXXf2UCmgfoc7
	md3nnafogcUCwB0f/zxohxbuM0Uxlr0Yds9rYw4M6Db9kG
X-Received: by 2002:a05:600d:82e3:b0:4bd:d38b:41fa with SMTP id 5b1f17b1804b1-4bdd38b463dmr358812845e9.24.1798561098181;
        Tue, 29 Dec 2026 08:18:18 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm651180005e9.1.2026.12.29.08.18.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:18:17 -0800 (PST)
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
Subject: [RFC PATCH v4 3/6] drm/mxsfb: Stop the controller in hw_reset
Date: Tue, 29 Dec 2026 17:17:59 +0100
Message-ID: <20261229161806.384921-4-dario.binacchi@amarulasolutions.com>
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

When the hardware state can't be read out, a controller left running
by the bootloader is reprogrammed while running on the first enable.
Stop it in the hw_reset hook.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

(no changes since v1)

 drivers/gpu/drm/mxsfb/mxsfb_drv.c |  2 ++
 drivers/gpu/drm/mxsfb/mxsfb_kms.c | 33 ++++++++++++++++++++++++++++++-
 2 files changed, 34 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/mxsfb/mxsfb_drv.c b/drivers/gpu/drm/mxsfb/mxsfb_drv.c
index 43d5590b1829..f0d4739f860f 100644
--- a/drivers/gpu/drm/mxsfb/mxsfb_drv.c
+++ b/drivers/gpu/drm/mxsfb/mxsfb_drv.c
@@ -31,6 +31,7 @@
 #include <drm/drm_gem_dma_helper.h>
 #include <drm/drm_gem_framebuffer_helper.h>
 #include <drm/drm_mode_config.h>
+#include <drm/drm_modeset_helper.h>
 #include <drm/drm_module.h>
 #include <drm/drm_of.h>
 #include <drm/drm_panel.h>
@@ -110,6 +111,7 @@ static const struct drm_mode_config_funcs mxsfb_mode_config_funcs = {
 	.fb_create		= mxsfb_fb_create,
 	.atomic_check		= drm_atomic_helper_check,
 	.atomic_commit		= drm_atomic_helper_commit,
+	.hw_reset		= drm_mode_config_helper_hw_reset,
 };
 
 static const struct drm_mode_config_helper_funcs mxsfb_mode_config_helpers = {
diff --git a/drivers/gpu/drm/mxsfb/mxsfb_kms.c b/drivers/gpu/drm/mxsfb/mxsfb_kms.c
index bbc2a2df9f16..96cd80c6e76c 100644
--- a/drivers/gpu/drm/mxsfb/mxsfb_kms.c
+++ b/drivers/gpu/drm/mxsfb/mxsfb_kms.c
@@ -35,6 +35,18 @@
 /* 1 second delay should be plenty of time for block reset */
 #define RESET_TIMEOUT		1000000
 
+static void mxsfb_hw_get(struct mxsfb_drm_private *mxsfb)
+{
+	pm_runtime_get_sync(mxsfb->drm->dev);
+	mxsfb_enable_axi_clk(mxsfb);
+}
+
+static void mxsfb_hw_put(struct mxsfb_drm_private *mxsfb)
+{
+	mxsfb_disable_axi_clk(mxsfb);
+	pm_runtime_put_sync(mxsfb->drm->dev);
+}
+
 /* -----------------------------------------------------------------------------
  * CRTC
  */
@@ -205,7 +217,7 @@ static void mxsfb_enable_controller(struct mxsfb_drm_private *mxsfb)
 	writel(CTRL_RUN, mxsfb->base + LCDC_CTRL + REG_SET);
 }
 
-static void mxsfb_disable_controller(struct mxsfb_drm_private *mxsfb)
+static void mxsfb_stop_controller(struct mxsfb_drm_private *mxsfb)
 {
 	u32 reg;
 
@@ -221,6 +233,11 @@ static void mxsfb_disable_controller(struct mxsfb_drm_private *mxsfb)
 	reg = readl(mxsfb->base + LCDC_VDCTRL4);
 	reg &= ~VDCTRL4_SYNC_SIGNALS_ON;
 	writel(reg, mxsfb->base + LCDC_VDCTRL4);
+}
+
+static void mxsfb_disable_controller(struct mxsfb_drm_private *mxsfb)
+{
+	mxsfb_stop_controller(mxsfb);
 
 	clk_disable_unprepare(mxsfb->clk);
 	if (mxsfb->clk_disp_axi)
@@ -433,6 +450,19 @@ static void mxsfb_crtc_atomic_disable(struct drm_crtc *crtc,
 	pm_runtime_put_sync(drm->dev);
 }
 
+static void mxsfb_crtc_hw_reset(struct drm_crtc *crtc)
+{
+	struct mxsfb_drm_private *mxsfb = to_mxsfb_drm_private(crtc->dev);
+
+	mxsfb_hw_get(mxsfb);
+
+	/* The bootloader may have left the controller running */
+	if (readl(mxsfb->base + LCDC_CTRL) & CTRL_RUN)
+		mxsfb_stop_controller(mxsfb);
+
+	mxsfb_hw_put(mxsfb);
+}
+
 static int mxsfb_crtc_enable_vblank(struct drm_crtc *crtc)
 {
 	struct mxsfb_drm_private *mxsfb = to_mxsfb_drm_private(crtc->dev);
@@ -493,6 +523,7 @@ static const struct drm_crtc_helper_funcs mxsfb_crtc_helper_funcs = {
 	.atomic_flush = mxsfb_crtc_atomic_flush,
 	.atomic_enable = mxsfb_crtc_atomic_enable,
 	.atomic_disable = mxsfb_crtc_atomic_disable,
+	.hw_reset = mxsfb_crtc_hw_reset,
 };
 
 static const struct drm_crtc_funcs mxsfb_crtc_funcs = {
-- 
2.43.0

