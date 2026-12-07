Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796653635;
	b=ohWRGiqsaNJfRbcMpuWkEAAvgE1wV7bNVnPi+xou5NLowypi17FGaZXTPEeERTEfTQHa
	 OqvBFaMhGi0fsx+CD6oszdpS5Cgxo+5Bu4Qqx2yOOryTCIV8jSbKCLeR3A7yYWHr4URbL
	 pOKOEeZBTQ4J1X3MHLmi+tzfygJSZqNUt6ebcQV6LT7q4k1k+YbcE2q1DcD4YfLKVh4DR
	 JXmqyIF0WuXxtGIsJG/m0DGmYo+N/HyAI+YU5cD33d6R09TsAEidRZlOKYgu+bbNgS8MM
	 Oean7co15GlN/cfiuFcbGnLDHpfTGFJ+WmcFRJFwpbrFKXvLlEPijp4CIjaFTtwI67Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653635;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=zADd993ZtLs5SWJIrmYTX9JZxqUP4E4lQPh3FafUWIY=;
	b=lOAb8z9NFxXajmN37r7mHswP1R74EjmW0Va7ou+4yeqrlBGFmM3gZ9G4polEJtc4vfyf
	 i0oQdnxZkGf/wNL5hUtVIc0RUGu20alRIi2so+8pR+Wa5xGF2Hx2TuV7dP2ZH9QtMRJec
	 Br6t8v1xC/xDYjB/dMK/boH7x7a5loLGVymrTgcvBvf0u7uT/XlFVdN4eWX/2N0D0K4Hb
	 ICeb1UQo79WUA1/0kLAf55b9f6ipxjkHWiz8FdZ7Uknk/kNtQJXUsBQiMpBcpISsM6rpf
	 RniXP+Ugup8w2gzYMFkBU5lBAWSqUW9dD+5UiVj3CEMh08CYfD2y++itJVDyp0IPxDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=TNHZGn8m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC9BB606A32D
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 14:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC9BB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=TNHZGn8m
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::ac])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id EB91F2017DC;
	Mon, 07 Dec 2026 15:27:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796653621;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zADd993ZtLs5SWJIrmYTX9JZxqUP4E4lQPh3FafUWIY=;
	b=TNHZGn8mEl+G8TuEhxj99js/ZGjr+FZchDs/jm5zCF/2cm5QhJCCSNNWo6ZsUYO4KHOAIB
	YlSw6fij2r7ejxt9p/GJsJNsjnuWbeUmxubOV7TsUdiGzG/0MdqP/vnNO0vZITjsuLO9Dq
	/R9Y3WIDmBv9IWqMbm3v5chDQ6y5Ao656ImkdT+HmJ8GLxvZoIFWu0Pcl0Fu7B6d4Qn91O
	WgSrhzqeILNiEYrt41Ew3U7vwdsSbCG2lO0dsTsGHHHQ9/XgQfoJWPnTvtwnUUTXeiX7Ne
	jzoGhjvIQCNmTdyiMMMDVNiFUK71XrHJYz89hD3hnuHUAngtxlxlxU3m6y+8hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796653621;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zADd993ZtLs5SWJIrmYTX9JZxqUP4E4lQPh3FafUWIY=;
	b=NUGgBWb59K9hMQ+PRkj3Xg9RdOl76y4MOzWcqYxhr6rxuRe/MRPgzovz2m0PbXVc8XFM/6
	+xHk8e+LKUdSyYld9VAGncFDx4tWqgMiUKWzKIMGn7XsrbUt8IzCjjpBQJ2orTHRjIwMgI
	UE4a3f6dk7VJ4j0HV26SpkRtUsEW+LvBuY4qvtm5kNMJto4PjgT9py3hPmdMnpP7M61yMr
	bOU4maVUoppnYnJ6ubOc9O595MBxeWNF4+8ABSX1psiq7ngbDLUtzcR/QVP0GLM1LLWV4r
	mUspr+rZbPfVZ9YZaEhJVvSwayEW74197vrbrkt/KONlDg+1eSFXh7wcKnRH1g==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796653621; a=rsa-sha256;
	cv=none;
	b=PEnZ7pCO/3UZdNjfdeEFYZOo6ZLbLx9xQyTFBc7fzi9kAXRKa+psS/BruUk2tVp7i7LpgR
	/+m1Y4DRZ2acHLmInbwZfjacZYzmGV5HJRKku8kxi/rIgQablcMo/d5ufB32z/mPHu+RUr
	d7tQ2B4JBU8yiYEcJbbP4+/uGyYlqy+UJPzfwjFols3fSM6rCISLBN9it/ZkEMocjS8sFz
	d8Qe/28QJDu5DDcS0I+2iJ3M1f5ehbG5hQfjwog2sEGHgwwyOq3p0NpCyE9CORrOiiEZ7P
	uYNtiAQO5pFMfVbRMan/fL6Mo/hVOrQd5g1r5zuKx1qdER/V0T1eNFsPoXTuaw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=rhi@pengutronix.de
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1059)
	id DA74438002A; Mon, 07 Dec 2026 15:27:01 +0100 (CET)
