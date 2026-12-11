Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999745;
	b=0qcyIgPqsSWobGIWCRatq+XN7VxtKBRiBmntHAatooG0YA7yml4RK35EaQ5xIAKU8En5
	 sOf7uuR4TUuXA4zXtzE+T3wYKFfxCMcIqLOdHYuHRq+jZFlxR2oWtmeLWavgU1KUcyxw1
	 pLCWi/cIlUgwBrSw+bN/QJlggUafLu5YyKihj025jLjk62yeX0G3HuopZ3vKSanGop4N7
	 L589gQ/1uz37NEn/jL8j8fIJhudssrdwvIGvCcSdTK2oufEMxco0xw1DmRYKwpaXCTCKE
	 nmyvlKOMWpDjkGeamyi4v2cad2AZz+Fiv29chR/lcqV5FXIjDJJiR/B9lmcOITvftcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=;
	b=E+N8vZEo9ZSn7R44yLnJDFhkjNnf3DsFlWRRHEM5y07LFYSr1D2aBHfwZ6eeb26vYFQe
	 nTVyaqDIqeQsWeeHfSQfvyThaKtGbFaxsuLIATAaEhc1i+EcDYtRlEdmoLwXbURkU/YUu
	 l3E8p8nOc5DQM4AfiunqzLhD3nQIA+sTEluCp7lJWqhq+NyCSGQzhjUynxF/GO3h9xB3Z
	 PdyYQ2K2JxDBkJqH7A1S3Mxtko1ybP81I7fSdDyR3OEDVuFvQK5fYG7jEIq0cyB3Mlr1H
	 c2jeFaTuPIME8JI93TU0tAczcBtB++bMNFA5TadG5FzUtkcaiFYC63acAQBq/4CHB0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=AQ1jU3E6;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC09E606A693
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 14:35:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC09E606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=AQ1jU3E6
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so549268f8f.3
        for <imx@lists.linux.dev>; Fri, 11 Dec 2026 06:35:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796999743; x=1797604543; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=;
        b=AQ1jU3E6XCrmqqFSNr4ts/K2Eloai7WHL/TFAMP46PTgTmS8kXgtkz3MAIfclrifaz
         Sm14Z7uTJyBPzc9tnCYfOyttFCRMvGGHFf6wBzGQZXlv5CA3b4bB6/5X1k2uALwMlN3V
         eE1tuAAfYeFDr2exRsfX6amnCYXLl+pLGSTNM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999743; x=1797604543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=;
        b=Q8XbvzsyxvRqE7V6++Tj5M3URnDkUD76BHGYVhPBHlPhO5kkgvMzpcb0Y9+ryj5tAT
         NkgOzd3GAhk143PbGTE5luP2X6zddfioe4aaRWRTy1ujIANYgJpQRlUjsjSYUU7AzqwO
         cFn2f6IrKD8vyDUQQSPwDhquEI81i7BWpsGJIhaIkEG17ytJo++ey3lF045ZkZV6rTbH
         OgCO9k+7Miejhs1M9S1tPSqwZUKXsnMREbvSz2ilk9PAS+TmzqYZyD/sS8DxwOXIcvxG
         KtRcmH46lsW9kq0WGUlKcCFPfrbPepO9htncDb2+2OyAjJYUNaZj5/AJHP3nkzrzI7uK
         UuFA==
X-Forwarded-Encrypted: i=1; AL+hErFblexBR8+p7YnT28fDf+sn+92UMDHfvGpCVBjvTsac9YRcYgC5MyLB3gEbCjxmQYS5Y+8=@lists.linux.dev
X-Gm-Message-State: AB4q+uGPMm93XTJXAVN5LW8cBY1rcAe2imssXf6/aYa5K3VGzxqIBl5m
	PTeIqrg7zmq5pno+HUHEB5+5dR59Cwb6Zz8E+jbH2CDRkGyBiGnp/0jWUVEiHydTHxo=
X-Gm-Gg: AZFdTZcbIPkxRPA3HFJc5hcoX54yxKopyvB642EICKJac9TTYnxKTK6yYMr96BJhp4w
	zNGw5W46v21z9ByWFoSOOXnCp3Qa1RmV+jpbwEqPMJQgsuiWf812zJ+l2eLKvRcqTPDgBPwfq4y
	DYweMABhgxOus3GGTjevKI65X7akwwhuQO9PvJJdWiR91YEkMnON4DU4o754Cdk0I5dgUIYdEDT
	eesPlmqi60vsWVj2KfJCDX1PMU7VTN4nnw0vzkS16HlGVA0qy2usw9I8RcAXup9oh74tSdmZITJ
	6vrnSxPk24IQ8Nn9AcA0B+P9rwdCBau2TAk7YREWypHkyzTJqvpviFRjPdMvYPKBRDQvz7V5SOk
	K5dFWpvUz+3iPpEnKAjVyM9OXBUEuh7XFrol0o6AHrc400Wph/3OtYT3EqZf7z+wcu/l+yjvA7D
	nHV8VD27R8O50pE3xT2HNDfDGBQ5Vpjfv2cN7V+jRFRgWjUfc1gGI0DNBGkdI4eFZWtXmcvaJPy
	mDT0AxrhJkpQxnBWdu+y3kAS46iOEb8x9m5jTwF39vXInaN090g4b20ahnfr1VsV7eX9sn2GkiX
	15XwLpb12OTa83bXvfvGboFegud27CZoBeqEq9M1oE6q+cfsbxQzXO6kqmPvQ0PBNis75bpo5MT
	cMu88DvdcMuKVEL7BFbvlvPNXrzh7lnXwtJ8NR2tHAer7uKhb6WRxvkoqokUDCKxfvkjihybvNh
	6nzX6snox/hF6SNWdKGIn+R57gA1NU
X-Received: by 2002:a05:6000:61e:b0:4ad:2699:74ec with SMTP id ffacd0b85a97d-4e340285476mr5338277f8f.39.1796999743252;
        Fri, 11 Dec 2026 06:35:43 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-82-88-50-146.business.telecomitalia.it. [82.88.50.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm6229904f8f.28.2026.12.11.06.35.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:35:42 -0800 (PST)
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
Subject: [RFC PATCH v3 3/6] drm/mxsfb: Stop the controller in hw_reset
Date: Fri, 11 Dec 2026 15:35:08 +0100
Message-ID: <20261211143522.1625424-4-dario.binacchi@amarulasolutions.com>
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

