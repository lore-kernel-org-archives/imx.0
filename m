Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044292;
	b=FNGOMQeIVQXxYYn6W7cJZnUNgQbPAW21mw05+hVGUFZU287fZ7Jfo+GBiqy2ByVk4pVg
	 GCEdLqE49WDNMf8Td8oWS46TSDTlU6T/PyaTixwbzwGp3Rm6DQGcs9E8qAsY8Rj9LM30G
	 dtfNqLTY+qasmOjpfqFMXlDuA9Oe2SdVDyCVZUdmr+cW3eNcoA5Vg9ePV79p5j1It7ElN
	 u0w2DGdSiL+V3w+em2MDsonawo2vmeFUnpyq2PpWAKUw71dA4M0I5sJw8p8sNsJrb4q4i
	 FUGYn90jJbGdSVVbbza/fpze4TVJL15xNoasSLyvc+vH6flm89RwplquERw03/h3cJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044292;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LguW8XdTBDVZTG0LGseVyXC2uoed8ZPQEBOuqEgu+bo=;
	b=umkPMc1QJC6XDAYWsINeRPgIxR7c7IY4b1blYHJiw7cHURpbcyu3XybuJp7HrSfqFxbk
	 FrED4MZszfh4AoVV/+6QSM6P60+Xbt+5sS3rdPydo8JWu5i6dxJZnU9e4/0DOAckQrtTk
	 fgPDnft9+YB19nz1ZCe2zrs0LSrCwDCLti0+4Jej/Um4NvlsqnnDmoo/NQ7jp0cRVKwEW
	 wzQcRSXVnat8OcGaQQZd8qaQ5Q3Pgoi6nHUdTipUqpHgYljJ3liPtzAp1bHCkm7MzM5vl
	 3ks4R850YQt8vt/7Csaoerke6Pq7p1Eyo3SZGRuZaXDHU5if3dlIdtpZ+27/J35clxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=P6iFKgVq;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 288CC606A33F
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 16:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 288CC606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=P6iFKgVq
Received: from francesco-nb.. (xcpe-178-82-167-143.dyn.res.sunrise.net [178.82.167.143])
	by mail11.truemail.it (Postfix) with ESMTPA id 9429220629;
	Wed, 23 Dec 2026 17:44:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1798044289;
	bh=LguW8XdTBDVZTG0LGseVyXC2uoed8ZPQEBOuqEgu+bo=; h=From:To:Subject;
	b=P6iFKgVqFasF/fBkUpTTMljTSc4mE4E6/03e7RXSKjxN2DkeD7dzms8r337LFalug
	 hQEanVK8g04IhCPrbNnVXuJ31Ec8NvL12kG4nU6gN9dxSIiBEy6J/oP8rIVhPP08Fl
	 On4igVsNGGI7bnjacTMGZJxPxCl+V1kdEJcnZ/VwahHhBqgn47yQ6KJ46ASSJ1SxzJ
	 xsKjXa/dmDOqclG2ttewjYMrLDbVBsdUU+ifX/X7eZzFFMOYTnzwgzl1aqJHe/uXVy
	 qg30cR1azLOEfkVAJ8dzX6TIGtaPcnKoI66KVXWXjZTQuhnCNEsev9Jc5nRpKIKVA3
	 hZkMu4TI1nfyQ==
From: Francesco Dolcini <francesco@dolcini.it>
To: Francesco Dolcini <francesco@dolcini.it>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Francesco Dolcini <francesco.dolcini@toradex.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-bsp@toradex.com
Subject: [PATCH v3 3/4] ARM: dts: imx7d-colibri-emmc: Add Toradex Capacitive Touch Display 10" LVDS
Date: Wed, 23 Dec 2026 17:44:34 +0100
Message-ID: <20261223164437.382072-4-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223164437.382072-1-francesco@dolcini.it>
References: <20261223164437.382072-1-francesco@dolcini.it>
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

From: Francesco Dolcini <francesco.dolcini@toradex.com>

Add a device tree overlay for the Toradex Capacitive Touch Display 10.1"
LVDS connected through the DPI to LVDS transmitter on the Iris v2 carrier
board. The panel is a LogicTechno LT170410-2WHC 10.1" WXGA IPS LCD and
the touch input is provided by an Atmel MaxTouch capacitive touch
controller.

