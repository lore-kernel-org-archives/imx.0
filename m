Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645186;
	b=cN9Ix/A/4kCkm0gC3h9Ba+c8wiyL6opSHW8iiCez9FmoHHBlHKpyhZOTf2QX25c6E1Fo
	 4ynAqhdQmhvNWtyTcTfP14gAOQ9Ax2RxzhK/vjIcF7Zs73j6LaHCgiy07yq/lH+zJZO+J
	 SZSNVoW4e4IleU1nHmtZxnwJ0p/bRXSDFv9AZ7XR1NC3VyNd9skBN2wvMqHE5dJLF5h/Q
	 rF5+FKEtj6n+ZkfQQ9LX4ip7pAQ7lAowXXsBesOPtXAlbkAK9DZ1owDpELWCW1rsx9oe9
	 3cyC2EfwQyqFLuNnwkneu2xpcfzYyWE0T3B9RPgiYbxQPZQdRaW7NoCHDove3KgnSow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=NEkCHmeUcAbKCvTaAOBgdAXcH9wj2MubG5HtpK4oiSo=;
	b=c8ND55tdckF+mmPYu88S2KrPx2euRYFlTJ1PNo9PK145u3BK8SNKZ8MUBuK/mlOKuAq3
	 QWqnl1S9bjAuCo/n3NUxEgzfuyZwo3eWaov7Du/Bhrr1rYseEz/CoalQWnQHhlOGW9xHa
	 xRm5lM276G/mKwYm7aXh1EH1kZOUu+77B4xsabnhQI/Pznj2AoQfkgk9/U6uMoyQPaO2w
	 dyNGuL0aGnuP5x/GkIE7GMf4LMTzHrwavwkCCJwBG4txvxS2Q7jionL7BbnWv4v6d/rg9
	 Tvb1mUhwREfISLu+n+D9bJ9v1Z/Wd2xhbYLp39vj60iI2oiFP+QrhHWIB6eykx1QpRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kzg4WU2U;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 690D6606A322
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 12:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 690D6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kzg4WU2U
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so15907975e9.3
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 04:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796645185; x=1797249985; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NEkCHmeUcAbKCvTaAOBgdAXcH9wj2MubG5HtpK4oiSo=;
        b=kzg4WU2UMJMpKvVEgTj5+4wFP0UF097hIYx/WqZKinWnS2X+OmIWXVYfc3NATnST/C
         GxQBDdNSwyFsOkf0f/+QEH7yZfDAdsweT5F7K9pDeYcyUmtL/Mtxs1Wafj0nOqZdWYch
         2sUP95HmbvpvpaTrSwV0RZm73VNEtqxfaYOlHOhwT/PvvCsllBpzyH+WwyA2DGUfM33x
         8/EAIQgAJurWDmOSOx+WOxjfsaw0+IldlPOOcBfl6mDFwzrjI1QjKxBqG57v46izgLab
         hn2liyGCk9Vs0IMLB/kGecuMwAKz8g8Nvo5sbRVpYdDuZIBDGHZIee9creAn+u2Is6Xz
         XGGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645185; x=1797249985;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NEkCHmeUcAbKCvTaAOBgdAXcH9wj2MubG5HtpK4oiSo=;
        b=CaLD4yOcqanJkeSOcJbypJHTD17lIyDaSaF5ULchLC9mhImGiNMKxJt3bDjvPJ8G+5
         Y9gZCGOrqwceXJjkdx5Za/BQPOKXfQvBJJr+//ONGQEWHGney/wpIB9C6VLhcuezAv7Y
         Zgm6omeUGhLVg/ktPRrGLustXDnGGiy6ius+34kB6mLjA0lRm4UpdwP8VzY6umfRcJUE
         G3V510tKnUm3+CMyCrT+Ioa4TWL8MhYGJzX73LvqbeJrbgkSZgnYL1skXGo5Nrq+STgj
         gOvkEnXg4EVXTjau+HtISpAjq4HTRm+wz+0myBIKfcMyILehlYUCAjN6EPge7A9y1hqG
         dbEw==
X-Gm-Message-State: APuU4Z+8xLME5E831ZUm/u1wQnpbDbKAS/U1zPmTlYiz5nUBGGUJKpn9
	rYvZD+EI+bTYl6L9Q3S3XB81tTHcj/B3yaoR3RZO1TGcHZWRYkkXzEwl
