Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.19.12.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716459;
	b=MH9yfmAzw7onuKFvO+4Qn4Fcj/3Lwxa8JyStqozZ8Z1lJ0ne7JZjgk/nhpo8rvca7Jhd
	 GOXlI/xiI4iWr6fd+PPsS8ZjTBAGkbZCmyE8vpSFdGpCv+Ch16wAW/H0BAUSU60rpqtmK
	 qn639uhGJP9OZVpZaJvj7ZkJvSuo6QI6gDV+Pl2x9dJhLYZavnfL7eXFCchMlLxoIPHj6
	 rBe4NcTf/evNxVsmFCsCec/VZYY8EN2wbjlu1pZ7nUMVm6FuMS64MCqLCHshXW0Sv5kdr
	 FvjN0u/EcYVrftt0Bbw9+l7n8cEvCflM1xCr2BsRXyuGyZzumutRej613npxuaOM85w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716459;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=PIs877i+70rxvurjERKbtISD9EUqH09hk/Kb26rqxDk=;
	b=bVVmWX6r2nrVu3dPdkGnmsgp6z3rqiV3fMtK+QJny9uECS/UJd3JDJD47TzWxk3g9J96
	 VDpx3xJuuqrGOeKVLff60Kw/reTjHlQM2VMRjImwVhvWY2NMFyX0HSugp/3+VSjTeUIuk
	 Yw4cAATA2PZ/MvZYQDP8U5rLBXvYdm+F4q+82JVxviTegD4l1/ADsQg2a8d2e1REInuts
	 PGuf3wpRVB8TF8k1uBUSHoc/GcopBP7suWFywbg+UqLtS08a+tm/SQFKTgq2yOTD/T2CR
	 CIhdQghuhwn1u9jR5hfYU5ujixZ+PaBjvL/y6iyVCCca7cgJygI8DoaX1E/cbz2ep1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=norik.com;
	spf=pass smtp.mailfrom=norik.com;
	dkim=pass header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=QZIBrKOP;
	arc=none smtp.remote-ip=46.19.12.180
Received: from cp2.siel.si (cp2.siel.si [46.19.12.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0C9606A32D
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 07:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E0C9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=norik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=norik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=QZIBrKOP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com;
	s=default; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=PIs877i+70rxvurjERKbtISD9EUqH09hk/Kb26rqxDk=; b=QZIBrKOPIDYni6a3C7nAZ7piby
	kNbN5LlOeaAU6YyewGpvYGzLGf1+Sxwyv7uwOqViLpvoOCaCO+VDcYEOjIQnlqipbZG15Xo+EMKZQ
	QnbmOljkLymVsmGph5FbcFjKGFVP2JwNR28yD+PS6P1RpJFv12tMY7BuU18Mpa/Rw3nlnUjD7O6uv
	ISnplpKXXGOa1wUPd3ceZecS4FIdNKGSAjG0whqcIV8NU+YhpHDiW3xhoQNgzWHvKT9qwWtlqwVnp
	VM6Z8tLnnReI0M18OVjZbgc78ZIZYS4yrOnVsbtkl/B16oiBWsENnJcb5NhZr01I95e0bLmGotDWj
	DFe1AaqQ==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:37664 helo=and-HP-Z4..)
	by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <andrej.picej@norik.com>)
	id 1xaq1X-0000000GtRY-2n5Z;
	Tue, 08 Dec 2026 08:54:05 +0100
From: Andrej Picej <andrej.picej@norik.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	kernel@pengutronix.de,
	Fabio Estevam <festevam@gmail.com>,
	Nathan Morrisson <nmorrisson@phytec.com>,
	Yannic Moog <y.moog@phytec.de>,
	Yashwanth Varakala <y.varakala@phytec.de>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	upstream@lists.phytec.de,
	Andrej Picej <andrej.picej@norik.com>
Subject: [PATCH 2/3] arm64: dts: imx8mp: phytec: Set VIDEO_PLL1 for PH128800T006 panel
Date: Tue,  8 Dec 2026 08:53:40 +0100
Message-Id: <20261208075341.1718159-3-andrej.picej@norik.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208075341.1718159-1-andrej.picej@norik.com>
References: <20261208075341.1718159-1-andrej.picej@norik.com>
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - cp2.siel.si
X-AntiAbuse: Original Domain - lists.linux.dev
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - norik.com
X-Get-Message-Sender-Via: cp2.siel.si: authenticated_id: andrej.picej@norik.com
X-Authenticated-Sender: cp2.siel.si: andrej.picej@norik.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 

The PH128800T006-ZHC01 overlays of the phyBOARD-Pollux and the Libra
RDK FPSC set IMX8MP_VIDEO_PLL1 to 465.5 MHz, which is 7 times the
66.5 MHz pixel clock of the previous panel-simple mode. The LDB clock and
the LCDIF pixel clock are both derived from VIDEO_PLL1, and the LDB
clock must be 7 times the pixel clock.

