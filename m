Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798668529;
	b=cQ3qIz2vh8NBd/egXdSAcTryRrTySL/6HKjIrQwDinhWxmAv/ib9enXSPZchQt0mLPe7
	 w2/WK242H+48zRHEaOonKRYSGLu++8BX9LA2hz+rJHgAH83bn7SFbg87A0fz6bPGtyT32
	 UktZV29Tl0SKAYeqD8Eq+BYLNaqQwYpOiw5PIfo/Ku3HSd3kyWPVkmL3/3DrNDwdOtp9t
	 TejjrpTP+knmfaE7s2SpcsjYYXNZuTrP7NdXIBeF9hn25h9lbdwx/6lr/0VxOt107NDik
	 Q8tJHws41F9r2s1WiA+HjyFtNZWInrT8HQGxcQwlzxYl6NYu1EDP0mc2Idhw8UrbWGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668529;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=Q9YKmOslcnWsxZ5aR91R4KxkYV8EKJropT+l6GdyaF0=;
	b=QdMk+lPHKN/8wa2rWQN0oALT3vj3yk1aIEcrX8mTfdYiisnrGvbE/6Za8XAwfrT4JTmo
	 l023WSZwPSpHHmua8PABZl4NxjmYIC66yTdfXlxDciG2CaFTERiSG/h93MEsNe1ahkxif
	 6bGZpdQnJy4Rmp6NDET8B0hMt/P4q9POylTL4vQjk2mTc6B/5DtaNubFWYxUAnFXmL8Og
	 Yj8u85bxRGik1BRtUEQtokL6u8PJmB0On5dybkFpw9JhqLmYPT7MAGha20UOJiHbR0reA
	 Qzq/ED+se4zqkWkrXY15D4i1NmXeTwHAEFp+LN1Wout4RsUuAubO5Bg2vAw+frPjrfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=kTxIMGef;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B8D606A683
	for <imx@lists.linux.dev>; Wed, 30 Dec 2026 22:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14B8D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=kTxIMGef
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F2E76108AA0;
	Wed, 30 Dec 2026 23:08:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798668522; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=Q9YKmOslcnWsxZ5aR91R4KxkYV8EKJropT+l6GdyaF0=;
	b=kTxIMGefX+kcaS3zT5VSZ20WA1F6Uy5Vuac0cEBBgS4DFjKEnK59KkHLLP8OdbGSTAk1dC
	YrEfoeBs+69ktAaTUf4CWS91mF0TzTV5PQrXFNcSbQhp8fq9xiZUhCVxyt+vNPG9LSDNWL
	KCzVrCl5xLj+mx+lfdv8xROuntTl7QxQz+bxij9vw7ox55GhiAYy/hVhqNWrvPIf6lcoNc
	VtQAY1XZ9STyrEJhkhG1elDqQ2NVJfMzY78X6jjHthCo7V5eXV7AysJExO8rWIfxlWetdm
	nzHeCP+F5q5PxYlhLZmaOa647FmUlJ6RB0hnx3prX+o+Dho76nA17aVjDjZYkw==
From: Marek Vasut <marex@nabladev.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Marek Vasut <marex@nabladev.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev
Subject: [PATCH] arm64: dts: imx8mn: Use C style comments on ifm VHIP4 EvalBoard
Date: Wed, 30 Dec 2026 23:08:26 +0100
Message-ID: <20261230220838.353606-1-marex@nabladev.com>
X-Mailer: git-send-email 2.53.0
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

Consistently use C-style comments in the DT. No functional change.

Signed-off-by: Marek Vasut <marex@nabladev.com>
---
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>
Cc: Rob Herring <robh@kernel.org>
Cc: Sascha Hauer <s.hauer@pengutronix.de>
Cc: devicetree@vger.kernel.org
Cc: imx@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org
---
 .../dts/freescale/imx8mn-vhip4-evalboard-common.dtsi | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi
index 5cb7f0af29c17..9ef2bdefd1dbb 100644
--- a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi
@@ -185,15 +185,13 @@ buck2_reg: BUCK2 {
 				regulator-ramp-delay = <1250>;
 			};
 
-			buck3_reg: BUCK3 {
-				// BUCK5 in datasheet
+			buck3_reg: BUCK3 {	/* BUCK5 in datasheet */
 				regulator-name = "buck3";
 				regulator-min-microvolt = <700000>;
 				regulator-max-microvolt = <1350000>;
 			};
 
-			buck4_reg: BUCK4 {
-				// BUCK6 in datasheet
+			buck4_reg: BUCK4 {	/* BUCK6 in datasheet */
 				regulator-name = "buck4";
 				regulator-min-microvolt = <3300000>;
 				regulator-max-microvolt = <3300000>;
@@ -201,8 +199,7 @@ buck4_reg: BUCK4 {
 				regulator-always-on;
 			};
 
-			buck5_reg: BUCK5 {
-				// BUCK7 in datasheet
+			buck5_reg: BUCK5 {	/* BUCK7 in datasheet */
 				regulator-name = "buck5";
 				regulator-min-microvolt = <1800000>;
 				regulator-max-microvolt = <1800000>;
@@ -210,8 +207,7 @@ buck5_reg: BUCK5 {
 				regulator-always-on;
 			};
 
-			buck6_reg: BUCK6 {
-				// BUCK8 in datasheet
+			buck6_reg: BUCK6 {	/* BUCK8 in datasheet */
 				regulator-name = "buck6";
 				regulator-min-microvolt = <1100000>;
 				regulator-max-microvolt = <1100000>;
-- 
2.53.0

