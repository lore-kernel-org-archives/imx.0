Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797666673;
	b=WzfkCOP+da+40DjkQgpupFQBAAXSox+eXW2bgyH0SQ9j+ghKVe2ZJQbDmKNPfX16L5vI
	 iJ9VLYtVsWJzv6a5tshxVftAC7DBj2nQYOiWkCT5SU9940Xx5mwO6nJZY2zM8CKCcR4sb
	 s9z1z1YMV2t/qAecCwJg5kcZ3+t9ZDlgpKA5d278dx25XdtFI6BzbDsFmGpyGGZmJ87sc
	 XVZm9MDCUvoDFPe6VSx1+MYwqAyj4Ra4zoY+412TMRIXafF1FS8dNuJcLcSZjqWfMWQRW
	 QwhBf0SJOEZOHvnt+1/rIZrsUvp2h6M2SYTP+CVw/WH+xIfr5DpWWEXcSfJ3GPthFzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797666673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=az3dzf/orN2SZI0UzlXlxHa4b65yy89JT66QaGWSkLE=;
	b=EwWBrs9gL8ZA2ync1Rzb6OcC05fGaDNE8GCN8vOWtcjDcaIXaLT8eLl1F70HBrlsvMeJ
	 nWf71X2QLycBiAe72jHeuQL4oRIs6ZXpsyMKvzR7ydbROEzVAZt7CyjBMb0fofdxRrusc
	 xadu+3RCHBmoJJJVmU6EY9JJncUTn6MP4zqZ7in8Ef94vs8JsTvtoKPGZNIZ4xK1xO26H
	 HCWpzPwPgdbbDLQtQTLFWNL4EOivSPHzIR21vR9jMnldFVjwIMxD2P8Zn8p3MPeXTBSR+
	 GnbZG0FVuaI1YU9c88Xko/SbuiOx8OPRtZpfqh4GaJcdGAdzbH2n96e3bSBVqgVKzFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=MRpG+YQc;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EBA0606A333
	for <imx@lists.linux.dev>; Sat, 19 Dec 2026 07:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EBA0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=MRpG+YQc
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ed3146c1c5so903524f8f.0
        for <imx@lists.linux.dev>; Fri, 18 Dec 2026 23:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797666671; x=1798271471; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=az3dzf/orN2SZI0UzlXlxHa4b65yy89JT66QaGWSkLE=;
        b=MRpG+YQcuZ7otP8LX/DvG1fBevgdEsYkHOo67UnwcrQ+YZo3cBe7A0+Kgc5O+oIAPt
         Nk8i+6P/i9hnDLP6NPcPNFIOT84SWR8Fe3OpmZEa9IP9gbyj64nfU0hGnqH4twIdkLsp
         WO9h+Ymtal6F+KdzsGFFRj9dp9/rOK0Pk78pQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797666671; x=1798271471;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=az3dzf/orN2SZI0UzlXlxHa4b65yy89JT66QaGWSkLE=;
        b=fz6Z1vbE5UayXrrV7A1BYfBU2iD8nTrvb/l0NivweURnGh0dChCKi4V2kUGRLPcv3x
         QCd+/vlR6GWMZPL+2cZSfeKFefHTcpLtYiUyzMVqxNKkQq+c25RBACQZ5Iu9sFDgKMyv
         9F2R6fBNnDFBn1rkhGPJC2Dg5eT2UBM6TJY6czUGGAw3idy/ygMcLbrZHQzXwfgI8THx
         3Xx8Vt/P4PqBaa55X0Y4kaRquxdJI/oEkwVX8at7GtYVp5PHiKtkzxwjyv/ARo+OHA47
         tro9n29Kbu9OsG3kenmdBqgoTPEYWgUZ2IwFl5subdrqE+/lz4AoZPtrxh83AJ7lImvv
         HSdw==
X-Forwarded-Encrypted: i=1; AL+hErHPWgJ4mBmG98OqSq4+OFRxpH19TyUsNc8wPLQ5E+x7cewwY8KcruF5lxcvVYJgkuIZKeU=@lists.linux.dev
X-Gm-Message-State: AB4q+uFQ8G7IqiJx4xgCCoQZ4FbP76gYfKYCTCL5PlpvAHXuRhP5oKQV
	4pE+LWSjK70g3wZCSNJ2MNxtB1yrhs8cPCJjpq5fFzBkLyRnuSI7+8MvIJQEBagTB8s=
