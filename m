Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562082;
	b=ljyFVBVsjIXdCCiSvp6VgSS0/NG+ilEgQcs7Srzpbbq5OkshCMOShrpHERw+QB7ThwWY
	 h5woJspKgbOb88Ah1JHspQEdXu3LM/xub3Zmn31lg1U6PF4rKcvs0fTB3gHF5Oar8JQeQ
	 s1IkygOiBphQB11IIFhvpreCbtcPxDlpq907Gq5592sjJI3JKn+WxAei3uWRYLwRVtleg
	 sa/txYzewpK0trTdn5V9wVC+F0G/uMG0RSmObgt3CECu91JsRvtNwAGDyft/vKOJItB3U
	 24FurVvYoeNdkcUDuVAhtCnCgXxKWYt/Ml0yIcU7uo+6e0XvnsQbjXuCz+fz8KAiatw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LaWcEPGbCgW0Q48LQgcPWiOHXyZydxvcI3tffeKnM58=;
	b=nrAo5vX4pD3mZyQ+PIjx8JPvBSD1gu7eeZwtJ6IDlZmIBoTKcczt3Gwrp+rilEO8jxYm
	 m0M3sVGK2YFm03gMFOmkfisZT+dK/es3A3ALyMkD9Hz9z2F5duH/Bq/9Oi9WGaWVVfEw3
	 srSImiQweoPVhSXimXZphnv9MyQaifmo4UQmMp3BLZZczCETf/g5gx8gdrV+SUkDVo7v2
	 kTcnpGlNkleSDMAM1trgtLDXHCJ6DF1r/LbZJBEiqrC0lL4lALZnYNJCW0KGxLexRHt03
	 YyyoorHIRdBtJX3dTwMhrcXDm9K+p3MKdv+qUDRquEPeiaIw/Z5Wy9Mdjym08tpQCkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=K7C3OO44;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9013F606A684
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 16:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9013F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=K7C3OO44
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so4082665f8f.0
        for <imx@lists.linux.dev>; Tue, 29 Dec 2026 08:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798562080; x=1799166880; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LaWcEPGbCgW0Q48LQgcPWiOHXyZydxvcI3tffeKnM58=;
        b=K7C3OO44toOmGWZ9PtrPiLbFS2ds1xdcK5BRibqLrJqUXqSSeig9ipXPsonfDiGSZW
         MC1J6Nm05vEU/azpcn+e81IDodxH/yfrUC29uucV6jYYpkOYicADAFnsjQTOKnnj2nJ+
         SRPIKToMFE0rtrmTh9lROCdJD4QPA8rIEiX/8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562080; x=1799166880;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LaWcEPGbCgW0Q48LQgcPWiOHXyZydxvcI3tffeKnM58=;
        b=MRs8N4aF4W7MO9+7CIdamfPDrs+tH7fa/RjQ7/BAIFdyOJQ6WuNm5l8gQ8Pxb52UzX
         oTE2Z4PSa8E6UtC+ibTXNztqZywR63S5XceN0MISay/zuHupUQnctD6NnEzIT9b1JXKL
         jqsvlxnFHOLU0WtK/YsyN8Axw2PNv8kjCOUsmJn6toYndg2RuEQrUvp51WJdv4IbGabu
         W/qpcJekD52qQJc1pxqfq03TikcXFJN3dIJoc7ftMt4PDUL1tCKoYxtJHjWopCyG+w8l
         6wpgP4mIGq7FLU9X+zsFHnMLo1H4pNPAmz4F958bsVXAD4ymepBHKtti2V6F5pGUUkGr
         L8cA==
X-Forwarded-Encrypted: i=1; AL+hErGKH6Z1AW66sFKzVHNpqKqXjo2vIzznftxQmuMNWn7egXySWHa1fi6tABVL3vglt0h27rU=@lists.linux.dev
X-Gm-Message-State: AB4q+uHegUu+qaSjttzON/0ho3vDkc2mNQaA5A70CQv+959jAI7pk9l9
	IdZ5QPv6OB03ovXMKzoWIKbgM4oJ/LL8BeNh/lgRtzBpm4QVtNDsnSiyGOeySu3dntA=
