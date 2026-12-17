Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511869;
	b=2D4tPRGD9fBQwIyZkn90dwMS6aiCnN56RBCF6oQ1ck36zui3uu1EER4ltJ7eCNsdXDo6
	 BfmsXBuRfIICB2f6qjieY2EhUGqO4B2MYqMTmpTzqUhxLzZZ+y8LsMz4hwy/6ApKuZJIF
	 +VLBYXkXpgfjyu19izftLkdOtjpByw6O/DNhNmFmuJBH8tvL9jW458Ovo5RGFaJMCASSa
	 D3gSC6Wbhgjzn6nvr7yGNgGxIVHo/SGkeCMwLgedQSSs4jBENDOKzlVZR0PwHebBLFmhP
	 n+iwOj6TEH//mQvNJc9MXRUmtfaSxYHxsbqxxqX/LEZIU8K0wgMxGhGxCONH2vnPtOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bBsIRRDay6DmoBVDBu+H2vKXOkIpnQ3CKaOwoKYZXSU=;
	b=0CO/+yOm0A865yPHO0P/p07pfXLFxeIp68s+lshshuFmo079g9F+SQwb/iQu4B35m8Xu
	 TcKW9toRqPoF+wBCV9Fj/w19pWRajLyxG3kIhYN1dOBZaYG3G81nmyYdhTri3lUjiCRff
	 aLAHyWpXqBgCV/tchXctLBA2RYuhbNg8SzTmzxa/IjmkrLhmF3vbBwASwmZwgxQl0Q42F
	 rPjBLgt2hfwOHuMxN2L+9KvdX3xOzsPRzG2m0YUNcjX781zxYuTwwsLDbYckW3e57m/0b
	 Jf/dxMWHqqw1vsO4YzNOSSwlppo8/5a5/CnJc6S0RCGYSCyUbQHGeRV7CzmloRqR/5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oaTaT9Ob;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0275D606A338
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 12:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0275D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oaTaT9Ob
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-492690dd5daso514401f8f.1
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 04:51:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511867; x=1798116667; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bBsIRRDay6DmoBVDBu+H2vKXOkIpnQ3CKaOwoKYZXSU=;
        b=oaTaT9Obr0rVvZQMnTHvC7oh8KBt2K+7A4+g6ey35O2Sd7FBE1RmlhOf71rwx80j8S
         b0SDMeV/MOhUWhQhi3H/kpwvBDhXSxT+Z+pgy15wexkH+b9EyF5BtQlct151c8Yt0XMs
         DhToMR4T3pDetckmVW6OZiaSfscfY1I2+lwVzg1/ZLL5oebXLwVU5MWcrZducQ7y5wA7
         Os1t8LBIU9POyzVz8I06T4M7kiKz69mGlf88exxgeLZJMiRmOGcTqKaDMYBAGQucT0H/
         q/otbaE2uXQUlAj9queM1AYi+lTnj+QTPRSU+oBWuNb+spWoJi0Qe8XauWjuXm/eZC8A
         xXcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511867; x=1798116667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bBsIRRDay6DmoBVDBu+H2vKXOkIpnQ3CKaOwoKYZXSU=;
        b=VY/hNbL2PRXsvAYKriMkRYrJkw2TB+4cFpVyzNb5xIaiqg87AQuduohCPidpqrqF+E
         tyXf16/NsEdRWrLqSVWBAmzPm0D3Flik/t6/xYyhTzzI/UZZxbprAjUqx6elo5u28bxf
         GyI3ZfF3DHZnwLhMWbrk8oXAwgQjDxK4s5K0tz6m0hMCjXOt5Nw9kXI7XPbOMh7pHTco
         oWwnzBMMgQ6KmWEtH51BCIcUhRHtr9qI2Ehu0hJrNnLOp8UhQC/uDVBu+K14cHEGhF7E
         bEiO1tlFi43+vPeQPJiARafg79td/Slm6getDuXYSwo9YGbIGPFGMohPGvi7lhUKfm6u
         kZVg==
X-Forwarded-Encrypted: i=1; AL+hErEyDptCve/bCX3JkHgr90HEv8JTTo+sM4icB6MilhM8ujo+FY0xZanEk0eNvC2iw46svvg=@lists.linux.dev
X-Gm-Message-State: AB4q+uEmK9HM07tIuEyCu3t8W8zwfwPSEnDjG53ekd1ETitz7YijbAub
	F02q2+/jFflmacqoz7COtYkeNdT0n263k16GIiu8o+jTVDfPtjlLxyh2
