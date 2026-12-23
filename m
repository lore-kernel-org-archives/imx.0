Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022514;
	b=3wNplMYVrVTJ+fvvf1MOl0npbHDRg9XjiNyov1w5Z3QYo6SWksCGGTDjM6Nzujidn14D
	 HucZXj3FtMvSLzu6PY92B7F2fGkngUzK2er/u/n78NHNhknnWxRa6jlrLLOPAWJi0rqwq
	 3wsygCyag3FR+le2XmNx6alIGaG/21ZBYv0kSI6svOrdjiR8q1ddKgaUWqI0nRzWdrgzS
	 XpzBbKaJO67dQ1JfPlISGTojVJaUCJNCUHUC+/TrcDGvxN1QueLnVPSpZzCHz0L6WmGlv
	 FwHSrwmqKHUpS5UUTI4DN3CRq6MccVGkQMQ7DelJaDVhCRDkNCI8KVpI1RKphRzYSxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022514;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=edBSFQd9K+BnwM++LyBdj41/ojDFiM3bRhK0Rs6eZeo=;
	b=lVdvmeWEglS53sKMpuPa4P8bU5UbuQA6W49Qg7xVIyl7nX8Z86q+aIgm/5rsC5NVY0dU
	 mRVw/nE+t7hi0N6p7jWLfrDfbevy8sK3LyOr+uNR2ZSh3td632lqxBaKxzKjV+cRY+p4h
	 rJE3HkSt7W/kEve8ArFiavU4EROQFspShIuvkN4QW6tayBcujQdVJ9para8N+wybPjSPd
	 QNThI7qjPJ+PxVh8BaeLTwKNxVjG3Ca/d74SXldwCBacI3Dz1mu387QFxddUhdSiu/kOo
	 jyMvuCVFy+VNabeeIdEHxXGnTfFOUnu0rwDfByRueccOoHbdr+CTeo252hu7wpie3LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=XAUh841G;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB353606A33C
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 10:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB353606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=XAUh841G
Received: from francesco-nb.. (xcpe-178-82-167-143.dyn.res.sunrise.net [178.82.167.143])
	by mail11.truemail.it (Postfix) with ESMTPA id 91B8E22B0E;
	Wed, 23 Dec 2026 11:41:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1798022511;
	bh=edBSFQd9K+BnwM++LyBdj41/ojDFiM3bRhK0Rs6eZeo=; h=From:To:Subject;
	b=XAUh841GRimpvgAS1LuEIitSmTWpZFGHd2JYhirFfkb7Hl9vy29AKzW+b07LLRdiD
	 36DySPRHLHCczHvdCQxvc/b7RtJqB1960X89KjkdVqYqpde6QGRp10fPU5ynfuwbfr
	 xCiQ46gT5BgbkazR30KDIRvMEpKEaz5WFtcV/7L73K6lgtejothU4GVV8fz4zxzR4Z
	 McbgHH/X2IBzJ5ycb76AXo+xD9RZRTgYdBM2s07bgTKrEU620/8CcBF9tw3hNXolsR
	 p5LSunkO/uliETlRTYU/pYZDoU3tXRYhHcTH/IFvmsIPIBsZY7dKbXxuYWlXYcHMcz
	 T/D88qK5Ug4eg==
From: Francesco Dolcini <francesco@dolcini.it>
To: Francesco Dolcini <francesco.dolcini@toradex.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Linus Walleij <linusw@kernel.org>
Cc: linux-bsp@toradex.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v1 2/3] arm64: dts: imx8x-colibri: configure ENET0 pad compensation
Date: Wed, 23 Dec 2026 11:41:38 +0100
Message-ID: <20261223104142.130916-3-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223104142.130916-1-francesco@dolcini.it>
References: <20261223104142.130916-1-francesco@dolcini.it>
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

From: Francesco Dolcini <francesco.dolcini@toradex.com>

Configure the ENETB0 and ENETB1 compensation control pads for 3.3V
operation.

On Colibri iMX8X the ENET0 RGMII pads used by fec1 are tri-voltage I/O
supplied with 3.3V (VDD_ENET0_1P8_2P5_3P3 and
VDD_ENET0_VSELECT_1P8_2P5_3P3). For 3.3V operation the i.MX 8QuadXPlus
datasheet (IMX8QXPIEC Rev. 1, Table 30, note 1) requires PSW_OVR = 0 and
COMP = 0b000 in the associated compensation control register. ENETB0
and ENETB1 reset to 0x14b0, with PSW_OVR = 1 selecting 2.5V operation,
and with that value the link comes up but no traffic passes.

Ethernet works today only because U-Boot configures both registers
before Linux starts.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi b/arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi
index 8f04bc3decda..4531633f76b6 100644
--- a/arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi
@@ -664,7 +664,9 @@ pinctrl_ext_io0: extio0grp {
 
 	/* Colibri Ethernet: On-module 100Mbps PHY Micrel KSZ8041 */
 	pinctrl_fec1: fec1grp {
-		fsl,pins = <IMX8QXP_ENET0_MDC_CONN_ENET0_MDC			0x06000020>,
+		fsl,pins = <IMX8QXP_COMP_CTL_GPIO_1V8_3V3_ENET_ENETB0_PAD	0x000014a0>,
+			   <IMX8QXP_COMP_CTL_GPIO_1V8_3V3_ENET_ENETB1_PAD	0x000014a0>,
+			   <IMX8QXP_ENET0_MDC_CONN_ENET0_MDC			0x06000020>,
 			   <IMX8QXP_ENET0_MDIO_CONN_ENET0_MDIO			0x06000020>,
 			   <IMX8QXP_ENET0_RGMII_TX_CTL_CONN_ENET0_RGMII_TX_CTL	0x61>,
 			   <IMX8QXP_ENET0_RGMII_TXC_CONN_ENET0_RCLK50M_OUT	0x06000061>,
@@ -677,7 +679,9 @@ pinctrl_fec1: fec1grp {
 	};
 
 	pinctrl_fec1_sleep: fec1slpgrp {
-		fsl,pins = <IMX8QXP_ENET0_MDC_LSIO_GPIO5_IO11			0x06000041>,
+		fsl,pins = <IMX8QXP_COMP_CTL_GPIO_1V8_3V3_ENET_ENETB0_PAD	0x000014a0>,
+			   <IMX8QXP_COMP_CTL_GPIO_1V8_3V3_ENET_ENETB1_PAD	0x000014a0>,
+			   <IMX8QXP_ENET0_MDC_LSIO_GPIO5_IO11			0x06000041>,
 			   <IMX8QXP_ENET0_MDIO_LSIO_GPIO5_IO10			0x06000041>,
 			   <IMX8QXP_ENET0_RGMII_TX_CTL_LSIO_GPIO4_IO30		0x41>,
 			   <IMX8QXP_ENET0_RGMII_TXC_LSIO_GPIO4_IO29		0x41>,
-- 
2.47.3

