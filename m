Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.86.107.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994510;
	b=Q5clfkHZfaRKg94mMC1XvokZbgAsRiQv95seoCjz54QPZ238YyQbPmeZYUhNq2eLL4TY
	 EXG8GwDSGLiI0do4jtJUoarkHd3bSKtEuulohadaebr1maS6lkGe8mu+zoo0F3rBTlXMI
	 Zlaag2Tntdaq8gKeErJrhwcG1uRWu20K5osfNRpZL1idTTwPe7RGLdzknqOU/JDk+HKFP
	 N2Aowx2LUGDE/5Y9yvMpR/Lql8AYkl+JyFF/XWOz6JGDcIL4FkJYRYjLQbwSbjsMbZhPz
	 3rYewRm5aJ7xIMUq+Rd+gfSd4Yrm8/WI0wyOJgFqoGoMYjwZdrLbIwu+uFdHsU4kZpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994510;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=EGDXwiyIlIBgOBy+n+To9MS4SLw83pg4zSkuIhFUQZ0=;
	b=E6esiYI0tx+gyFsIoKhe6CzJZp9YyKgqkPbil+llkWuGSiCSK1yfuG9v4ptQISdCLkrT
	 8XvZiCuianFfyDjnONJtcmaevU5UbQvFmPou6REqKByr/k2n5SzuNkGA7hOy8HNjAWNQb
	 sKz0xCa9OEUls0WbPyN4087JFZ8/9d0BUvZj4xIHdqKrxqEwOJGbzqi2PstarR47V0gbZ
	 rjS+5ZXZiiwgGcg8arJXgexLSCIxAZMUfdnVgPbC8rNhPTqPANbCaZ2xne/ilCv7/iyZ1
	 gRC/18Gab+ed0a+GcaLbX4WJ3hy+cPjvvQPRTf7XhRftr5D1KI7Llhlr+EtvCBIokoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rendec.net;
	spf=pass smtp.mailfrom=rendec.net;
	dkim=pass header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=0U1H9bjR;
	arc=none smtp.remote-ip=80.86.107.70
Received: from mail.mindbit.ro (xs1.mindbit.ro [80.86.107.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E95D0606A325
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 13:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E95D0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=rendec.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rendec.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=0U1H9bjR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rendec.net;
	s=default; t=1796994507;
	bh=JxLmIPCsZTadHP9Y+T1mlL6w+bpNkvVah0XrDu3X+HE=;
	h=From:Date:Subject:To:Cc:From;
	b=0U1H9bjRNXZ/HVNEiSMLTAVbti/QR3i1SKFRKKg6QK1vrkVTEykkXifQrM2cX4mH1
	 kWSxtLDNnhfwzKrMoxKS3mKJe5h+ncihak1G5lpGum+ixX9LfmzvULmaOrV4B9+ybE
	 dHryf6ynn0ZsoemnbZdDiLS39vX+ytYQ9rA4kUaZtrfNNNJ9vhZ9VMf42YksmX4u0o
	 m3f9nd4ZsXkoHjOF8ZqL0nhGzWaQUTDf+MU2iGjIUWNEZv7sQFktJYXL+51uSr1klZ
	 rAJXKGhgNcKx6djImh8s1b5D+oKggkJZ6wVqun7j/OZel81jgoKk3Rb8PVukgF09hS
	 b/HXg7dqaakgg==
Received: from dog.kanata.rendec.net (pool-174-112-193-187.cpe.net.cable.rogers.com [174.112.193.187])
	by mail.mindbit.ro (Postfix) with ESMTPSA id 6381D1C01E4;
	Fri, 11 Dec 2026 15:08:26 +0200 (EET)
From: Radu Rendec <radu@rendec.net>
Date: Fri, 11 Dec 2026 08:08:11 -0500
Subject: [PATCH RFC] arm64: dts: imx8mp-evk: Fix pcie0 initialization on
 newer kernels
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
Message-Id: <20261211-imx8mp-evk-pcie-gpio-v1-1-f603e8a2d6c6@rendec.net>
X-B4-Tracking: v=1; b=H4sIALr1G2sC/x3MPQqAMAxA4atIZgOmg3+r4AFcxUHbVIOopQUpi
 He3OH7Dew8E9sIB2uwBz7cEuc4EyjPQ23yujGKSQRWqJEWEcsT6cMj3jk4L4+rkwrLiZSHbKNN
 YSKnzbCX+2xGGvoPpfT8hiK2iawAAAA==
X-Change-ID: 20261211-imx8mp-evk-pcie-gpio-67ebb1f92d9f
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, Radu Rendec <radu@rendec.net>
X-Mailer: b4 0.14.2

Commit 396fbe9a028d ("arm64: dts: imx8mp: Add Root Port node and PERST
property") added a root port node, including the "reset-gpios" node,
which is now present in both the pcie0 node and its nested root port
node.

With more recent changes to the GPIO core, the pcie0 initialization
fails. Because the same GPIO pin is referenced by two different nodes,
the GPIO core assumes GPIOD_FLAG_SHARED and takes a different path,
which fails with -517. The error is propagated through the return path
of the whole initialization stack, making the pcie0 initialization fail
too. For the record, this is the (failing) call stack:
  gpiod_find_and_request
  devm_fwnode_gpiod_get_index
  devm_fwnode_gpiod_get
  pci_host_common_parse_perst
  pci_host_common_parse_port
  pci_host_common_parse_ports
  imx_pcie_host_init
  dw_pcie_host_init
  imx_pcie_probe

Remove the legacy "reset-gpios" node immediately under the pcie0 node.
This breaks compatibility with older kernels.

Signed-off-by: Radu Rendec <radu@rendec.net>
---
I'm sending this as a RFC because I'm not convinced it's the right way
to fix the issue. Clearly the "reset-gpio" was kept in its original
place to preserve compatibility with older kernels, which is now broken
by the fix. But I don't have a better idea.

One thing that comes to mind is that perhaps the GPIO core should not
set GPIOD_FLAG_SHARED if the same pin is referenced by two nodes where
one is a descendant of the other. But that sounds more like a hack and
it can easily create confusion and/or problems when that scenario is
intentional and the GPIO pin really is used by both nodes.
---
 arch/arm64/boot/dts/freescale/imx8mp-evk.dts | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp-evk.dts b/arch/arm64/boot/dts/freescale/imx8mp-evk.dts
index 7bdd641292fb61d11acd488837c387c7d97a7b7e..8986a0e2d727089b4989e4985e187d7a2406f5fa 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-evk.dts
+++ b/arch/arm64/boot/dts/freescale/imx8mp-evk.dts
@@ -819,8 +819,6 @@ &pcie_phy {
 &pcie0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_pcie0>;
-	/* This property is deprecated, use reset-gpios from the Root Port node. */
-	reset-gpio = <&gpio2 7 GPIO_ACTIVE_LOW>;
 	/* This property is deprecated, use power supply from the Root Port node. */
 	vpcie-supply = <&reg_pcie0>;
 	vpcie3v3aux-supply = <&reg_pcie0>;

---
base-commit: 17e6e84b2d0a9fe8d44fb3bf491cfea0729ebc19
change-id: 20261211-imx8mp-evk-pcie-gpio-67ebb1f92d9f

Best regards,
-- 
Radu Rendec <radu@rendec.net>

