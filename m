Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667982;
	b=QmzRzC6yNPY7MFlIb4lUGfevnfZQOZdWI7/l9HP2N+I5ykM+t9NnH3cnKTX1ofwHO3tL
	 J6fS2q9PSrvnMtutxT4MQLXVXuTcnskciIyqPUWw91WBUUK++i09yR5fiCw1JGqzQ+VX4
	 Wlxzy6m3To365d23oJ9fe8oLD4A7MANnP8lpwSJe4qQ+zZWxtbmcJV7X3QLFqrfE5ursI
	 Z9AQCE28kMOyabMAFBfzu2ZG/Yh8YSCagoWrEnnnVSakeIenQlOT3831GHmx6F66+iosd
	 q00ruKxt9XrTAZUVSwraIjmEGxV/Kr48sE/uHzKMYhUyzrci+krEF5aSenXhDJ1e5eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kycbcCgvCfW6mJnaHnZ7eVE2wKz+sbhj16aofjN3Z2c=;
	b=By0HsGzfRdOVCi87NtaNv2YcskRu6b8gEllS4pMQ/aZPxoSiGV1lRwclAgwl6ouWgrlj
	 QbdRxnd1P5o9MzvJ8WHX4tYhVqwrmoFU1z0ORryxqYlHqyVVT9fPCufdDxYm6CSsEDr8l
	 CmLFUchY8boJgzK41EFoSun9X0UyUREowB8R+41xbCRW7v6eJbqVVmVXedZTfGdK3cLtz
	 14w4gHKRdD7lxV1p+ARpfWmMDizAzcfMm9S8dMfrBkQXJy28QLE4Jr0gAdt0f3I7QERM8
	 Z0ZwKzTz1eD9OjEydW+4PbX+BL86VGypD5nQ97P0yxdrbbtO0Xvf4k+DLN8oo8tDivg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RKaDJj+y;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F59260A381F
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 18:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F59260A381F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RKaDJj+y
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso3047899f8f.3
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 10:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667977; x=1797272777; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kycbcCgvCfW6mJnaHnZ7eVE2wKz+sbhj16aofjN3Z2c=;
        b=RKaDJj+y5mG8+ziah9LrJsEivP7ygNpZ7mTedUlK4O74q9cufVO6Y6UssM9g8PyyRR
         sVzhZsixgI6SkideybIeAEqNHIDAN53g4DKWC7gr9HGESBaMNg4K//e2sb4jyZjnPVxX
         BWL6iGmtfzU4rPdNB0zgxH93a+qLd3nFuQUPpaAAhgivBubtvamaQ2MqVsSGHHoB4EZE
         xS1yZ2LUeol2A2b8Qu5vCxHYoGR9bKljOHLvX7PaUtvTCRB/NsiRH9z9cZbcBqQ5irVK
         Kwdj+hJJTXMbJlZfIT2aXv//Yq8xDm3kzSiFYile0TysabdR6ByddndJWQhOhguXD650
         U45w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667977; x=1797272777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kycbcCgvCfW6mJnaHnZ7eVE2wKz+sbhj16aofjN3Z2c=;
        b=s9SIImdkzYd0nuvj7S8dEP3gIIyuCoAlC27fCiSnMd74sT8ai3ChFZ/06F32G+lcJt
         OgSMThYohaBAr/0e/TbPUfh+zRgDymjKa5nSrQpk/zPe6qzTuBrwMuBmH9Z+9CpCE1/o
         VlIZD4f9BRpCzkUqvU6mNYW+K1p5mJK/stXHt4TRsNepprWkC6UU11DVk8c5gdmnLiCh
         ImG6TkcSO8XLnhnOoa8tzltDz27MOkTtCBlHOODBhJ1ZbJRxnMbBUSKBU5KscAAw5EQ4
         gCnb4GbVgLyeC2L1nQgo7eL56uMKDiElAkYCH0tGk/DFuhVzh567x3OtDmq6G+U5crLX
         ewKA==