X-Gm-Gg: AZFdTZfn4uCVVpbiztBqTI8d6JoF5Dy9yNXP9kgX2mq3luHZ7hVX4itGiBqY47k4dkI
	z6uFZiXW/HD5dyIhcvRZfxb8CWu/cIH/lQUCIge62vf93EUE4TalJQ3grZZqvc6GGrVA3YTNRO8
	LglURJJC2lkvDyWxlOegLX2UGNrWpdHV7m24dUrsS5IE4uFlS0jiNqyW35hyS5Fx9RVBP2LMYl+
	xbMPPtc6a5Vwfo9Be5BEXRvNtqGIAtRK9tPnGPJEenOByNHuS+nCLH2Bk99nDrxVvO92yZnediw
	zQOyy7K+Wf6bkventXhBjNInNpRR9NEeKWaBzHfxiIQEwusg0HvAf7/Q/Ybj1qZC30Dy46R+Ltu
	y3qgHVcHC04F4Km4xF6/YIARHnnzXTN8ybdDt947176xHlMBEXeYjPnaVHFzOOJFnGb08i6CRva
	inagi1BgVuX6zAwrz4Oe/NiKkuOaawD9x4dqXaMaAX9adwmZauoLHFE2OM6Y1x/d9eW02al17pH
	5hmePvb2tkh8PEkrdCWKZavPn/K4XrdE+KaAuiVIHpDzsbRSu+M6WG7Li6xwCTAQF+ZLVZL/I2Z
	8jBu+1bqVGCt/0A+GYSSszH+zl0HV7TiDfvok9sI3MMPdTcF0sbXQFLDtufcBI+J1DEVdL2lcow
	yW+O44Ifj2IEEuZf02te8l9DFklvqLubxTIXEbg/I1g0/6ZuQI9KpXuLAxIjDN5lTTSPGCmr6SD
	5BQfz0xEqlkYs=
X-Received: by 2002:a05:6000:240e:b0:48e:60ed:b012 with SMTP id ffacd0b85a97d-4ec1fb49425mr3358004f8f.57.1797511867223;
        Thu, 17 Dec 2026 04:51:07 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:06 -0800 (PST)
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
Subject: [PATCH v7 09/19] ARM: dts: imx6ull: Add DART-6UL on VAR-6ULCustomBoard
Date: Thu, 17 Dec 2026 13:50:05 +0100
Message-ID: <54269fe4e4daee1cae1de6471e2b727bd4d92570.1797508448.git.stefano.r@variscite.com>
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

Use the i.MX6ULL SNVS controller for the Ethernet PHY reset and
RTC interrupt on the DART-6UL with eMMC and microSD.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Limit this patch to the basic i.MX6ULL DART-6UL board. Handle the
   VAR-SOM-6UL pin muxing fix separately.

v5->v6:
 - Split out the i.MX6ULL module and carrier changes. Include the DART
   board with eMMC, microSD and WM8904 and its Makefile entry here so
   the ULL wrappers have a user in the same patch.

 arch/arm/boot/dts/nxp/imx/Makefile            |  1 +
 .../imx/imx6ull-var-dart-6ulcustomboard.dtsi  | 18 ++++++++++++++++++
 ...l-var-dart-emmc-sd-card-6ulcustomboard.dts | 19 +++++++++++++++++++
 .../boot/dts/nxp/imx/imx6ull-var-dart.dtsi    | 19 +++++++++++++++++++
 4 files changed, 57 insertions(+)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-6ulcustomboard.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi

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
index 000000000000..58019e185887
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
@@ -0,0 +1,19 @@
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
+#include "imx6ull-var-dart-6ulcustomboard.dtsi"
+#include "imx6ul-imx6ull-var-dart-6ulcustomboard-sd-card.dtsi"
+
+/ {
+	model = "Variscite DART-6UL with i.MX6ULL, eMMC, SD card on VAR-6ULCustomBoard";
+	compatible = "variscite,dart-6ul-imx6ull-emmc-sd-card-6ulcustomboard",
+		     "variscite,dart-6ul-imx6ull",
+		     "fsl,imx6ull";
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
new file mode 100644
index 000000000000..369d5d452913
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
@@ -0,0 +1,19 @@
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
+&iomuxc_snvs {
+	pinctrl_enet1_gpio: enet1-gpio-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER0__GPIO5_IO00	0x1b0b0
+		>;
+	};
+};
-- 
2.47.3

