Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511876;
	b=PzBLEV9Hk2GWrdNUzSPIj+pAoNBbOo1H2j/mie79ontb0QK7gjGTxl7rmg4MWSLaxKnV
	 tz3bJddbiSC7djrUOt/5dJJR8gqgzenjUbyWHiLlAk8RH1QIGnZO6kSaCdXIeZlMR/agZ
	 KJGKpJTr3aLKF/CMell5KlKMj0iTW3bReiXSS4OJ2Yz6C9e6tnrtvnstUwkrpgAKV2MR8
	 lQ6y52J1/q4Kuo/olktk7tlUqT41fuUk/+slL7iy8Fw9jiECyTO2GgEYynGSPN4DU7ZGb
	 pmb5wyuPTmxP1UHaDRqe27Gq3wiv3h3u0vqWLAevxazXTn7/LtF6bAdH0QNgUBBkpSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=836sShdEJycaPsl8KmUebwE3Vxo4pW0NRc5hx05XW+E=;
	b=xJ7xeggeQWrZxjw5UWxpj1HUtp0CLuGLLYiBcvemhHsKsgZ+HBxKYR4/Qg+MxJw4Y7f3
	 YZD/zQQpBPUTo2rYnKqKxajX0jlsCzhxe7eDVxNC1giq49Y6te4tV+uTYZfaQvr+vvlCx
	 xEJzqWrxM81RnURVoNnRaYQB8nQYiZjN64CEGg5T1mmeE4uT79K/pqQQERhemR4b09wS/
	 dG8hC1ilbj+bxexD4V3qZJpKGPynYqc3UvnGvQ8hK9SzGDPoJfGi1W+CiK5rfx0qGIoWg
	 IMlgbBiMDxczARAvUjK3OjLXPy9r7u3cx6rb8r0bMKq0c9PrkxfVOJAjzUWHHt3fdCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="t0F1AM/0";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9889C606A69E
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 12:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9889C606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t0F1AM/0
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so559691f8f.1
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 04:51:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511874; x=1798116674; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=836sShdEJycaPsl8KmUebwE3Vxo4pW0NRc5hx05XW+E=;
        b=t0F1AM/08RAlqSGozBFfWpdi9msh/HBCQznOk1qju5kLhjnjDtm2kYmqkzkwHzcswS
         nInphDJ7a+OUFYz/IUqCNMv+2ywdN+e448qb89YNnld5+eQJgxNbwfCWcVUWZpQ2SnUg
         pu6eSTcexc2vxM1T3kQcRCAzU5X8Dlq4pFYJOwyNUJb8IXMPQJkPq3+TVwBCNf1nxBSU
         RSp/lQ7gd1BnxwpgrbslUmg/GiVdYvoEIFuDdzJvw7b7WYki6ByYvLwcc83Fhm4e6N1d
         2gnrajGM0DZNsxsTFL5hx6TQvlseAxt0xLqsFxb9bVwo35M/FJF8oB7VSrwLTQEO4IG/
         pNQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511874; x=1798116674;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=836sShdEJycaPsl8KmUebwE3Vxo4pW0NRc5hx05XW+E=;
        b=it+0ZA/xnEuyWZqpMu18Nbvu7sIyIF1ulORFfE7Dq816axnO/c4PX+KLvqbOgHzUao
         jSfjXtFYXDvDh2sbQezfhcj+3h8dxs9/v98Oea0Xl21nmq8KD+NBI61rnlf1bPj8kaK8
         YEym5vYqy+owVm97k+tPvufMIcihAWfd9A1hEYtKJVNfwQRUvR6w9zkdwHaFxYo90ESY
         /S6pQdeUdw6ZZfKys/1xfKMzjpnLMPmHToOnBThC5uQ57Jses8DpUIC3h2aKNds6cKpX
         lvfu64gf8oMaxs35wOPhBNR869Qpj6v1R4QRHLM9bLiv4t1dSHuEqqdMMuVok9wz4nf4
         ba/g==
X-Forwarded-Encrypted: i=1; AL+hErENAK2Z2UmH0MetveZ/34Eecwb671THq+QuAR/INneoS5nQ1mbmJXb55F3niFKj5Urm24s=@lists.linux.dev
X-Gm-Message-State: AB4q+uGpcUMUsrW89OQ4xTlcnUr/kVONvVKaNrynau9aVBRWG9DC4s31
	UBjJ+kY029NlN8rgme4DnMEYJY+bN4BdC2rq8TEHipJmlIWpDV76Q0kA
