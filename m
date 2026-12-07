Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667975;
	b=bX/pg6Wa1iqFzw8XBXc2j+DKPEsYjo00gMadBHHHwlRU8xdNkftgtMDENJYH/0sUlRci
	 T5SIyuXt7kEyVa+PTA/ITrp71ftdW6sbzJ4E26rtm9RiYsw5Mmn/gi4Wk6gyiawHoyNIN
	 YF17Ms0hlAY2r26nR1kZtGBcowhe+eXHOLeNpZyjOh69wyv7RUkoBTyWo5BzQooyyFnrh
	 BvK0RZw9WnPdQcphVXkrRU5McL78RZD47m/absdV1VdmjbzpU1E1F8M5VSLLgMbFWM6dh
	 J+rPaJxWgLWfSnhUpeOXNgfZqWgdhEX6kUH3ek6SUfU3KWX9f0nDpUGL03eiQx2G0eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YjwRcqcxuqzeAtdV3975/2Z3FBsV4ygkXP+S2Xp6owM=;
	b=IvtffQpnFBFdZDZGiwgH43+tIZs3b5LmYmdVneW/d2a5YNaMBRyRhSgYCZ324fQdgBIh
	 BiTh8OfaZN1TSlAvmYqB1v69xg/lyUtQcpchDuS5LsBnPQuHDKrMnm8bEXfotr4cuqUrj
	 +ySw4Rf5l7tp4TfNqv4h72A9GpMw1Pl4TnrZpQS4IA5BUiP3pEYLkCNIM6zSfPyWZ1gBi
	 I5AuYotbMKC2akzVZSHLKIj/QwoUguBKeUq7Ent80qmoUEOTI/TFpjz+8830emYkFWqK0
	 yZAAPpQnp6B6CoFbB3oEN6sg+v7C00UbrJn2TdVIMEwFMvLbS9UQmU1Wcljnk0I+lug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c2mWFSo9;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD6B460A262D
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 18:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD6B460A262D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c2mWFSo9
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so24100f8f.1
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 10:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667972; x=1797272772; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YjwRcqcxuqzeAtdV3975/2Z3FBsV4ygkXP+S2Xp6owM=;
        b=c2mWFSo9+2UI43bg94DfbRjYfR8A2swbTi6mTDJ1UiCfvh4DlaUOqDdFh3Pen/lyDU
         ItMBJFmmzNDKQ4GaJZ4C3sGjURH7IWlyKuhKwwQPiVzZat0r7AXocq8jSfQsNGl5/FeV
         ac7J6TdXXX/jkBpjP909yfT2Z3mlz5nW7R5LO9+nTdpMIDuD4abDyW87I37HOtd9N79X
         EW1c/XIHMQUTDbOgEFuoiydAwuBj+zkaXuEuAcdWwV6s2vTSy+AyrjKuT+0z967n2Y9L
         6MqYOiHknINzFhOD3s6YpkUb/mcOkK7m6AFf4Px/9Ul+v20gHmvQfIAI/vQBAAAdXxSz
         TOzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667972; x=1797272772;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YjwRcqcxuqzeAtdV3975/2Z3FBsV4ygkXP+S2Xp6owM=;
        b=gzD4LSyPOUBiiVY6kjNkE+gAAPiL+2WOS4PmGui7GtoGByZX4kK/xb7HB4yZ9WocO5
         K1gZAve7xV69Kf+51NKhiAUmg0pC+7Hw0vbgm41UDd/1MiCcMwT7JbsWjVK38+DcLRsv
         UG994S9GOJZFRWiWzdElyN9QfxzCFty2hSyVBeqhKzYuILn1rABCnXrKcdwIpr2YP2Bb
         KLVyjmpnMnBQ2r2O+EIWIe0BVidoOGs0ogjKbdF4lp1jywDE7C90Yxy9dnNt3rWhr6x0
         KGkodDlFnfryFLT1j2RsajlQjBsyMAFv3RiPS2LH0YUTN5vrZOf0NiUA2g5VaPFQfgE7
         0diA==
