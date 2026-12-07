Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796653635;
	b=sfi/VGQ4Emvubm9/KFNEZyNkxK8CREvju4SjvzO2xk5rLr7AU+y6p2nmrXEAYprXn9jH
	 7B4WkBdcZs3fA2OWXvaHOXhFJHCMjIVVizDJZVTrtKWkrKdf53pz3OjdQPXgCmcgPN71B
	 dsHkdLTMwBqVh/Xzb114w8/I17iXsJRcL6QY+ygyT9nry3M/07hmSRP0x3M0IWhsVUY0z
	 t2Ix7nstqz4D1HWEJ7QPuvTrYM0klA5G/gZ1zxgu7tY6Yb/krRpl03rlkIFCIXHZA6YOq
	 2IUe/Cphz2DwOa7puePdxY+tJ8++/mUoS9XrW9J/rs+GQC//POcAQFWVYwyPE6M5/jA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653635;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=VGn1CuMXezbQJ15rrd7IpSKnM9KUbKLPEv0btcC2oAc=;
	b=ID6jc8gqghlIDjwZ8AmZ8wt2I8CPnyTnljyZErPkpQyeBBHSwc7TK0YyVg9er2lJCQwi
	 pXY8BhP0BpEd4HBLqpLtQJTND1O0pOlVGsT3PlLHukNV8triOoT9gV6f/4qxHenjT1iVz
	 Q+/ggs0Wtxg3iV9SDsz+m3opuOJmr+HinN0KPOoDt1UDwtiXzFTSgiFE6Ya4/XN2hMPrc
	 iaAH8aGBRqg8V3rrZFP2iE9dpDtlrkuFdg5JRNU0IAsMOKe++8XntLXIhSFD9fxqgX4ya
	 ogprY/wc2YHknansvnBN3O40wqU28aFF4SGHM1LoaecFF3jXOS9ME/Q2cgQK+FvYB6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=J5I+A7jG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA81606A330
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 14:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCA81606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=J5I+A7jG
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.4.pengutronix.de [10.17.1.12])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E8FCF20179C;
	Mon, 07 Dec 2026 15:27:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796653621;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=VGn1CuMXezbQJ15rrd7IpSKnM9KUbKLPEv0btcC2oAc=;
	b=J5I+A7jG7gz7e/EyQ07TfdWzzo1O61hyWDiuVD7crk0h9T2ap+tfubq3Fw7SAd2wf1k01v
	r0rxIO1y3Ksta4jOkJwozY7mftG3gCi/mKKkNJoAoYjh2agIEO837Bb/OqIuVSMnYTNRGA
	H1U4Uy3i2JXth7qvMMmQi43Sqk27I54VZOW44o0TyZzG87bBywFy9M58h6hjotyLdeQx8j
	cJe6CWZfcyWx0mRXpOjHSnXyz1qdUwwixTRFvLA9HuiSRa+EHaaftk1fsLQnp4Cct34kFj
	IqIDJhgX3oNoOXfeqB+jxaY0ZdifAt+X6hIzL8K8nRrFs1/M0YkOzwCKtu54Ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796653621;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=VGn1CuMXezbQJ15rrd7IpSKnM9KUbKLPEv0btcC2oAc=;
	b=gU7feoB410s3K0wRQV++iPcM3gBww1ovpPjAl8ON2Ty4+obGerBMcgrUNqb5Wznm/0jiyJ
	A4f1VWUqZv+0nfVkgQrn7DtQSRQVhhRIv+QwG8JeYt0572pcS8oRpJwJ4EWbtD/bUDKHuV
	SiPNf2n+MD8ZPfjYCnf4p/89U4Wnc94QFKBxUoRBZUPSgYDG7oM2kNdnvdRqTccY7KvXuI
	zSVwAfppisfUXNbvgMDNucBAOONz8fHETJeWLeRehE0DJFjBlAj3X1JfLRgXEdRjy83XvQ
	pC+ZxaC2C0+t/Q8yKbF+YTufu4IhC8Flkts5+uWcoo/V4wxaTZ2hPSgM0b2PCA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796653621; a=rsa-sha256;
	cv=none;
	b=FcTAP6mNS93g0elFgtvTZc08LAFIzE27FpN2EdKeGnH5oo/a5WWSV2CKcmimAeYuUTE4ee
	URxU3ttAzBVzQgRfxkXyGTp2PN5H197505MRzMd85/3ktfRtFhFVJyxvznPh77/t6MHnbG
	4mrxNHLrB0aTmDpvM4QcZdhNAe7v6JXF3W49OjGisGFRAnGmtY2DrZM7lvJGNV4M0BXrPB
	2xyg/RsrZfPZKAjzCLTUOSjOrY8k9BoKbUtRrPDvjSLedqEsKYCUvlfSvMH8PQpmIJcmmj
	jN2QkpMMn49dORVmboSIflejaHLFmejmCIwJkiCB0/ntme4Qj7ySOMXBObiaYA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=rhi@pengutronix.de
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1059)
	id D8CF638053E; Mon, 07 Dec 2026 15:27:01 +0100 (CET)
From: Roland Hieber <rhi@pengutronix.de>
Subject: [PATCH 0/2] ARM: dts: imx6qdl-icore: minor improvements
Date: Mon, 07 Dec 2026 15:26:50 +0100
Message-Id: <20261207-dts-imx6qdl-icore-v1-0-60c8aebe9891@pengutronix.de>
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
X-B4-Tracking: v=1; b=H4sIACrCFmsC/x3MTQqAIBBA4avErBvQIVS6SrQInWqgX40IpLsnL
 b/FexkSR+EEbZUh8i1J9q1A1xX4edgmRgnFQIqMJmUxXAllfcwZFhS/R0Y3EFujbaPIQemOyKM
 8/7Pr3/cDYDCOPmMAAAA=
X-Change-ID: 20261207-dts-imx6qdl-icore-8a2e76174028
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Richard Cochran <richardcochran@gmail.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org, 
 Roland Hieber <rhi@pengutronix.de>, Ahmad Fatoum <a.fatoum@pengutronix.de>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796653621; l=882;
 i=rhi@pengutronix.de; s=20261207; h=from:subject:message-id;
 bh=vbTieJS3ojgNmW3eIUDsrOZEx91Y7yGz9hMm7+eQBtQ=;
 b=SktVDU1AcNi9Y+ixmdouRtpS86pME6t0QWa9k9AN0foSnNvnsmV26TXWU2lvaER6MjV8qdrj+
 h72wGr3zTVGBzFcT8HWqtYrmyp4p0Jw6A168yeJoR3JOWfrXRhxMb+x
X-Developer-Key: i=rhi@pengutronix.de; a=ed25519;
 pk=7hK3a66eGgF/KjGBASxtPv9fpQNKixAzvo4r/A2f64A=

Two minor improvements for the Engicam i.Core MX6 SoM device tree that I
noticed while getting it running on a recent kernel.

Signed-off-by: Roland Hieber <rhi@pengutronix.de>
---
Roland Hieber (2):
      ARM: dts: imx6qdl-icore: fix 'clocks' / 'clock-names' mismatch
      ARM: dts: imx6qdl-icore: support SoMs with < 2 GiB of RAM

 arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-dts-imx6qdl-icore-8a2e76174028

Best regards,
-- 
Roland Hieber, Pengutronix e.K.          | rhi@pengutronix.de          |
Steuerwalder Str. 21                     | https://www.pengutronix.de/ |
31137 Hildesheim, Germany                | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686         | Fax:   +49-5121-206917-5555 |

