Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436883;
	b=hAy6RmkzDxPwrUILytB5BnD1k8gUoWS4joruyiAKOGCpjPwOe6LV6PTV7j+lbbZjBw+E
	 jVKzPIYrF1ynzhzgYE0cu1vXJSLhUrsETmd1wL2gJEv2mWYP2Yg4h/E73BNsMqq/Ix0jP
	 mlptU9ykYirEcLOUVxkqqnVK4vQDeZHqrVFPubAbP2nv1YzzK08ndjCn3d7om0HhI7m2s
	 t3o++rjJJ8kWE122jeFW6hi4BAfAEvuQTqqk+37TRITzcPhGAvgkQrYphXFyCfoBZiaeY
	 E7RUNF4V4Y/4MsSTsTaCmlsPURW8wVilX2z6JYKiJUEVy4Vct1TKu2MHoEE7qcuih8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=4osYlIqIJuQMQLApITAweZMcyCf7Iy3acxeMmai6kvc=;
	b=RRBbjw/31kRBqWXBgvF8UpCFFsUNVm/ExyVZgmUhAKoAx2Lt31N+1zsQyWDMoXL8uOPP
	 1mGm0967DN5Bm+stA2lwVWdI/bPeBAJsHCnmbJ6+UY+xUEmkG8LVvXA4odcc3oBxCpY08
	 ydGyxfNsE5HDugsM6W6CnshYLo0sz5EHKx7/Q6Vy3l8FkFkBOvf2KNL4vR4SG7V0uc8ip
	 yXECcWeLJrPY0A1W4YkwXV1U4jcysyt6Ii5DKtqHuaxJES2JM+zNwQa1MeX7qJu4utC25
	 E+jI6mImbpZl0k7p4qlTfWX0hMVIY9BarFDWJJ3ygcFpqjpBLo41IGPOfN9eM5vWrOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nRBHxRxS;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C57606A682
	for <imx@lists.linux.dev>; Wed, 16 Dec 2026 16:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3C57606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nRBHxRxS
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b7d0db49c8so278657b3.0
        for <imx@lists.linux.dev>; Wed, 16 Dec 2026 08:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797436878; x=1798041678; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4osYlIqIJuQMQLApITAweZMcyCf7Iy3acxeMmai6kvc=;
        b=nRBHxRxSC9isKfjjEhqv9c/REPMSyfgz1CSeanFP7xyOVdHU/ddXPdlSXFqD5ceTtI
         5+m8/bD2TUnCKfBBepV6Wy9VXK0NK2/d2wV32e1Ejs+qJEQJdysWlzaTZL5dsiijvzpK
         YJJBr825nLg1I1PJoxMJj4dvgEq7sXk//05dykGOetjrzVCT6pztRRqJos/OW/+EZq5v
         xC5swcCY4/jvboMRqd4/Klt1YSCzDXlHK2u6CyA2Qg5EwhR7yFwTTNsx3IRYty5tItsu
         o8QJnmyjaySwQocPkW2TC0T5/4PgcAsqEGrPgZh+dWfsJvYJmYQYsE70ke40bu5FKDfK
         DiUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436878; x=1798041678;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4osYlIqIJuQMQLApITAweZMcyCf7Iy3acxeMmai6kvc=;
        b=Pdjkx33DHD9I0hW3JksgP1v4JlOje2a/kyL0f2QzDh/07crWu2UlMYsLZej1+jMddg
         +YIXJZlTfGH8WYo9+lM+HPvoeBKn5iz8TNSh1kak4vqqQ41UzZWYE58M28MoFF+6MfvQ
         q9qFhnHs6rKsDtRG6Y05RgtKVE4Ktgmy4C6xRyfN5c/oP3/K03YRMdDU+/yQEymw4v6G
         nMH8tnqjXlzUyZU/Ta+z53gOT8kFwuIJxZ189tSAsMqNIoqGKXDAb9eb7651X5/TRRRv
         6yXWfRNg8dSxZCJdbxrOoEMDfEYxL0HK5+lbnhYk1uQJeITbv1NCtrL3XOdPWxkMnyL3
         k3vA==
X-Forwarded-Encrypted: i=1; AL+hErFu2ye0NUQ/0pfynf4IPqCwnhTPvkNbErxC19eXT6rmITTNlkgRhqDIRgT5Fx+oFTwTc48=@lists.linux.dev
X-Gm-Message-State: AB4q+uGJOfLrElBZ5NuhkUskubNTaQap2ENh0KrZiPS8trWz2JlpIU3/
	PegNkQ0Ti5aZJwa6BBTJo4ly2/s98h+YXWD73HKbYiuhLzxqVFjtsU7NtfqBo3NYbwc=