X-Forwarded-Encrypted: i=1; AL+hErGYnE/AXrpuY5BQ3UmJCdSkhn0GYrUsM/rB5/oTKg+vv2WUrJ71HH0YLVdpLtrWYw66QE8=@lists.linux.dev
X-Gm-Message-State: AB4q+uGRFVEpFbsZinDocrk67bBz5feQGttRm2j7KBKiomapaFww+9Pw
	uTVgNfzyd8gAyZ8jRENJk5QameM2lUfxZDsOzTP7sYAzw+UWCWVHQfFw
X-Gm-Gg: AZFdTZc3I0I1CBzyENGi/MY+uC9IOeVdP9MNF6l9Qhpo1wU37p5Fp67olPZ9APZWm7q
	Ra+ZXGGnwUIVJzyFY9KiJticz5zwTCLLC5y5fG9f1UttQgmPrVhyjVhnw1Yiuet/4JL1GvPRRfP
	SHFZ3tdmaeqt0oQMvh5dcD8KJt29Gaf9KbnZyu7KMl+HToWuXoyBEFaORqXmQSyC335AR3OUCLK
	VwtnzlmWM35nqDauJVTDKsuG7BPYPYHwips63ftcFqsp059MvEy2WDCed3GWhHlGVX+alsVt6HW
	xp++x/nWUxJ+CKTUhf0mONtk+c8ngQ7CcNE6Fz0GilHAON7fantFKRV1QBic0NELMidNUBU074+
	/QbgW4W2qKneGyhrVbEGTgudjyfj9QF6ZdnK6c+PCPc1ivvi4TjAIGh75efKi4lHspSbMWhZV4m
	2cGg5mkphCwCiFZZSQiNuVVrSM5SblvFiOeK6hkEc5SjCE7SOX+lPuOwTxubzciNxUF2D0ZZryc
	sWIArf3ypiv5fC0H3APV4jFuPeXFgPEL02rwRSQId2+wG4zzUc72/xJO/ANzqCQuzeOe/RRrGWe
	NiwUaDyEUv//akHtGtzTbx66ZMN0B9gnIUduXTVdTFHK6jsZt295Ad12tL4TODmnQsCipL+MHN9
	W5YXHRC94r+vuiW8wQSpnz+F+RUEVEXTZBio1s8e7jyQ2I6XsOVSkKuw=
X-Received: by 2002:a05:6000:2c13:b0:499:978:251a with SMTP id ffacd0b85a97d-4d1ebca05c4mr21169602f8f.54.1796667972105;
        Mon, 07 Dec 2026 10:26:12 -0800 (PST)
