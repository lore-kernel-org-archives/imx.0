Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.204.71.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584603;
	b=KT9LPTAHDCP3RF99FYmwEoMEGNkzMy2p13yx/O76fGFqW/2pYk+DZsl3TuQyEwvG+Iz5
	 ojyOtfXb5kMxikCWJ4KStAsoQJbG4Hm0duT0zZ4KUhXlGDOI5RBPE8hVymBlxxN9lRlYc
	 YRbuhK248/tWLpo3IL4SgQ/h6sJDp9+lV4EkS5E/YhKPI78n9dyhKAZZotSTTSYquYCzE
	 LFHy7GlOJk47nOFqrs66S5qY0u9jsPxHNcIuZRkQu5wK75dfOTai2wx+1H8ueAsMPjqRE
	 qEt2Nxy6Xj+/rcy8T0BotuuX6YhGlAZwj3uApq8PUjedfJm6V38AlGEgotYFFZr/TAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584603;
	h=DMARC-Filter:Received:X-SECURESERVER-ACCT:x-originating-ip:
	 X-CMAE-Analysis:Received:Received-SPF:Received:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-CMAE-Envelope;
	bh=/QZCRezmTKBCPgRzGTYVvC5uMx8E4QpLTlgkblShFI0=;
	b=b++p9qbFli2oRGOVusAxLKtH3kxqpDsgIqkCh01rAg/+A05h+jKD1EdadBipYmgDTZB/
	 0kHLbuBZyKwriWGqEqL+rzgmT3FbP+GebAde5VVSlhEFzlfiZwMl18DuiZ807SnlquPbz
	 /h1l+Lx+V3LFxgp0puqhwoCkCQ9euCe5e82LnPCu3tU1wbrq492xgy+00wLuXpnW51BFG
	 wgO+UzZ99kimaq5csWf5m5VcgtNWljQyIWv3yF8drv0GHG/aHInooxiZqaVk6iwQx1L2a
	 usPHpHcLQQDIjzXeDmK6Uk1ldi1AAe5lZ18n1wvI8au0D6rurmMYHqJY/L4SjKA9IVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ronetix.at;
	spf=pass smtp.mailfrom=ronetix.at;
	arc=none smtp.remote-ip=92.204.71.231
Received: from sxb1nlsmtp02-04.prod.sxb1.secureserver.net (sxb1nlsmtp02-04.prod.sxb1.secureserver.net [92.204.71.231])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE11606A331
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 09:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CE11606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ronetix.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ronetix.at
Received: from 231.29.205.92.host.secureserver.net ([92.205.29.231])
	by : HOSTING RELAY : with ESMTPS
	id eTqvxbeGHVYepeTqvxdvzO; Fri, 18 Dec 2026 09:02:14 +0000
X-SECURESERVER-ACCT: 92.205.29.231
X-CMAE-Analysis: v=2.4 cv=d6tgWhjE c=1 sm=1 tr=0 ts=6b24f696
 a=LII3X3R592Ck8OAKyCFUZw==:117 a=LII3X3R592Ck8OAKyCFUZw==:17
 a=pUM-KoujPXoA:10 a=zPMjwnpXkM0A:10 a=XYAwZIGsAAAA:8 a=Nq2OQvaBfuekitrF2qoA:9
 a=E8ToXWR_bxluHZ7gmE-Z:22
Received: from mailcow.ronetix.at (unknown [78.142.71.97])
	by 231.29.205.92.host.secureserver.net (Postfix) with ESMTPSA id 889E0CC646;
	Fri, 18 Dec 2026 10:02:13 +0100 (CET)
Authentication-Results: 231.29.205.92.host.secureserver.net;
	spf=pass (sender IP is 78.142.71.97) smtp.mailfrom=iliev@ronetix.at smtp.helo=mailcow.ronetix.at
