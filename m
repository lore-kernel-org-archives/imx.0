Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.19.12.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969353;
	b=qy7TvDOsZJyMw9pCwo7HGVjYysxG11cLhg2JeOx/LvJp5B7oF4nZjsPOcNY4iyWlji5T
	 jAtVFYc9sVFpwDToy1Qbth0nWjy65jhfO7KD6aC2rc6JL6KokQthp2uDeB/4nE1kw+s62
	 Cc1cEvrBYgX2E8tEk5zTb+mGXPg8yPb4kbdkgJq3IaqtWqmmRsRZBuTk0mZ1r63HkbmMe
	 S0DPNBN4ULGWgW1fwtsAU3DZyDBchkbqzSIQADdgF/gL3ZXCs35ryRn9mH8kJ7fHFDtx2
	 fkfUDu0DGFWTkBYhDi9H9xGcw/CbmTpFgVklOrrfh+QkK+e+5OPlvN/7+XMt9DXjaSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969353;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-Get-Message-Sender-Via:X-Authenticated-Sender:X-Source:
	 X-Source-Args:X-Source-Dir;
	bh=aR9lg0zdlytMNRoqR1jae+vu0Ubzy5fEq8GcUfOtD20=;
	b=2i6XGlhU19JH35tJ3Vu6zjb6XMnsOXRecmbDwnNIkatOvP96nzdWb2LRSPjXTrtvR4XK
	 WVyKbe3Ktpg5643gzDTTaEWf5WPVQSHeHL7LRahata0fq836CpbdHZdKNLJOFF4N0cgA6
	 Z+O9j8ARxTZ+GRI5pDh/4dBkTBhXA5R9zMh40BLA2q691ieZc/RPFotxobxqND1wxM890
	 E4e/143KcatpJ8Xd53U22HfA/MSdAwDCac/qzP85p3Qhc1CRz+edi2UDhR5Rk5EY578N7
	 3jTLb7RpZtP5bz5rBZBvDqXDxOT8H6XS8uZYYT1ULRMjBpTcs/KEOV16CUpkgchkBCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=norik.com;
	spf=pass smtp.mailfrom=norik.com;
	dkim=pass header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=FXy0eHXm;
	arc=none smtp.remote-ip=46.19.12.180
Received: from cp2.siel.si (cp2.siel.si [46.19.12.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C49BB606A31D
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 06:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C49BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=norik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=norik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=FXy0eHXm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com;
	s=default; h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:
	Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=aR9lg0zdlytMNRoqR1jae+vu0Ubzy5fEq8GcUfOtD20=; b=FXy0eHXmudZg4LsFqYM7YUatc/
	XHioCjzbaWf2N9MO+VApOvxPpAUuYwFtb/7uxrEMJhVM2uyl+W/750gR9DdaccvZJY6Py1BnXJsyC
	78yBSFnJV0ry+aXEOyeLLZI0bwHi9WjEfyBpcBF6VqUygpPVIdnV2Mrgr+aVNxiaNGC986Iv7tigi
	AnBEU5HResMEoT1g5iJJz3lj2sBr229KoiG5ukZcAWtbKq/JBuhYa23sbxbk9pc1aOA/8KTIBrSFP
	eOlXcnfrDOmkBtsQFKBCuxH0WP5qrp7yAOuMCBRTVjwGDkbRQR+exyMNpaI6Lk+8OR1tqbjZMSXkN
	ryFxa/LQ==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:38256 helo=and-HP-Z4..)
	by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <andrej.picej@norik.com>)
	id 1xbtob-00000002eih-2Z03;
	Fri, 11 Dec 2026 07:09:09 +0100
From: Andrej Picej <andrej.picej@norik.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: kernel@pengutronix.de,
	Fabio Estevam <festevam@gmail.com>,
	Teresa Remmet <t.remmet@phytec.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	upstream@lists.phytec.de,
	Andrej Picej <andrej.picej@norik.com>
Subject: [PATCH v3] arm64: dts: imx8mm-phyboard-polis-rdk: Keep WLAN powered in suspend
Date: Fri, 11 Dec 2026 07:08:57 +0100
Message-Id: <20261211060857.3998466-1-andrej.picej@norik.com>
X-Mailer: git-send-email 2.34.1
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

Without cap-power-off-card, brcmfmac keeps the WLAN card powered during
suspend and requests MMC_PM_KEEP_POWER. usdhc1 does not advertise it, so
mmc_sdio_suspend() warns and the card stops responding (-110).

Add keep-power-in-suspend to usdhc1. As the card stays powered, also keep
NVCC_SD1, the I/O supply of the usdhc1 pins and WL_REG_ON, on at 3.3 V in
suspend.

Signed-off-by: Andrej Picej <andrej.picej@norik.com>
---
Changes in v3:
- Set the NVCC_SD1 suspend voltage to 3.3 V, so that LDO1_STBY_VOLT is
  programmed and does not depend on the PMIC OTP default (Sashiko review)
- Link to v2: https://lore.kernel.org/all/20261208123514.1960035-1-andrej.picej@norik.com/

Changes in v2:
- Also keep NVCC_SD1 (reg_nvcc_sd1) on in suspend, it supplies the usdhc1
  pins and WL_REG_ON of the powered card (Sashiko review)
- Link to v1: https://lore.kernel.org/all/20261203130049.2041041-1-andrej.picej@norik.com/
---

 .../boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts   | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts b/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
index 6043e7d16306..efbe7a309616 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
+++ b/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
@@ -218,6 +218,15 @@ &pcie_phy {
 	status = "okay";
 };
 
+&reg_nvcc_sd1 {
+	regulator-state-mem {
+		/delete-property/ regulator-off-in-suspend;
+		regulator-on-in-suspend;
+		regulator-suspend-max-microvolt = <3300000>;
+		regulator-suspend-min-microvolt = <3300000>;
+	};
+};
+
 /* RTC */
 &rv3028 {
 	interrupt-parent = <&gpio1>;
@@ -304,6 +313,7 @@ &usdhc1 {
 	assigned-clocks = <&clk IMX8MM_CLK_USDHC1>;
 	assigned-clock-rates = <200000000>;
 	bus-width = <4>;
+	keep-power-in-suspend;
 	mmc-pwrseq = <&usdhc1_pwrseq>;
 	non-removable;
 	no-1-8-v;
-- 
2.34.1

