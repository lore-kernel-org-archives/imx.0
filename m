Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796946524;
	b=lBQvH7zuTWyu1+CYA8Xm/9tEkb6sSUU4R9AsC/6tdnTk4TXmujCArGmn27hXV+J/tEbZ
	 Rqysd2tiq0PzfOZryo/84LQFB//NQSXBZ/2RlQKI9o5HQJhb69AD2m2gKjNGGiZK+ywGi
	 KowmNJbiWoDASaoD9QTFmsN414nhCpdb6+CRH8aRgjgImXl0vuiiilpu1zdEobMAJV5FL
	 qkHK/8jD4/PaTuknyka47P+lc+By/8pVY1/Kve9HGEzlTx2aprpgNmvjV77lQmJdfo8qs
	 IGHJYSwZkAUixoHMz0OD0VeAv5W14jGVMp6rGtkNPkScYIlQNtcCKDq7dwVCA5E3g1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946524;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TmKSEYfdYsU8UB1N77LyVxhIGbUD1lQeKTrMa+ESL9c=;
	b=EV5slb0lrjv8EwmOKtKpIFZzkJfpYVhSAqkW6YiC++wLUy6fnKDP+H9wIiCTi+HeT6qe
	 j1hcUJkr9hI5kVBakv475HuhoodVb0v+ddbyeTud+lIYN6zLqW0932oaVllq5DGo7RI7V
	 mMg9P42rmjZfEBVCzTgFzDtlczKc+V3I7jI2dV30mJzaOUP7PcnNyOx8Xt9AlKxTldOUw
	 nTvpgRGOqGU8n1hLHav57SntXo/UVVG5A8GQSFbujbnUoSDTM+uu9n5MKzhQlJFMVnePo
	 iVYVe2rVQ7+smVhGUV4EVp0gGCDmEWAmG7g+6WgMGzJ45jSFGUh18tC/eNQqz+UkovQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iaqMNYGL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF320606A32D;
	Thu, 10 Dec 2026 23:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iaqMNYGL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796946523;
	b=gQNkrW0xSGmLi8/QU6+B3albVWTF5Sv6W+pXMy2XTLOmnX9ET+3t8uqfDdL4p8oh9r9Q
	 xFnNDXT2nBWYlbAsASgVaxM2rTi4+XQM27N+ER9zWvpKFWsLSS9Q8/5b50gWoINg5XD6K
	 Tm0emtbzZgY9HGjDIFnH4S6C1/c01Ou6OAWA7HnEAYjSuP7cxZvGQEk9yzGYiLYW+sZ3o
	 yqf3IEmU+LXSl8eRev5BxI7SxwodVL2pN+bg7sXs4/brL4NlHjcLH/xlTF4SPU1XEtn5y
	 vq9EqocEIOlLaQQ51JEwYQk1Gtg79e4+kOQroNxFBiRFRkzi2RbQzAWm9Txq4B3Fi3w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796946523;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TmKSEYfdYsU8UB1N77LyVxhIGbUD1lQeKTrMa+ESL9c=;
	b=OBZaHrYDFIJbkG/jlpJD7yYA19+dYGNls7B4wWfdVLDbOrtLLlNp8WP26n1pUqbQlxki
	 m8X0Z3J+/G1e+nsHkG5runU4ZXqum/qey10//mk+NMV1MTz5d11Z6/MrrkuRUj3wx9ITS
	 i9hagltHVU1ha3fKtmByIrEPx57SJRgDDhBwf+HQHIjHLcUu+26KStI6tm4pYU1LB9Bxx
	 /HYUHOeJ7a+GU73G7ymWf4kpEY1N9KLUlOTDsu6x7s0ZMFy0N9Ojv5lDpteE2wYH3Oq1W
	 9Y1STjr5Th3e6x/x8IyIVCKrR4jMbbqjiljADU4JnrOERgR4Fk4unvI4VoL7Xh1uyRQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D8F7E1F00A04;
	Thu, 10 Dec 2026 23:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796946523;
	bh=TmKSEYfdYsU8UB1N77LyVxhIGbUD1lQeKTrMa+ESL9c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iaqMNYGLiaYPJ3LiLfeBunVo0MWwaha4wfk4AkYlc6CGcqDGywDkEH2/eUWqBIXiy
	 dIqkxRNrPGeMLDGAByMTmwy+Fiufn3cu5V+tDYIOMqCTyakvlwtN0/yKfNa2wEVM7g
	 /FhzonYJLnbPgTs3pt2V2B5sfg9IAxpb+5/1Yak30eDCHofC3QmxxRc1zdPfmnigB0
	 ukRt9NmhMdYhAPYPSmCki3c1K4w1V8LQO2G/YesXWfmTQJjiD03U2SyVfW3ni2cpe3
	 d07jdm33eHuCHn6zv7Ad83zx8W4S0otrNZmo7lmEn27CUkkriwO6yS9yyHNCvkPATk
	 y/RPUoqN+Hf1w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 67C1F52399;
	Thu, 10 Dec 2026 23:48:41 +0000 (UTC)
