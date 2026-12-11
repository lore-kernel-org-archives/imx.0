Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009909;
	b=UaY2bmpUkIjZLhBaul+zEyWHQVAVgbo8waw+UeFktwlbm3aHdZpSSJ2eFL1v3gvoMiOW
	 GP12iV5NEoLZGd6ZxMNPwx9EYUCSuC6Sd/JFUo8/gPYU7S8phFbQpI7M058IHDdq3PpSY
	 ay9s69e4no/CqEJpDd4HUpH9nuHbwzee7Eo3tqF1rmZV5bkms5mmVmXI2hsvz/6nggpmk
	 Qe4N9QyrC2wOC9PlQMGqTRZQ/zDJ6TLjZGqEvOh0tyzA/j6x0pbFp9lYgL0qqgmgZWfdt
	 bM0GBwIewyfJc+8Yc0laPmJtn9TJ2Wi4JWKu5D0Fu7lneVCmTlHD6VCc8Hh9L2NUwSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009909;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3BaHiikGK9zSen1HcPpVWUvfdSYxkM2vt4FHnwQv/qg=;
	b=xdE/3Sp9oO6OWxSBuBMLHyQ8OX2ib1Eg/1FS+/o0uLFZ4gQVsWorC3tm9nZ8TmaWi143
	 u/kRGWFHoh/mx1m2tTrTOio4Dq7YQ7LH/dVdFjK/RBIatIY/7h+5oHdoz33husdfN/YFW
	 C7Lp60RS6sV9eW/TkttklTbZqg4Th8CHzSOd0fDJ2ZlgTQUlFTCBeFfUmllEssSGIwDao
	 G5pHTUUlb3vImgnjd3OThKHDKewl5jd38Pd8J1zdWg1Z1vcvS2O9NIA1kJx+BGImxjDjY
	 E3dPq8y7YKIh7tn+ky53LnCXxReZm3WkC/PxR+nD7jICdHU+E912vqyQWOyKk+xwoqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b="uNki/5X8";
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A2E606A699
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 17:25:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79A2E606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=uNki/5X8
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 44A84234CB;
	Fri, 11 Dec 2026 18:25:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009906;
	bh=3BaHiikGK9zSen1HcPpVWUvfdSYxkM2vt4FHnwQv/qg=; h=From:To:Subject;
	b=uNki/5X8kjFpQlS8SNLUYmXTTpIL4K3VfrZwyNOm3lJkjesZelrZFT3+zp97f9w/F
	 lCOx/gtlt/C5qGNlBzL3hLBJza9CkLPmoTsdobSY7di49pxSHZjts/JFXZqeF5E2cX
	 KJmU3LtnpvFv2Wv+C3gXOYG7IT2srDB4MA/UV5fuVnfvjGPTT954efOVjxtvs5OhbR
	 XnRPLKpvaTl1YI9L7prpkCFtXo3Yqu4ZxVB3egjQHS28Xa4DAyrBtDGXvWtvttWpiY
	 3LsCtefJszt6rMbA67PQXyUbc7uxV1parERMIaE1XFktF2Aaxe18q0acmAfAlRaM8r
	 O3F4+nABZholQ==
From: Francesco Dolcini <francesco@dolcini.it>
To: Francesco Dolcini <francesco.dolcini@toradex.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: linux-bsp@toradex.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 4/6] arm64: dts: imx8mm-verdin: Fix CPU core name in UART_4 comment
Date: Fri, 11 Dec 2026 18:24:52 +0100
Message-ID: <20261211172456.218207-5-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211172456.218207-1-francesco@dolcini.it>
References: <20261211172456.218207-1-francesco@dolcini.it>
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

The i.MX 8M Mini has Cortex-A53 cores, not Cortex-A35.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm64/boot/dts/freescale/imx8mm-verdin.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-verdin.dtsi b/arch/arm64/boot/dts/freescale/imx8mm-verdin.dtsi
index b4812dbab9f6..0609e3e7f5f5 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-verdin.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mm-verdin.dtsi
@@ -776,7 +776,7 @@ &uart3 {
 
 /*
  * Verdin UART_4
- * Resource allocated to M4 by default, must not be accessed from Cortex-A35 or you get an OOPS
+ * Resource allocated to M4 by default, must not be accessed from Cortex-A53 or you get an OOPS
  */
 uart_mcu: &uart4 {
 	pinctrl-names = "default";
-- 
2.47.3

