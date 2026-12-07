Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667976;
	b=b5Muo7Nst/ky4nsuOuLXcFOEpnjp1exrhveYEhEJ3rO0kLICcD4AqpSQBY3qHCrJUAKb
	 FOADXKidirc6sm289g76LxrxSrLMCmmMu0tLxwg9DrDZ4f0AlxY//IbY+9kvAtyFvOlGx
	 SqyeFXp0LL4//X9QkeHoO3UB3d1hfohlI8FdU3+WBiqmGxKTxcA8CkSc88hO7Vr0CBPN6
	 x95RplgEf3CuLMb6DFvX0+KlMH2WB9ZNVH6mmxxYz08SW84pE428dxqU7tmtrcerxwR5f
	 iIjnqv1YQHrCIBoGpMBAEuEfJs7AIegR0jsiooQFxPWn8JNItwET0v+xSm+mTCi85aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2okjMEcXCHuOUMq5LX4I64mS1uBdEIrelzxOPCTFDVk=;
	b=cQXlRs8mYKoXM5U2BvmoFoO8EQEBRZxC+D6YMjPiKpZQptrvLyCgObjwuocwa5xiz3Jg
	 lMfK0DIwlVEAdvC4y3Ut+Znzx9uDyUjth+Xam2LCnFNgWimYwdsT+Da6vUEAWwR713XXi
	 5mB9pTwkxXV+BFp0UoNxGU0U9rdPsCeGL2oIETi3lTOWQkMkY8zM2L5SOP1oGQ8AqwgzE
	 1ey1xZBRmSWnuvKfI2d4zkHstYoHtpseRKFSfNv2VsaWFD0xDbMrkriLBHfgUewKJU5S2
	 r4hmdWkOBbVDl+YeiHArStMYhL/BKAHAeGCS94g+duICFqzqJJj4+Aoyxfjlld47+xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FFXMUz1L;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25824606A33E
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 18:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25824606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FFXMUz1L
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso69913f8f.1
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 10:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667974; x=1797272774; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2okjMEcXCHuOUMq5LX4I64mS1uBdEIrelzxOPCTFDVk=;
        b=FFXMUz1LSyJVqJHIQjPQnEnYm/CgEBRCWVW5y+XUqXXmlfFbHUdNiir4j+zcjY1HzN
         87IVKiqXOPNwvJPneTLpkfXIrLaTj6Z+Pq5bdhHij/pFLUEKMWTqcEkcAPXRnajP1XkD
         Go0arNSfJu/4f0TrSq6h6+wUlfAngPF2TkDGaS6+wACvl7e+jfkU6JSJ54RiHSYEjyot
         tSEjNJ/VQgHS+YwwMZ6z6yFFnpQULcIDftDqmbgKoJPvlYhO1FSASYFl5i2auO6KCtHi
         8BGNsZi7geFxBuD+glE0f5uIp793ike5KQO6xT47Dn1I2erDL87pYoJ1FzD+Z0ZYexMa
         kyxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667974; x=1797272774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2okjMEcXCHuOUMq5LX4I64mS1uBdEIrelzxOPCTFDVk=;
        b=wd7zpc66Y4Y9mUCMadno4q83kc58uSe8O5EaxoZqYSSVMJBO9kYlVA94xpVQMmYsNs
         xuni2jyYoYRJetgRRCSueFWHl1ufSGnj6A5Y4PfGdVROqYCDnnq6KuPHIYABuVCAQPLo
         5Vgc7ixbe87JiYRgdQPPLmXRnU+jrZ/qNSOEuN+/4/6aJMD9Bw3xmpYWarCAwC7wUMSV
         LDQfI8ol4WybPuXQNRzYnLv3ifDLBu0wq9UQXEBHmD6osLh6+E6/FhC6Ro+bAbMcnAgj
         dUAOldxl47mHgoapQI+og/HEEMuAZQ94HfsZ88RR/I4yPa+C7GzJQFION6PgKs3RQ9B0
         hovg==
X-Forwarded-Encrypted: i=1; AL+hErGIcmiovkL8jxacdSkHUlBxbTCN8ZOwIG8vgyt5ebub2KZQ+hn5v/nTsqjtFB0Q+oVOQRE=@lists.linux.dev
X-Gm-Message-State: AB4q+uHhw+cRRDr2LgWwn7hfRqwGcHxWKdCibcl/es4KIJHkO1O1OjaL
	WnkGaQD2jxRv11tkyP7EOhsmEUO3hrUPkWRi3dw7OQLaTaFpwJ0UNy/C
