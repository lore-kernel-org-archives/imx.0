Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.39.254
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670374;
	b=Lp2j6jK6i28yBhOVpmP+EU5g+6dFrlErMluXKiNoGjd/Y+j+IO7UICOZye6rhW7G0U7Z
	 Yf8XQoOUnZ0sJJ6nfNr1Qv0rlsWIA7fZadugZMkPdFhaKMuxZsb9djm00gRH0rZvBKcc0
	 dlrlgAZf4hAfmNyM29mACwCCdGf1QMyHy72fq+qY4nSK+DhlSb3Tf/Dl0x+hgxH8aI3m8
	 l8/AOcGae106fOQz7FxgZErKBcGRrrrXuovlhkkb+/Q71ZmhmcFRqXyCD8Y/2qKK0dYid
	 pr7fJyOuP4MPVMzByWTAlQgBRCnnRP8paILtjOAgMFbz7TbhF/ptw/em58R6cl8/EwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670374;
	h=DMARC-Filter:DKIM-Signature:From:To:CC:Subject:Date:Message-ID:
	 X-klartext:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=b7ETxeCYzoquesgzir7LuCICwWWXx087itmjAoRukIk=;
	b=fV1gD77sxAVBviuTWRynhPSNZ0mkK+OWGk02aEdlXJR723lq6M/IwJL1YH5uqM+rVSZp
	 ovTv3WIG6Rz61YibK4PM8BJZHk69Q9QtATKpC5C2hRxCD5tbf+WZZGz6BsPoKoo6UrhRO
	 DM6E2DDhAsVR0GIVMAB5xZ0dWW1rssPIxrk51GhiaQlLPRo+6n99/Tg+5w38q+H2kprg7
	 vEUUPviNb+MshtYMiI7+rgM+fbodSHZ9lAjH+pWVOe1xzGzbcrHG7Hko41SCS3taj/VAF
	 0gFdVA7/ZhQWpKZTKVDSWJQgKFsB5t3cUJRGFRja6jJWrxnnDxqSldilxjpTKPu5dgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dh-electronics.com;
	spf=pass smtp.mailfrom=dh-electronics.com;
	dkim=pass header.d=dh-electronics.com header.i=@dh-electronics.com header.a=rsa-sha256 header.s=dhelectronicscom header.b="gJiwF/TX";
	arc=none smtp.remote-ip=188.68.39.254
Received: from mx2.securetransport.de (mx2.securetransport.de [188.68.39.254])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56709606A32D
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 19:06:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56709606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=dh-electronics.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dh-electronics.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dh-electronics.com header.i=@dh-electronics.com header.a=rsa-sha256 header.s=dhelectronicscom header.b=gJiwF/TX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dh-electronics.com;
	s=dhelectronicscom; t=1796670340;
	bh=b7ETxeCYzoquesgzir7LuCICwWWXx087itmjAoRukIk=;
	h=From:To:CC:Subject:Date:From;
	b=gJiwF/TXGbU6HEdnJJn69tx2qkqfCiviaAYDdwq2PKRxSAiPzByxM7C9nXNSaoWIm
	 PmUmvTsgcWL6oxTKh9EU1kawcacSZxQQeW7TLqHN4/3+o5bhYH32GhSWkHwghw7MZu
	 6kej6NEt+/P7mDBdAWOlNzxw+S10EUsRck9JsRwDFyikA7Mh4XYJgrvkUxSHpUFwnz
	 Zi1nKC1Q+kJdxdRvHSqZapKebYBGV+TuCwPxcLnKGJUj5LvuM4azaOEPjJ4enGoYHo
	 8lmyCp7+AV+2UEI1O0wL71gwGvI699z1HnKGfU76LExe6n9ydc8vURnDn4KKXjfXEd
	 qx3w2ud8r9oaw==
From: Christoph Niedermaier <cniedermaier@dh-electronics.com>
To: <linux-arm-kernel@lists.infradead.org>
CC: Christoph Niedermaier <cniedermaier@dh-electronics.com>, Pascal Zimmermann
	<pzimmermann@dh-electronics.com>, Conor Dooley <conor+dt@kernel.org>, "Fabio
 Estevam" <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Marek Vasut <marex@nabladev.com>, Rob
 Herring <robh@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>,
	<kernel@dh-electronics.com>, <devicetree@vger.kernel.org>,
	<imx@lists.linux.dev>