X-Forwarded-Encrypted: i=1; AL+hErEerQrbCZQbS83ZEeDUJYYsODMUfX3IPeEWewm0FfweakNakmZZzyqzEW8pRFOCiYPKBqM=@lists.linux.dev
X-Gm-Message-State: AB4q+uE18B4t519kbVEVxyY1iC9is1R5vAbKG5ZWA6iAuBh8qSmvTJb0
	8bmPdBQxQRoN6fPx7FyfUiVvXCCfwTnPMEPQdiBCHm52EtMYSPww9T2T
X-Gm-Gg: AZFdTZd2BJysKhU6bVcW7Fy4RCHTk3NreORut6GjOh3jNWJjjR9eUMTSTHtKIJDJO8u
	Xnx+fELVv751nNo2qEM+jnkUa3NyRWjWr3XjAjgYtgi6aEUyIjzfcQtsJuc10DG4TsRhlMe4BJm
	oauigHQ6nTdxfTM6QxPM/gk7fUzns+LR/agp1iLD3ab8UewCakMbrxmSpv5xrFaCnCquNyJSyiE
	BSezGI72XHAX7hdEVVNKhWOxhIEyUtTbsz+KwiUL+2OwmmI18VbuDF0eN+uVHEK7cdOSA2UMvAl
	Hh2DmE2WNqiHWIwu2Cn7HV00qicuYrSDXIHtSnXoQVUIagfQipe8L2eE6gORH7D857Iy59cOUQK
	zxsKQB7TmlFOW2xwzYNw/5/l+lo34MznQ1RjS0VoIsDX+ADpaYct/wSoED4L+i2oD7+GBXB4M/4
	qJ6YzYvyzgwrDE9A3DwgnH9RINlv6fcBEynbpT/gGKuBZ9OUAZsUJmQt2f+FM4mNW22+lhz6rrG
	TQkEOvN5xbLPCBuFhQJrIdLaGsGbuk6NgmRc0aknv2VmPQKMSoIs7DYY8jA8U91lE52aSEWG3Qa
	31yKT51rmtpiNQYyfjgflhalkV5cfVyLpp2phE41mhe9IV9CH8m7ebOAqa2J9ADVKuRrlkc6dvU
	IPCruAXugPiinQ05iAS+8FCPdGIKIn4oJxxGEO4jwgEUNP6ZTu9GyHRI=
X-Received: by 2002:a5d:6f13:0:b0:490:a3e7:8af3 with SMTP id ffacd0b85a97d-4d1ea1d5fc3mr21099675f8f.35.1796667976534;
        Mon, 07 Dec 2026 10:26:16 -0800 (PST)