With the datasheet timing of 72.4 MHz, the LCDIF pixel clock can not be
divided from 465.5 MHz, so VIDEO_PLL1 is set to 72.4 MHz instead. The
LDB then runs at 72.4 MHz instead of 506.8 MHz, fsl-ldb warns that the
LDB clock does not match the requested LVDS clock, and the panel shows
flickering vertical bars.

Set VIDEO_PLL1 to 72.4 * 7 = 506.8 MHz and update the comments
accordingly.

Signed-off-by: Andrej Picej <andrej.picej@norik.com>
---
 .../imx8mp-libra-rdk-fpsc-lvds-ph128800t006-zhc01.dtso    | 8 ++++----
 .../imx8mp-phyboard-pollux-peb-av-10-ph128800t006.dtso    | 8 ++++----
 .../freescale/imx8mp-phyboard-pollux-ph128800t006.dtso    | 6 +++---
 3 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp-libra-rdk-fpsc-lvds-ph128800t006-zhc01.dtso b/arch/arm64/boot/dts/freescale/imx8mp-libra-rdk-fpsc-lvds-ph128800t006-zhc01.dtso
index 418c8536e791..ef1b2b855f4c 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-libra-rdk-fpsc-lvds-ph128800t006-zhc01.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-libra-rdk-fpsc-lvds-ph128800t006-zhc01.dtso
@@ -26,11 +26,11 @@ &lvds_bridge {
 	assigned-clocks = <&clk IMX8MP_CLK_MEDIA_LDB>, <&clk IMX8MP_VIDEO_PLL1>;
 	assigned-clock-parents = <&clk IMX8MP_VIDEO_PLL1_OUT>;
 	/*
-	 * The LVDS panel uses 66.5 MHz pixel clock, set IMX8MP_VIDEO_PLL1 to
-	 * 66.5 * 7 = 465.5 MHz so the LDB serializer and LCDIFv3 scanout
-	 * engine can reach accurate pixel clock of exactly 66.5 MHz.
+	 * The LVDS panel uses 72.4 MHz pixel clock, set IMX8MP_VIDEO_PLL1 to
+	 * 72.4 * 7 = 506.8 MHz so the LDB serializer and LCDIFv3 scanout
+	 * engine can reach accurate pixel clock of exactly 72.4 MHz.
 	 */
-	assigned-clock-rates = <0>, <465500000>;
+	assigned-clock-rates = <0>, <506800000>;
 	status = "okay";
 };
 
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-phyboard-pollux-peb-av-10-ph128800t006.dtso b/arch/arm64/boot/dts/freescale/imx8mp-phyboard-pollux-peb-av-10-ph128800t006.dtso
index 559286f384be..cd0181fcb36d 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-phyboard-pollux-peb-av-10-ph128800t006.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-phyboard-pollux-peb-av-10-ph128800t006.dtso
@@ -27,11 +27,11 @@ &lvds_bridge {
 	assigned-clocks = <&clk IMX8MP_CLK_MEDIA_LDB>, <&clk IMX8MP_VIDEO_PLL1>;
 	assigned-clock-parents = <&clk IMX8MP_VIDEO_PLL1_OUT>;
 	/*
-	 * The LVDS panel uses 66.5 MHz pixel clock, set IMX8MP_VIDEO_PLL1 to
-	 * 66.5 * 7 = 465.5 MHz so the LDB serializer and LCDIFv3 scanout
-	 * engine can reach accurate pixel clock of exactly 66.5 MHz.
+	 * The LVDS panel uses 72.4 MHz pixel clock, set IMX8MP_VIDEO_PLL1 to
+	 * 72.4 * 7 = 506.8 MHz so the LDB serializer and LCDIFv3 scanout
+	 * engine can reach accurate pixel clock of exactly 72.4 MHz.
 	 */
-	assigned-clock-rates = <0>, <465500000>;
+	assigned-clock-rates = <0>, <506800000>;
 	status = "okay";
 };
 
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-phyboard-pollux-ph128800t006.dtso b/arch/arm64/boot/dts/freescale/imx8mp-phyboard-pollux-ph128800t006.dtso
index a39f83bf8204..9c15661081cd 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-phyboard-pollux-ph128800t006.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-phyboard-pollux-ph128800t006.dtso
@@ -27,10 +27,10 @@ &lvds_bridge {
 	assigned-clock-parents = <&clk IMX8MP_VIDEO_PLL1_OUT>;
 	/*
 	 * The LVDS panel uses 72.4 MHz pixel clock, set IMX8MP_VIDEO_PLL1 to
-	 * 66.5 * 7 = 465.5 MHz so the LDB serializer and LCDIFv3 scanout
-	 * engine can reach accurate pixel clock of exactly 66.5 MHz.
+	 * 72.4 * 7 = 506.8 MHz so the LDB serializer and LCDIFv3 scanout
+	 * engine can reach accurate pixel clock of exactly 72.4 MHz.
 	 */
-	assigned-clock-rates = <0>, <465500000>;
+	assigned-clock-rates = <0>, <506800000>;
 	status = "okay";
 };
 
-- 
2.34.1