X-Gm-Gg: AZFdTZdL1DVPUqJSXk9FiG3/efnsG9fs7s4VqkXp5VA/UBT7LTH3rkCCp0WSrqxCJtl
	EiG5gj1IVbBQfvxmdknx+SsH5wg9+zA9FsfyL9ZTnFou7vQ5NpwwcwwO/sKR+s90006FOJWKD3o
	eRGGU5SWpoGfXTvJTxlccJxPPRj23qADuE+FuJaV+SztobzC+u43O6tThnPGFaaxiHaWu9vgrs9
	NHNsWJg/b4esdlqzlqdNEwCXvTb/EdX4ds5xIw3xHDDtFwR8AjyklZ2WZrNdIhm4okCrNrTqtnD
	h1bCwC48PoU2oXk7ie9trF1yqVxsS11LiLVRkvSkvzMl8p+dg63ySFShOK1pFH3E2WpeVF2PKwQ
	WiUo8wfejtSi/V/RUs79Ul6/yiHW4sUtMUDRpE2qJ0wEaDWNoaoWsGXEA6c46xyb3ZpfSP/t+A0
	9lC8TZdmLBaS8ek5ORc+OtIKlZ51x81NJqIcdlM2eW9C+K/5G39Ln08N+GD0OGDlF/b786Zld6f
	9/XXyrAABgTl7JoKjOdsmE8ohdKkMYxrKDxYbrEL0ho6LABPRtzDimpANHaekFTnPr810i44pds
	Cy/Fz2+/pam4Bi8agbr7D65wj7DIREwZ1vCAeMIOhYKHf8hZyBowEy8rqPSIPP9IGySCHOi1mX1
	rED8OfA1lIxNZG8pE9rsfEbGFdqlMJiSb0G4ySL60TuuFp4sDRQmChkmnHUxX3GJ+k2dyL4BxOB
	w1061bEswyTNXnAh/tyv6AJgQEH/Ogiy/QBsE7Y0l+7MTIYwPY1mCpmZeuRrfrdKISUg==
X-Received: by 2002:a05:600c:1989:b0:4bd:b2e4:98a1 with SMTP id 5b1f17b1804b1-4bdcf8aae73mr361382515e9.14.1798562079923;
        Tue, 29 Dec 2026 08:34:39 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm851597905e9.13.2026.12.29.08.34.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:34:39 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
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
Subject: [RFC PATCH 2/6] drm/lcdif: Stop the controller in hw_reset
Date: Tue, 29 Dec 2026 17:34:09 +0100
Message-ID: <20261229163429.400131-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
References: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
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

 drivers/gpu/drm/mxsfb/lcdif_drv.c |  2 ++
 drivers/gpu/drm/mxsfb/lcdif_kms.c | 15 +++++++++++++++
 2 files changed, 17 insertions(+)

diff --git a/drivers/gpu/drm/mxsfb/lcdif_drv.c b/drivers/gpu/drm/mxsfb/lcdif_drv.c
index 8e263e6589e6..4849326eea61 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_drv.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_drv.c
@@ -26,6 +26,7 @@
 #include <drm/drm_gem_framebuffer_helper.h>
 #include <drm/drm_managed.h>
 #include <drm/drm_mode_config.h>
+#include <drm/drm_modeset_helper.h>
 #include <drm/drm_module.h>
 #include <drm/drm_of.h>
 #include <drm/drm_probe_helper.h>
@@ -38,6 +39,7 @@ static const struct drm_mode_config_funcs lcdif_mode_config_funcs = {
 	.fb_create		= drm_gem_fb_create,
 	.atomic_check		= drm_atomic_helper_check,
 	.atomic_commit		= drm_atomic_helper_commit,
+	.hw_reset		= drm_mode_config_helper_hw_reset,
 };
 
 static const struct drm_mode_config_helper_funcs lcdif_mode_config_helpers = {
diff --git a/drivers/gpu/drm/mxsfb/lcdif_kms.c b/drivers/gpu/drm/mxsfb/lcdif_kms.c
index c67f58a408d0..f9f72b9cbd8a 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_kms.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_kms.c
@@ -589,6 +589,20 @@ static void lcdif_crtc_atomic_disable(struct drm_crtc *crtc,
 	pm_runtime_put_sync(drm->dev);
 }
 
+static void lcdif_crtc_hw_reset(struct drm_crtc *crtc)
+{
+	struct lcdif_drm_private *lcdif = to_lcdif_drm_private(crtc->dev);
+	struct drm_device *drm = lcdif->drm;
+
+	pm_runtime_get_sync(drm->dev);
+
+	/* The bootloader may have left the controller running */
+	if (readl(lcdif->base + LCDC_V8_DISP_PARA) & DISP_PARA_DISP_ON)
+		lcdif_disable_controller(lcdif);
+
+	pm_runtime_put_sync(drm->dev);
+}
+
 static void lcdif_crtc_atomic_destroy_state(struct drm_crtc *crtc,
 					    struct drm_crtc_state *state)
 {
@@ -655,6 +669,7 @@ static const struct drm_crtc_helper_funcs lcdif_crtc_helper_funcs = {
 	.atomic_flush = lcdif_crtc_atomic_flush,
 	.atomic_enable = lcdif_crtc_atomic_enable,
 	.atomic_disable = lcdif_crtc_atomic_disable,
+	.hw_reset = lcdif_crtc_hw_reset,
 };
 
 static const struct drm_crtc_funcs lcdif_crtc_funcs = {
-- 
2.43.0

