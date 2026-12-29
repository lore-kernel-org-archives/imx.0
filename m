Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562088;
	b=3t02t9uTFuO4ug6L5TfsCHGCbe6x2irGp6NK7b4uD74a8tj4YFtRGV32etXpuUoR84VP
	 wKwp8YpeR3VG+iOdmq3OycuioMQtNcdpxqhGVwNOB66u6nKlVNnMZR7d1UXVomDY1x99p
	 XyYhkHV/lSRDsHZYOOZWQyKqk8so6qs1JSPqJDBXA0ZhKik0Uuf4Nx3VTHetGW9L4AUx1
	 k4Pxs/ZsUMFHmqwoNsY9LzHW6nzUREDkFsz6A4vkPXvfC4+zBnJ2aYvHqV0DMbVVbjY5Y
	 HVNDZEi7X2Nn5wnWP216EvIOXJanWkYej9JvLjrhJQFsN1zhqAqLjWBBCSJedkkBEtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rDCd0S8GCaCGAr27bUUj/EHkYcrrgUxfLH1v742ACcE=;
	b=fp/p+o145f/JJMnRnUhzN21YpfhMj+tqq90qpsCcWbk4KhH6YWFjKMdUvfGgyIOywxHW
	 P2uTIP3NZETVntllCa3gdxyVH+nYwONf1QkoZ1RcAi+zV88g3WAdhHbQeH5C/2ulr8r7Y
	 vzXcr9BF88ZLmEPCQukXB9E///9r6v22g7aiOXGnsfEV2l1Hf2Wawt5mEePCzETwONyCt
	 64GjqE9rpKOdG0od+PTcx9+eandPPUiuhbliyIOUJj4KkD8YeJYEJ5l9X3w5xZUCKJENt
	 /XWAsyPD/v8D4nULX0nW5fUPSwvtMojgz4Srh+F+Z15drrHejOFZrM5bJ0ifRiPuAZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=jZx9HZie;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A388606A68B
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 16:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A388606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=jZx9HZie
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so44538925e9.2
        for <imx@lists.linux.dev>; Tue, 29 Dec 2026 08:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798562086; x=1799166886; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rDCd0S8GCaCGAr27bUUj/EHkYcrrgUxfLH1v742ACcE=;
        b=jZx9HZiedZoqF8YAHpQ5y0qFZ9DRVhcUKUUN5bxbR1Ue7fBz9G+EMu2j25Wrs2dwky
         wIzb75SkjvOxdCIoAN9CP8EhDS6g/rGWqcJzQBgvE7O5A6jf6PC1hEIb1Gj4ZvOhBdsO
         /uBF2/BrtM3tcYXmMt81obYXZMEdMBFWMKT9o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562086; x=1799166886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rDCd0S8GCaCGAr27bUUj/EHkYcrrgUxfLH1v742ACcE=;
        b=B+7mvU4Nc4cSuZcH10l6BGWrMISMgKaPLhS4rLNdaHvYg7qXX7aNYGvCOu3OQ4nWK2
         Q5VTIyWXmguFnNF/8DC96iLCgRoxVZwNnbTXCfdQ3zdwHhY5R48nniVoPut+5mFROt+D
         Y9wRz6FoVG6KiT6A31wh07Boq/WJSHfjpOdw1/9vu1JuWUU+EkOaLdiIlAeBWWkpBL4L
         l9H3j8imoH01KWAnbaJzpCSO8eKT64HgUcl010rN1MhwA31z4QnkCDkqsQ9gbdePKuhp
         +E+dfn92Tm0RgktuNvhDPtn5DHDV05cnvYZshsOjRDkek7F+EyI5iL0zpGmFOTqXOF8u
         2vmQ==
X-Forwarded-Encrypted: i=1; AL+hErGWMCH+WNvBe+gUOcip4sygvgq7pdAbhXUNUpoOnccHv7N4w5rqHP9Ki1bBDJVKaIfa1L4=@lists.linux.dev
X-Gm-Message-State: AB4q+uHVjoFqx1+HN7oJ2IzW9l4QCJNLD2NccHAHRf2YUN4qxOCF2kBr
	chQn91hlYhA9pkbT9wfDJCnEKHEtQMlEMOwlrvfXs5oJSg+Bffq4muMMc5M5MVCAL6s=
X-Gm-Gg: AZFdTZcB+dEzZeeZyE9GM2E7xxnMTCye9FjJ0l9jcI/embTKkfIqiJbI8ASnluMsTim
	+tPkTRpT0nkMyU+15jLi3WJ/G4+GDPQXiugFIhP+nVwTliDvmSW2VUQ2Q6a9d52egpMsaGSoT2I
	aJO2F+TaWxhqIdACbera/HyVvn7vglxVrlIxbTqR9VKdo/QlOOBaBhBiQAuXu9M4RvQ6ByMME4Z
	JroYznAZgWduGtBe6BlkUi69DrtoX5qR5d2mTOPw4cGd75CzqvwIdd/roBRMtDRaRcO5EQP74Iu
	EM7BF43xh2EUa9cQr6thiT/TO4NpaC0uXyNGQKzuEhxwJTP2TOAfcULv4c3Ly121bSq60G/Yvd+
	tA/l1txCulz25WmEMqbUTp31oDfOB0O1vYmdPWw95IT5vHUgHXT06UVlvZDsjroWiueTaXC3deq
	lZ9cHHUDayAlRObJoZ/aGzT1clFiSCYM9zyVYOe6jPqSgD9t97i07xdhFkQeqsRwBDZh12KFusP
	fSIR8mPW7JMYdT5yOgroLUYticqAI5+FcYpEkMXdTLCoMuf0VxKjHQzWGHqELcM66pV/rYIlY6x
	aP5QYVQ//brhjOOoR7vDORmyEN/9Jq2IpasewLX3YfFfj4OGKKf93oDpaiT/u3GUQuZS9n53qGM
	Ed5/uGRPqoVRLao1uUxyqfuCc+wbiVbAM9x0zIpEYcB9aAUHHZmgFjfPcIQ5S2uS0yar9yvmOpP
	JLZxBfOFSZtscAOuZbdKeK0HyquqRsumVBu5HX2XKwn6Hj
