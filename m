Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335521;
	b=hMfijsMdJF/LbstAVj+3Ne4pBR5ZnnuP1kYAiCJZbfhbNctYgwn9rkTKcmqRoMZ/O/Mg
	 4LIxfcD4di7ndMFD8TLU94EL12isez8hjAjK+Vmq5/D/obI9k0n4GtWp30cCqTp9CGzAW
	 l/Ri/X6dPSN0GUHiN4BvJX8YPN2qh22qz1vxqhQi+vvziUpHqqTKcHhJfnCLGwl4BzohS
	 xtC7a6IwraTAvrDTI5Y9YM0t1hUZ59HGp4TrLB/KfXYKeJv7Ke97mepHxbtZmW0k3GbEu
	 PFPmd3nSXmOIy3Tf3YvAddZQ7gK/sLZawd5/okPuskYloB6HeMbmPxIfkk+tgR8tSvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335521;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vZlLovVf69yptqveAfbJNpH/5H/XZ9fUTzM6h5WG8X4=;
	b=yFast4itzEHAPkXRv7HVz7Ec4mARmsDi1UTryej68E9xNVmiCO+5ILBuEDPn+7GRxPiL
	 sBMgzqf7q7A5S1tyop15rQn/BUdSbSTD+1DhpMvkdZSsIYQ4B11NwK4mbaZZxFPOglNs+
	 8nKpup93gDXkhZLFB7bF+zhqX4U0Cds0kF7IYiyVpnQPiXufACaNPMHJNPn/pFdDRSS+s
	 V3Qaz89hvF2VRRp2tbW2dcUVw29Vz+9cQ2lfJncAGUFURgApCUly3GiN93F9+sht3gC+W
	 qE9P2nL1O/L4g0ejHunuDYpebqSbjA/fsCCutZd2CkXMlG37Ridn7XDrPeCluBnAEbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WzDZ+7Rs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97578606A31D;
	Tue, 15 Dec 2026 11:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WzDZ+7Rs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797335521;
	b=ETIQSIw0B8M6X3qVYfIEsVMa0IMG8qeRxKysrVgwrYcD62kbi6emSSagRTDeMe+3QEjI
	 8dt6FM+ZDq5t24YwNRKWVKdwxGNIZgBqLqNThTPvhfI1CDq+k7S1NyLsC6yJqOCdGg0dP
	 viDScjrmk3Roatp3oq8qiLFr+09CPLcWQF0LBCKSDTPhAtAv6/0IQsb0R3x45bvsQShG4
	 2s4A0afchIA8PJIHbK0OyeDb/86RXwIIs7JFk2eyZ7X4i0azH5WrgrRkcMHe7xvaAGsfo
	 cj0RvP3JRXT7ThBWvPrL8e5SWzusc6AfUlViIasgSiPdr2OdVmPW5N09YYqHq032xAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797335521;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vZlLovVf69yptqveAfbJNpH/5H/XZ9fUTzM6h5WG8X4=;
	b=Sxf6RQ0ne5fKNu2jRdxCRYm59aA3oLN0RSOrlyRQzaTYO9kU5Uurms1u4IjER1PwNJKH
	 YFqivbFGPeMVXK5P2se6d3cSMGa7IyMPUFMugv5Kuvr+VyG5sdHKPfWYfBVe4LqweGX0I
	 afuCRGAqXAADX7Bf8OivCzWL0ts9Z8VyjZZ6Xdm6rsPhRfMnQiHjGkGAk0ODXRKR7Ormg
	 4bgWAIJP5p6C5Cri2I3qzX04THI4A+JPEyOAauc4kqDsPyKg/859NdpA5wAtLU6CJUJHM
	 BMD7AdLIt/yPTqHKqbLX/XKfRoGzmoLM/iyNcq1WGnND+wMOAy1ADv43TC0cdy7/DaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DDDE41F0156D;
	Tue, 15 Dec 2026 11:51:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335521;
	bh=vZlLovVf69yptqveAfbJNpH/5H/XZ9fUTzM6h5WG8X4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WzDZ+7RsLQhq4/eZM3Gh6iAFgeD39YVkm6W1hQjTxwkCu7kARXruFJQI3fM5lSj+c
	 pvGvZAGPJwa7L7+IO1ps0/tUVamfurPQ7LY1e9gDYHjdrdyS34WE1x/iM5NXVCiY9x
	 T9Q8fPZQj75kHO1acFwFq5QgJHKIDog9alztnS1eS7xaRPlSLsESHoJ6/x29PSq9Lw
	 cHG8m/xXqiLJfT4Oy9Wfye7VMx+LTQpjPust5XeoP0F19qJjd89CiWrTIz8+gj1SOL
	 8bCPvgG8XyqCXci6nF9wDsxIqsJgHJ5+ByauYmqFOSuWaRurZrtqBofKCouOvDdGhm
	 GtXFMdfqMI0UA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6E690540FC;
	Tue, 15 Dec 2026 11:51:59 +0000 (UTC)
