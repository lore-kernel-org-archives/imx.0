Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009908;
	b=kKVJRezjzz179R0otlV6Pqc/DtbvjIe4GexSMaJLnxgCk54O/ei3rxYIpuVoa4f4jbmE
	 boHP0i1A2yipYZmtYFQX2ioNOVacE5axWkVZsbLy/ZDjgRlbcybrWSB/1belwb7gtGlqc
	 eEi7SPy071L1GbArVQOoreWZyIuxLe1cMtO+YOV6X92ni3vuzY+fqJF1rEa+RTEJ9tYsT
	 erAJepMOd0IUXo7eu8G/EQTUXk9BYOwD0ozo5WHB/YhzbZASSNYkje4nM3axqc8+mpfgq
	 oUVSUPImRR6xCCAcwatjrtbGa6yOhdvIBeXBh9tSSVZVxpVfZb4BfO8qMrk0AJhAJ7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009908;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=piQNNXC5ZbSTH1D+XmsrI3EoYZ3Z/PqPgT3QJxRf3l0=;
	b=Fh4u0L/GmwvUqC4/Q0UMl2Igo6OyaEFcHfejONxSym8vghAEKcGg77R3Lp0D/5ZohP2X
	 LUolM2JEY3gWUUjQHTJbIX0IfEFvaVXB3uskPO2Uzm5gZhVeZ8C/blwUWkPvymZDtTeS5
	 NiAh0v2TRq+wZTBWqQiOoidMHp4dcx8MZuJD7WZ1bNfOuXaY9feNjOWkFzXWcM5tStVZV
	 F8O124iKH8tVHJ30AlqO9xA3Q2+wcOIwwh8vpfDrU5GlCyIU7/L4S6/YtpBxohrVMMORA
	 FhS94MHb9kQmW6Fz4zR5ZRJQCuVfkbwqHQSeuzxrW0UUHZFUT+hJMcrCt3CIKeY9raw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=bfACoOCR;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A7C8606A330
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 17:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A7C8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=bfACoOCR
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 8D495234C9;
	Fri, 11 Dec 2026 18:25:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009906;
	bh=piQNNXC5ZbSTH1D+XmsrI3EoYZ3Z/PqPgT3QJxRf3l0=; h=From:To:Subject;
	b=bfACoOCR7CDxhPdT+iETnofZAvWJT0J8E4PH+3xWwTPH252sgtTlkPIJKJ69MzN5+
	 nqMQpHjFma8nHZbI29s4UTP7+w2+9QTtxB7xq1VICXZSHrAiuv7Y8LNPY9erznU4eN
	 aTinJaV0DxqLP4uyLsx1KmfeYgwkojCQ37Lkn3kLGLS3N/D7Xm8RXQ9vyccegSGzeV
	 46UcHooQwa6kMcA41NloxU2KNMnjP8XkuS1FnjbrcezIbYNOZGnhhcVzzBtRr3v5Ty
	 BrZTNQ0prL1PPl2Eept7TBh/cuAXNc03K62eQjR5cd0ucU3ITDmr5H2S7HAY1bemY4
	 YaV+LPA9j5bAw==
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
Subject: [PATCH v1 3/6] arm64: dts: imx95-verdin: Use lowercase hex in CMA alloc-ranges
Date: Fri, 11 Dec 2026 18:24:51 +0100
Message-ID: <20261211172456.218207-4-francesco@dolcini.it>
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

The devicetree coding style requires lowercase hex values.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm64/boot/dts/freescale/imx95-verdin.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx95-verdin.dtsi b/arch/arm64/boot/dts/freescale/imx95-verdin.dtsi
index 26ffb372dbcf..dfa0fbc6f0bd 100644
--- a/arch/arm64/boot/dts/freescale/imx95-verdin.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx95-verdin.dtsi
@@ -156,7 +156,7 @@ linux_cma: linux,cma {
 			compatible = "shared-dma-pool";
 			reusable;
 			size = <0 0x3c000000>;
-			alloc-ranges = <0 0x80000000 0 0x7F000000>;
+			alloc-ranges = <0 0x80000000 0 0x7f000000>;
 			linux,cma-default;
 		};
 
-- 
2.47.3