X-Gm-Gg: AZFdTZf07mhP3LWdzSqld4mhk+z+WKY6Uq2gYtwCzUmI2CQ7HjcEFHFoBF66B+1/H6w
	shGrH0Vii8PC5wOEnjmhuzjFFgQxDj786mxA2M5/0H1SOj0wn303rLAvr3SodkbVrVuF7w2AP63
	++wkXIKC1N+w5td1bwvXskX6soIAyRzBkN9gNvsoutAp6wiyDbQ53W9ak3XS4RNVl+nBtToqJ+s
	QP5bcTVfpxtlhNy8yoKvI+LEcuE0SrNbNEbJKn1wGtDWB77w/qesAwb9XzIiOvwfWfkW3fJEiXm
	p6EYx+1udc7utJd7EIYqW43WAqFaTSH8fE8K8Q7Cg0HbDbL6AfFsTVsZ0PC/JGwjMpcxP7ROSXs
	oIso0vVSwkDsGE0Yq5/8okz/TxWaaDkEzJ92NrRalQqyXQdVff+IB4ho8IsmFDVmWlwn+L7N/o+
	VznGoID/LQ/q3SSk7DC7J6i4/aHWy4l9en1xi9Qhz3K/WO2ak2z6GnoX3vUbXBrzFRmaWbgimdH
	yyfIAKXN0g/Rm0nrZ/4S5k4yHDGLbLL9hhzvrt2vw==
X-Received: by 2002:a53:c60b:0:b0:680:dcd:44b5 with SMTP id 956f58d0204a3-680a3df40f9mr995406d50.21.1797436878408;
        Wed, 16 Dec 2026 08:01:18 -0800 (PST)
Received: from [10.0.0.41] ([2001:1308:2722:d00:60dc:54f3:7967:2ee2])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6809503af35sm2151621d50.0.2026.12.16.08.01.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:01:18 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
Date: Wed, 16 Dec 2026 12:01:09 -0400
Subject: [PATCH] arm64: dts: imx8mp: Restore arm,primecell-periphid for ETM
 nodes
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
Message-Id: <20261216-imx8mp-etm-periphid-v1-1-2be1d0f8b93e@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+1AkxZbcpXShXW+dRaxISkii
 Hcv+A7wdjRWZ0OSHZWrN/8uSBI6wTgPy4fqhiSIl9iHGHr1vD1yUf6yFlYvs5valdM73u5GG9A
 JSuXk27k+X8fxB0WkHaxlAAAA
X-Change-ID: 20261216-imx8mp-etm-periphid-d3efb247deda
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, Daniel Drake <ddrake@baylibre.com>
X-Mailer: b4 0.14.3

Commit ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid
at etm nodes") dropped the peripheral ID property from the device tree,
causing it to be read from ETM registers during boot.

This causes early boot hangs on the FRDM-i.MX8MP around 5% of the time.
The conditions for the hang are:
 - The ETM register read is performed by CPU1, CPU2 or CPU3
 - CPU0 is powered down (cpu-pd-wait)
 - CPU0 is not woken up by ongoing timer events, IPIs or GIC interrupts
   (which are scarce during early boot)

In testing, ETM reads only complete when CPU0 is alive, and if nothing
wakes it up, the system will hang indefinitely.

Readd arm,primecell-periphid to the device tree to avoid the problematic
register read during early boot.

Fixes: ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid at etm nodes")
Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
 arch/arm64/boot/dts/freescale/imx8mp.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp.dtsi b/arch/arm64/boot/dts/freescale/imx8mp.dtsi
index bec64cbb3634..96d49defdd9b 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mp.dtsi
@@ -415,6 +415,7 @@ soc: soc@0 {
 		etm0: etm@28440000 {
 			compatible = "arm,coresight-etm4x", "arm,primecell";
 			reg = <0x28440000 0x1000>;
+			arm,primecell-periphid = <0xbb95d>;
 			cpu = <&A53_0>;
 			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
 			clock-names = "apb_pclk";
@@ -431,6 +432,7 @@ etm0_out_port: endpoint {
 		etm1: etm@28540000 {
 			compatible = "arm,coresight-etm4x", "arm,primecell";
 			reg = <0x28540000 0x1000>;
+			arm,primecell-periphid = <0xbb95d>;
 			cpu = <&A53_1>;
 			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
 			clock-names = "apb_pclk";
@@ -447,6 +449,7 @@ etm1_out_port: endpoint {
 		etm2: etm@28640000 {
 			compatible = "arm,coresight-etm4x", "arm,primecell";
 			reg = <0x28640000 0x1000>;
+			arm,primecell-periphid = <0xbb95d>;
 			cpu = <&A53_2>;
 			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
 			clock-names = "apb_pclk";
@@ -463,6 +466,7 @@ etm2_out_port: endpoint {
 		etm3: etm@28740000 {
 			compatible = "arm,coresight-etm4x", "arm,primecell";
 			reg = <0x28740000 0x1000>;
+			arm,primecell-periphid = <0xbb95d>;
 			cpu = <&A53_3>;
 			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
 			clock-names = "apb_pclk";

---
base-commit: 0f2b538a0e6998c94dc02dcd241df4fd668255a5
change-id: 20261216-imx8mp-etm-periphid-d3efb247deda

Best regards,
-- 
Daniel Drake <ddrake@baylibre.com>