Received-SPF: pass (231.29.205.92.host.secureserver.net: connection is authenticated)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7ACA317903;
	Fri, 18 Dec 2026 10:02:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ronetix.at; s=dkim;
	t=1797584532; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=/QZCRezmTKBCPgRzGTYVvC5uMx8E4QpLTlgkblShFI0=;
	b=NjzRg2bsIaiC5djGvza9Fiqx5x5PGPlvaCeHMtzg2ge4bpKm8ucoOeyDrHyOQlzfWrKwBO
	Dlc1Gf7L8UEhtzLt3QRGztzsQ3wCVDRUD/lk8Jdgz+iJnrxm9diVo/tx7/jE5J2Clsrqyl
	CwPADth5ClJyeMMs9RX3ztxEZBBdbLQYO7nMCVYCTi9vDh/Sx0iKjDdXYD2ccAc/2w9GN0
	/8h0L/YTDwF34CClxGgv8Z4hTNixUTeLgIiqn54fnX8nVpa9Tb51k+bVtoMJLfHbRb4qnt
	BtNO2fZ7M2rB+ubiAGSKXoOrteYi3XxPk5oqYK1m2k7XsoUdBqJ92WSPnaghUg==
From: Ilko Iliev <iliev@ronetix.at>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: kernel@pengutronix.de,
	festevam@gmail.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ilko Iliev <iliev@ronetix.at>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v2 1/2] dt-bindings: arm: fsl: Add Ronetix RNX-iMX93-SMARC
Date: Fri, 18 Dec 2026 10:01:54 +0100
Message-ID: <20261218090155.931001-2-iliev@ronetix.at>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218090155.931001-1-iliev@ronetix.at>
References: <20261218090155.931001-1-iliev@ronetix.at>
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
X-Last-TLS-Session-Version: TLSv1.3
X-CMAE-Envelope: MS4xfO9E2UFUiWqRMmiBtPkm9sFdP36D3PuWagTptBp+XIW6BUnyJ+dWen/9KUG0CeCVlogYOOnrZAZ/F1NsCmww8AS6p8BNX3QR5WqwoDUd2wwxy8V+Qcfc
 7efoS5C065ejO3+r4CLXfpJezzOJLGYxKVlEP0t8K2oZRx8Kb0Qymbnz7Go7MDfUdIhZt0CWFDZeuH4KRBVzT8c1SZSArWUr/E/bJwInDUN1Rc/fxdswUo9H
 yJlcZKtxuFiBlDlcAmwLtRBL92/pH2SZ3kUmKNqHZBZ26gfRVjJTuhOJcyObIgk0nV3zhuS1HVxxbL2+xC+j3f+6ruWSBHLvBRYEotNSEbe23tZSTn2UB8FD
 i2Jm/L50+CWMAS7gEVtaIiziTuSDXaDVEqmbkxkSJ3ayYg5gNMGo/4zagDTpCtxf4gCUURgqSkWNCqNV4jZACbJnIyy6gvT1Xbh7Qj2Rjw5UV5B09Pjisd2W
 AqEQrhO5yNTAw7JTtCPqk4EwkU7IgJk1JbwF0K2HADd4Z89v3simUlZeVRjbE0VI5MkaFgLvyYB/37yS7C+SuFTLnus2TARHAZ4GWOQiu94pK+qt4ZEYFt9C
 8w8=

Add compatible strings for the Ronetix RNX-iMX93-SMARC, a SMARC system
on module with the NXP i.MX93 SoC, and for the module on the Ronetix
RNX-SMARC-CARRIER board.

Signed-off-by: Ilko Iliev <iliev@ronetix.at>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 Documentation/devicetree/bindings/arm/fsl.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/fsl.yaml b/Documentation/devicetree/bindings/arm/fsl.yaml
index ec0ef6d1f7721..b4dd473794c2e 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -1790,6 +1790,12 @@ properties:
           - const: kontron,imx93-osm-s    # Kontron OSM-S i.MX93 SoM
           - const: fsl,imx93
 
+      - description: Ronetix RNX-iMX93-SMARC SoM based boards
+        items:
+          - const: ronetix,imx93-smarc-carrier # RNX-iMX93-SMARC on RNX-SMARC-CARRIER
+          - const: ronetix,imx93-smarc         # RNX-iMX93-SMARC SoM
+          - const: fsl,imx93
+
       - description:
           TQMa95xxLA is a series of SOM featuring NXP i.MX95 SoC variants,
           designed to be soldered on different carrier boards.
-- 
2.53.0

