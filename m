Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918419;
	b=OpEJSGaC2jJ87dL5P3/IO+bWcX0zQCyO5Ktp4ybyVbyai1tknM0AABFWj8VX1Z1vzt2r
	 mAYgP7QesEiXXg7C7n4GEoSV5eCAbjYNgwnBER5VAXYn2WZiTSNUnGHfgXnScaTSPaeJc
	 t9cbkmeUFzL6LKG3x2+e84MGyGydoydiAfiekaQ9Cj+UliwQY8li2miAllokW0gp919fV
	 YuwhraU5AIKW2rRaCpIZaAV3yPYib1n/CNqUrLCo1LZrmdaiyrBUuFoKAET/FFuTk9bYz
	 upUfvNEIQsOcDeoFjcjGbNVnBWuGWLSbtgAGO/CiP/DZpg+MZ0s3Yk9NR6l0dR37OOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=tobZmMGtRBuFFSZ+vh9BqFTt6CHiTaTweyWiLz0EzAI=;
	b=1GkoyW3e5fF3CI7v0F0efPFSvuVuIay3BeHbfiqvauVVctTUzd7OXR7/Hi9oOEvMg3as
	 DyulrIVqGpNHwLO3IzbeVF+T4FgVBDh6EPA9faj225hCvp9n0TdzQN0FfY+lF91yMqrnu
	 ElecpBxwlh28HlWB6B4CmHBWxDlJwmY2UhcPApcIlriKUkegWRRpWDfPe86xQu4L4GZF4
	 B5dQLTOjuUReQ+YxgJzg6j3lAToLzt38663urtxRGDHmbShCHtLblb+dp/8DDrMlEZn0F
	 /6yA7YO8P6dT0gbJiUzJjJxgG66HCvL2xMWI3uS3eeW0lL/jPbHsNZe2BBwnFaKrsFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YuGsj5DY;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A518606A682
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 16:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A518606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YuGsj5DY
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1490305f8f.3
        for <imx@lists.linux.dev>; Thu, 10 Dec 2026 08:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796918417; x=1797523217; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tobZmMGtRBuFFSZ+vh9BqFTt6CHiTaTweyWiLz0EzAI=;
        b=YuGsj5DYIz3spUmcHlAzDXdkmZExZ4NQnBVpZweR83E4lr/KoJsO4Bj/y6Prn/AFpT
         edSQ5aBvSqmVbDcMYSx5TL8hjvwWcFUIJHoOOvHONBD5cS1hfAiCfG8Kk4D9dB7pVSWL
         3K09AYw4Z/pqkxhReP1BbasxVPBzynjxCvM7eWyRFXNzoqQVh7Pu0B7o1bkY0DIKR1N9
         FJQq1Wd243zEfFSCnjvkNY9JiQpLf1/Gj1zgBbMUxqdfJcNuN6axWCZBoPk1Aw5SaYMh
         US4hEeAf6rHmdSnwLBG5lgeVGKWObBX9NolooZb9P61KMwRMqCxB3jbkwQEQYZgQFn9P
         tKZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918417; x=1797523217;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tobZmMGtRBuFFSZ+vh9BqFTt6CHiTaTweyWiLz0EzAI=;
        b=zKCMfgBq6r3/CtyZACEYdoXIRLFWGkjpQy4+whZHILkBI4ilmJxFSuT+ae4aQTz9Dq
         mgTfZmoH2bHK6e5UNsXbzCyIl2EdlqbD1ougHEm6nbo1apAhjsr9oDYeIqzsLpMuEyl1
         GgraLZkUH8hpxCt/vgqNqLuQFrkiAPuYdXAAe4Y31AHSL8QUDDaa2zlFKUyXBWAhu9QL
         3gIRbdIGCHbDZyhkuoKf86T3rylbikzEe2IB/0nFCau/kOukhqv/gAypk/n4J45iPsBg
         +lu2GuA1VAB8tpCVHt1P3XV7xr0jx1mEolkRxeh3jUWMI2lh2rw/avry6SPMl3TU65Nt
         t5TA==