From: Ghennadi Procopciuc via B4 Relay <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org>
Date: Tue, 15 Dec 2026 13:51:44 +0200
Subject: [PATCH v3 5/7] arm64: dts: s32n79: add the MRU MSI controller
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
Message-Id: <20261215-b4-s32n79-mru-msi-v3-5-6a6aa759cdff@oss.nxp.com>
References: <20261215-b4-s32n79-mru-msi-v3-0-6a6aa759cdff@oss.nxp.com>
In-Reply-To: <20261215-b4-s32n79-mru-msi-v3-0-6a6aa759cdff@oss.nxp.com>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Jassi Brar <jassisinghbrar@gmail.com>, Thomas Gleixner <tglx@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>
Cc: echanude@redhat.com, imx@lists.linux.dev, devicetree@vger.kernel.org, 
 NXP S32 Linux Team <s32@nxp.com>, eballetb@redhat.com, 
 Fabio Estevam <festevam@gmail.com>, clizzi@redhat.com, 
 linux-arm-kernel@lists.infradead.org, ghennadi.procopciuc@oss.nxp.com, 
 Radu Rendec <radu@rendec.net>, linux-kernel@vger.kernel.org, 
 aruizrui@redhat.com, Pengutronix Kernel Team <kernel@pengutronix.de>
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797335516; l=3535;
 i=ghennadi.procopciuc@oss.nxp.com; s=20261113; h=from:subject:message-id;
 bh=OYgmh+qIG2d+TpzJDIUzjbX0ccBe0DsCAwVrVa6wFSo=;
 b=FsTzfJyKzyik/UF7AdXB4Nh+dqtBFu1UxQVyJV95LdZG8yX56jn3hm8vdMyih3kYe/SchewkG
 PkAMVPXGLcCCn84MYETJF8vLBTp+Y8yUCunEU4/dE+ovSM7CRs3CNjQ
X-Developer-Key: i=ghennadi.procopciuc@oss.nxp.com; a=ed25519;
 pk=hNLk4ZpONFOVJg3NdDWRU2LtaL+HBg4W2I1KU0+XBmo=
X-Endpoint-Received: by B4 Relay for
 ghennadi.procopciuc@oss.nxp.com/20261113 with auth_id=1509
X-Original-From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
Reply-To: ghennadi.procopciuc@oss.nxp.com
Content-Transfer-Encoding: 7bit

From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

Add the MRU MSI controller node with eight MRU instances as its children,
four from APS0 and four from APS2, each with its register space, SPI and
register interface clock. The other MRU instances are not part of the
node.

The node sits in a new bus@40a00000 that covers the APS MRU address
range. The controller node and its children are disabled by default.

Tested-by: Enric Balletbo i Serra <eballetb@redhat.com>
Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
---
 arch/arm64/boot/dts/freescale/s32n79.dtsi | 97 +++++++++++++++++++++++++++++++
 1 file changed, 97 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/s32n79.dtsi b/arch/arm64/boot/dts/freescale/s32n79.dtsi
