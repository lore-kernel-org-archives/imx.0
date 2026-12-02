Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207953;
	b=s020NhPR4AYUpjrRuGcLIuXiWvVqz/SgYOr72ldn8kkkti0x0OZvjtnBLBVOMVdlPLN0
	 4g17oWj8E3w8RG5E9MALtbfwqMkuxs3YSQEAvOr19J7/14DMzjMyYqIr45z9pZ6tu6QcM
	 QhGU7CmX3ievW3uz3bLCLqKL1kETJqUmcS5FvP5WNtZhOnKZSQQ7B+btnQio8xoXs6BOo
	 2k48oJsIEXq25Xkmo7jlb+IU0hl4RV/wr5kywK8EilmIIzZWueX9vqMQWz70i5liHmisZ
	 4B7+dJbur6D9JeMuT3IrdyFgBe59XFdIjVvUhUP3QyGXLXVGJ4zLREuE7MV1jpHjs9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=;
	b=qYIWjIHp5ZeBstNtCEK5KVSEKlrY8fnaAlUeKgzO0QPtkUDqzHcJr0UfvKgsrNCfW2s/
	 0G6xobS9Gyct6amnIy8rCDc/84Lt1FTcB5rTpVHH6BwXo8R6v1Az6I1JpFSfAoNd8iTZi
	 N1bXEEYAXOj243Mg8DSVGY+YyuWmzrYKJk1c9aGSO41prH8cKJqSxegP6Sqq3cN2gzlku
	 sYhdgddce9uU3/594TKIYpZe7Z0fRSUqlbkvAy+I9IwII8PrEqMPE+pLOGpodlPnf7HEb
	 eLk6y4LhMpAObZfiO0cS7PBRRvSR1nIFjtBrj/Zh5FJugpcEhaz2zr2mOVwr7ezVhRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=LWNkeTFY;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27377606A683
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 10:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27377606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=LWNkeTFY
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-49412eb1474so8663333f8f.3
        for <imx@lists.linux.dev>; Wed, 02 Dec 2026 02:39:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796207952; x=1796812752; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=;
        b=LWNkeTFYK3FFOY0A74FwBqtZgUc4MgCMOtpEUDnmQXK1GOUIeStzxEorp0xWxaNMbB
         6hLGIowoLRO7vkFiFs6RwnOBs98qmRxGDskOJ3VVXcL+84IlfCRYwm7rpf7YPLegvSjV
         +EEzEdYIAruvHd/oOFaO0NLfMWPh8KuQ9wa+E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207952; x=1796812752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n3k3gXe2MjZ7lBJioUW+TT8D90YEriCy/cag/z1oe9s=;
        b=KqndztGkGoZZSepyH82C5QG5Rm5uIO0K17v/OJPa23QUJN1Yy6aadlffJvD/ed0TNV
         0x5Wmw8BXGwX9DNs85E7tU20RGx94tCctwuJVeFECs2P1qNpULtAv5f84aU5ED1RbHF1
         K841bpkBS4JfdpCultl+5KF7Q4i51J/KQoiOLwcxk5zprRNO7azMeBEjlDl+PjVfJh6m
         p8HYGRMc+vYG/FCRWXSjN3nnFt/cwX+bP4ShC94YmwZtMTsl8Mr4a7RaToDlbQCAXmPb
         ZOluitU0rl8VyeqvNJHfDcRnywF6Wzogp+6PQAz4ZKt+751+K/5u9v/ycyi7vOgu2ZQg
         YGbg==
X-Forwarded-Encrypted: i=1; AL+hErFgLP/Uv4CQ7kMR5aJ8pNarzW3A/9DTAs9uBQ8ocQthrUxIM6G1teUHOXQc0qTmL90dMyE=@lists.linux.dev
X-Gm-Message-State: APuU4Z/+92yajSLl5TdgcGpufHhBxiLU7X48gY47OZ44jhHLohSEFHNL
	pn5j8Zz+RWGecqIbtVMs9ukltWdeXH7I0sYVUd8OUHbqEFgN8xo0pCYgnjscnDs6zB8=
X-Gm-Gg: AZFdTZcKXF+ed6X1UxFYmXcHJWYrNRL7lNWRMW/FEHMLytybwki/iLrCAx2/heW6lDq
	z93Bp4CB7GmS0k672Ay3WwYRv4RnoJQSUfj/eDTKVmdoH6o8jirLc40Zx6ll2BED/OhJibpz9oH
	bWIM3HK7MSkvKgVENDipdPghc7eITwwLTtHGPeOBFlkmp8UVmyY128tx8kxRAo+VaBUjX7gti+x
	1Umm2lC9ousmOW7Evc8rt3cJnVd2gwlCOqxUgmXn3ZXydsCPBULfSEBaYymx6y8U8ho3C0DjS7J
	nORvZ+XfEFrLse5M2H5zzljnW7n4roo0nWx9O/Th7hfcT6rJWzsLYR+GhXHpiuxnQsPgp1pGWqY
	LCkmnF29zUJLy3Uicy2jKYqT6pOvt2rRDCf1fzX9ZgXLEOKEkVPytVFGOFcd80LFjn2rLJJ3cqg
	kB+EMK34FBg7BIKOaZ+A8+WcpbPgwhvq4s3YHYclHbPc4Eqd6yYWBBdAzDJjf1We0aQHRbNuVqY
	wkVwT37hXfCE+4D4+VMEhXuDFcbW6SGucjVIUDYhJ0re7VB5zK7ZO1eAc22EpLSEeIWGInnS0IN
	d0EhgZGcw+2dsM/QSUTz1sq59dHUurI4skqlHQ11Tn9uSWNYIwqBiOsxtj67pFzHocJuPPY9p7P
	d/5x22oQFlQpY+5kB4Eka
X-Received: by 2002:a05:6000:18ab:b0:488:7787:469d with SMTP id ffacd0b85a97d-4abb47b24dcmr76182671f8f.25.1796207951573;
        Wed, 02 Dec 2026 02:39:11 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm79130701f8f.11.2026.12.02.02.39.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:39:10 -0800 (PST)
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
Subject: [RFC PATCH v2 3/6] drm/mxsfb: Stop the controller in hw_reset
Date: Wed,  2 Dec 2026 11:38:51 +0100
Message-ID: <20261202103901.577431-4-dario.binacchi@amarulasolutions.com>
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

