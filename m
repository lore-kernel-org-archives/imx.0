Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980610;
	b=JvpFT5y95ft9dUZTAPLQQdJoWqyg10j9NRTVyxwKoVaz9JF2DaA2xkJStIbcFWoOpeQh
	 6onrfrWzSAmgkTrypvPjMKvtWSyNT+flb8pGlP1CdQLG9oAg1c/Swm5Qoh9XvPLhCCs76
	 amAKuYk9rpYwL35e90evMYe4c3ntptgcPeuPn0GGu3JXeqC6tR7uerZuV6GYoQwtK9K5j
	 MkYvHE+p97OBOotfVTGwdROYPeh4yET2rK5Ho4TMrxmZwLNNz4POf71rr9eRO9bgO/uNT
	 2AToIgasxziZzaH+a2Giyuuqp5YF5G7FmmCq3+rB36M2Fgp0iclSJNF+uorwB2DpNdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+0Kmg8TaQ8aA/3jgyhSjPwBjMgNEGbZ4N4qDrkKLScg=;
	b=TjpgowXP/hhY8igGSMr/D85ysehVDEdSxXjl/AFnwvjym6YCl/zlNVBnr8fuqZPJb+bT
	 DBDfOHYSqJm0wF3KV4ZC3V5PXkYpP6ncc6ZiYSs5qkp/2S1JJCTWATUnDpEi1148mG4Kf
	 /jRoftsUUr3jFr5zLgjVBxee9GLCXBPLj7YUmwN8eUa1Qu9RiKhZ5UF4VSCS0FaXF5Lxs
	 shQo9FPNkfGnPXVsNIQCmrdVEinXgVRyME0X5FUv0OX+f93ope8xDXNxcw8KY2J4gwaWr
	 soeKGIlcmOU67KKR0ytUiXScjlVlkxqzoNZer0KXJxAKaeNRVMw4sRkBXzirhxHOgdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B57ro9V+;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA4C9606A31C
	for <imx@lists.linux.dev>; Sun, 29 Nov 2026 19:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA4C9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B57ro9V+
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3ae0a5c1715so93491361fa.1
        for <imx@lists.linux.dev>; Sun, 29 Nov 2026 11:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980608; x=1796585408; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+0Kmg8TaQ8aA/3jgyhSjPwBjMgNEGbZ4N4qDrkKLScg=;
        b=B57ro9V+h09dDWhotmFxf+QoztmnehLVaS0rgHUbvjETlsyN/amuJXrk672N6uSu/N
         n/CO7cIh3uoCBlbhyCezebLWnRg43VVXmSPETuJyhr3d+2f6PS6nkO/aYUurZ7c+lFTa
         dctaVoI0Q6wuR+1gXBt2CI7u+rh3ldOBywV6f5wlhcmcFAsJ8TjHgiC0mOrb6c4orZOa
         ufgbU1NpK8oSatG5qGMGadEJwxiLUqcOawrSLucdDMfsBp+iOsnit6gIdkfRH8w3wz7y
         Hd81uzBR3U3OdLCW3Y+hUac5h2YIJbNXEHxbZHUTPCh67bVQnd3Uw3wJQN9diHT7aqDb
         C6Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980608; x=1796585408;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+0Kmg8TaQ8aA/3jgyhSjPwBjMgNEGbZ4N4qDrkKLScg=;
        b=H713YfCnBsW5kzuuB73X8p4hPD+yNCzZD1x2z0rxErKWpfeV3fylXT53+zmSKrddmY
         H8lteAe3BKVqPu2tAKSpNI0LKT835v/yEKxGSj8RSXBw5mMKwrhgR5xOFb1YuTwIrE2z
         zT7EQgBgWOxqaE4gMEy0hcoBfju+c6jygmCy12vCZrNa1HF6dgAqU0XWnhh0Ic+g7N1e
         8H5rN7m5CWasjJxRklfOXeZ6hhP0wXBV6DIxNmil+yVUch+5V1kRUktIFk8Yu0Gk7hpq
         sg0+h5Oj+12Va9BQu0eNEJ3EBpYMMTJ1WJiinsqXkuUZN1Ey0zU2ynf7t0Jy/AzcO5+i
         9jMg==
