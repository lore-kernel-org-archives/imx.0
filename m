Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838080;
	b=xHnnqS1Hm1Ybmzg26x7XDNXviiX3Io/RcI+UsoCuTkgMaaAewamih1KrX76UNd7TeJO6
	 JMmYdkwFRYXZ3waP3RM+d8+zLB4IpUk8YR9fMIyFHeHAEKyoRLhTXa7oeQYF65MbmpV8J
	 VCzDusfk2+D5oDqDwluwKob/USao5xm4NjyFxw5czH2oyRzIsR7/RQ0upxPnJ9KEsROSI
	 OdYFHPnuX/kIYZWqVMQUYHfVD3oiitClhsy/OvniSv8KS8IAcM7pVT1LpFZA64CcuouvY
	 itKbp81M3koSTg/97bnj2VJwn379jLG+TIAcuHv728FT2SiHK50yzGAieG+wyhb3DNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=n9X9xRRh4BE8haYxqfLm1gt1qjQsFuYgvylfEdkGBFk=;
	b=uEf7abetrxuwmU7CBF7+Gc3StHXVf7OrYMHyj2mB/oa60mBn2xbch/Xo2uGlWVhghUiU
	 cdHCB35m5TunFHksIbS47fiD+qxohPfoFq7ZQlJICdlPTFOsKI4xjkku6ZfdpH1KimYcA
	 6gGg5URVlE6aND7+De0UVXaXm7m1ErJRu+SxNLg3GKyAOhoQX7xyjXx/arliVYRiOtS3A
	 iGh7y+4CGxLKBDHri6mSVpDNGq7eGmZRdZ7Fz/x6A7Fcj0oX/hiPwlOVN9FGz+Isolp0M
	 c7+eL1lH0M0BEtMmxMF5F/h3Em5R4iCzY/gOVtu8fPsmXbiklfbdexsp5yPrPqmR+VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="J5gH/v0d";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39931606A32D
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 17:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39931606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=J5gH/v0d
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso8766405e9.2
        for <imx@lists.linux.dev>; Wed, 09 Dec 2026 09:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796838077; x=1797442877; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=n9X9xRRh4BE8haYxqfLm1gt1qjQsFuYgvylfEdkGBFk=;
        b=J5gH/v0dkKOwQMCnTlCXm7WnLJ6njfqPEEl9A71LXEfTSbLGdBXQLVQk1CLa0i8eLU
         N73b1FU+iGmTj6Y21a6LnjDo3ewGSJP5vUxAztwRJA1EbJrY9IKbXxwzaqfhX4NJWwyA
         LUMOpqug9EWfW4Ts7vTaV73gBDXf6wkU3z1UowvDbLn7l8xSylyZIG6nDCRGOMtN7cUx
         7i6cgh73Fr6gGFzzMuuAPQD8wooiboy4YkxuaI6j9spVSUjfz+icVeztydD79OFhsilH
         H7gFneuAHLWl34AhU26ev2YH/AL+y4DQ3XQ4GsvJ+B8ENZzhRGILDm13AHUzZ4M0wDKw
         cAlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838077; x=1797442877;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=n9X9xRRh4BE8haYxqfLm1gt1qjQsFuYgvylfEdkGBFk=;
        b=nRKM8HR0C1kHsO9CVZupLzwK2DvEKAMbbOPpgxppyJter8Px4J6CA78WI3bAvAqpxG
         sfhWliWu57h+JierWSR60JrJpZdvpSCJMjH4VN6tXhQqDWYVcvkAmzep1VybJBfWatFf
         p7lWTMaku3yc7N1SgKlHg9RMp13IufnajcMfUwYmFsto9xQMtI71tXgdJzLj5V3N33BY
         vGyBv9oatlKVwPDwazf+yuLSVHQYHniO59m0NBoo/8bzGM2XKCxdwKztxWAiz5PV4lpD
         nATknXD76E6QNX98YMpDTSVb8I1qJtNDyimIT5fqcax4ddLwNiIZYLy8T1WTjI2xKpef
         dr0Q==
X-Forwarded-Encrypted: i=1; AL+hErFJ9DtUyUAvNaLWpdo4uw8wKqJ3ySHOEWLNfu3rkLnTG/uEOLDb8aJLHXrGvsPYCZWF15I=@lists.linux.dev
X-Gm-Message-State: APuU4Z+w3o3dFvb1QyOSymfhnRJHlkB8vW8AFTKOU2S+HVnkdHEKWiqJ
	OEIlcQQ5DTlvUjbnvXgzx8609X32okCJNQPfUpJjZu/hCXMgGDMIUUN3jPfcSOShe2c=