X-Gm-Gg: AZFdTZftIrcEuepT59TbCmgCNGlN5Q5XyVmUEJBCcFoQPbE9aB4BSxb3TRV2+uj6ONt
	VUllTtOM0+ipBhF/sgEIwNir16DaQpuYMfARVOKJHJIyGf81eVAlEY/ragqD8R+xQ9efXloxcSh
	dqSOtYhfFgwueoTk4hLQdU3wuMquObwUY5/7GEX/nuLjN35l+/4FHnAPjR4t0iZNdCs1hlzukBr
	xS7W5ygaQra41de+V4Z4kbygNYLl++7rjtmJ7H4PlNslVgB82R82Eus0JQNXN7SFy6a7JrKhFg8
	/oln8As+roKLwN4ggpUY14j69oHKvZCtOCUndNNXFicST18cCbY7ZUzjDeN3mHEWUnqQkjSENDa
	3c1IyowCXTtv2PZcV1dttLaP6TOEkzQXWWfl+cJXxXhMxayKM+kSS2lIcytVfIPq7+VNJLV7Sp7
	1RySktfX0bCB/uHitXzFC1WsK5zyS5VEB1pnLvA6F4R393prvILAf0nqGv/mf43w+vCAQs1QTnb
	PJTGWZdtGXf6IKY1TpXBRiQwZHKYYig7J+tRJbchDBfGWlZ1k7kv9bJe77MKT2hlc+Z2TcSw4m+
	sgpxhHHMckK1sX0CCjRIe39J10X+3pE//IBNkK3UkhHE7E2RZElY8bEC5o5Su/J5pmFJkEuu52G
	45qwVAs/26y8TdTZdxKJkVsp+RoaEGDKSWvK0m0Ggb7lSSPrwCusaoNHliU2B+fqZWiemUrO8xH
	EALPyw1mp3Hro=
X-Received: by 2002:a05:6000:22c9:b0:4aa:323a:d7b7 with SMTP id ffacd0b85a97d-4ec1fa54ba6mr3215964f8f.23.1797511873721;
        Thu, 17 Dec 2026 04:51:13 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:13 -0800 (PST)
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
	Daniel Baluta <daniel.baluta@nxp.com>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Benjamin Hahn <B.Hahn@phytec.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH v7 13/19] ARM: dts: imx6ul: Add WM8904 audio to VAR-SOM-6UL and DART-6UL
Date: Thu, 17 Dec 2026 13:50:09 +0100
Message-ID: <e469015df8b06a181f614a159069c68e845da585.1797508448.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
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

Connect the WM8904 to SAI2 and configure I2C2 with GPIO bus
recovery on VAR-SOM-6UL. Share the codec and sound card between
the two modules. Set the audio PLL rate for SAI2 and add the
microphone routes on DART-6UL.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Keep the WM8904 and its clock setup together. Add the WM8731 with
   the first boards that use it.
 - Drop the CPU supply properties already present in the SoC DTSI.

v5->v6:
 - Move the VAR-SOM-6UL CPU supplies, ADC reference and I2C2 setup to
   the codec patch.

v4->v5:
 - Reuse the existing SAI2 file and enable the WM8904 on all four
   existing Concerto boards.

v1->v2:
 - Share the WM8904 description and keep the DART microphone routing in
   a separate file.

 .../imx/imx6ul-imx6ull-var-dart-wm8904.dtsi   | 17 +++++
 .../dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi  |  5 ++
 .../nxp/imx/imx6ul-imx6ull-var-wm8904.dtsi    | 68 +++++++++++++++++++
 ...l-var-dart-emmc-sd-card-6ulcustomboard.dts |  3 +-
 .../dts/nxp/imx/imx6ul-var-som-common.dtsi    | 24 +++++++
 .../nxp/imx/imx6ul-var-som-concerto-full.dts  |  2 +-
 .../dts/nxp/imx/imx6ul-var-som-concerto.dts   |  2 +-
 ...l-var-dart-emmc-sd-card-6ulcustomboard.dts |  3 +-
 .../nxp/imx/imx6ull-var-som-concerto-full.dts |  2 +-
 .../dts/nxp/imx/imx6ull-var-som-concerto.dts  |  2 +-
 ...z-var-dart-emmc-sd-card-6ulcustomboard.dts |  3 +-
 11 files changed, 124 insertions(+), 7 deletions(-)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart-wm8904.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wm8904.dtsi

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart-wm8904.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart-wm8904.dtsi
new file mode 100644
index 000000000000..236022f3da10
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart-wm8904.dtsi
@@ -0,0 +1,17 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ul-imx6ull-var-wm8904.dtsi"
+
+&sound_wm8904 {
+	simple-audio-card,routing =
+		"Headphone Jack", "HPOUTL",
+		"Headphone Jack", "HPOUTR",
+		"IN1L", "Line In Jack",
+		"IN1R", "Line In Jack",
+		"IN2L", "Microphone Jack",
+		"IN2R", "Microphone Jack",
+		"Microphone Jack", "MICBIAS";
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi
index e4c3ffff8176..4d9662fb3a5a 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi
@@ -37,6 +37,11 @@ touch_3v3_regulator: regulator-touch-3v3 {
 	};
 };
 