X-Gm-Gg: AZFdTZdT6+4iAEg/p+MWH6rPN5rpnjBd5e0DaLGlzdBakTOeva5GXpTaxH1+pkfIw6/
	rTM/tbaxeYfBIl3Opq6q1Na07TARVTREvLh1jKNCg/LRDFXGtCR9JR+Qj82GnaOx0nFuJeCysDO
	hwdEhVEPSLSQmfSpNDzgRU+Aubux2d0zxhL+QowvBKoZTmOqf7HpVkIcTam8b9zHak3RduRpOGl
	feQ2ZeokM87YUpXrlBhuZSziGRdHOpfARRsVQvQHP6N9CtMl0zY86vZb6qcLZ46LnGRmc2/3uJk
	MUBUVIoHmOXQ2F4vl+2E+4FRj8VI2fSKiN84bgImmSjhiBjgS+ePqRXePQ3KP7IBgSvVff+XUvg
	cTs7erQng5OuMAF8FCbCDTD/76ZJf+uPoMnl+6bBntafE3l+ldE44XBu4lgW61h7eimDZHq7dS/
	8YEHiSfFXWqnpWHSuJMzaq9TTJoOJoVVaykMJ2ToTA2CFTYTRD+uZRdx8ieXpZtbWMXvFc2l8lU
	x7BUeJcYi2Mc0X3sT+z7SSv2N4WNEkkIMC+HmWECpQJFeCDjXI07LhTBBlNxxPcSB38MP4bpDHH
	cJPzNnZdGvZLjBj34yIP7hxLmelcNvuTi9NeaCCza+K9sR89ZWSUoMr1TFBLRZtkOVZTLSNOdVp
	51dyBwQRBWQgj5GEzHDYSfB+1RynREXNilGH/jf4VTL3fJMsC39EMrMSSpc8mE8XCSJMrnOzs7H
	rC0cTnjGry/m4QCz5Dd1XKIawlasUCDAo+Qt4+vRiNhtfkg/+tAs8KiEyjcSsNnYIRa9NlGXQ=
X-Received: by 2002:a5d:6584:0:b0:4ba:18fa:1187 with SMTP id ffacd0b85a97d-4eee37bf69cmr1088134f8f.46.1797666671161;
        Fri, 18 Dec 2026 23:51:11 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-50-119-237.retail.telecomitalia.it. [79.50.119.237])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0346sm2245301f8f.42.2026.12.18.23.50.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:51:10 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Frank Li <Frank.Li@nxp.com>
Cc: coresight@lists.linaro.org,
	regressions@lists.linux.dev,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	James Clark <james.clark@linaro.org>,
	linux-pm@vger.kernel.org,
	Mike Leach <mike.leach@arm.com>,
	Leo Yan <leo.yan@arm.com>,
	Christian Loehle <christian.loehle@arm.com>,
	linux-amarula@amarulasolutions.com,
	Peng Fan <peng.fan@nxp.com>,
	michael@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shawn Guo <shawnguo@kernel.org>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2] arm64: dts: imx8mp: Set arm,primecell-periphid in the ETM nodes
Date: Sat, 19 Dec 2026 08:50:48 +0100
Message-ID: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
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

With CPU0 powered down, a read of the peripheral ID registers of the
ETMs blocks until CPU0 is powered up again.

Since commit 65705b18162b ("cpuidle: psci: Move initialization a bit
earlier in the boot sequence") CPU0 may already be in cpu-pd-wait when
the AMBA bus reads them. The boot then stalls or hangs until the
watchdog resets the board.

Provide the peripheral ID in the device tree, as it was before commit
ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid at etm
nodes"), so that the registers are no longer read at boot.

The ETM driver, when enabled, still binds to the nodes.

Fixes: ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid at etm nodes")
Closes: https://lore.kernel.org/all/20261030171910.2822677-1-dario.binacchi@amarulasolutions.com/
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---
The boot stalls since v7.4-rc1, so this is meant for v7.4.

Tested on an i.MX8MP Dual (Engicam i.Core MX8M Plus) with v7.4-rc7
and the ETM driver built in. 29 stalls in 50 boots without the patch,
0 in 200 with it.

This patch covers the boot only. A read of any other debug register
of the Cortex-A53 cores from CPU1 with CPU0 in cpu-pd-wait still
blocks. The probe of the ETM driver does such reads for etm1. It did
not stall in the boots above, where it runs right after the probe of
etm0.

Frank, Peng, is this dependence on the power of CPU0 expected? I found
nothing in the errata (IMX8MP_1P33A rev. 2.1).

Changes in v2:
- Add the Fixes tag.
- Drop the statement that the probe of the ETM driver does not stall
  and report the tests done on it.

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
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
branch: imx8mp-etm-periphid

-- 
2.43.0