Subject: [PATCH V3] ARM: dts: imx6ull-dhcom: Change eMMC pin configuration
Date: Mon, 7 Dec 2026 20:05:01 +0100
Message-ID: <20261207190501.19211-1-cniedermaier@dh-electronics.com>
X-klartext: yes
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
Content-Type: text/plain

From: Pascal Zimmermann <pzimmermann@dh-electronics.com>

Tests have shown that, with the current pin configuration of the
eMMC (usdhc2 interface) read errors can occur with the Macronix
MX52LM04A11XVW eMMC chip. Tests conducted with all eMMC chip types
used in the DHCOM i.MX6ULL SoM showed that there were no issues
with the pin configuration currently used in the U-Boot. That is
why this configuration is being adopted in Linux as well.

Fixes: 611b6c891e40 ("ARM: dts: imx6ull-dhcom: Add DH electronics DHCOM i.MX6ULL SoM and PDK2 board")
Signed-off-by: Pascal Zimmermann <pzimmermann@dh-electronics.com>
Co-developed-by: Christoph Niedermaier <cniedermaier@dh-electronics.com>
Signed-off-by: Christoph Niedermaier <cniedermaier@dh-electronics.com>
---
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Marek Vasut <marex@nabladev.com>
Cc: Pascal Zimmermann <pzimmermann@dh-electronics.com>
Cc: Rob Herring <robh@kernel.org>
Cc: Sascha Hauer <s.hauer@pengutronix.de>
Cc: kernel@dh-electronics.com
Cc: devicetree@vger.kernel.org
Cc: imx@lists.linux.dev
---
V2: - Add Fixes tag
    - Remove Pascal's Co-developed-by tag
V3: - Add the specific eMMC type to the commit message
---
 .../boot/dts/nxp/imx/imx6ull-dhcom-som.dtsi   | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-dhcom-som.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-dhcom-som.dtsi
index a74f5273f9b3..97d4de84b2ac 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-dhcom-som.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-dhcom-som.dtsi
@@ -568,17 +568,17 @@ MX6UL_PAD_GPIO1_IO05__GPIO1_IO05	0x120b0
 
 	pinctrl_usdhc2: usdhc2-grp {
 		fsl,pins = <
-			MX6UL_PAD_NAND_RE_B__USDHC2_CLK		0x10069
-			MX6UL_PAD_NAND_WE_B__USDHC2_CMD		0x17059
-			MX6UL_PAD_NAND_DATA00__USDHC2_DATA0	0x17059
-			MX6UL_PAD_NAND_DATA01__USDHC2_DATA1	0x17059
-			MX6UL_PAD_NAND_DATA02__USDHC2_DATA2	0x17059
-			MX6UL_PAD_NAND_DATA03__USDHC2_DATA3	0x17059
-			MX6UL_PAD_NAND_DATA04__USDHC2_DATA4	0x17059
-			MX6UL_PAD_NAND_DATA05__USDHC2_DATA5	0x17059
-			MX6UL_PAD_NAND_DATA06__USDHC2_DATA6	0x17059
-			MX6UL_PAD_NAND_DATA07__USDHC2_DATA7	0x17059
-			MX6UL_PAD_NAND_ALE__USDHC2_RESET_B	0x17059 /* SD2 Reset */
+			MX6UL_PAD_NAND_RE_B__USDHC2_CLK		0x1f019
+			MX6UL_PAD_NAND_WE_B__USDHC2_CMD		0x1f019
+			MX6UL_PAD_NAND_DATA00__USDHC2_DATA0	0x1f019
+			MX6UL_PAD_NAND_DATA01__USDHC2_DATA1	0x1f019
+			MX6UL_PAD_NAND_DATA02__USDHC2_DATA2	0x1f019
+			MX6UL_PAD_NAND_DATA03__USDHC2_DATA3	0x1f019
+			MX6UL_PAD_NAND_DATA04__USDHC2_DATA4	0x1f019
+			MX6UL_PAD_NAND_DATA05__USDHC2_DATA5	0x1f019
+			MX6UL_PAD_NAND_DATA06__USDHC2_DATA6	0x1f019
+			MX6UL_PAD_NAND_DATA07__USDHC2_DATA7	0x1f019
+			MX6UL_PAD_NAND_ALE__USDHC2_RESET_B	0x1f019 /* SD2 Reset */
 		>;
 	};
 };
-- 
2.47.3

