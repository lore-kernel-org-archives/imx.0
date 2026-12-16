Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430699;
	b=LWCFrlUcSr7CFHYwp7u9AJujGXYDnWmRYxcSQ1HFxU5395QGUjSfH0MJCiK3wofGbouM
	 4WbZe+sPuuP2xPI/9ffbeH/gTjKICVSIAXidczAerXc1EakSiJGcNwmG+dIF9uL/+kPXV
	 Fd3byc9XyZ9MuYug31KNnTXaGJNuRYoqxHyZxGiKOnUI5VbJjl4HcCi62sAbmHDQifdvM
	 beqs0zPdseSrhlBuGvtARImoB97sKnRA28Q/njs6sva+1lfovwzdxcT4eqoNfxQ7W3N0V
	 cL+nAOs1YxrBermtwgEy0JiiZE8hP8xJZhduvI9XFwh+IcGiKE/V0/kD5ZVGrb9mZwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PEzbQ48++gG21a/FdCzTygF0e9dm6t5lVC8Xdd992/0=;
	b=PF2d2aH4KCRetvOCzvZig3fxxeT1IdEX31apFiKQ9in0RUTmIZGXFxrxCPEeF14iX5IU
	 Mpm6gYjJTH+skE336q+4I4Ov/f1uMVbOzFOWkq1AQBff9TNwfDyUprxfiYC4PvTQdAjYP
	 gqmsOoLabCUCkso+qEL8myy/0auOJumhP0hRa1vmL4KX8KeCoxjjmqM2FMGWpb69hKMOA
	 YnJVWbKGFNEhY4sPULDL6UhbvOXgQqu8KC+ztcPkDu5irx3pzvORHKWhrHq/chvNo5buV
	 boPcBcrI2hC+l8+juFr74BdkzPGq48nbk+fzGh0THFQlZd7sm2vWPq9PvB/AAdabfHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uNewrX3M;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7963606A321
	for <imx@lists.linux.dev>; Wed, 16 Dec 2026 14:18:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7963606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uNewrX3M
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a358881793so1266030f8f.0
        for <imx@lists.linux.dev>; Wed, 16 Dec 2026 06:18:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430697; x=1798035497; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PEzbQ48++gG21a/FdCzTygF0e9dm6t5lVC8Xdd992/0=;
        b=uNewrX3MrObssvqXCNoKEkYB6AOJ/eKUYX9h1gzn1g1JlopFDkQoViBC5buzJk1VRs
         8QNa3RpTYgrF3nFpXEQ+milze0lXMxQ/40Y8x2oQYmMn6DPIADCBJPTlSDYEyYxzSHyJ
         OOlPlS375LvCW7amIyCco6hnaSDEd9xXSnN4wbeKbll06972xcqT8bNZWsmQ0D2f690C
         i6vLbM9pF2BxH7HkPgaI8TM22u32W26MLEbKlq/oWtSPHNJepRoxCyn1/8+GGq7Yc67A
         j4sx2UCrHGXTyNnZfZvASGlaP5NAnOBnl2LgJtFc+R26ZOe9iEIH2beB6Q7ISk9acnye
         kvlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430697; x=1798035497;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PEzbQ48++gG21a/FdCzTygF0e9dm6t5lVC8Xdd992/0=;
        b=ys0xMKvs1HSMVr4E5oI2l7CKBIkamv0aVQUofI7cW05YfhY9eNOnJQfTyVJlWcc1jN
         OlgA5YXii5SxktM6qSS2H2cltNnPWkT9iNLQNG2k0OhoCi7rn6IUHwdh4DWgfL6gHiiK
         9izOlq635RvGuwEON2IVSFoSJ9jvsPLiYq/KjR74tmJGSAqkEWUQQbc49YWQ23Rjy8DZ
         TUKFJk9dCMrIuwBC/vPiHG1q3aWOn0sdHqDCoC1rl3SLVaVJi9JEL/Im422wly26c8U4
         4noyBkrmkIyo4zxd0CZC+DG2VhMhJyCT3hcyz7PSfNjB/hXNRGh7y8RAuoB9qRmKCWoe
         1Qgg==