X-Gm-Gg: AZFdTZcH1YFBVYrTmMsPkkw3Grq/q82VLSkp0SSruUzcRwUIZev8hkQWSCaGR4eTLxW
	BoomXZzk6nFB9Iwj8WXdZQAXKzE8KBgcwl+arsmoDSI67lQd0R7EGkGaZjvMTCFIVloRHsJ+DKI
	H0Cpveo53dJuKJZxJ37762wQaRS/0rDk3rKWtitcLC/vlbdSIOU948hVg7Zpkh+9ukSe7ahc8kK
	4lPW9ZVIDlKM4m/H5iW1SmdijqojNR0auumd71nZd0JypOh0wZ2kdbuPLPOHpy6G2FyicEesJi1
	z80YAXBcViZoQm6wZ/2E8BPT+fGDZDA6s1TqUlxflpyAsfPmx6xAkxtLZHZP8m0zcXU85IhMR7V
	QOUXp/JJdsE+7u3oWvbYju4jgvYreJrjGO42GggNsatDfyhzMcdgypu02zDCM6C5iACW7Ee5hu5
	XjcHVuisCpkgOlY7/ZogFOmKOYe4QypF6N8vJrLFPLa1iplukY4h5gnL0SC+zz3JQjA/E4U9Me9
	Dj+ycwphB0CVkLU/8cBCjmEKGrSwZeBk6GCBvsGgQZ+57HZNLAJAWAaF11YxVDGRVEkUhZopiiM
	X62cw2+B3pUopbhN2KzdbZjyeZp1ZOh5LzaTSszX5/7mX3VGKuZzUGApDhGsPgyjw9Zn6wQ/ty/
	SEkbhSXDAIlZTkKAE9QaQFL26wPfLSQ==
X-Received: by 2002:a05:600c:8b23:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bbeb899f1cmr195542545e9.14.1796645184822;
        Mon, 07 Dec 2026 04:06:24 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm413161715e9.3.2026.12.07.04.06.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:06:24 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Mon, 07 Dec 2026 13:06:19 +0100
Subject: [PATCH v2 3/3] arm64: dts: imx8mp-verdin: Add Toradex Capacitive
 Touch Display 7" DSI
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
Message-Id: <20261207-verdin-imx8mp-non-camera-overlays-ready-v2-3-2b083c472ba6@toradex.com>
References: <20261207-verdin-imx8mp-non-camera-overlays-ready-v2-0-2b083c472ba6@toradex.com>
In-Reply-To: <20261207-verdin-imx8mp-non-camera-overlays-ready-v2-0-2b083c472ba6@toradex.com>
To: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
X-Mailer: b4 0.16.0

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

Add a device tree overlay for the Toradex Capacitive Touch Display 7"
on the Verdin DSI_1 interface. The display features an internal Texas
Instruments SN65DSI83 DSI-to-LVDS bridge driving a Riverdi
RVT70HSLNWCA0 7" WSVGA IPS TFT LCD panel. The touch input is provided
by an Ilitek ILI2132 capacitive touch controller.

The overlay is also combined with the Verdin iMX8M Plus Development
Board device tree to provide a ready-to-use DTB for the WiFi SoM
variant.

Link: https://developer.toradex.com/hardware/accessories/displays/capacitive-touch-display-7inch-dsi
Link: https://developer.toradex.com/hardware/accessories/add-ons/dsi-display-adapter
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
 arch/arm64/boot/dts/freescale/Makefile             |   4 +
 ...mx8mp-verdin-tdx-panel-cap-touch-7inch-dsi.dtso | 134 +++++++++++++++++++++
 2 files changed, 138 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/Makefile b/arch/arm64/boot/dts/freescale/Makefile
index cd5a27c91387..dd6f1fb43682 100644
--- a/arch/arm64/boot/dts/freescale/Makefile
+++ b/arch/arm64/boot/dts/freescale/Makefile
@@ -815,6 +815,7 @@ dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-nonwifi-zinnia.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-tdx-panel-cap-touch-10inch-dsi.dtbo
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-tdx-panel-cap-touch-10inch-lvds-v1.dtbo
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-tdx-panel-cap-touch-10inch-lvds-v2.dtbo
+dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-tdx-panel-cap-touch-7inch-dsi.dtbo
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dahlia-dsi-to-hdmi.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dahlia-tdx-panel-cap-touch-10inch-dsi.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dahlia.dtb
@@ -824,6 +825,7 @@ dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev-dsi-to-lvds-tdx-panel-cap-touch
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev-mezzanine-tdx-panel-cap-touch-10inch-lvds-v1.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev-mezzanine-tdx-panel-cap-touch-10inch-lvds-v2.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev-nau8822-btl.dtb
+dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev-tdx-panel-cap-touch-7inch-dsi.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-ivy.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-mallow-tdx-panel-cap-touch-10inch-lvds-v1.dtb
@@ -856,6 +858,8 @@ imx8mp-verdin-wifi-dev-mezzanine-tdx-panel-cap-touch-10inch-lvds-v2-dtbs := \
 	imx8mp-verdin-wifi-dev.dtb \
 	imx8mp-verdin-dev-mezzanine-tdx-panel-cap-touch-10inch-lvds-v2.dtbo
 imx8mp-verdin-wifi-dev-nau8822-btl-dtbs := imx8mp-verdin-wifi-dev.dtb imx-tdx-nau8822-btl.dtbo