X-Forwarded-Encrypted: i=1; AL+hErFhh16bET05MGMc2W8Lyxr8CzFCRtjlUqTp+AorX3bAKK15KLbh47aErF1bXhcDTfcX4EE=@lists.linux.dev
X-Gm-Message-State: AB4q+uEA8P+MxAZfjDGZ6aPfV1mv5WIATY+UtY+XTTssxt70n9Q6ka+G
	TTm5KadoNAYQOXSxCHTi3cqONb7SoqSe9KJX+lV1FIDAuHa0PeV91+Pc
X-Gm-Gg: AZFdTZd2ZfgATXn4tFHrjs2k0b25wB+BzIa8qA8gE5pOAu22JtRJsedz4hfoVFWq+Hb
	Bpzq8krColt01EhniGbAImiGALAd+fwNfp103Oq3Pd/NN2080YBLgnjMlw4JEtaOpaQszEmP0As
	AcKvkCJz0lVs7BvGzndsKzT98UWZNZeFowQuLlQdY48cEeCL1KoZ7H/PE/kt2mUH5jUf0PmfYWO
	GDNGMTaLJXqJY5GrUpRZAtcpsgFnPTI/cB9aSKc23aOTHvOoFSTWaL+zCKVp4/wR54MSs1+6zXl
	l42nR0qLnp4dmPEDRiBVX9Gk4ezfTeFt1YR5ZjEhPkwwXGRmNhGt41qHe4vWQw26ytBFBX1zfAl
	BDTUg7pZ4LfQXZ5rS2tl+5WCgjbWhz5I6ecPmENkwZrd9hYICzpY40+5ckPogCyhaPSauery0ca
	IhxLdyJijKSV9FbIRrThGzCu9kNasUIAIG/tasQ9AWxPCYl/80D/GdCtC+OSvWr1podzyC0r5VY
	7k2HFifnZtjtFEdxbh6EolB/Ps9JUfgJrJRteeroC2no3lIHKwdesjML5vAgP5r6FrYwlrEEnwz
	N5l6Qb1BJvRSwktkotmZESzAwzUF/9TSKqKPmotEFcE574C/ehnmNa+CJU1sFbz+pC9c07HP/JE
	kvATOfL2Ylac8yucD289gjAimIUSw
X-Received: by 2002:a5d:5546:0:b0:4d1:73e9:44c2 with SMTP id ffacd0b85a97d-4e047fee778mr9426130f8f.54.1796918416309;
        Thu, 10 Dec 2026 08:00:16 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0295c5036sm13936067f8f.43.2026.12.10.08.00.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:00:15 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Thu, 10 Dec 2026 17:00:03 +0100
Subject: [PATCH v4 4/4] arm64: dts: imx8mp-verdin: Add Mezzanine OV5640
 overlays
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
Message-Id: <20261210-verdin-imx8mp-hmp-camera-ready-v4-4-cdd99c8793e2@toradex.com>
References: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
In-Reply-To: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>
Cc: Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
X-Mailer: b4 0.16.0

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

The Verdin iMX8M Plus exposes its second MIPI CSI-2 interface through the
Verdin iMX8M Plus Mezzanine. Add overlays for using a Toradex OV5640 camera
on this interface.

The Mezzanine can route the camera control signals through two jumper
configurations. Describe each configuration as a GPIO nexus mapping so the
camera description remains independent of the physical routing.

The default positions share the native CSI_1 GPIOs and are intended for a
single camera. The alternate positions permit simultaneous native and
Mezzanine cameras, but conflict with the touch reset and backlight enable
GPIOs of the Mezzanine LVDS display.

The Mezzanine is specific to Verdin iMX8M Plus, so the overlays refer to
the SoC's I2C bus, CSI receiver and capture engine directly.

The current camera set uses a 27 MHz on-board oscillator. The legacy camera
module uses 24 MHz, so provide variants for both.