X-Forwarded-Encrypted: i=1; AL+hErEzYxAuAFLlLf5JPn9OQnUj9+sSybcXuhxGUqEwM3nqMw8uoaofC52PWqEEm3jfU1oiZvo=@lists.linux.dev
X-Gm-Message-State: AB4q+uG0gOyJDy0tRaE4BmMa9+btOTOVkB3N4Ry9emQQM53IqHk8COIR
	rbWZFoq3NvCXKPtE/T45OLFAZv1oQMIVzb9wwFwO7ODSppnJNRjYecWW
X-Gm-Gg: AZFdTZfYUBgGVxDUMlYzbqanOj2+rS+Qe/xeR5NmOdBIPG6WKkTx5QzUMqdVpraPI23
	Ob7O3v3vuOX+xy/Ag3cX2dtudnQuQxhJHnbq2/oQBGzSCNy3rowyxsLpZDtZ64MYeQS6egJMlhn
	1pPI1GXb31tVsIdu28VWhTDUMfseBr7f0XErIv89RqVU/LvO5Tixk55FW6jNjaLiLHcDG1Kav2+
	MNYeUllv+3/Vm0jxmFl+XkO+vRbkf53q+3EQXsbS38iDWffoebqqArwflha85rSPCz7ZE1gdPy3
	6an1is0DfzsDbUGs1hWSKPzFNBET6dMEa5ghw9pijXgAmynA61FHUAPrQFx8G9mb9t1k8pG19v2
	WIXl8pYixx8/k0Ro2HdoRJV0qcSKQ2BfP0wSMnC79gdVj3dowNE1Xs1oNdEaEasQQHY1fY9PMEQ
	yzHw+A+VEqy96vgDmip61BN+a2fv3w/42zG4RfeBSZDaw42nJydbyx0ZQP3/llswwniJUCCACTS
	xKZtuYB1439szGX0DVtLfk+OeNgfiT+KBW3k3MPrZNjWojkcvtzoDMURlI2AYmY3CCSnhgKfeXy
	YwdjNmQ05oc/6p7CkVcsxrIs/xZ4xr5Tfdc9WKK5jm2VPklYPBJgLf7A
X-Received: by 2002:a05:6000:29cd:b0:48d:f470:6b3e with SMTP id ffacd0b85a97d-4ea5bb7e0fdmr3903740f8f.13.1797430696782;
        Wed, 16 Dec 2026 06:18:16 -0800 (PST)
Received: from vitor-21h1cto1ww ([2001:8a0:c4c6:f00:35f3:e36b:1495:eb04])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm6821509f8f.4.2026.12.16.06.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:18:15 -0800 (PST)
From: Vitor Soares <ivitro@gmail.com>
To: Liu Ying <victor.liu@nxp.com>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Vitor Soares <vitor.soares@toradex.com>,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/bridge: imx93-mipi-dsi: Fix D-PHY PLL VCO divider
Date: Wed, 16 Dec 2026 14:18:06 +0000
Message-ID: <20261216141806.987056-2-ivitro@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Vitor Soares <vitor.soares@toradex.com>

On a Toradex Lino iMX93 with the Toradex Capacitive Touch Display 7" DSI
(1024x600, 54 MHz pixel clock, 4 lanes), the panel shows no image and the
TI SN65DSI83 bridge on the display reports DSI sync errors:

  sn65dsi83 2-002c: Unexpected link status 0x80
  sn65dsi83 2-002c: reset the pipe
  sn65dsi83 2-002c: reset the pipe
  ...

The bridge error status stays at 0x81 (CHA_SYNCH_ERR, PLL_UNLOCK) and the
driver resets the pipe every second.

The driver computes M and N with Fvco_div = 8 / DIV_ROUND_UP(Fout, 80 MHz),
but the hardware divides by the Fvco_div that vco_cntl[5:4] selects from
vco_prop_map[]. The two disagree for lane rates of 160 < rate < 166,
320 < rate < 332 and 640 < rate < 662 Mbps, where the PLL then runs at
half the requested rate.

This mode requires a lane rate of 324 Mbps (54 MHz x 24 bpp / 4 lanes).
The driver programs M = 81, N = 6 for Fvco_div = 2, but vco_cntl = 0x27
selects Fvco_div = 4, so the lanes run at 162 Mbps.

Derive Fvco_div from the vco_cntl value that is programmed, so that M and
N always match the hardware divider. The Renesas R-Car DSI driver derives
the divider for R-Car V3U from vco_cntrl[5:4] in the same way. Lane rates
where the two dividers agree get the same M, N and divider as before.