From: Roland Hieber <rhi@pengutronix.de>
Date: Mon, 07 Dec 2026 15:26:51 +0100
Subject: [PATCH 1/2] ARM: dts: imx6qdl-icore: fix 'clocks' / 'clock-names'
 mismatch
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
Message-Id: <20261207-dts-imx6qdl-icore-v1-1-60c8aebe9891@pengutronix.de>
References: <20261207-dts-imx6qdl-icore-v1-0-60c8aebe9891@pengutronix.de>
In-Reply-To: <20261207-dts-imx6qdl-icore-v1-0-60c8aebe9891@pengutronix.de>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Richard Cochran <richardcochran@gmail.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org, 
 Roland Hieber <rhi@pengutronix.de>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796653621; l=1304;
 i=rhi@pengutronix.de; s=20261207; h=from:subject:message-id;
 bh=oNweBYRZJbjJDPXqSmrpuhV+d45kvSptn3Iq92y1wEQ=;
 b=n6SCmK3w6nE20hNTtvNtcmxT0HhYuyPqToX47j0kG/y6QCmjCn9TzSWpJ7+wa3+LNP8+4xQ2m
 TnOtJnWDI8+Dm4Njzb0UOAqBihnTtx7P8imsLJsnepAa94ZZeN68uzI
X-Developer-Key: i=rhi@pengutronix.de; a=ed25519;
 pk=7hK3a66eGgF/KjGBASxtPv9fpQNKixAzvo4r/A2f64A=

Kernel commit f3e7dae323ab ("ARM: dts: imx6qdl: add enet_out clk
support") (merged in v5.10-rc1) added the 'ptp' clock as the third item
in imx6qdl.dtsi, and thereby moved the 'enet_clk_ref' to the fourth
item. Make sure that imx6qdl-icore.dtsi follows suit, using the
'enet-ref' clock as a suitable provider for 'ptp' like in imx6qdl.dtsi,
and therefore make sure that the number of 'clocks' items matches the
number of 'clock-names' items.

Signed-off-by: Roland Hieber <rhi@pengutronix.de>
---
 arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi
index 9975b6ee433d1daf4ed24bf2b91f167fbaa398ff..104b4c897c53a0af02bf733605001d883f7fe9cc 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi
@@ -150,7 +150,10 @@ &clks {
 &fec {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_enet>;
-	clocks = <&clks IMX6QDL_CLK_ENET>, <&clks IMX6QDL_CLK_ENET>, <&rmii_clk>;
+	clocks = <&clks IMX6QDL_CLK_ENET>,
+		<&clks IMX6QDL_CLK_ENET>,
+		<&clks IMX6QDL_CLK_ENET_REF>,
+		<&rmii_clk>;
 	phy-mode = "rmii";
 	phy-handle = <&eth_phy>;
 	status = "okay";

-- 
2.47.3

