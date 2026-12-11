Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009910;
	b=nGM/TWewjb/AzlEAJmd1TxRI4iKOFqci8fiosPHPtwiMMUAfwHvkLGkZ6e+iJEXq9sHn
	 iVKvYvn0n4xPH1CiWbZpcxpsbqzaXH3NRs5ZfcYyycOWIw6bHa6o9Y1Qi0ERsBYBis9xo
	 w1ozfXlScMYn3I+fn+/D5yy4KoaxM++cYB6HkvijMt+HhocHn4XdbddNdBmjkgXjiMl52
	 F12AwFPYaD/WnbbsJUJWFFjjVWxM9VqMOnffbwbFlaPu1tjctNN6GsKKXneJTmzjnt2Je
	 XkPep3+KfFESozc01y0wfnIrHS2hw7kKdu0zZyt6/RsrFYaFsat+c/4GCeJW/t0729g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009910;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TbJOJuwrpLX33GRAIUNCCx4gtZVKVRGeMtuhs+jCd7o=;
	b=ZTAorL5B6n3PPfV/m3PeZYRE+JNCOrZ9azdAjS2iqacrajznc5UDf1c1umBMbgxy/VJ0
	 que7CoKAJKdQGafje3IhPaeVQPF9DLoMOOz8EYznD75myff+rztJsVAC7hnsOU4Wu85aO
	 19mNs7jZ4Gynu5xZ39xvpna1MV0eVzxhabkxqppUIyQ12Fj6lrcenoEN920VfWoXI7r6z
	 WMjvMRgP3IekwI7ewuZMh6uHqjdOvkgciabqi1FAAxBkyZIFLRN/ZDLHIot7sKPEnUjuI
	 +bAH2k/HCEAN2i+9yU8p8sRkigs0hLVWOHG95GpH5YKssZ0i8BNaZx/kdZg9LEwYYNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=QmkI1F8B;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12710606A6A0
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 17:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12710606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=QmkI1F8B
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id F346C234CD;
	Fri, 11 Dec 2026 18:25:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009907;
	bh=TbJOJuwrpLX33GRAIUNCCx4gtZVKVRGeMtuhs+jCd7o=; h=From:To:Subject;
	b=QmkI1F8BcBrzN5ghp6zcV+n1dC22Olrg4fvnf4XHSRzXMIPJtnhifNtAdmmvw2c9+
	 XhKnm1uo0EvLnvdqNaxomFSaqS+fTdzejyYP+YZ11fe0Yt1mA1ur8B3d2Z3aovWeKI
	 pAhSsJU8yAszQYefaAf7JDccQU1AoJ/VwxyMcyjGRXgnKDU9oVkkdCuUFV/+MLKWBF
	 mt0dePTYK03BAjf2E0iaYZSaNxSVXKMn29La9r55BV8e2H0LtmPKJWb6K+1oUYNhMH
	 R/MQ0p5KMoVHTLu0nYD75/9Db5Y442qhz5eWgz7FULtfXY+aaYYIUmP0JNOz22XbGD
	 TzbAsBZwFmR2Q==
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
Subject: [PATCH v1 5/6] arm64: dts: imx8mp-verdin: Configure the ETH_1 PHY interrupt pad
Date: Fri, 11 Dec 2026 18:24:53 +0100
Message-ID: <20261211172456.218207-6-francesco@dolcini.it>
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

The on-module KSZ9131 interrupt is on GPIO1_IO10, but its pin group
pinctrl_eth_tpm_int is never applied, so the active-low line keeps the
pad reset configuration, a weak pull-down without Schmitt input,
instead of the intended pull-up.

Fixes: a39ed23bdf6e ("arm64: dts: freescale: add initial support for verdin imx8m plus")
Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm64/boot/dts/freescale/imx8mp-verdin.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp-verdin.dtsi b/arch/arm64/boot/dts/freescale/imx8mp-verdin.dtsi
index ae8aba856240..7988a89b3b65 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-verdin.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mp-verdin.dtsi
@@ -260,7 +260,7 @@ &eqos {
 	phy-handle = <&ethphy0>;
 	phy-mode = "rgmii-id";
 	pinctrl-names = "default";
-	pinctrl-0 = <&pinctrl_eqos>;
+	pinctrl-0 = <&pinctrl_eqos>, <&pinctrl_eth_tpm_int>;
 	snps,force_thresh_dma_mode;
 	snps,mtl-rx-config = <&mtl_rx_setup>;
 	snps,mtl-tx-config = <&mtl_tx_setup>;
-- 
2.47.3