index 65cf65e82832..c9800ce571aa 100644
--- a/arch/arm64/boot/dts/freescale/s32n79.dtsi
+++ b/arch/arm64/boot/dts/freescale/s32n79.dtsi
@@ -12,6 +12,103 @@ / {
 	#address-cells = <2>;
 	#size-cells = <2>;
 
+	bus@40a00000 {
+		compatible = "simple-bus";
+		ranges = <0x40a00000 0x0 0x40a00000 0x2000000>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		mru_msi: msi-controller@40a40000 {
+			compatible = "nxp,s32n79-mru-msi";
+			ranges = <0x0 0x40a40000 0x1100000>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+			msi-controller;
+			#msi-cells = <0>;
+			status = "disabled";
+
+			/* APS0 mru1 */
+			mailbox@0 {
+				compatible = "nxp,s32n79-mru";
+				reg = <0x0 0x40000>;
+				clocks = <&clks 0x10a>;
+				clock-names = "ipg";
+				interrupts = <GIC_SPI 705 IRQ_TYPE_LEVEL_HIGH>;
+				status = "disabled";
+			};
+
+			/* APS0 mru2 */
+			mailbox@40000 {
+				compatible = "nxp,s32n79-mru";
+				reg = <0x40000 0x40000>;
+				clocks = <&clks 0x10a>;
+				clock-names = "ipg";
+				interrupts = <GIC_SPI 706 IRQ_TYPE_LEVEL_HIGH>;
+				status = "disabled";
+			};
+
+			/* APS0 mru3 */
+			mailbox@80000 {
+				compatible = "nxp,s32n79-mru";
+				reg = <0x80000 0x40000>;
+				clocks = <&clks 0x10a>;
+				clock-names = "ipg";
+				interrupts = <GIC_SPI 707 IRQ_TYPE_LEVEL_HIGH>;
+				status = "disabled";
+			};
+
+			/* APS0 mru4 */
+			mailbox@c0000 {
+				compatible = "nxp,s32n79-mru";
+				reg = <0xc0000 0x40000>;
+				clocks = <&clks 0x10a>;
+				clock-names = "ipg";
+				interrupts = <GIC_SPI 708 IRQ_TYPE_LEVEL_HIGH>;
+				status = "disabled";
+			};
+
+			/* APS2 mru1 */
+			mailbox@1000000 {
+				compatible = "nxp,s32n79-mru";
+				reg = <0x1000000 0x40000>;
+				clocks = <&clks 0x12e>;
+				clock-names = "ipg";
+				interrupts = <GIC_SPI 735 IRQ_TYPE_LEVEL_HIGH>;
+				status = "disabled";
+			};
+
+			/* APS2 mru2 */
+			mailbox@1040000 {
+				compatible = "nxp,s32n79-mru";
+				reg = <0x1040000 0x40000>;
+				clocks = <&clks 0x12e>;
+				clock-names = "ipg";
+				interrupts = <GIC_SPI 736 IRQ_TYPE_LEVEL_HIGH>;
+				status = "disabled";
+			};
+
+			/* APS2 mru3 */
+			mailbox@1080000 {
+				compatible = "nxp,s32n79-mru";
+				reg = <0x1080000 0x40000>;
+				clocks = <&clks 0x12e>;
+				clock-names = "ipg";
+				interrupts = <GIC_SPI 737 IRQ_TYPE_LEVEL_HIGH>;
+				status = "disabled";
+			};
+
+			/* APS2 mru4 */
+			mailbox@10c0000 {
+				compatible = "nxp,s32n79-mru";
+				reg = <0x10c0000 0x40000>;
+				clocks = <&clks 0x12e>;
+				clock-names = "ipg";
+				interrupts = <GIC_SPI 738 IRQ_TYPE_LEVEL_HIGH>;
+				status = "disabled";
+			};
+		};
+	};
+
 	cis-bus {
 		compatible = "simple-bus";
 		ranges = <0x4f200000 0x0 0x4f200000 0xc00000>;

-- 
2.43.0