X-Gm-Gg: AZFdTZeLrnHKV2EnpLOvfKq5ApdAeW7d4JlJ+BWvGCp8GEyWNIIHXf5M+yeD6RTslZT
	jm3R1XYNxDQhXMQPn83QAabRFI6TTMg+7NbLTnpp1agYgENIYGkEEix2HzZoia9GTjCQdk7OMgJ
	PaNTaXq/v1o8wF1fBV+2Z3GrPXhRiGgzTXY8kVdIbBNTQNLoRH38TBx3z88n2jTJq6lpZhkSxgE
	ijJVTM+1JBcrliAA6UpTLlJ5Y3g8tlrB+t1I3/WrwUlAGht1mPxGGb5zn4QnGS29JVDWaR6GVzk
	9m2coQ7bNVzpQFyZgf1q9tjT8H8DKO7lCGvx6/cIu4i9zRY4kltGJ9aXXtQiFCmcTnP08DCt3/O
	vHYPthe6NItNCPr+QKplw/jKJwqUoSc8GGssR4jj60WGeNa37Evrdee1MGulZgrxhuasVNs6f6t
	BVb04Bukz1ieWLX5DBUmA/XMRtGAGV/mbOtd0ejzCNfRCcqsnCVQyl0kgck+61pluwiS3Iaf1yp
	J411ztqS4dLjqkycQia8qaYeb92uwvdNDIDCYh/VaQWaM1o5SG5j8WsXl6XW4dgohntd5jl1bQc
	9WGd74iDTlN7qsAXAnirotK3Jr+zi66Usov0r30aFV6hW4oV0TwDUb41d0xUmroiRMLQSgu5DU0
	gV3euOQGYT88fzpsz4g+oAINJduLbBYEp9iIb610zsuvDzCNxCJ1eyJgwM+8j0n1HOvdD/Dyqo7
	8e
X-Received: by 2002:a05:6000:2613:b0:4ba:a47a:f21c with SMTP id ffacd0b85a97d-4dd80ec0d52mr794594f8f.5.1796667973550;
        Mon, 07 Dec 2026 10:26:13 -0800 (PST)