X-Gm-Gg: AZFdTZe8C8QLGMFFWtrot2UIA0rKdapwuhMxAyGlf6ja1Wl1+47J0GYWKP9pjkF9K3C
	y8+qkKZDr1w8sSYgJHf6i4SzoUYiuozhgADpXRxZ9P9SP6nS5QOSmXv4VabR4pB5kGE7NORqUoX
	ZWyFC5Z2qHe9NGVDGnl/n3nNVecURVy4zNwBfzACIiJIkYHGeY4f31PyyvawiBcwCTF9Dh3bNNo
	GM2AuxIMsE8lgLf7QTuHGe+kWfJbct5Af6K7xJmxHksO/9NRA4r5qoBGJU+OMh5X2hghP3HXBjX
	98MzGZYh74EGfRV6TspG4sa7nDIqOm2NiHR17xD2Ok3h2sFp8DE6YqZL0Y//2u5Il92P95ekscN
	Ql1tnaEkuadKCdjm1Sk/7CrBB3+xUks0IldvJHqCvN7FSJYuRVgFf7xwp8pUX7CQ6iXE7klt6wi
	abCcI2gNPoQ4UzKWXAzdWA67IzrIE8amXr5Yzh16JkWYQzAcwosZ7RYHdK1snhp5pC6aP7od4YM
	pJRplXTbFtHUuPu2qW8UvDkZKrfvdrVgpMCdLifCYJyQvshhip2nUGa4klUMSpGAJxVUuHMoMJl
	e23MFkaq6bnZgUu7PBiVmcsLxZHT2TRsfcg/Yw==
X-Received: by 2002:a05:600c:c4a4:b0:4bb:e306:b046 with SMTP id 5b1f17b1804b1-4bc0ed28519mr71805595e9.27.1796838077580;
        Wed, 09 Dec 2026 09:41:17 -0800 (PST)
Received: from [192.168.1.123] ([2001:8a0:d6cd:9000:86f4:4e71:9fc8:3183])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02567esm2373735e9.9.2026.12.09.09.41.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:41:17 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
Date: Wed, 09 Dec 2026 17:41:11 +0000
Subject: [PATCH] pmdomain: imx8mp-blk-ctrl: Fix HDMIMIX hang due to adb400
 left out of reset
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
Message-Id: <20261209-imx8mp-hdmimix-adb400-reset-v1-1-48b55f32ae89@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+1AHESaXKV0Ec1YZxEriUhAv
 LvQd4B3oWoxrQh0oehp1X4bAvUdYV7j9lW2hEAQJ2MvzrPl9so7rylbtsYxTYNzXLTqwSo+joO
 XuOiEjrAXXaz99/fnvh+qQyZLbQAAAA==
X-Change-ID: 20261209-imx8mp-hdmimix-adb400-reset-e29a6492afeb
To: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>, 
 Lucas Stach <l.stach@pengutronix.de>
Cc: linux-pm@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, Daniel Drake <ddrake@baylibre.com>
X-Mailer: b4 0.14.3

The i.MX8MP HDMI BLK-CTRL controls the HDMIMIX blocks reset lines
including the ADB400 bus bridge. The BLK-CTRL bus power notifier takes
the ADB400 out of reset for each power up, but nothing asserts the reset
again. The resets also keep their state while the HDMIMIX power domain
is off.

This means that on a subsequent power up, imx_pgc_power_up() runs with
the ADB400 unexpectedly out of reset, which can hang the whole SoC.

Move the reset to the PRE_ON stage, with the required clocks also
enabled for register access, so that the GPC power on request operates
from the expected state. This is consistent with the sequence in NXP's
imx_gpc_pm_domain_enable() TF-A implementation.

Fixes frequent hangs during boot and HDMIMIX runtime power management on
FRDM-i.MX8MP.

Fixes: e3442022f543 ("soc: imx: add i.MX8MP HDMI blk-ctrl")
Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
 drivers/pmdomain/imx/imx8mp-blk-ctrl.c | 32 ++++++++++++++++++++++++++++----
 1 file changed, 28 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/imx/imx8mp-blk-ctrl.c b/drivers/pmdomain/imx/imx8mp-blk-ctrl.c
index 212d491c75e4..7c8c855bc30f 100644
--- a/drivers/pmdomain/imx/imx8mp-blk-ctrl.c
+++ b/drivers/pmdomain/imx/imx8mp-blk-ctrl.c
@@ -35,6 +35,8 @@
 
 struct imx8mp_blk_ctrl_domain;
 
