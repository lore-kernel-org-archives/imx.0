Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511871;
	b=uO2D0FBlSnFIjA2sCR6gXOimeHIQGIPNIUgz6b8Sm+szB7fsdnAy/9uQ3KSePbgOwJo3
	 czb/BLywajX0F0125AFuyNJcEC8QIpQtSU2BZfkxKSbF6OT27hT9JsCqmQs9KsABG3sfu
	 SLhnrNPk5lisVcQ/NPH6CvEps94+WrvzESvs6ULR3PmNvnE1tcwlLrh0cL/HAevtVOsAV
	 JHApuhyca1Gs2QzK6Es4O/G8Wx3jWp6PZ/iYKaeZU+ypTnuB6xduqzVjhmzELDP+oGUi0
	 kxg/Q61nEpPOt7BFoNhETSuHq9qLhj0gTndiWwZ5d+bRs7VKPJWZ/xHvSmhWGNY8i6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EG6nvQMclp8XoudPH7iABH1oq+1AWmOFK4ng0JaDUoQ=;
	b=CV9DnvcDTFRAAzD+1c23KN25b1vU6Uyt5Oy7gSUBYxTOqPPYwqKdaOAzkvZX5psaKFXL
	 x1jsiEywLTfx2z/W6Qhm0xjbCQdVRvES7o8rc9FsEuyfnnn2mIRMryRubPpW233G/grRR
	 yB7whOi0uqdgMVk0UGw0dRurUv9CU1ATftvQ7ClDMBdWONGkR38gfpUMZls8/QKAl2bpf
	 djsKHbn+tvmhFc5adqzoAh7uindwZywfgL4X/Uti0umqXvJv6KpesEcJkmSClAoZ1LBXV
	 UAReR5LvumWLIumBI3O41g7QqrzLBEzxdY/CSU7UZ3BDN3fkEZ7JpkyJXqabJMTnusQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XG7SDY9r;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88279606A323
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 12:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88279606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XG7SDY9r
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd999df950so5791465e9.3
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 04:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511869; x=1798116669; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EG6nvQMclp8XoudPH7iABH1oq+1AWmOFK4ng0JaDUoQ=;
        b=XG7SDY9rbz3vhOU86BInk2wyIwDA5+iDNYJwxR+Jl1l9lXi441lTpuJbLodMvOje5R
         Eom00xqfGkjNn1I+BJm8dTc3cSWvEqMdWvLU94yDhg6RRa3JedthFje12oSsGFRIq+Ts
         iMY6OhP4v8gTWEngsQZcI2mRUjidBvs56lecMZgDKaYFact5tp7NZLZXVz2FNfLtSuMf
         2zlIbww1t4bSc2eE61KYsxiOB6jhodgR/VR2SoUKdJXafEkqOaH+COpinaL8CtUAHvsl
         cw4iSExIeKUMZmWuufPV7jGCaPU1O9txpA02cH/SWl+N4dx+bY5Q7nEsvViYZR1KLXNz
         3drA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511869; x=1798116669;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EG6nvQMclp8XoudPH7iABH1oq+1AWmOFK4ng0JaDUoQ=;
        b=UvlX/k/v+c6VMzekr0cZ8xUJsyVu6Fb+77doVSMckPa1hBKUFa+WvoqT/mCpsKScCJ
         eJaUXrWOFEgJ9/Efw0GYNI6u4K1rUKOpSXI/Y8GbSv16FJIZ+3ZqcIVC2sSys/8gXn6b
         H/J9k5m5bjUISSlcqaoaL9tTQo0xgT3qXnwNGcojkJHJXf4y/yltuLguNbD+6QCLbGlC
         0q+7JHzPiA4ygfxNY3q1iJFNkyZrc3ocw2Gb88vzSdJgS1W/XmwRk6z3XaDK0lwxPZ3G
         cxU1uuaQIEMQbCEgP/G4CQNgNg/MZyM7mVWsLRr7YDjSJE96hbROVsQfevANLkBk00Hs
         zMJg==
X-Forwarded-Encrypted: i=1; AL+hErHqSC7rzDBXFWEWl8vattcUoFtykMhPghuwDbTmm0p/MUnauJaty2/0SJ0Mdna7JZhwg+Y=@lists.linux.dev
X-Gm-Message-State: AB4q+uEmEW4k4ZaQoDHq5j9+KiNLzMpvcp0zz+jfj1qDmJn23GwmE0dV
	ZAEwLqGSK1MWyxmM3F+QKckrDLTWClJUVPXzSgV6NmCOObB67Ld+7AnB