Received: from Lord-Beerus.station ([93.146.104.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm26068527f8f.43.2026.12.07.10.26.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:26:11 -0800 (PST)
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
Subject: [PATCH v6 07/13] ARM: dts: imx6ull: Extend Variscite support and add a DART-6UL board
Date: Mon,  7 Dec 2026 19:25:50 +0100
Message-ID: <5458b5451db33f14f6e790a216bddc974af6a9bb.1796660600.git.stefano.r@variscite.com>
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

Set up the i.MX6ULL module and carrier SNVS pins under iomuxc_snvs
and supply the ADC reference on VAR-SOM. Reuse the DART carrier
description with the ULL pad wiring.

Register the eMMC VAR-6ULCustomBoard with microSD and WM8904 as
the first board using the DART module on this SoC.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v5->v6:
 - Split out the i.MX6ULL module and carrier changes. Include the
   DART board with eMMC, microSD and WM8904 and its Makefile entry
   here so the ULL wrappers have a user in the same patch.

 arch/arm/boot/dts/nxp/imx/Makefile            |  1 +
 .../imx/imx6ull-var-dart-6ulcustomboard.dtsi  | 18 ++++++++
 ...l-var-dart-emmc-sd-card-6ulcustomboard.dts | 21 +++++++++
 .../boot/dts/nxp/imx/imx6ull-var-dart.dtsi    | 44 +++++++++++++++++++
 .../imx/imx6ull-var-som-concerto-board.dtsi   | 38 ++++++++++++++++
 .../arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi | 15 ++++++-
 6 files changed, 136 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-6ulcustomboard.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi

diff --git a/arch/arm/boot/dts/nxp/imx/Makefile b/arch/arm/boot/dts/nxp/imx/Makefile
index ca8a9383ce9c..784b69026af2 100644
--- a/arch/arm/boot/dts/nxp/imx/Makefile
+++ b/arch/arm/boot/dts/nxp/imx/Makefile
@@ -636,6 +636,7 @@ dtb-$(CONFIG_SOC_IMX6UL) += \
 	imx6ull-tqma6ull2-mba6ulx.dtb \
 	imx6ull-tqma6ull2l-mba6ulx.dtb \
 	imx6ull-uti260b.dtb \
+	imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dtb \
 	imx6ull-var-som-concerto.dtb \
 	imx6ull-var-som-concerto-full.dtb \
 	imx6ulz-14x14-evk.dtb \
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-6ulcustomboard.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-6ulcustomboard.dtsi
new file mode 100644
index 000000000000..bc975ffaf372
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-6ulcustomboard.dtsi
@@ -0,0 +1,18 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Variscite VAR-6ULCustomBoard for DART-6ULL
+ *
+ * Link: https://variscite.com/carrier-boards/var-6ulcustomboard/
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ul-imx6ull-var-dart-6ulcustomboard.dtsi"
+
+&iomuxc_snvs {
+	pinctrl_rtc: rtc-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER7__GPIO5_IO07	0x1b0b0
+		>;
+	};
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
new file mode 100644
index 000000000000..42ff7e589f54
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
@@ -0,0 +1,21 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+/dts-v1/;
+
+#include "imx6ull.dtsi"
+#include "imx6ull-var-dart.dtsi"
+#include "imx6ul-imx6ull-var-emmc.dtsi"
+#include "imx6ul-imx6ull-var-dart-wm8904.dtsi"
+#include "imx6ull-var-dart-6ulcustomboard.dtsi"
+#include "imx6ul-var-dart-lvds-panel.dtsi"
+#include "imx6ul-imx6ull-var-dart-6ulcustomboard-sd-card.dtsi"
+
+/ {
+	model = "Variscite DART-6UL with i.MX6ULL, eMMC, SD card & WM8904 support on VAR-6ULCustomBoard";
+	compatible = "variscite,dart-6ul-imx6ull-emmc-sd-card-6ulcustomboard",
+		     "variscite,dart-6ul-imx6ull",
+		     "fsl,imx6ull";
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
new file mode 100644
index 000000000000..4f8d570f5fe0
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
@@ -0,0 +1,44 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Common dtsi for Variscite DART-6ULL
+ *
+ * Link: https://variscite.com/system-on-module-som/i-mx-6/i-mx-6ul/dart-6ul/
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com/
+ *
+ */
+
+#include "imx6ul-imx6ull-var-dart.dtsi"
+
+&adc1 {
+	vref-supply = <&touch_3v3_regulator>;
+	status = "okay";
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
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi
new file mode 100644
index 000000000000..38845763ebd1
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi
@@ -0,0 +1,38 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Variscite Concerto carrier board for VAR-SOM-6ULL
+ *
+ * Link: https://variscite.com/carrier-boards/concerto-board/
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ul-var-som-concerto-common.dtsi"
+
+/* ttymxc4 UART */
+&uart5 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_uart5>;
+	uart-has-rtscts;
+	status = "okay";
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
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
index f120b1dca75c..ac41ffd353f6 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
@@ -4,6 +4,7 @@
  *
  * Copyright 2019-2024 Variscite Ltd.
  * Copyright 2026 Dimonoff
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 #include "imx6ull.dtsi"
@@ -14,7 +15,12 @@ / {
 	compatible = "variscite,var-som-imx6ull", "fsl,imx6ull";
 };
 
-&iomuxc {
+&adc1 {
+	vref-supply = <&touch_3v3_regulator>;
+	status = "okay";
+};
+
+&iomuxc_snvs {
 	pinctrl_brcm_bt: brcm-bt-grp {
 		fsl,pins = <
 			MX6ULL_PAD_SNVS_TAMPER4__GPIO5_IO04	0x1b0b0	/* BT_REG_ON (BT_EN) */
@@ -33,4 +39,11 @@ pinctrl_enet1_gpio: enet1-gpiogrp {
 			MX6ULL_PAD_SNVS_TAMPER0__GPIO5_IO00	0x1b0b0 /* fec1 reset */
 		>;
 	};
+
+	pinctrl_wifi: wifi-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER2__GPIO5_IO02	0x1b0b0
+			MX6ULL_PAD_SNVS_TAMPER6__GPIO5_IO06	0x03029
+		>;
+	};
 };
-- 
2.47.3