+#define BUS_MAX_CLKS 2
+
 struct imx8mp_blk_ctrl {
 	struct device *dev;
 	struct notifier_block power_nb;
@@ -44,6 +46,8 @@ struct imx8mp_blk_ctrl {
 	struct genpd_onecell_data onecell_data;
 	void (*power_off) (struct imx8mp_blk_ctrl *bc, struct imx8mp_blk_ctrl_domain *domain);
 	void (*power_on) (struct imx8mp_blk_ctrl *bc, struct imx8mp_blk_ctrl_domain *domain);
+	struct clk_bulk_data bus_clks[BUS_MAX_CLKS];
+	int num_bus_clks;
 };
 
 struct imx8mp_blk_ctrl_domain_data {
@@ -78,7 +82,9 @@ struct imx8mp_blk_ctrl_data {
 	void (*power_off) (struct imx8mp_blk_ctrl *bc, struct imx8mp_blk_ctrl_domain *domain);
 	void (*power_on) (struct imx8mp_blk_ctrl *bc, struct imx8mp_blk_ctrl_domain *domain);
 	const struct imx8mp_blk_ctrl_domain_data *domains;
+	const char * const *bus_clk_names;
 	int num_domains;
+	int num_bus_clks;
 };
 
 static inline struct imx8mp_blk_ctrl_domain *
@@ -420,16 +426,24 @@ static int imx8mp_hdmi_power_notifier(struct notifier_block *nb,
 	struct imx8mp_blk_ctrl *bc = container_of(nb, struct imx8mp_blk_ctrl,
 						 power_nb);
 
+	if (action == GENPD_NOTIFY_PRE_ON) {
+		/* Ensure resets are asserted before GPC power up. */
+		if (clk_bulk_prepare_enable(bc->num_bus_clks, bc->bus_clks))
+			return NOTIFY_BAD;
+		regmap_write(bc->regmap, HDMI_RTX_RESET_CTL0, 0x0);
+		clk_bulk_disable_unprepare(bc->num_bus_clks, bc->bus_clks);
+		return NOTIFY_OK;
+	}
+
 	if (action != GENPD_NOTIFY_ON)
 		return NOTIFY_OK;
 
 	/*
 	 * Contrary to other blk-ctrls the reset and clock don't clear when the
-	 * power domain is powered down. To ensure the proper reset pulsing,
-	 * first clear them all to asserted state, then enable the bus clocks
-	 * and then release the ADB reset.
+	 * power domain is powered down. To ensure proper reset pulsing,
+	 * the resets were asserted on PRE_ON, next we clear the clocks to gated
+	 * state, then enable the bus clocks and then release the ADB reset.
 	 */
-	regmap_write(bc->regmap, HDMI_RTX_RESET_CTL0, 0x0);
 	regmap_write(bc->regmap, HDMI_RTX_CLK_CTL0, 0x0);
 	regmap_write(bc->regmap, HDMI_RTX_CLK_CTL1, 0x0);
 	regmap_set_bits(bc->regmap, HDMI_RTX_CLK_CTL0,
@@ -514,6 +528,8 @@ static const struct imx8mp_blk_ctrl_data imx8mp_hdmi_blk_ctl_dev_data = {
 	.power_on = imx8mp_hdmi_blk_ctrl_power_on,
 	.power_off = imx8mp_hdmi_blk_ctrl_power_off,
 	.power_notifier_fn = imx8mp_hdmi_power_notifier,
+	.bus_clk_names = (const char *[]){ "apb", "axi" },
+	.num_bus_clks = 2,
 	.domains = imx8mp_hdmi_domain_data,
 	.num_domains = ARRAY_SIZE(imx8mp_hdmi_domain_data),
 };
@@ -652,6 +668,14 @@ static int imx8mp_blk_ctrl_probe(struct platform_device *pdev)
 	if (!bc->onecell_data.domains)
 		return -ENOMEM;
 
+	bc->num_bus_clks = bc_data->num_bus_clks;
+	for (i = 0; i < bc->num_bus_clks; i++)
+		bc->bus_clks[i].id = bc_data->bus_clk_names[i];
+
+	ret = devm_clk_bulk_get(dev, bc->num_bus_clks, bc->bus_clks);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to get bus clocks\n");
+
 	bc->bus_power_dev = dev_pm_domain_attach_by_name(dev, "bus");
 	if (IS_ERR(bc->bus_power_dev))
 		return dev_err_probe(dev, PTR_ERR(bc->bus_power_dev),

---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261209-imx8mp-hdmimix-adb400-reset-e29a6492afeb

Best regards,
-- 
Daniel Drake <ddrake@baylibre.com>