From: Vincent Jardin via B4 Relay <devnull+vjardin.free.fr@kernel.org>
Date: Fri, 11 Dec 2026 00:48:37 +0100
Subject: [PATCH v9 2/2] arm64: dts: lx2160a: note that i2c6 and i2c7 share
 their pad mux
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
Message-Id: <20261211-for-upstream-lx2160a-rcw-pinmux-v1-v9-2-9a25ae5b2aa0@free.fr>
References: <20261211-for-upstream-lx2160a-rcw-pinmux-v1-v9-0-9a25ae5b2aa0@free.fr>
In-Reply-To: <20261211-for-upstream-lx2160a-rcw-pinmux-v1-v9-0-9a25ae5b2aa0@free.fr>
To: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 Vladimir Oltean <vladimir.oltean@nxp.com>, 
 Ioana Ciornei <ioana.ciornei@nxp.com>, Linus Walleij <linusw@kernel.org>, 
 Vincent Jardin <vjardin@free.fr>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796946520; l=1880;
 i=vjardin@free.fr; s=20260525; h=from:subject:message-id;
 bh=TVYdq7mpFFcDbhrUlByJNGOIwq8gKyLYOxXJie+uUuk=;
 b=l1L8p32wC8s60Wu0Odo/6eCqXrBB3JO25FJ+lTuueLH6oRO9ugIm6aI6EYWppaB+zu12l/s7M
 waEqCFLQpDrAv3fM6GYKTZ3Mok8OpNYTPP0/+XSkJKYTJcw64cPMXCg
X-Developer-Key: i=vjardin@free.fr; a=ed25519;
 pk=hppgLeFpGpKOi7LNwGEZ4jOYofJCoGd4Jf1ltAabiLw=
X-Endpoint-Received: by B4 Relay for vjardin@free.fr/20260525 with
 auth_id=871
X-Original-From: Vincent Jardin <vjardin@free.fr>
Reply-To: vjardin@free.fr
Content-Transfer-Encoding: 7bit

From: Vincent Jardin <vjardin@free.fr>

IIC7 and IIC8, the i2c6 and i2c7 nodes, exist only on the SDHC2_DAT[7:4]
pads, and one RCW field, SDHC2_DAT74_PMUX, muxes all four of them:
 - 0b010 gives both buses
 - 0b001 gives GPIO2[18:15]

Both nodes point at the same two pin states of that field. A board that
enables one of the two buses gets a working bus recovery from them, so
they stay in the SoC dtsi.

A board that enables both cannot use them: the pinctrl core gives the
field to the first controller and the second one fails to probe, and
the bus recovery of one would switch the pads of the other one to GPIO
too. Say so above each node.

Suggested-by: Vladimir Oltean <vladimir.oltean@nxp.com>
Link: https://lore.kernel.org/all/avzGrorxOg2GmYOl@lxl00025.wbi.nxp.com/
Reviewed-by: Vladimir Oltean <vladimir.oltean@nxp.com>
Signed-off-by: Vincent Jardin <vjardin@free.fr>
---
 arch/arm64/boot/dts/freescale/fsl-lx216x.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/fsl-lx216x.dtsi b/arch/arm64/boot/dts/freescale/fsl-lx216x.dtsi
index b0bb7bf94405..7bb593c01bd1 100644
--- a/arch/arm64/boot/dts/freescale/fsl-lx216x.dtsi
+++ b/arch/arm64/boot/dts/freescale/fsl-lx216x.dtsi
@@ -1029,6 +1029,11 @@ i2c5: i2c@2050000 {
 			status = "disabled";
 		};
 
+		/*
+		 * i2c6 and i2c7 share the SDHC2_DAT74 pad mux: these pin
+		 * states, and so the bus recovery, work only while i2c7 is
+		 * disabled.
+		 */
 		i2c6: i2c@2060000 {
 			compatible = "fsl,vf610-i2c";
 			#address-cells = <1>;
@@ -1046,6 +1051,11 @@ i2c6: i2c@2060000 {
 			status = "disabled";
 		};
 
+		/*
+		 * i2c7 and i2c6 share the SDHC2_DAT74 pad mux: these pin
+		 * states, and so the bus recovery, work only while i2c6 is
+		 * disabled.
+		 */
 		i2c7: i2c@2070000 {
 			compatible = "fsl,vf610-i2c";
 			#address-cells = <1>;

-- 
2.43.0