Received: from Lord-Beerus.station ([93.146.104.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm26068527f8f.43.2026.12.07.10.26.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:26:16 -0800 (PST)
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
Subject: [PATCH v6 10/13] ARM: dts: imx6ul: Share Variscite PHY clock and update PHY options
Date: Mon,  7 Dec 2026 19:25:53 +0100
Message-ID: <2ccb130e2c5d02760b46afbccd643508276ae401.1796660600.git.stefano.r@variscite.com>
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

Move rmii_ref_clk from the ENET2 file to the VAR-SOM-6UL common
file. Symphony needs the same clock but must not include the
Concerto FEC2/MDIO configuration to obtain it.

Encode the Micrel RMII clock selection as <1> to match the updated
binding.

The existing Concerto descriptions hold PHY reset for 100 ms but
do not specify a delay after releasing it. Use the reset timing
validated by Variscite: assert reset for 10 ms and wait 100 ms
after deassertion before accessing the PHY. Apply this timing
through the shared Ethernet files to both the existing Concerto
boards and the new variants.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v5->v6:
 - 

v4->v5:
 - Replace the broad Concerto conversion patch with a focused Ethernet
   update. Move the audio, storage and carrier consumer updates into
   patches 7-9 alongside the corresponding shared-file changes.
 - Retain the existing ENET1 and ENET2 option files and move the PHY
   reference clock into the module common file for Symphony to reuse.
 - Encode the Micrel clock-selection property as <1> and apply the
   validated 10 ms assert / 100 ms post-deassert timing through the
   shared Ethernet files, including the existing Concerto boards.

v2->v3:
 - Use the shared storage and wireless option DTSI files.

v1->v2:
 - Use the shared WM8904 codec DTSI in the existing Concerto boards.

 .../dts/nxp/imx/imx6ul-var-som-common.dtsi    |  8 ++++++++
 .../dts/nxp/imx/imx6ul-var-som-enet1.dtsi     |  6 ++++--
 .../dts/nxp/imx/imx6ul-var-som-enet2.dtsi     | 19 ++++++-------------
 3 files changed, 18 insertions(+), 15 deletions(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
index d2a9877344ce..ef838ae07297 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
@@ -20,6 +20,14 @@ memory@80000000 {
 		reg = <0x80000000 0x20000000>;
 	};
 
+	/* ref_clk for micrel ethernet phy */
+	rmii_ref_clk: rmii-ref-clk {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <25000000>;
+		clock-output-names = "rmii-ref";
+	};
+
 	reg_3p3v: regulator-3p3v {
 		compatible = "regulator-fixed";
 		regulator-name = "3P3V";
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
index 6b1e34347bec..ace6d9f35b87 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
@@ -5,6 +5,7 @@
  *
  * Copyright 2019-2024 Variscite Ltd.
  * Copyright 2026 Dimonoff
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 &fec1 {
@@ -37,8 +38,9 @@ ethphy0: ethernet-phy@1 {
 		clocks = <&rmii_ref_clk>;
 		clock-names = "rmii-ref";
 		reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
-		reset-assert-us = <100000>;
+		reset-assert-us = <10000>;
+		reset-deassert-us = <100000>;
 		micrel,led-mode = <1>;
-		micrel,rmii-reference-clock-select-25-mhz;
+		micrel,rmii-reference-clock-select-25-mhz = <1>;
 	};
 };
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
index f0ed71798617..a207a720bd30 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
@@ -7,15 +7,6 @@
  * Copyright (C) 2026 Variscite Ltd.
  */
 
-/ {
-	rmii_ref_clk: rmii-ref-clk {
-		compatible = "fixed-clock";
-		#clock-cells = <0>;
-		clock-frequency = <25000000>;
-		clock-output-names = "rmii-ref";
-	};
-};
-
 &fec2 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_enet2>, <&pinctrl_enet2_gpio>, <&pinctrl_enet2_mdio>;
@@ -33,9 +24,10 @@ ethphy0: ethernet-phy@1 {
 			clocks = <&rmii_ref_clk>;
 			clock-names = "rmii-ref";
 			reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
-			reset-assert-us = <100000>;
+			reset-assert-us = <10000>;
+			reset-deassert-us = <100000>;
 			micrel,led-mode = <1>;
-			micrel,rmii-reference-clock-select-25-mhz;
+			micrel,rmii-reference-clock-select-25-mhz = <1>;
 		};
 
 		ethphy1: ethernet-phy@3 {
@@ -44,9 +36,10 @@ ethphy1: ethernet-phy@3 {
 			clocks = <&rmii_ref_clk>;
 			clock-names = "rmii-ref";
 			reset-gpios = <&gpio5 5 GPIO_ACTIVE_LOW>;
-			reset-assert-us = <100000>;
+			reset-assert-us = <10000>;
+			reset-deassert-us = <100000>;
 			micrel,led-mode = <0>;
-			micrel,rmii-reference-clock-select-25-mhz;
+			micrel,rmii-reference-clock-select-25-mhz = <1>;
 		};
 	};
 };
-- 
2.47.3