X-Received: by 2002:a05:600c:8b74:b0:4bc:2528:e971 with SMTP id 5b1f17b1804b1-4bdcf89135amr345888625e9.11.1798562086535;
        Tue, 29 Dec 2026 08:34:46 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm851597905e9.13.2026.12.29.08.34.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:34:46 -0800 (PST)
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
Subject: [RFC PATCH 6/6] drm/lcdif: Skip the modeset for an equivalent mode
Date: Tue, 29 Dec 2026 17:34:13 +0100
Message-ID: <20261229163429.400131-7-dario.binacchi@amarulasolutions.com>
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

The clock of a mode read out from the hardware is the one of the
closest standard refresh rate, which may differ by a few kHz from the
one of the panel mode. The first commit of a client is then a full
modeset, although the pixel clock already runs at the rate the panel
mode asks for, and the state read back after it does not match.

Consider two modes equivalent when they have the same timings and the
rate of the pixel clock does not change. Clear mode_changed for such
a mode when the CRTC stays active, and ignore the clock difference in
the state comparison.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

 drivers/gpu/drm/mxsfb/lcdif_kms.c | 43 +++++++++++++++++++++++++++++--
 1 file changed, 41 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/mxsfb/lcdif_kms.c b/drivers/gpu/drm/mxsfb/lcdif_kms.c
index d784486848da..ce60c463f51a 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_kms.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_kms.c
@@ -444,12 +444,35 @@ static void lcdif_crtc_mode_set_nofb(struct drm_crtc_state *crtc_state,
 	lcdif_set_mode(lcdif, lcdif_crtc_state->bus_flags);
 }
 
+/*
+ * The clock of a mode read out is the one of a standard refresh rate, so
+ * compare the rates the controller runs at.
+ */
+static bool lcdif_mode_equal(struct lcdif_drm_private *lcdif,
+			     const struct drm_display_mode *cur_mode,
+			     const struct drm_display_mode *new_mode)
+{
+	if (!drm_mode_match(cur_mode, new_mode,
+			    DRM_MODE_MATCH_TIMINGS |
+			    DRM_MODE_MATCH_FLAGS |
+			    DRM_MODE_MATCH_3D_FLAGS |
+			    DRM_MODE_MATCH_ASPECT_RATIO))
+		return false;
+
+	return cur_mode->clock == new_mode->clock ||
+	       clk_round_rate(lcdif->clk, new_mode->clock * 1000) ==
+	       clk_get_rate(lcdif->clk);
+}
+
 static int lcdif_crtc_atomic_check(struct drm_crtc *crtc,
 				   struct drm_atomic_commit *state)
 {
+	struct lcdif_drm_private *lcdif = to_lcdif_drm_private(crtc->dev);
 	struct drm_device *drm = crtc->dev;
 	struct drm_crtc_state *crtc_state = drm_atomic_get_new_crtc_state(state,
 									  crtc);
+	struct drm_crtc_state *old_crtc_state = drm_atomic_get_old_crtc_state(state,
+									      crtc);
 	struct lcdif_crtc_state *lcdif_crtc_state = to_lcdif_crtc_state(crtc_state);
 	bool has_primary = crtc_state->plane_mask &
 			   drm_plane_mask(crtc->primary);
@@ -461,6 +484,14 @@ static int lcdif_crtc_atomic_check(struct drm_crtc *crtc,
 	bool format_set = false, flags_set = false;
 	int ret, i;
 
+	/* The new mode programs the running controller as the old one. */
+	if (crtc_state->mode_changed && crtc_state->active &&
+	    !crtc_state->active_changed && !crtc_state->connectors_changed &&
+	    lcdif_mode_equal(lcdif, &old_crtc_state->mode, &crtc_state->mode) &&
+	    lcdif_mode_equal(lcdif, &old_crtc_state->adjusted_mode,
+			     &crtc_state->adjusted_mode))
+		crtc_state->mode_changed = false;
+
 	/* The primary plane has to be enabled when the CRTC is active. */
 	if (crtc_state->active && !has_primary)
 		return -EINVAL;
@@ -761,9 +792,17 @@ static bool lcdif_crtc_compare_state(struct drm_crtc *crtc,
 {
 	struct lcdif_crtc_state *l_expected = to_lcdif_crtc_state(expected);
 	struct lcdif_crtc_state *l_actual = to_lcdif_crtc_state(actual);
-	bool ret = drm_atomic_helper_crtc_compare_state(crtc, p, expected,
-							actual);
+	struct lcdif_drm_private *lcdif = to_lcdif_drm_private(crtc->dev);
 	u32 bus_flags = l_expected->bus_flags & LCDIF_BUS_FLAGS_MASK;
+	bool ret;
+
+	if (lcdif_mode_equal(lcdif, &actual->mode, &expected->mode))
+		actual->mode.clock = expected->mode.clock;
+	if (lcdif_mode_equal(lcdif, &actual->adjusted_mode,
+			     &expected->adjusted_mode))
+		actual->adjusted_mode.clock = expected->adjusted_mode.clock;
+
+	ret = drm_atomic_helper_crtc_compare_state(crtc, p, expected, actual);
 
 	/* The bus configuration of a disabled CRTC is not read out */
 	if (!expected->active && !actual->active)
-- 
2.43.0