Link: https://developer.toradex.com/hardware/verdin-som-family/add-ons/verdin-imx8m-plus-mezzanine/
Link: https://developer.toradex.com/hardware/accessories/cameras/csi-camera-module-5mp-ov5640-arducam
Link: https://developer.toradex.com/hardware/legacy-products/other/csi-camera-module-5mp-ov5640/
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
 arch/arm64/boot/dts/freescale/Makefile             | 19 ++++++
 ...din-dev-mezzanine-ov5640-24mhz-alt-jumpers.dtso | 21 ++++++
 ...dev-mezzanine-ov5640-24mhz-default-jumpers.dtso | 19 ++++++
 ...mp-verdin-dev-mezzanine-ov5640-alt-jumpers.dtsi | 28 ++++++++
 ...mp-verdin-dev-mezzanine-ov5640-alt-jumpers.dtso | 21 ++++++
 ...erdin-dev-mezzanine-ov5640-default-jumpers.dtsi | 33 ++++++++++
 ...erdin-dev-mezzanine-ov5640-default-jumpers.dtso | 20 ++++++
 .../imx8mp-verdin-dev-mezzanine-ov5640.dtsi        | 77 ++++++++++++++++++++++
 8 files changed, 238 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/Makefile b/arch/arm64/boot/dts/freescale/Makefile
index b643605b875f..5e7fc49139fe 100644
--- a/arch/arm64/boot/dts/freescale/Makefile
+++ b/arch/arm64/boot/dts/freescale/Makefile
@@ -802,6 +802,10 @@ dtb-$(CONFIG_ARCH_MXC) += imx8mp-venice-gw73xx-2x.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-venice-gw74xx.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-venice-gw75xx-2x.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-venice-gw82xx-2x.dtb
+dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-dev-mezzanine-ov5640-24mhz-alt-jumpers.dtbo
+dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-dev-mezzanine-ov5640-24mhz-default-jumpers.dtbo
+dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-dev-mezzanine-ov5640-alt-jumpers.dtbo
+dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-dev-mezzanine-ov5640-default-jumpers.dtbo
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-dev-mezzanine-tdx-panel-cap-touch-10inch-lvds-v1.dtbo
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-dev-mezzanine-tdx-panel-cap-touch-10inch-lvds-v2.dtbo
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-dsi-to-lvds-tdx-panel-cap-touch-10inch-v1.dtbo
@@ -818,6 +822,11 @@ dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-tdx-panel-cap-touch-10inch-lvds-v2.dtbo
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dahlia.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev-dsi-to-lvds-tdx-panel-cap-touch-10inch-v1.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev-dsi-to-lvds-tdx-panel-cap-touch-10inch-v2.dtb
+dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev-dual-ov5640.dtb
+dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev-mezzanine-ov5640-24mhz-alt-jumpers.dtb
+dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev-mezzanine-ov5640-24mhz-default-jumpers.dtb
+dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev-mezzanine-ov5640-alt-jumpers.dtb
+dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev-mezzanine-ov5640-default-jumpers.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev-mezzanine-tdx-panel-cap-touch-10inch-lvds-v1.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev-mezzanine-tdx-panel-cap-touch-10inch-lvds-v2.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev-nau8822-btl.dtb
@@ -838,6 +847,16 @@ imx8mp-verdin-wifi-dev-dsi-to-lvds-tdx-panel-cap-touch-10inch-v1-dtbs := \
 imx8mp-verdin-wifi-dev-dsi-to-lvds-tdx-panel-cap-touch-10inch-v2-dtbs := \
 	imx8mp-verdin-wifi-dev.dtb \
 	imx8mp-verdin-dsi-to-lvds-tdx-panel-cap-touch-10inch-v2.dtbo
