Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.203.77.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912782;
	b=MY7+Q+RPYafE7KF0uhSPqFg436Pehj0FgjLKmuwUnrv5hDpXarHKVfHMSap5xMbc2NJL
	 EnxHecgKnRLloMxTt5TH6lkahPuolVXWl0yTvKbK124ixiWWaMsd7bmNtSlBd9sakUSob
	 2EwBCSdHcms561WB1YsTgpfIPXJjnDage5hsL5rePoOHT6DfA7x79J7ZGTH0b1R/yYwum
	 QoHzn87cbBLoKT1RbvqnFqwqyqFXVUfu+9fq2nKw0ZX+SJWc3zlKyrGL0rT21gDE1AWEH
	 yi1j7JF39YO6IYqAEmg2yc16wjomrBf2qNO/43+qTFp6VZeOgJyPWDNZyP2gwC88Y2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912782;
	h=DMARC-Filter:From:DKIM-Signature:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=6Jf2PZPrllQwMUjUC5GGWVAMsP9hZtUw5Kz/ow5yx+c=;
	b=dJE6YK2MKJPHvZZNZWFfUmzfm1tEsaqkxmw6/EsX996xPB2IjtY6PsmbvdaqrrXDyupH
	 17NRA9c8IHhtEaBgV8tUYKVrwa6iiDMXNc2p2LpbE4ZnBINNxtD62Mao38lby8tM0Thpr
	 ex8LQQOtxzZMhpgx9ofpAIXchWBWziy3fmfrYyv0x9saZesMkhgdLaq09MPKd5/0Fy4aC
	 s6JAz1T6vieGqN+oyi7Wpq5tuAJ/onp4SrFaXDN+u3sICY3IBbzprv4Jn1EGTx1aLu1Z1
	 oe3cGJSX1eWrRu6zUtxX25/3NqfMjXsj7UddTB265Ph+vKdnBos/0jc/TUoFZyrgQWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fris.de;
	spf=pass smtp.mailfrom=fris.de;
	dkim=pass header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=zTVCPj7i;
	arc=none smtp.remote-ip=116.203.77.234
Received: from mail.fris.de (mail.fris.de [116.203.77.234])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5DEB606A32F
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 14:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5DEB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=zTVCPj7i
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
	t=1796912780;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6Jf2PZPrllQwMUjUC5GGWVAMsP9hZtUw5Kz/ow5yx+c=;
	b=zTVCPj7iTtQGY+SiDt5b2m/+0hBmlaW3EFWI+hVoh3v1yC2OdQP5EC4ECEIK020Laj8PlM
	KL6Khx80etyeqCKhipP2d2fVKyjHCcFp4yexKah3gKfy3NqZ1pSbNq3TqrwS00fHEZT6r3
	4FBvWn8hYX/WaLWJ0A8z367tw1shlmMZoBtu700ZFz43e5w1P2MRGkdmSyTwEGdquZUAdX
	rHnbi/OegmXLGUfWf48e9nxIoOtQDmA+BRJQTFmZDMdhyRRs4AYk3f+j5D8mT9WX5/L/Dr
	dEToc0SMIDWNms7vMGFJERwTmoLCvtfo7pjkfEz0gEjSghbcpGwD43CajDRA3Q==
Date: Thu, 10 Dec 2026 15:25:59 +0100
Subject: [PATCH v2 3/5] arm64: dts: imx8mm-kontron-bl-lte: Extend GPIO
 descriptions
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-upstreaming-2026-12-dt-fixups-v2-3-75a389055afc@kontron.com>
References: <20261210-upstreaming-2026-12-dt-fixups-v2-0-75a389055afc@kontron.com>
In-Reply-To: <20261210-upstreaming-2026-12-dt-fixups-v2-0-75a389055afc@kontron.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, 
 Eberhard Stoll <eberhard.stoll@kontron.de>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1726;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=8lhUtznlP2F5faCLsOpYKtqiaAKmFoy57eFKFwV2x8A=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVtqW9esWPfLAel7b2xdwmHQuSTDPi/w4CGma4tF2Z6aN
 vltbU/pKGVhEONikBVTZJHit3htaxbrI3+sOgpmDisTyBAGLk4BmEhNJsMfjsJOyazjBu/e3Vp5
 qfJSPkPXjS1Oziqn+CbmlmUaxPK3MvwzMr99KfTNJqGtPW48uyZceSRbfeb0lT97L9YXrijcfje
 MBwA=
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216

From: Eberhard Stoll <eberhard.stoll@kontron.de>

Add names for LTE_BOOT and LTE_DTR GPIOs of the LTE extension board
and configure the pads in GPIO mode.

Signed-off-by: Eberhard Stoll <eberhard.stoll@kontron.de>
Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso b/arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso
index 324004b0eca3e..47341f277c1b3 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso
@@ -98,7 +98,7 @@ &gpio3 {
 	gpio-line-names = "", "", "", "",
 			  "", "", "", "",
 			  "", "", "VDD_IO_REF", "TPM_PIRQ#",
-			  "TPM_RESET# ", "", "", "",
+			  "TPM_RESET# ", "LTE_BOOT", "", "",
 			  "", "LTE_LED1_B", "LTE_LED1_G", "",
 			  "";
 
@@ -122,7 +122,7 @@ &gpio4 {
 	pinctrl-0 = <&pinctrl_gpio4>;
 	gpio-line-names = "", "", "LTE_RESET", "",
 			  "", "", "", "",
-			  "", "", "", "LTE_PWRKEY",
+			  "", "", "LTE_DTR", "LTE_PWRKEY",
 			  "", "", "", "",
 			  "", "", "", "",
 			  "LTE_PWR_EN";
@@ -142,12 +142,14 @@ &iomuxc {
 	pinctrl_gpio3: gpio3grp {
 		fsl,pins = <
 			MX8MM_IOMUXC_NAND_DATA04_GPIO3_IO10		0x19 /* VDD_IO_REF */
+			MX8MM_IOMUXC_NAND_DATA07_GPIO3_IO13		0x19 /* LTE_BOOT */
 		>;
 	};
 
 	pinctrl_gpio4: gpio4grp {
 		fsl,pins = <
 			MX8MM_IOMUXC_SAI1_RXD0_GPIO4_IO2		0x19 /* LTE_RESET */
+			MX8MM_IOMUXC_SAI1_TXFS_GPIO4_IO10		0x19 /* LTE_DTR */
 			MX8MM_IOMUXC_SAI1_TXC_GPIO4_IO11 		0x19 /* LTE_PWRKEY */
 			MX8MM_IOMUXC_SAI1_MCLK_GPIO4_IO20		0x19 /* LTE_PWR_EN */
 		>;

-- 
2.56.1

