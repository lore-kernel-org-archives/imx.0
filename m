Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511874;
	b=eRrGeX/9aS3AsGnr5XHIzv6mMI4XogGTCm5MugvYOwWuUgkM3Adx0Ry7tb+YLM69YC4O
	 JNocwQmv3InoJpQ+l+XCXd06J3XNvtjJjvWkzyCqHpjhARUxJo7sL1BCU0FVSb46P7Cgn
	 rgV2o63+zwU1cm8KPfoAcewDNgh5AlVhx94wdGu6m5efKXO/R9KueRKKfJwgbMUfpXZA5
	 IxFNPkwd4CJwIRquiH7otxFGnDkLW64rZCVb7sQ506e8jUspY1Is3fB6EB5DBRvPRlC2+
	 MWcWaoX4vc0DL+Nw0uaOL4aXYBDMuwhz+hw2ENDWAJyePfNbA3wz7iheBWDbatugQLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kNyRAtKx4zKP5yJauMUF0jGwFgCu8KSb6AG9dBOHNPw=;
	b=u1yKjn3XiytNdOxLEVi68VXSKSBa/8GE5IA17JvkgDf7RRD/BDlMHLeHsuDBMcUc1F3g
	 uZRhxqV92LUqgmvBmZPZnf6OlM2epE7foN1MP9pouBgCZa/BtMJkm+yxH7t7qXbjQIdf1
	 88LGv4lUJCul8h7MGh5c3iSLvcNo7Y9FgDvaN8MCo7tc7gesx3umSDMvGpffil7F8i7aG
	 ghyX+ADYxKoAfXP8woo7CcukMugsCUFyJUW/vft6II5hnyiWX7b4C5E3zC3YO41hh1L4h
	 6SbUSV4sZN3IRgIB1qegwBRYqQl4N3CdNvesWmfQ2wUGsyyU15PDku6t55bAUNjGz9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TxK5Ukbf;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57E1606A33F
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 12:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B57E1606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TxK5Ukbf
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-491971ac844so557411f8f.2
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 04:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511872; x=1798116672; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kNyRAtKx4zKP5yJauMUF0jGwFgCu8KSb6AG9dBOHNPw=;
        b=TxK5UkbfBOveviYTncRk1xRgbC6d9ilKeorvHK+V0RUDSf2drzFAe9WP6ikRczxov6
         bcc/wX5RIIr+4ApOuCWpeBmuJrYHAxHBulloefeyVS+q68AwMhGuihhHgsFNza6XuSW3
         F7g95Fo0bHa304X4XjFR09AoR3zkALAPoQg9JQB1+CH0qq+gFR+ycif2VA4UyxMKUTUG
         B7kKfCHYO8BaqTCqHuwLSr4+eOHjER0wqPMz62hZPZ1pHXGmWREsAwmzqe24UhHnD+FZ
         bMCxScRY8xjlQxot0vr1+Tf2vpK/Hb+SIXVhwCPSrlE/78d85LTT7Z/PVWSeidtuzS1U
         bDwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511872; x=1798116672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kNyRAtKx4zKP5yJauMUF0jGwFgCu8KSb6AG9dBOHNPw=;
        b=Bhuif2mlk41W5c5Oyu2q+OVU2r2uQNYOzR8Hukbv0aXNxw9ZZ3BlpQuxDUjFnfEFKk
         5+vczsl9gqjJMmFQdpA3fG7RNXkoo62MgmdZaEgU2yiXR1Uosy0cp7dqv4An3eNRL83v
         pnW1baQZsOLRudM7m1NoYpJPavUDMLs/TVj9pVaKembOfTg0h0ZZ4n+OQq1xK5TfmjXT
         FMIAMHhPX2OQh4/CePAeYBtkIbb9L4BVHbhfNFFcrIhliKnNM/mR2B1U3466RetAjfxT
         2H4Kuwrd+/F/6+k28SRa3MEA4h+Uhm07XABhHWdGM5AQGw7mK6kZJH3zFT28oA18dGvi
         K00Q==
X-Forwarded-Encrypted: i=1; AL+hErFWR0KUOx3ahMW/p8mtniDUxKFZTlh47AHJlp8E33uMzAd80dkzPQIbIfLnykQZE2cJSYA=@lists.linux.dev
X-Gm-Message-State: AB4q+uH4FZOjQs2hKSavxfIrUTFcblh34CLBwVuj38a1+dsasSd0pQ2I
	lsdnXLqUyOF78iNglaWNCEYdsTkSGYJwbfh3T+g8HThgRUbtj8Tejibh