+imx8mp-verdin-wifi-dev-tdx-panel-cap-touch-7inch-dsi-dtbs := imx8mp-verdin-wifi-dev.dtb \
+	imx8mp-verdin-tdx-panel-cap-touch-7inch-dsi.dtbo
 imx8mp-verdin-wifi-mallow-tdx-panel-cap-touch-10inch-lvds-v1-dtbs := \
 	imx8mp-verdin-wifi-mallow.dtb \
 	imx8mp-verdin-tdx-panel-cap-touch-10inch-lvds-v1.dtbo
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-verdin-tdx-panel-cap-touch-7inch-dsi.dtso b/arch/arm64/boot/dts/freescale/imx8mp-verdin-tdx-panel-cap-touch-7inch-dsi.dtso
new file mode 100644
index 000000000000..594315e9b95c
--- /dev/null
+++ b/arch/arm64/boot/dts/freescale/imx8mp-verdin-tdx-panel-cap-touch-7inch-dsi.dtso
@@ -0,0 +1,134 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Copyright (c) Toradex
+ *
+ * Toradex Capacitive Touch Display 7" on Verdin DSI_1.
+ * On Dahlia (X17) and Development Board (X48), DSI_1 is exposed via a
+ * Samtec LSS-130 connector and requires the Toradex DSI Display Adapter
+ * to convert to FFC/FPC connector.
+ *
+ * https://developer.toradex.com/hardware/accessories/displays/capacitive-touch-display-7inch-dsi
+ * https://www.toradex.com/accessories/capacitive-touch-display-7-inch-dsi
+ * https://developer.toradex.com/hardware/accessories/add-ons/dsi-display-adapter
+ * https://www.toradex.com/accessories/verdin-dsi-display-adapter
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+
+&{/} {
+	backlight_pwm3: backlight-pwm3 {
+		compatible = "pwm-backlight";
+		brightness-levels = <0 45 63 88 119 158 203 255>;
+		default-brightness-level = <4>;
+		power-supply = <&reg_3p3v>;
+		/* Verdin PWM_3_DSI (SODIMM 19) */
+		pwms = <&pwm3 0 6666667 0>;
+	};
+
+	panel-lvds-bridge {
+		compatible = "riverdi,rvt70hslnwca0", "panel-lvds";
+		backlight = <&backlight_pwm3>;
+		data-mapping = "vesa-24";
+		height-mm = <86>;
+		width-mm = <154>;
+
+		/*
+		 * Use a combined horizontal sync and back porch of 160 pixels. Treating
+		 * the panel data sheet's 160-pixel back porch separately from the sync
+		 * pulse results in unstable display output.
+		 */
+		panel-timing {
+			clock-frequency = <51200000>;
+			de-active = <1>;
+			hactive = <1024>;
+			hback-porch = <100 100 100>;
+			hfront-porch = <16 160 216>;
+			hsync-active = <0>;
+			hsync-len = <50 60 140>;
+			pixelclk-active = <1>;
+			vactive = <600>;
+			vback-porch = <23 23 23>;
+			vfront-porch = <1 12 126>;
+			vsync-active = <0>;
+			vsync-len = <1 10 20>;
+		};
+
+		port {
+			panel_lvds_bridge_in: endpoint {
+				remote-endpoint = <&dsi_lvds_bridge_out>;
+			};
+		};
+	};
+};
+
+/* Verdin I2C_2_DSI */
+&i2c2 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	status = "okay";
+
+	bridge@2c {
+		compatible = "ti,sn65dsi83";
+		reg = <0x2c>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&pinctrl_gpio_10_dsi>;
+		/* Verdin GPIO_10_DSI (SODIMM 21) */
+		enable-gpios = <&gpio4 28 GPIO_ACTIVE_HIGH>;
+		vcc-supply = <&reg_1p8v>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				dsi_lvds_bridge_in: endpoint {
+					data-lanes = <1 2 3 4>;
+					remote-endpoint = <&mipi_dsi_out>;
+				};
+			};
+
+			port@2 {
+				reg = <2>;
+
+				dsi_lvds_bridge_out: endpoint {
+					remote-endpoint = <&panel_lvds_bridge_in>;
+				};
+			};
+		};
+	};
+
+	touchscreen@41 {
+		compatible = "ilitek,ili2132";
+		reg = <0x41>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&pinctrl_gpio_9_dsi>,
+			    <&pinctrl_i2s_2_bclk_touch_reset>;
+		/* Verdin GPIO_9_DSI (SODIMM 17) - TOUCH_INT# */
+		/* Rising edge avoids spurious interrupts from the noisy falling edge. */
+		interrupt-parent = <&gpio4>;
+		interrupts = <25 IRQ_TYPE_EDGE_RISING>;
+		/* Verdin I2S_2_BCLK (SODIMM 42) - TOUCH_RESET# */
+		reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
+	};
+};
+
+&lcdif1 {
+	status = "okay";
+};
+
+&mipi_dsi {
+	samsung,esc-clock-frequency = <16000000>;
+
+	status = "okay";
+};
+
+&mipi_dsi_out {
+	remote-endpoint = <&dsi_lvds_bridge_in>;
+};

-- 
2.43.0