The LVDS transmitter, panel, backlight and LCDIF description is kept in
a separate dtsi shared between the Colibri iMX6ULL and Colibri iMX7
modules, so that it can be reused by the Colibri iMX6ULL overlay. Only
the LVDS transmitter control GPIOs and the Atmel MaxTouch controller
wiring are SoC specific and are described in the overlay itself.

The overlay is also combined with the Iris v2 carrier board device tree
to provide a ready-to-use DTB.

Link: https://developer.toradex.com/hardware/accessories/displays/capacitive-touch-display-101inch-lvds
Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
v3:
 - add the tdx vendor prefix and the -v1 display version to the file
   names, as for the other Toradex display overlays
 - place pinctrl-0 before pinctrl-names
 - add the display datasheet link
 - update the GPIO comments to match the Iris datasheet
 - add Acked-by from Luca
v2:
 - move the LVDS transmitter, panel, backlight and LCDIF description to
   a dtsi shared with the Colibri iMX6ULL overlay
 - override the lcdif_out endpoint by label instead of redefining it
 - rename the panel node to panel-lvds, add SODIMM comments to the
   LVDS transmitter control GPIOs
 - keep the Makefile dtbs rule separate from the 7" overlays group
---
 arch/arm/boot/dts/nxp/imx/Makefile            |  6 ++
 ...is-tdx-panel-cap-touch-10inch-lvds-v1.dtsi | 71 +++++++++++++++++++
 ...is-tdx-panel-cap-touch-10inch-lvds-v1.dtso | 48 +++++++++++++
 3 files changed, 125 insertions(+)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-imx7-colibri-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx7d-colibri-emmc-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtso

diff --git a/arch/arm/boot/dts/nxp/imx/Makefile b/arch/arm/boot/dts/nxp/imx/Makefile
index 8bbc326c6be0..4f2a1e061f4a 100644
--- a/arch/arm/boot/dts/nxp/imx/Makefile
+++ b/arch/arm/boot/dts/nxp/imx/Makefile
@@ -638,6 +638,10 @@ dtb-$(CONFIG_SOC_IMX6UL) += \
 	imx6ulz-bsh-smm-m2.dtb \
 	imx6ulz-bsh-smm-m2b.dtb
 
+imx7d-colibri-emmc-iris-v2-tdx-panel-cap-touch-10inch-lvds-v1-dtbs := \
+	imx7d-colibri-emmc-iris-v2.dtb \
+	imx7d-colibri-emmc-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtbo
+
 imx7d-colibri-emmc-aster-tdx-panel-cap-touch-7inch-parallel-dtbs := \
 	imx7d-colibri-emmc-aster.dtb \
 	imx7d-colibri-emmc-tdx-panel-cap-touch-7inch-parallel.dtbo
@@ -677,8 +681,10 @@ dtb-$(CONFIG_SOC_IMX7D) += \
 	imx7d-colibri-emmc-aster-tdx-panel-cap-touch-7inch-parallel.dtb \
 	imx7d-colibri-emmc-aster-vga.dtb \
 	imx7d-colibri-emmc-iris.dtb \
+	imx7d-colibri-emmc-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtbo \
 	imx7d-colibri-emmc-iris-vga.dtb \
 	imx7d-colibri-emmc-iris-v2.dtb \