+&clks {
+	assigned-clocks = <&clks IMX6UL_CLK_PLL4_AUDIO_DIV>;
+	assigned-clock-rates = <786432000>;
+};
+
 &fec1 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_enet1>, <&pinctrl_enet1_gpio>, <&pinctrl_enet1_mdio>;
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wm8904.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wm8904.dtsi
new file mode 100644
index 000000000000..c95dbf3824af
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wm8904.dtsi
@@ -0,0 +1,68 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ul-var-som-audio.dtsi"
+
+/ {
+	sound_wm8904: sound {
+		compatible = "simple-audio-card";
+		simple-audio-card,bitclock-master = <&sound_master>;
+		simple-audio-card,format = "i2s";
+		simple-audio-card,frame-master = <&sound_master>;
+		simple-audio-card,name = "wm8904audio";
+		simple-audio-card,routing =
+			"Headphone Jack", "HPOUTL",
+			"Headphone Jack", "HPOUTR",
+			"IN1L", "Line In Jack",
+			"IN1R", "Line In Jack";
+		simple-audio-card,widgets =
+			"Microphone", "Microphone Jack",
+			"Headphone", "Headphone Jack",
+			"Line", "Line In Jack";
+		simple-audio-card,mclk-fs = <256>;
+
+		simple-audio-card,cpu {
+			sound-dai = <&sai2>;
+		};
+
+		sound_master: simple-audio-card,codec {
+			sound-dai = <&codec>;
+		};
+	};
+};
+
+&i2c2 {
+	codec: audio-codec@1a {
+		compatible = "wlf,wm8904";
+		reg = <0x1a>;
+		#sound-dai-cells = <0>;
+		clocks = <&clks IMX6UL_CLK_SAI2>;
+		clock-names = "mclk";
+		AVDD-supply = <&reg_3p3v>;
+		CPVDD-supply = <&reg_3p3v>;
+		DBVDD-supply = <&reg_3p3v>;
+		DCVDD-supply = <&reg_3p3v>;
+		MICVDD-supply = <&reg_3p3v>;
+		wlf,drc-cfg-names = "default", "peaklimiter", "tradition",
+				    "soft", "music";
+		/*
+		 * Config registers per name, respectively:
+		 * KNEE_IP = 0,   KNEE_OP = 0,     HI_COMP = 1,   LO_COMP = 1
+		 * KNEE_IP = -24, KNEE_OP = -6,    HI_COMP = 1/4, LO_COMP = 1
+		 * KNEE_IP = -42, KNEE_OP = -3,    HI_COMP = 0,   LO_COMP = 1
+		 * KNEE_IP = -45, KNEE_OP = -9,    HI_COMP = 1/8, LO_COMP = 1
+		 * KNEE_IP = -30, KNEE_OP = -10.5, HI_COMP = 1/4, LO_COMP = 1
+		 */
+		wlf,drc-cfg-regs = /bits/ 16 <0x01af 0x3248 0x0000 0x0000>,
+				   /bits/ 16 <0x04af 0x324b 0x0010 0x0408>,
+				   /bits/ 16 <0x04af 0x324b 0x0028 0x0704>,
+				   /bits/ 16 <0x04af 0x324b 0x0018 0x078c>,
+				   /bits/ 16 <0x04af 0x324b 0x0010 0x050e>;
+	};
+};
+
+&sai2 {
+	assigned-clock-rates = <0>, <11565177>;
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-emmc-sd-card-6ulcustomboard.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-emmc-sd-card-6ulcustomboard.dts
index 6c87e3ad8c94..418ec6d0a4ed 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-emmc-sd-card-6ulcustomboard.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-emmc-sd-card-6ulcustomboard.dts
@@ -8,12 +8,13 @@
 #include "imx6ul.dtsi"
 #include "imx6ul-var-dart.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
+#include "imx6ul-imx6ull-var-dart-wm8904.dtsi"
 #include "imx6ul-var-dart-6ulcustomboard.dtsi"
 #include "imx6ul-var-dart-lvds-panel.dtsi"
 #include "imx6ul-imx6ull-var-dart-6ulcustomboard-sd-card.dtsi"
 
 / {
-	model = "Variscite DART-6UL with i.MX6UL, eMMC, SD card on VAR-6ULCustomBoard";
+	model = "Variscite DART-6UL with i.MX6UL, eMMC, SD card & WM8904 support on VAR-6ULCustomBoard";
 	compatible = "variscite,dart-6ul-imx6ul-emmc-sd-card-6ulcustomboard",
 		     "variscite,dart-6ul-imx6ul",
 		     "fsl,imx6ul";
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
index 14357015dc90..48660fa34647 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
@@ -53,6 +53,16 @@ &clks {
 	assigned-clock-rates = <786432000>;
 };
 
+&i2c2 {
+	clock-frequency = <100000>;
+	pinctrl-names = "default", "gpio";
+	pinctrl-0 = <&pinctrl_i2c2>;
+	pinctrl-1 = <&pinctrl_i2c2_gpio>;
+	scl-gpios = <&gpio4 20 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+	sda-gpios = <&gpio4 19 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+	status = "okay";
+};
+
 &iomuxc {
 	pinctrl_i2c1: i2c1grp {
 		fsl,pins = <
@@ -61,6 +71,20 @@ MX6UL_PAD_CSI_MCLK__I2C1_SDA		0x4001b8b0
 		>;
 	};
 
+	pinctrl_i2c2: i2c2-grp {
+		fsl,pins = <
+			MX6UL_PAD_CSI_HSYNC__I2C2_SCL		0x4001b8b0
+			MX6UL_PAD_CSI_VSYNC__I2C2_SDA		0x4001b8b0
+		>;
+	};
+
+	pinctrl_i2c2_gpio: i2c2-gpio-grp {
+		fsl,pins = <
+			MX6UL_PAD_CSI_HSYNC__GPIO4_IO20		0x1b0b0
+			MX6UL_PAD_CSI_VSYNC__GPIO4_IO19		0x1b0b0
+		>;
+	};
+
 	pinctrl_tsc: tscgrp {
 		fsl,pins = <
 			MX6UL_PAD_GPIO1_IO01__GPIO1_IO01	0xb0
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
index c6aa4de365d7..7288122c26da 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
@@ -14,7 +14,7 @@
 #include "imx6ul-var-som-wifi.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
-#include "imx6ul-var-som-audio.dtsi"
+#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
 
 / {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
index c7b06de38859..98cd3895b20c 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
@@ -14,7 +14,7 @@
 #include "imx6ul-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-sd.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
-#include "imx6ul-var-som-audio.dtsi"
+#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
 
 / {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
index aa0a7eade4da..42ff7e589f54 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
@@ -8,12 +8,13 @@
 #include "imx6ull.dtsi"
 #include "imx6ull-var-dart.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
+#include "imx6ul-imx6ull-var-dart-wm8904.dtsi"
 #include "imx6ull-var-dart-6ulcustomboard.dtsi"
 #include "imx6ul-var-dart-lvds-panel.dtsi"
 #include "imx6ul-imx6ull-var-dart-6ulcustomboard-sd-card.dtsi"
 
 / {
-	model = "Variscite DART-6UL with i.MX6ULL, eMMC, SD card on VAR-6ULCustomBoard";
+	model = "Variscite DART-6UL with i.MX6ULL, eMMC, SD card & WM8904 support on VAR-6ULCustomBoard";
 	compatible = "variscite,dart-6ul-imx6ull-emmc-sd-card-6ulcustomboard",
 		     "variscite,dart-6ul-imx6ull",
 		     "fsl,imx6ull";
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
index 22524f1522eb..62ff3a50951f 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
@@ -14,7 +14,7 @@
 #include "imx6ul-var-som-wifi.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
-#include "imx6ul-var-som-audio.dtsi"
+#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
 
 / {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
index 04e6dd6bb329..82d4c5f1f213 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
@@ -13,7 +13,7 @@
 #include "imx6ull-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-sd.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
-#include "imx6ul-var-som-audio.dtsi"
+#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
 
 / {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts
index 3b541625d76d..58deb9e27364 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts
@@ -8,11 +8,12 @@
 #include "imx6ulz.dtsi"
 #include "imx6ulz-var-dart.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
+#include "imx6ul-imx6ull-var-dart-wm8904.dtsi"
 #include "imx6ulz-var-dart-6ulcustomboard.dtsi"
 #include "imx6ul-imx6ull-var-dart-6ulcustomboard-sd-card.dtsi"
 
 / {
-	model = "Variscite DART-6UL with i.MX6ULZ, eMMC, SD card on VAR-6ULCustomBoard";
+	model = "Variscite DART-6UL with i.MX6ULZ, eMMC, SD card & WM8904 support on VAR-6ULCustomBoard";
 	compatible = "variscite,dart-6ul-imx6ulz-emmc-sd-card-6ulcustomboard",
 		     "variscite,dart-6ul-imx6ulz",
 		     "fsl,imx6ulz",
-- 
2.47.3