X-Gm-Gg: AZFdTZe0NdqETdmRhjiow1nF8oh18gPJSJdWlW13Wn/PSsv0JOCdvLiarU4JFLqq3mB
	5MWoObaQz/LxR/lTvLYVYie1RNl2wlfgH+N0YqDY1EgMyUcDAZKwMCaLvPMaPkKXnSY90dMRr0u
	1vvCwW9WYSKf8ARkDV03ODlewkQpgzjIjBnjyz2RScwgrpBucUbTcRD0nn62hs+PEjIxAAkEW6a
	5c5eP9oj6e0M/aj9ZSJZun0nfyzMJC77DXFyfBgLYAQxLobJeq9fHoQZjINQloWUO5OTS1Ct2Wq
	8WkXqJ3X7qpuluid5qEWomfLjSIuu5mAXhDatWitD9+1Q5vmJOEEqtKVBseEbt4Fjfr6A8snKtr
	MnFiv8O+wkf42EZ8ASnTybnoONA4nDDJKj3kIgP2RxHLQUxKnvAFhIsqXumA6w/iiXns1Ysjn/O
	ItM8dy0ePeE3/OcrgoxNdD0UVg5JpYJXTeetyLXO2DnKOWBrAeootYmYhEJTSaDeyCdAG8fDT8X
	PjaqBUv/Ve0IGz8hh2/E2y3lXihNije+GFuPjS33xlZg5UK4UjlfwEHPt5C/nce3Qg5li5Zkzok
	2/TAnhZLQ6nmHsRfCe1ks8eLem+Zz3IGFcrxEN9hwNPgq79RqPrREaiJVw4jgc3u/xPqbFns1QN
	U6WPlH8KAaGtaF7Db3O+GQCo1wxDuDWDDaDUfwTUjSrMoEdPrIsHaeJynGM477j6dV0a59rMDgP
	HeJsGHhPxLN7k=
X-Received: by 2002:a05:600c:e544:b0:4bc:13e7:f9f with SMTP id 5b1f17b1804b1-4bd9e0cc965mr26757545e9.23.1797511868832;
        Thu, 17 Dec 2026 04:51:08 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:08 -0800 (PST)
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
Subject: [PATCH v7 10/19] ARM: dts: imx6ulz: Add DART-6UL on VAR-6ULCustomBoard
Date: Thu, 17 Dec 2026 13:50:06 +0100
Message-ID: <004b0068cb49db65d344597d34c78e63822c2892.1797508448.git.stefano.r@variscite.com>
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

Reuse the i.MX6ULL carrier wiring for the DART-6UL with eMMC and
microSD. Disable the peripherals absent from the i.MX6ULZ.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Keep the basic DART-6UL board here. Add the VAR-SOM-6UL files with
   the Concerto and Symphony boards.

v5->v6:
 - Split out the i.MX6ULZ module and carrier changes. Include the DART
   board with eMMC, microSD and WM8904 and its Makefile entry here so
   the ULZ wrappers have a user in the same patch.

 arch/arm/boot/dts/nxp/imx/Makefile            |  3 +-
 .../imx/imx6ulz-var-dart-6ulcustomboard.dtsi  | 18 +++++++++++
 ...z-var-dart-emmc-sd-card-6ulcustomboard.dts | 20 ++++++++++++
 .../boot/dts/nxp/imx/imx6ulz-var-dart.dtsi    | 31 +++++++++++++++++++
 4 files changed, 71 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-6ulcustomboard.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi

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
index 000000000000..3b541625d76d
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts
@@ -0,0 +1,20 @@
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
+#include "imx6ulz-var-dart-6ulcustomboard.dtsi"
+#include "imx6ul-imx6ull-var-dart-6ulcustomboard-sd-card.dtsi"
+
+/ {
+	model = "Variscite DART-6UL with i.MX6ULZ, eMMC, SD card on VAR-6ULCustomBoard";
+	compatible = "variscite,dart-6ul-imx6ulz-emmc-sd-card-6ulcustomboard",
+		     "variscite,dart-6ul-imx6ulz",
+		     "fsl,imx6ulz",
+		     "fsl,imx6ull";
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi
new file mode 100644
index 000000000000..8b4fa4e77586
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi
@@ -0,0 +1,31 @@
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
+	pinctrl_enet1_gpio: enet1-gpio-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER0__GPIO5_IO00	0x1b0b0
+		>;
+	};
+};
-- 
2.47.3