Fixes: ce62f8ea7e3f ("drm/bridge: imx: Add i.MX93 MIPI DSI support")
Cc: stable@vger.kernel.org
Signed-off-by: Vitor Soares <vitor.soares@toradex.com>
---
NXP fixed the same mismatch in their downstream i.MX93 D-PHY driver,
commit 473155e2a5ad ("LF-15978 phy: imx93-mipi-dphy: Fix MIPI DPHY Fout
for some frequencies"), which also takes the divider from vco_cntrl[5:4].
---
 drivers/gpu/drm/bridge/imx/imx93-mipi-dsi.c | 33 +++++++++++----------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/bridge/imx/imx93-mipi-dsi.c b/drivers/gpu/drm/bridge/imx/imx93-mipi-dsi.c
index 6453ea779606..82534fd25b86 100644
--- a/drivers/gpu/drm/bridge/imx/imx93-mipi-dsi.c
+++ b/drivers/gpu/drm/bridge/imx/imx93-mipi-dsi.c
@@ -76,7 +76,6 @@
 #define REF_CLK_RATE_MIN		MHZ(2)
 #define FOUT_MAX			MHZ(1250)
 #define FOUT_MIN			MHZ(40)
-#define FVCO_DIV_FACTOR			MHZ(80)
 
 #define MBPS(x)				((x) * 1000000UL)
 
@@ -89,6 +88,9 @@
 #define N_MAX				16U
 #define N_MIN				1U
 
+/* struct dphy_pll_vco_prop::vco_cntl[5:4]: VCO divider 1, 2, 4 or 8 */
+#define VCO_CNTL_FVCO_DIV_MASK		GENMASK(5, 4)
+
 struct imx93_dsi {
 	struct device *dev;
 	struct regmap *regmap;
@@ -216,6 +218,18 @@ static inline unsigned long data_rate_to_fout(unsigned long data_rate)
 	return data_rate / 2;
 }
 
+static u8 dphy_pll_get_vco(struct phy_configure_opts_mipi_dphy *dphy_opts)
+{
+	unsigned long fout = data_rate_to_fout(dphy_opts->hs_clk_rate) / MHZ(1);
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(vco_prop_map); i++)
+		if (fout <= vco_prop_map[i].max_fout)
+			return vco_prop_map[i].vco_cntl;
+
+	return 0;
+}
+
 static int
 dphy_pll_get_configure_from_opts(struct imx93_dsi *dsi,
 				 struct phy_configure_opts_mipi_dphy *dphy_opts,
@@ -243,8 +257,9 @@ dphy_pll_get_configure_from_opts(struct imx93_dsi *dsi,
 
 	/* DPHY Databook 3.3.6.1 Output Frequency */
 	/* Fout = Fvco / Fvco_div = (Fin * M) / (Fvco_div * N) */
-	/* Fvco_div could be 1/2/4/8 according to Fout range. */
-	fvco_div = 8UL / min(DIV_ROUND_UP(fout, FVCO_DIV_FACTOR), 8UL);
+	/* Fvco_div is selected by vco_cntl[5:4] from vco_prop_map[] */
+	fvco_div = 1 << FIELD_GET(VCO_CNTL_FVCO_DIV_MASK,
+				  dphy_pll_get_vco(dphy_opts));
 
 	/* limitation: 2MHz <= Fin / N <= 8MHz */
 	min_n = DIV_ROUND_UP_ULL((u64)fin, MHZ(8));
@@ -330,18 +345,6 @@ dphy_pll_get_hsfreqrange(struct phy_configure_opts_mipi_dphy *dphy_opts)
 	return 0;
 }
 
-static u8 dphy_pll_get_vco(struct phy_configure_opts_mipi_dphy *dphy_opts)
-{
-	unsigned long fout = data_rate_to_fout(dphy_opts->hs_clk_rate) / MHZ(1);
-	int i;
-
-	for (i = 0; i < ARRAY_SIZE(vco_prop_map); i++)
-		if (fout <= vco_prop_map[i].max_fout)
-			return vco_prop_map[i].vco_cntl;
-
-	return 0;
-}
-
 static u8 dphy_pll_get_prop(struct phy_configure_opts_mipi_dphy *dphy_opts)
 {
 	unsigned long fout = data_rate_to_fout(dphy_opts->hs_clk_rate) / MHZ(1);
-- 
2.53.0