X-Forwarded-Encrypted: i=1; AL+hErFMQDWvui80H8TwHKBFYL3o8jgzTJX9fLlMa0h3GPxxoiQJmXx7+ANkSpr5qxe0sLuV8jQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z/zpOdmKkbfvZYy5yO0UFp4/WbclWCMK1yuN3rtKKoblhIndzeS
	dbvZ3nvXUOxqlfA/bkVD9Mq8rrmfDzH7uP/JPIszKdD9rMeduigTd2wf
X-Gm-Gg: AZFdTZfT9YpcI4Pap65/1pqMxLS5N+x7TSMcLmtHqLE8i+9Rimm1NJMThnU8gXH0Bg8
	p76WovhVUDrWwkxMe0ZHNg+P2InNeb1rzbXmvvN/lPr0hnyyQOV/jipoc5x10Me+jSZrrpmlk41
	shj2O6/mReOdOFYm4BIXxnqXXm/Dznl6rHyZu7mxrnm4/gHODmkufOzN6vcZageBVL+/g/Xmou7
	z44k4rA7lGbSVRuyY0QuzBA/SRcVUzlJw1h5t9Kbny6kykSrdN871SzDUe9iKkSmzUKJbpJTN+X
	RFR4V1hpc15CyuoKj1UFUsLaQL1Z2KQ3nzTQpKbZ5M9fST1DzyIZAKo3yLGLiYOYLwzlxyW54Nj
	3UMze73laFmZL+kvYOo2ys15oS1mEYItZE/Py+wgGFCQS0ysK46ejQrHgzJjQVqcIW5TWZ9F9/o
	cWnsUp1n0aP7QPBkXWEebcYOzRiHQkZB4SaD4cvu+xA14uKGk9E75j4134piWosvP7MUItFy7ed
	rXt+IKd32ExtD6ENLjQW2PE5WaQwBU4VR2bU1mUNXuEkyL46V10e/Hmzvjv8cev2wR4HKp5OKpL
	LZaDVcOiITIJejr1mBDsEovkD/vK5w==
X-Received: by 2002:a05:6512:10c7:b0:5bf:ec95:41c7 with SMTP id 2adb3069b0e04-5c1bc6f6aa8mr7707361e87.1.1795980607851;
        Sun, 29 Nov 2026 11:30:07 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.30.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:30:06 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Marek Vasut <marex@denx.de>, Stefan Agner <stefan@agner.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, dri-devel@lists.freedesktop.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: [PATCH] drm/lcdif: Skip register access after a failed runtime resume
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598033666.2.3849271342627054474.pattern-ext-068.7@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On i.MX93, a MediaMix power-on timeout can fail the LCDIF runtime
resume before the power domain ungates the clocks and releases reset.
lcdif_crtc_atomic_enable() ignores the error and writes LCDIF registers
while the device is still suspended. DRM has already installed the active
CRTC state, so plane update and flush can also reach the registers.

Use pm_runtime_resume_and_get() and return on failure before programming
the controller. Track successful enablement to guard plane and flush
register access and to pair hardware teardown and the runtime PM put
with a successful enable. Send pending events immediately when scanout
is unavailable so the commit can complete.

Source review traced the PM, DRM
commit, and teardown paths. Both LCDIF objects compiled on ARM64 with
PM enabled and disabled. git diff --check and checkpatch.pl passed.
Runtime and hardware reproduction was not performed.

Fixes: 9db35bb349a0 ("drm: lcdif: Add support for i.MX8MP LCDIF variant")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/gpu/drm/mxsfb/lcdif_drv.h |  1 +
 drivers/gpu/drm/mxsfb/lcdif_kms.c | 33 ++++++++++++++++++++++---------
 2 files changed, 25 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/mxsfb/lcdif_drv.h b/drivers/gpu/drm/mxsfb/lcdif_drv.h
index 61483a4e058dd..35dcbb5f56728 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_drv.h
+++ b/drivers/gpu/drm/mxsfb/lcdif_drv.h
@@ -29,6 +29,7 @@ struct lcdif_drm_private {
 		/* i.MXRT does support overlay planes, add them here. */
 	} planes;
 	struct drm_crtc			crtc;