Received: from Lord-Beerus.station ([93.146.104.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm26068527f8f.43.2026.12.07.10.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:26:13 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Josua Mayer <josua@solid-run.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>
Subject: [PATCH v6 08/13] ARM: dts: imx6ulz: Extend Variscite support and add a DART-6UL board
Date: Mon,  7 Dec 2026 19:25:51 +0100
Message-ID: <8833bf65dd46e926e3da5ba138dc1b2443c6b0d1.1796660600.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796660600.git.stefano.r@variscite.com>
References: <cover.1796660600.git.stefano.r@variscite.com>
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

From: Stefano Radaelli <stefano.r@variscite.com>

Describe the DART and VAR-SOM i.MX6ULZ modules and their carrier
pads. Disable the unavailable peripherals and omit the display option.

Register the eMMC VAR-6ULCustomBoard with microSD and WM8904 as
the first board using the DART module on this SoC.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v5->v6:
 - Split out the i.MX6ULZ module and carrier changes. Include the
   DART board with eMMC, microSD and WM8904 and its Makefile entry
   here so the ULZ wrappers have a user in the same patch.

 arch/arm/boot/dts/nxp/imx/Makefile            |  3 +-
 .../imx/imx6ulz-var-dart-6ulcustomboard.dtsi  | 18 +++++++
 ...z-var-dart-emmc-sd-card-6ulcustomboard.dts | 21 ++++++++
 .../boot/dts/nxp/imx/imx6ulz-var-dart.dtsi    | 51 +++++++++++++++++++
 .../imx/imx6ulz-var-som-concerto-board.dtsi   | 38 ++++++++++++++
 .../arm/boot/dts/nxp/imx/imx6ulz-var-som.dtsi | 51 +++++++++++++++++++
 6 files changed, 181 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-6ulcustomboard.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-som-concerto-board.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-som.dtsi

diff --git a/arch/arm/boot/dts/nxp/imx/Makefile b/arch/arm/boot/dts/nxp/imx/Makefile
index 784b69026af2..43194d511a30 100644
--- a/arch/arm/boot/dts/nxp/imx/Makefile
+++ b/arch/arm/boot/dts/nxp/imx/Makefile
@@ -641,7 +641,8 @@ dtb-$(CONFIG_SOC_IMX6UL) += \
 	imx6ull-var-som-concerto-full.dtb \
 	imx6ulz-14x14-evk.dtb \
 	imx6ulz-bsh-smm-m2.dtb \
-	imx6ulz-bsh-smm-m2b.dtb
+	imx6ulz-bsh-smm-m2b.dtb \
+	imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dtb
 
 imx7d-colibri-emmc-aster-tdx-panel-cap-touch-7inch-parallel-dtbs := \
 	imx7d-colibri-emmc-aster.dtb \
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-6ulcustomboard.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-6ulcustomboard.dtsi
new file mode 100644
index 000000000000..c2b27175e32a
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-6ulcustomboard.dtsi
@@ -0,0 +1,18 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ull-var-dart-6ulcustomboard.dtsi"
+
+&can1 {
+	status = "disabled";
+};
+
+&fec2 {
+	status = "disabled";
+};
+
+&lcdif {
+	status = "disabled";
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts
new file mode 100644
index 000000000000..58deb9e27364
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts
@@ -0,0 +1,21 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+/dts-v1/;
+
+#include "imx6ulz.dtsi"
+#include "imx6ulz-var-dart.dtsi"
+#include "imx6ul-imx6ull-var-emmc.dtsi"
+#include "imx6ul-imx6ull-var-dart-wm8904.dtsi"
+#include "imx6ulz-var-dart-6ulcustomboard.dtsi"
+#include "imx6ul-imx6ull-var-dart-6ulcustomboard-sd-card.dtsi"
+
+/ {
+	model = "Variscite DART-6UL with i.MX6ULZ, eMMC, SD card & WM8904 support on VAR-6ULCustomBoard";
+	compatible = "variscite,dart-6ul-imx6ulz-emmc-sd-card-6ulcustomboard",
+		     "variscite,dart-6ul-imx6ulz",
+		     "fsl,imx6ulz",
+		     "fsl,imx6ull";
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi
new file mode 100644
index 000000000000..b6a3518a3769
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi
@@ -0,0 +1,51 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Common dtsi for Variscite DART-6ULZ
+ *
+ * Link: https://variscite.com/system-on-module-som/i-mx-6/i-mx-6ul/dart-6ul/
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com/
+ *
+ */
+
+#include "imx6ul-imx6ull-var-dart.dtsi"
+
+&fec1 {
+	status = "disabled";
+};
+
+&pxp {
+	status = "disabled";
+};
+
+&tsc {
+	status = "disabled";
+};
+
+&iomuxc_snvs {
+	pinctrl_brcm_bt: brcm-bt-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER4__GPIO5_IO04	0x1b0b0 /* BT_REG_ON */
+		>;
+	};
+
+	pinctrl_brcm_wifi: brcm-wifi-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER2__GPIO5_IO02	0x1b0b0 /* WL_PWR */
+			MX6ULL_PAD_SNVS_TAMPER6__GPIO5_IO06	0x1b0b0 /* WL_REG_ON */
+		>;
+	};
+
+	pinctrl_enet1_gpio: enet1-gpio-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER0__GPIO5_IO00	0x1b0b0
+		>;
+	};
+
+	pinctrl_wifi: wifi-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER2__GPIO5_IO02	0x1b0b0
+			MX6ULL_PAD_SNVS_TAMPER6__GPIO5_IO06	0x03029
+		>;
+	};
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-som-concerto-board.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-som-concerto-board.dtsi
new file mode 100644
index 000000000000..5a11e43027a4
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-som-concerto-board.dtsi
@@ -0,0 +1,38 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ul-var-som-concerto-common.dtsi"
+
+&can1 {
+	status = "disabled";
+};
+
+&fec2 {
+	status = "disabled";
+};
+
+&lcdif {
+	status = "disabled";
+};
+
+&iomuxc_snvs {
+	pinctrl_enet2_gpio: enet2-gpiogrp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER5__GPIO5_IO05	0x1b0b0
+		>;
+	};
+
+	pinctrl_ft5x06_ts_gpio: ft5x06-ts-gpio-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER9__GPIO5_IO09	0x80000000
+		>;
+	};
+
+	pinctrl_gpio_key_wakeup: gpio-keys-wakeupgrp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER8__GPIO5_IO08	0x17059
+		>;
+	};
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-som.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-som.dtsi
new file mode 100644
index 000000000000..01087cfd504a
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-som.dtsi
@@ -0,0 +1,51 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Common dtsi for Variscite VAR-SOM-6ULZ
+ *
+ * Link: https://variscite.com/system-on-module-som/i-mx-6/i-mx-6ul/var-som-6ul/
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com/
+ *
+ */
+
+#include "imx6ul-var-som-common.dtsi"
+
+&fec1 {
+	status = "disabled";
+};
+
+&pxp {
+	status = "disabled";
+};
+
+&tsc {
+	status = "disabled";
+};
+
+&iomuxc_snvs {
+	pinctrl_brcm_bt: brcm-bt-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER4__GPIO5_IO04	0x1b0b0 /* BT_REG_ON */
+		>;
+	};
+
+	pinctrl_brcm_wifi: brcm-wifi-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER2__GPIO5_IO02	0x1b0b0 /* WL_PWR */
+			MX6ULL_PAD_SNVS_TAMPER6__GPIO5_IO06	0x1b0b0 /* WL_REG_ON */
+		>;
+	};
+
+	pinctrl_enet1_gpio: enet1-gpio-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER0__GPIO5_IO00	0x1b0b0
+		>;
+	};
+
+	pinctrl_wifi: wifi-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER2__GPIO5_IO02	0x1b0b0
+			MX6ULL_PAD_SNVS_TAMPER6__GPIO5_IO06	0x03029
+		>;
+	};
+};
-- 
2.47.3

