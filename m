Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796389067;
	b=GOmIBWyTDLIUL4tXDyPitwXlUOQoHDr8LDS+eF4KomLvLbRp3NiXvPxfBhZIgz3Y3V/B
	 MPag0fpzNTOyHL4t6HS2smKI1skuxvU2NK6j5hlBGhLuFtY/60ZYQO/QKiKVauetUNfO7
	 NWPE/RzXbRWXVwMIzSpLxyEVTQMV65EWb5iXqf/naPZxIhmWRGVUQShE4XjWuxvnptPnN
	 Wb8o7R57HDj64tl6CKW8txTfObMfB+47wbAAZCskbbRrW5mabDsDBoT2T1a8OlDKvHHGo
	 noWZwal2fvhf9DWy76crqhuT0ymbDMekA0pRmz9NPuwLVslvcuZMcFhnHhptLm8WcwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389067;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=36ajKiFoTunDgzs71HiAzVIZwv71SSIbSBNztbziA8s=;
	b=eNEKKg3wMIkoALcgimRMPJrullOwFMAtNcV/MF/Jjgt2ffVvumpKEVjQ6GMdhR1kZBG7
	 Qv/9dD6/5Vgw8En0phPEkN8B5D8X2TvwwX8207j9k8d4oGT7qQK0b14W+kcCvJf/JvK1D
	 SZZbXdPODndz8JO/c2l1Q4iBujEwjoH7uqThy9J6xCftOrVIdBtVYMgYTAaGUgFbzONQj
	 QBxGkfqTl8StadBJ9y+Te+2yDxvOmAhzjditv7HZMd2DsywFsfAsKAXbYFiWaYygiLGPX
	 pD/LaPPk7XLGuINEtrG2nXfBotoJfKXY6qOw+JIWpxTg40HBdC0nY5MF8hWvOkHNO5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDqSwpxf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CB9606A685;
	Fri,  4 Dec 2026 12:57:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDqSwpxf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796389066;
	b=fEP4BAzu3/n1V12TAHuuCe9LGBaGBKZb12GJteaBSW6AaKjGc3dQXfKgBbVJmt55D7N6
	 TgrNwVpkHClDSqKHKzqFLKpeLHlCGV3wnwmxy9YTcrA9eSyQlf1BlmakkhpCRfH9VbDMU
	 EFdXVzmVyNxxIYEeLxYLVD/8kyZLtqtmZtw+kl06fwcSurPFzm5cueMVfAsSadIuZ3xMe
	 9U0fb8BO2q0czKEzInMWthaPPrbDzpSkZBq8sQ3UK+NYFQ+3Y5hD5R5bu6iZZyfEsO9Ch
	 Bza9T7mftIf2FKQajJFM7CmAH51Kn+uVRLKrAJc9y31rYdrstb0YRuKlwvRQ1wAvvFg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389066;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=36ajKiFoTunDgzs71HiAzVIZwv71SSIbSBNztbziA8s=;
	b=XJbTebPtf+oeQLSoosIDvSvzHp3jpX6cidUdY4lkMrFq/MaMftMu50HffzP32ZpZ8XrP
	 30nz5MMvNVWTcJSf6MCoAUuZ4SLxX4OVD5x3Q4T8ih/MPgLiGzJhGoDl6Rpz+hjCgDn18
	 DF7ciYkn6rzS2cemdDAUtmkaxeIk2cOe08y9IZa+rYnlFzuSrKqxs0sJ4sX67q7vzBxqK
	 cX+87K+8XQOMKFOpAbhf90tqWfb7hxlBia36kNv3CZgsS2UtZg3OesIVqhyWhO+l78fnP
	 FL3zNCuDK9nLop6N9zVYZiXaceXuxAd9rqFaq6nCRhJJ/ogeJ/kaFLyCINbywtf431w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D44701F0092C;
	Fri,  4 Dec 2026 12:57:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389066;
	bh=36ajKiFoTunDgzs71HiAzVIZwv71SSIbSBNztbziA8s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GDqSwpxfILrMkkwamkcD/AEi+B/sUAfonda3HQatuAHxPtORlsXUMszSfABmksEqZ
	 4T4e+G9wML3STtw/2XQVsMmZF3HdczYNGVho6Iq2DH9MHn7jDmnaaRld5Hp18numgY
	 71u63bBZoX2AbFu1JgUwTtz01TA90RQHmlh8Sii1HUgJbqk6xhBblYoUul7pqEHSOR
	 EBkZqrAEiW3JO3kS/pZD6ZiQO7JkzG8EjgttaW2OGoeqrg8LAE3GvDIgqQ73Vf21/H
	 fWGuOTyj2HSTiS4Z9/OyNhvJHiXzBTLxDQJLOweSUa+QiwLzqBtNtbBZdW4LQRliph
	 +UeY+PJpaE8aA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 711094DADF;
	Fri,  4 Dec 2026 12:57:31 +0000 (UTC)