+imx8mp-verdin-wifi-dev-dual-ov5640-dtbs := imx8mp-verdin-wifi-dev.dtb imx8m-verdin-ov5640.dtbo \
+	imx8mp-verdin-dev-mezzanine-ov5640-alt-jumpers.dtbo
+imx8mp-verdin-wifi-dev-mezzanine-ov5640-24mhz-alt-jumpers-dtbs := imx8mp-verdin-wifi-dev.dtb \
+	imx8mp-verdin-dev-mezzanine-ov5640-24mhz-alt-jumpers.dtbo
+imx8mp-verdin-wifi-dev-mezzanine-ov5640-24mhz-default-jumpers-dtbs := imx8mp-verdin-wifi-dev.dtb \
+	imx8mp-verdin-dev-mezzanine-ov5640-24mhz-default-jumpers.dtbo
+imx8mp-verdin-wifi-dev-mezzanine-ov5640-alt-jumpers-dtbs := imx8mp-verdin-wifi-dev.dtb \
+	imx8mp-verdin-dev-mezzanine-ov5640-alt-jumpers.dtbo
+imx8mp-verdin-wifi-dev-mezzanine-ov5640-default-jumpers-dtbs := imx8mp-verdin-wifi-dev.dtb \
+	imx8mp-verdin-dev-mezzanine-ov5640-default-jumpers.dtbo
 imx8mp-verdin-wifi-dev-mezzanine-tdx-panel-cap-touch-10inch-lvds-v1-dtbs := \
 	imx8mp-verdin-wifi-dev.dtb \
 	imx8mp-verdin-dev-mezzanine-tdx-panel-cap-touch-10inch-lvds-v1.dtbo
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezzanine-ov5640-24mhz-alt-jumpers.dtso b/arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezzanine-ov5640-24mhz-alt-jumpers.dtso
new file mode 100644
index 000000000000..d48f44871c3b
--- /dev/null
+++ b/arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezzanine-ov5640-24mhz-alt-jumpers.dtso
@@ -0,0 +1,21 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Copyright (c) Toradex
+ *
+ * Toradex CSI Camera Module 5MP OV5640 with 24 MHz oscillator on the Verdin
+ * iMX8M Plus Mezzanine with alternate GPIO jumper positions.
+ * These positions support two cameras but use Verdin GPIO_2 and GPIO_4,
+ * which the Mezzanine LVDS display uses for touch reset and backlight enable.
+ *
+ * https://developer.toradex.com/hardware/legacy-products/other/csi-camera-module-5mp-ov5640/
+ * https://developer.toradex.com/hardware/verdin-som-family/add-ons/verdin-imx8m-plus-mezzanine/
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include "imx8mp-verdin-dev-mezzanine-ov5640-alt-jumpers.dtsi"
+
+&clk_ov5640_mezz_osc {
+	clock-frequency = <24000000>;
+};
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezzanine-ov5640-24mhz-default-jumpers.dtso b/arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezzanine-ov5640-24mhz-default-jumpers.dtso
new file mode 100644
index 000000000000..a5dd40013929
--- /dev/null
+++ b/arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezzanine-ov5640-24mhz-default-jumpers.dtso
@@ -0,0 +1,19 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Copyright (c) Toradex
+ *
+ * Toradex CSI Camera Module 5MP OV5640 with 24 MHz oscillator on the Verdin
+ * iMX8M Plus Mezzanine.
+ *
+ * https://developer.toradex.com/hardware/legacy-products/other/csi-camera-module-5mp-ov5640/
+ * https://developer.toradex.com/hardware/verdin-som-family/add-ons/verdin-imx8m-plus-mezzanine/
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include "imx8mp-verdin-dev-mezzanine-ov5640-default-jumpers.dtsi"
+
+&clk_ov5640_mezz_osc {
+	clock-frequency = <24000000>;
+};
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezzanine-ov5640-alt-jumpers.dtsi b/arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezzanine-ov5640-alt-jumpers.dtsi
new file mode 100644
index 000000000000..c5352cd651f2
--- /dev/null
+++ b/arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezzanine-ov5640-alt-jumpers.dtsi
@@ -0,0 +1,28 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Copyright (c) Toradex
+ *
+ * Common device tree include for Toradex OV5640 CSI camera on the Verdin
+ * iMX8M Plus Mezzanine with alternate GPIO jumper positions.
+ */
+
+#include "imx8mp-verdin-dev-mezzanine-ov5640.dtsi"
+
+&{/} {
+	verdin_mezz_camera_connector: camera-connector-1 {
+		compatible = "toradex,camera-connector";
+		#gpio-cells = <2>;
+		/*
+		 * CSI_2_GPIO_0_RST (pin 11) - JP5 1-2 - Verdin GPIO_1
+		 * CSI_2_GPIO_1     (pin 22) - JP6 1-2 - Verdin GPIO_2
+		 * CSI_2_GPIO_2     (pin 23) - JP7 1-2 - Verdin GPIO_3
+		 * CSI_2_GPIO_3     (pin 24) - JP8 1-2 - Verdin GPIO_4
+		 */
+		gpio-map = <0 0 &gpio1 0 GPIO_ACTIVE_HIGH>,
+			   <1 0 &gpio1 1 GPIO_ACTIVE_HIGH>,
+			   <2 0 &gpio1 5 GPIO_ACTIVE_HIGH>,
+			   <3 0 &gpio1 6 GPIO_ACTIVE_HIGH>;
+		gpio-map-mask = <0xffffffff 0x0>;
+		gpio-map-pass-thru = <0x0 0xffffffff>;
+	};
+};
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezzanine-ov5640-alt-jumpers.dtso b/arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezzanine-ov5640-alt-jumpers.dtso
new file mode 100644
index 000000000000..61d0268aec3f
--- /dev/null
+++ b/arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezzanine-ov5640-alt-jumpers.dtso
@@ -0,0 +1,21 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Copyright (c) Toradex
+ *
+ * Toradex CSI Camera Set 5MP OV5640 on the Verdin iMX8M Plus Mezzanine with
+ * alternate GPIO jumper positions.
+ * These positions support two cameras but use Verdin GPIO_2 and GPIO_4,
+ * which the Mezzanine LVDS display uses for touch reset and backlight enable.
+ *
+ * https://developer.toradex.com/hardware/accessories/cameras/csi-camera-module-5mp-ov5640-arducam
+ * https://developer.toradex.com/hardware/verdin-som-family/add-ons/verdin-imx8m-plus-mezzanine/
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include "imx8mp-verdin-dev-mezzanine-ov5640-alt-jumpers.dtsi"
+
+&clk_ov5640_mezz_osc {
+	clock-frequency = <27000000>;
+};
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezzanine-ov5640-default-jumpers.dtsi b/arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezzanine-ov5640-default-jumpers.dtsi
new file mode 100644
index 000000000000..e2e266239fdc
--- /dev/null
+++ b/arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezzanine-ov5640-default-jumpers.dtsi
@@ -0,0 +1,33 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Copyright (c) Toradex
+ *
+ * Common device tree include for Toradex OV5640 CSI camera on the Verdin
+ * iMX8M Plus Mezzanine with default GPIO jumper positions.
+ */
+
+#include "imx8mp-verdin-dev-mezzanine-ov5640.dtsi"
+
+&{/} {
+	verdin_mezz_camera_connector: camera-connector-1 {
+		compatible = "toradex,camera-connector";
+		#gpio-cells = <2>;
+		/*
+		 * CSI_2_GPIO_0_RST (pin 11) - JP5 2-3 - Verdin GPIO_5_CSI
+		 * CSI_2_GPIO_1     (pin 22) - JP6 2-3 - Verdin GPIO_6_CSI
+		 * CSI_2_GPIO_2     (pin 23) - JP7 2-3 - Verdin GPIO_7_CSI
+		 * CSI_2_GPIO_3     (pin 24) - JP8 2-3 - Verdin GPIO_8_CSI
+		 */
+		gpio-map = <0 0 &gpio1 7 GPIO_ACTIVE_HIGH>,
+			   <1 0 &gpio1 8 GPIO_ACTIVE_HIGH>,
+			   <2 0 &gpio4 3 GPIO_ACTIVE_HIGH>,
+			   <3 0 &gpio4 1 GPIO_ACTIVE_HIGH>;
+		gpio-map-mask = <0xffffffff 0x0>;
+		gpio-map-pass-thru = <0x0 0xffffffff>;
+	};
+};
+
+&ov5640_mezz {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_gpio5>, <&pinctrl_gpio6>;
+};
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezzanine-ov5640-default-jumpers.dtso b/arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezzanine-ov5640-default-jumpers.dtso
new file mode 100644
index 000000000000..4bf757906fd4
--- /dev/null
+++ b/arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezzanine-ov5640-default-jumpers.dtso
@@ -0,0 +1,20 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Copyright (c) Toradex
+ *
+ * Toradex CSI Camera Set 5MP OV5640 on the Verdin iMX8M Plus Mezzanine.
+ * The default jumper positions share GPIOs with the Verdin CSI_1 interface
+ * and do not support using both camera connectors at the same time.
+ *
+ * https://developer.toradex.com/hardware/accessories/cameras/csi-camera-module-5mp-ov5640-arducam
+ * https://developer.toradex.com/hardware/verdin-som-family/add-ons/verdin-imx8m-plus-mezzanine/
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include "imx8mp-verdin-dev-mezzanine-ov5640-default-jumpers.dtsi"
+
+&clk_ov5640_mezz_osc {
+	clock-frequency = <27000000>;
+};
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezzanine-ov5640.dtsi b/arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezzanine-ov5640.dtsi
new file mode 100644
index 000000000000..085b10530a8f
--- /dev/null
+++ b/arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezzanine-ov5640.dtsi
@@ -0,0 +1,77 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Copyright (c) Toradex
+ *
+ * Common device tree include for Toradex OV5640 CSI camera on the Verdin
+ * iMX8M Plus Mezzanine.
+ */
+
+#include <dt-bindings/gpio/gpio.h>
+
+&{/} {
+	clk_ov5640_mezz_osc: ov5640-mezzanine-xclk {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+	};
+
+	reg_verdin_mezz_csi: regulator-mezzanine-csi {
+		compatible = "regulator-fixed";
+		/* CSI_2_GPIO_3, pin 24 */
+		gpios = <&verdin_mezz_camera_connector 3 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		regulator-name = "V_CSI_MEZZ";
+		startup-delay-us = <5000>;
+	};
+};
+
+&isi_0 {
+	status = "okay";
+};
+
+/* Verdin I2C_2_DSI (Mezzanine JP3 and JP4 in position 2-3) */
+&i2c2 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	status = "okay";
+
+	ov5640_mezz: camera@3c {
+		compatible = "ovti,ov5640";
+		reg = <0x3c>;
+		clocks = <&clk_ov5640_mezz_osc>;
+		clock-names = "xclk";
+		AVDD-supply = <&reg_verdin_mezz_csi>;
+		DOVDD-supply = <&reg_verdin_mezz_csi>;
+		DVDD-supply = <&reg_verdin_mezz_csi>;
+		/* CSI_2_GPIO_1, pin 22 */
+		powerdown-gpios = <&verdin_mezz_camera_connector 1 GPIO_ACTIVE_HIGH>;
+		/* CSI_2_GPIO_0_RST, pin 11 */
+		reset-gpios = <&verdin_mezz_camera_connector 0 GPIO_ACTIVE_LOW>;
+
+		port {
+			ov5640_mezz_to_mipi_csi_1: endpoint {
+				clock-lanes = <0>;
+				data-lanes = <1 2>;
+				remote-endpoint = <&mipi_csi_1_in>;
+			};
+		};
+	};
+};
+
+&mipi_csi_1 {
+	status = "okay";
+
+	ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		port@0 {
+			reg = <0>;
+
+			mipi_csi_1_in: endpoint {
+				data-lanes = <1 2>;
+				remote-endpoint = <&ov5640_mezz_to_mipi_csi_1>;
+			};
+		};
+	};
+};

-- 
2.43.0