+	bool				enabled;	/* controller on, RPM reference held */
 };
 
 static inline struct lcdif_drm_private *
diff --git a/drivers/gpu/drm/mxsfb/lcdif_kms.c b/drivers/gpu/drm/mxsfb/lcdif_kms.c
index c67f58a408d0d..9e957e87035cd 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_kms.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_kms.c
@@ -519,9 +519,11 @@ static void lcdif_crtc_atomic_flush(struct drm_crtc *crtc,
 	struct drm_pending_vblank_event *event;
 	u32 reg;
 
-	reg = readl(lcdif->base + LCDC_V8_CTRLDESCL0_5);
-	reg |= CTRLDESCL0_5_SHADOW_LOAD_EN;
-	writel(reg, lcdif->base + LCDC_V8_CTRLDESCL0_5);
+	if (lcdif->enabled) {
+		reg = readl(lcdif->base + LCDC_V8_CTRLDESCL0_5);
+		reg |= CTRLDESCL0_5_SHADOW_LOAD_EN;
+		writel(reg, lcdif->base + LCDC_V8_CTRLDESCL0_5);
+	}
 
 	event = crtc->state->event;
 	crtc->state->event = NULL;
@@ -530,7 +532,7 @@ static void lcdif_crtc_atomic_flush(struct drm_crtc *crtc,
 		return;
 
 	spin_lock_irq(&crtc->dev->event_lock);
-	if (drm_crtc_vblank_get(crtc) == 0)
+	if (lcdif->enabled && drm_crtc_vblank_get(crtc) == 0)
 		drm_crtc_arm_vblank_event(crtc, event);
 	else
 		drm_crtc_send_vblank_event(crtc, event);
@@ -547,10 +549,15 @@ static void lcdif_crtc_atomic_enable(struct drm_crtc *crtc,
 	struct drm_display_mode *m = &lcdif->crtc.state->adjusted_mode;
 	struct drm_device *drm = lcdif->drm;
 	dma_addr_t paddr;
+	int ret;
 
 	clk_set_rate(lcdif->clk, m->clock * 1000);
 
-	pm_runtime_get_sync(drm->dev);
+	ret = pm_runtime_resume_and_get(drm->dev);
+	if (ret < 0) {
+		drm_err(drm, "Failed to resume LCDIF: %d\n", ret);
+		return;
+	}
 
 	lcdif_crtc_mode_set_nofb(new_cstate, new_pstate);
 
@@ -565,6 +572,7 @@ static void lcdif_crtc_atomic_enable(struct drm_crtc *crtc,
 	lcdif_enable_controller(lcdif);
 
 	drm_crtc_vblank_on(crtc);
+	lcdif->enabled = true;
 }
 
 static void lcdif_crtc_atomic_disable(struct drm_crtc *crtc,
@@ -574,9 +582,10 @@ static void lcdif_crtc_atomic_disable(struct drm_crtc *crtc,
 	struct drm_device *drm = lcdif->drm;
 	struct drm_pending_vblank_event *event;
 
-	drm_crtc_vblank_off(crtc);
-
-	lcdif_disable_controller(lcdif);
+	if (lcdif->enabled) {
+		drm_crtc_vblank_off(crtc);
+		lcdif_disable_controller(lcdif);
+	}
 
 	spin_lock_irq(&drm->event_lock);
 	event = crtc->state->event;
@@ -586,7 +595,10 @@ static void lcdif_crtc_atomic_disable(struct drm_crtc *crtc,
 	}
 	spin_unlock_irq(&drm->event_lock);
 
-	pm_runtime_put_sync(drm->dev);
+	if (lcdif->enabled) {
+		lcdif->enabled = false;
+		pm_runtime_put_sync(drm->dev);
+	}
 }
 
 static void lcdif_crtc_atomic_destroy_state(struct drm_crtc *crtc,
@@ -697,6 +709,9 @@ static void lcdif_plane_primary_atomic_update(struct drm_plane *plane,
 									    plane);
 	dma_addr_t paddr;
 
+	if (!lcdif->enabled)
+		return;
+
 	paddr = drm_fb_dma_get_gem_addr(new_pstate->fb, new_pstate, 0);
 	if (paddr) {
 		writel(lower_32_bits(paddr),
-- 
2.34.1