From: Ghennadi Procopciuc via B4 Relay <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org>
Date: Fri, 04 Dec 2026 14:56:50 +0200
Subject: [PATCH 5/6] arm64: dts: s32n79-rdb: enable the MRU MSI controller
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
Message-Id: <20261204-b4-s32n79-mru-msi-v1-5-e66f9b0dfa79@oss.nxp.com>
References: <20261204-b4-s32n79-mru-msi-v1-0-e66f9b0dfa79@oss.nxp.com>
In-Reply-To: <20261204-b4-s32n79-mru-msi-v1-0-e66f9b0dfa79@oss.nxp.com>
To: Thomas Gleixner <tglx@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Sascha Hauer <s.hauer@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Conor Dooley <conor+dt@kernel.org>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>, imx@lists.linux.dev, 
 devicetree@vger.kernel.org, NXP S32 Linux Team <s32@nxp.com>, 
 linux-kernel@vger.kernel.org, Fabio Estevam <festevam@gmail.com>, 
 Radu Rendec <radu@rendec.net>, linux-arm-kernel@lists.infradead.org, 
 echanude@redhat.com, clizzi@redhat.com, aruizrui@redhat.com, 
 ghennadi.procopciuc@oss.nxp.com, eballetb@redhat.com
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796389049; l=693;
 i=ghennadi.procopciuc@oss.nxp.com; s=20261113; h=from:subject:message-id;
 bh=H+ffoh//nuXLKJ3Mm330mrsgMf4jP2XIA4mthXV2hPM=;
 b=oevSP7Ozj/1MWoQlkW4QTehj2HhEYt/domgLq15Mz9TBtJktfM8P926RpF/fDUIccSJ9U2taC
 f68n2/8VLQQDOy+E52+DpgRvsBbr1YiUTboRs6ObMmK3n0EIEdLUpoW
X-Developer-Key: i=ghennadi.procopciuc@oss.nxp.com; a=ed25519;
 pk=hNLk4ZpONFOVJg3NdDWRU2LtaL+HBg4W2I1KU0+XBmo=
X-Endpoint-Received: by B4 Relay for
 ghennadi.procopciuc@oss.nxp.com/20261113 with auth_id=1509
X-Original-From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
Reply-To: ghennadi.procopciuc@oss.nxp.com
Content-Transfer-Encoding: 7bit

From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

Enable the MRU MSI controller on the S32N79-RDB. The board uses it for
the MSIs of its NETC endpoints.

Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
---
 arch/arm64/boot/dts/freescale/s32n79-rdb.dts | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/s32n79-rdb.dts b/arch/arm64/boot/dts/freescale/s32n79-rdb.dts
index 897ba24ac03a..005edad633a8 100644
--- a/arch/arm64/boot/dts/freescale/s32n79-rdb.dts
+++ b/arch/arm64/boot/dts/freescale/s32n79-rdb.dts
@@ -47,6 +47,10 @@ &irqsteer_coss {
 	status = "okay";
 };
 
+&mru_msi_controller {
+	status = "okay";
+};
+
 &uart0 {
 	status = "okay";
 };

-- 
2.43.0