X-Gm-Gg: AZFdTZcrv0brEimWn1zh3Uwrcrh53ru8Aym7A5WToqfYNBmcWFxlZklaoHXQN76pqLN
	RG8stjP6fsd+koCktkm/byD7qLHl5f7rKgcVtamnffixR/xh+2HQ0ovyeUALzDM/+tLZuVUV3D2
	NAnRisnzb17xvfO4/E8nP/rF2dFqmtmP7UDfVMrpxSw4viqd72xyrb/dbHKSHN4UBEaax4GPgX3
	pTN+FnBKG+B1xcCCS3NyhLHyenCC87NfYonJalT3beq9Bdv5kQ2mM4UPpS5Rk7d4vbMUgnAhR7Y
	OxRFXisIfnIOvPuBF8a6B4X9T3A8qd3dOz8omALmdMeTbadhwhOmCtUK1r8bqx8JiuucJwlKZmE
	W+kzhSfSXM5tv4B9Jtb+IW6TWu2Yo9tYYpkILSJhpZx4MpVl3OKYgGoKjnS4Ku7+LbRk58F0MPv
	wn2WG8oMfwCa3gjsj0edX00i1xhwKvoNfUmUirJpoWoRs9UNT5U05e9P5BFNdq5mQJwwSI59E6h
	t5uwLjd4VLBt1rVxFV9TG2hFIokKzTu+K+k2VAxo3vZ9LqUGZuf4HQyym5RKfMlEE+uF3R7wNYb
	n1fzRyk6J/OLppJjj1/OrT5kF7/GgeJaDh/O5yFryVodLmQLcesTOoFdWbxrmKjwXW+tyaLBNky
	3er+xPcpPnzMFTJtRfmsYn0VonrHdQsMnWIYx0p9ibyUrtg+ZTHCc7j/2Rocpc+D1fhF6SgA+4v
	SN2saq1E0yulw=
X-Received: by 2002:a5d:6f0a:0:b0:4ec:7b4f:39c8 with SMTP id ffacd0b85a97d-4ec7b4f3b23mr1814223f8f.27.1797511872012;
        Thu, 17 Dec 2026 04:51:12 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:11 -0800 (PST)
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
Subject: [PATCH v7 12/19] ARM: dts: imx6ul: Enable ADC1 on VAR-SOM-6UL and DART-6UL
Date: Thu, 17 Dec 2026 13:50:08 +0100
Message-ID: <a2891e1a47235e25dbe7331580a5c799e8098df7.1797508448.git.stefano.r@variscite.com>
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

Connect ADC1 to the fixed 3.3 V reference on i.MX6UL and i.MX6ULL
modules so the ADC driver can report the voltage scale.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Group the ADC changes for both modules in one patch. Add the 3.3 V
   reference regulator together with its first users.

v5->v6:
 - Move the VAR-SOM-6UL reference regulator to the codec patch.

v2->v3:
 - Set the ADC reference voltage to 3.3 V on both modules.

 arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi | 8 ++++++++
 arch/arm/boot/dts/nxp/imx/imx6ul-var-dart.dtsi         | 5 +++++
 arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi   | 8 ++++++++
 arch/arm/boot/dts/nxp/imx/imx6ul-var-som.dtsi          | 6 ++++++
 arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi        | 5 +++++
 arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi         | 6 ++++++
 6 files changed, 38 insertions(+)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi
index 415154c8e19d..e4c3ffff8176 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi
@@ -27,6 +27,14 @@ reg_gpio_dvfs: regulator-gpio-dvfs {
 		states = <1300000 0x1
 			  1400000 0x0>;
 	};
+
+	touch_3v3_regulator: regulator-touch-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "touch_3v3_supply";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+	};
 };
 
 &fec1 {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart.dtsi
index 617224662492..cceec59334fd 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart.dtsi
@@ -10,6 +10,11 @@
 
 #include "imx6ul-imx6ull-var-dart.dtsi"
 
+&adc1 {
+	vref-supply = <&touch_3v3_regulator>;
+	status = "okay";
+};
+
 &iomuxc {
 	pinctrl_enet1_gpio: enet1-gpio-grp {
 		fsl,pins = <
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
index 13fec4cfe450..14357015dc90 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
@@ -38,6 +38,14 @@ reg_gpio_dvfs: reg-gpio-dvfs {
 		states = <1300000 0x1
 			  1400000 0x0>;
 	};
+
+	touch_3v3_regulator: regulator-touch-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "touch_3v3_supply";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+	};
 };
 
 &clks {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som.dtsi
index feea24c0e068..3164e05a2cd9 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som.dtsi
@@ -4,6 +4,7 @@
  *
  * Copyright 2019 Variscite Ltd.
  * Copyright 2025 Bootlin
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 /dts-v1/;
@@ -16,6 +17,11 @@ / {
 	compatible = "variscite,var-som-imx6ul", "fsl,imx6ul";
 };
 
+&adc1 {
+	vref-supply = <&touch_3v3_regulator>;
+	status = "okay";
+};
+
 &iomuxc {
 	pinctrl_brcm_bt: brcm-bt-grp {
 		fsl,pins = <
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
index 369d5d452913..f88209152931 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
@@ -10,6 +10,11 @@
 
 #include "imx6ul-imx6ull-var-dart.dtsi"
 
+&adc1 {
+	vref-supply = <&touch_3v3_regulator>;
+	status = "okay";
+};
+
 &iomuxc_snvs {
 	pinctrl_enet1_gpio: enet1-gpio-grp {
 		fsl,pins = <
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
index 7049ac0283bd..88e64afa0a61 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
@@ -4,6 +4,7 @@
  *
  * Copyright 2019-2024 Variscite Ltd.
  * Copyright 2026 Dimonoff
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 #include "imx6ull.dtsi"
@@ -14,6 +15,11 @@ / {
 	compatible = "variscite,var-som-imx6ull", "fsl,imx6ull";
 };
 
+&adc1 {
+	vref-supply = <&touch_3v3_regulator>;
+	status = "okay";
+};
+
 &iomuxc_snvs {
 	pinctrl_brcm_bt: brcm-bt-grp {
 		fsl,pins = <
-- 
2.47.3