+	imx7d-colibri-emmc-iris-v2-tdx-panel-cap-touch-10inch-lvds-v1.dtb \
 	imx7d-colibri-emmc-iris-v2-tdx-panel-cap-touch-7inch-parallel.dtb \
 	imx7d-colibri-emmc-iris-v2-vga.dtb \
 	imx7d-colibri-emmc-eval-v3.dtb \
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-imx7-colibri-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-imx7-colibri-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtsi
new file mode 100644
index 000000000000..8afa3f742ef4
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-imx7-colibri-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtsi
@@ -0,0 +1,71 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Copyright (c) Toradex
+ *
+ * LVDS transmitter, panel, backlight and LCDIF part of the Toradex Capacitive
+ * Touch Display 10.1" LVDS overlays, connected through the Iris v2 carrier
+ * board X7 / X5 connectors and the on-carrier LVDS transmitter, shared by the
+ * Colibri iMX6ULL eMMC and Colibri iMX7 eMMC overlays.
+ *
+ * The LVDS transmitter control GPIOs and the Atmel MaxTouch controller wiring
+ * are SoC specific and are described by the overlay including this file.
+ *
+ * https://docs.toradex.com/105952-10-1-inch-lvds-capacitive-touch-display-1280x800-datasheet.pdf
+ * https://developer.toradex.com/hardware/accessories/displays/capacitive-touch-display-101inch-lvds
+ * https://www.toradex.com/accessories/capacitive-touch-display-10.1-inch-lvds
+ * https://developer.toradex.com/hardware/colibri-som-family/carrier-boards/iris-carrier-board/
+ * https://www.toradex.com/products/carrier-board/iris-carrier-board
+ * https://docs.toradex.com/108421-colibri_arm_iris_carrier_board_datasheet.pdf
+ */
+
+&{/} {
+	lvds_encoder: lvds-encoder {
+		compatible = "thine,thc63lvd827";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				lvds_bridge_in: endpoint {
+					pclk-sample = <1>;
+					remote-endpoint = <&lcdif_out>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				lvds_bridge_out: endpoint {
+					remote-endpoint = <&lvds_panel_in>;
+				};
+			};
+		};
+	};
+
+	panel-lvds {
+		compatible = "logictechno,lt170410-2whc";
+		backlight = <&backlight>;
+		power-supply = <&reg_3v3>;
+
+		port {
+			lvds_panel_in: endpoint {
+				remote-endpoint = <&lvds_bridge_out>;
+			};
+		};
+	};
+};
+
+&backlight {
+	status = "okay";
+};
+
+&lcdif {
+	status = "okay";
+};
+
+&lcdif_out {
+	remote-endpoint = <&lvds_bridge_in>;
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx7d-colibri-emmc-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtso b/arch/arm/boot/dts/nxp/imx/imx7d-colibri-emmc-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtso
new file mode 100644
index 000000000000..2399b70c1255
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx7d-colibri-emmc-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtso
@@ -0,0 +1,48 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Copyright (c) Toradex
+ *
+ * Toradex Capacitive Touch Display 10.1" LVDS
+ *
+ * Toradex Capacitive Touch Display 10.1" on Iris v2 carrier board X7 / X5
+ * connectors through on-carrier LVDS transmitter
+ *
+ * https://docs.toradex.com/105952-10-1-inch-lvds-capacitive-touch-display-1280x800-datasheet.pdf
+ * https://developer.toradex.com/hardware/accessories/displays/capacitive-touch-display-101inch-lvds
+ * https://www.toradex.com/accessories/capacitive-touch-display-10.1-inch-lvds
+ * https://developer.toradex.com/hardware/colibri-som-family/carrier-boards/iris-carrier-board/
+ * https://www.toradex.com/products/carrier-board/iris-carrier-board
+ * https://docs.toradex.com/108421-colibri_arm_iris_carrier_board_datasheet.pdf
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+
+#include "imx6ull-imx7-colibri-iris-tdx-panel-cap-touch-10inch-lvds-v1.dtsi"
+
+&atmel_mxt_ts {
+	pinctrl-0 = <&pinctrl_atmel_connector>;
+	/* SODIMM 107 / TOUCH_INT# */
+	interrupt-parent = <&gpio2>;
+	interrupts = <15 IRQ_TYPE_EDGE_FALLING>;
+	/* SODIMM 106 / TOUCH_RST# */
+	reset-gpios = <&gpio2 28 GPIO_ACTIVE_LOW>;
+
+	status = "okay";
+};
+
+&lvds_encoder {
+	pinctrl-0 = <&pinctrl_lvds_transceiver>;
+	pinctrl-names = "default";
+	/* SODIMM 63 / 6B/8B */
+	b6b8-gpios = <&gpio7 2 GPIO_ACTIVE_HIGH>;
+	/* SODIMM 95 / MAP */
+	map-gpios = <&gpio2 13 GPIO_ACTIVE_HIGH>;
+	/* SODIMM 55 / MODE */
+	mode-gpios = <&gpio7 3 GPIO_ACTIVE_HIGH>;
+	/* SODIMM 99 / /PWRDN */
+	powerdown-gpios = <&gpio7 11 GPIO_ACTIVE_LOW>;
+};
-- 
2.47.3

