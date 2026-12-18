Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623780;
	b=JarTC6AyxjPnSC6fKENiIw24dGRAz2aQAIUJ6nLo+q4IwAk21LG1cY22+qGqZrpTD7KX
	 EgGufjuIceDQWUd2VLTz3B0fJnU6eICk2QpFRbUWSdkL29m3XIf1hfPAjrXeK8/03nLPV
	 xn90z45eKhdmZUOBLdI2PzcuoihL0CW/eMwQoLyXe3Tb2LwE9CwqPVCgIdtBgIR/ZRUzu
	 Y94ppOhWDqiOj65L9UxRWwa5CMtcXK8CY6Pz2g2o4D1di/AXBWDxV0SHhBorJWJXQ2cdY
	 /2PiFELh3Zsfke0qhOP5WQvuP4bPnL3G41Gde7oov7/cSNJkImnkkeJsrZwSlWihmoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VDu7+oFfhJl68e0B+YWf4G+jS+83aE3Bs4uPJJvwKR4=;
	b=LDHFEy5l3UqtUJomIQlndjUFwwEM6NXy+PxtUzZ11ireeI0rwbA/uC96D56J4KjVUQFv
	 Nmn2tN+mCl+6ZgDDfEyRzOC0GIMsUiHKGWU5+LnSD7/yNGFlN+9GIE1/Vby3vnC5SnWK3
	 XDUCo6IyNMTogq8UQozFUTBkB9hxPdGBLHKMs8hGF2N5tMNsIk9iTJ1fhJSDJ0OAb6jTQ
	 fR6Pc2liet8v6NYJBLly4WyjuFzPeKhF/YNKvhuZRHBAr1BPNWZPwtWwbC522hakv5RUH
	 KsNKnULVMZgTBziD4jO7f69szo+vkIjvgqeDcIa3W+gNf8SFeVSm0OQBImC/ILucmKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=fZsaRUx9;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF7F606A33B
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 19:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BF7F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=fZsaRUx9
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1652162f8f.0
        for <imx@lists.linux.dev>; Fri, 18 Dec 2026 11:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797623777; x=1798228577; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VDu7+oFfhJl68e0B+YWf4G+jS+83aE3Bs4uPJJvwKR4=;
        b=fZsaRUx9ZqdUkF/aObo+LtPSDz6ATzE4u+0fzE4DqV6rxLygP+BuGhivgwSw6rc+ID
         KrtXVeLO+KIBIwYhHpkPVM8RAH+H8gxUx9yV9/pOmXLm+E+6m+x3Z1OFezlyZdwwgR02
         yzL5GvD7pOCtSToxPDJR5qvoe7S3luE4ykG2M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623777; x=1798228577;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDu7+oFfhJl68e0B+YWf4G+jS+83aE3Bs4uPJJvwKR4=;
        b=jotiE4aNmmBsbFvVVMbcVevKN50tW8WM96uJvk5DAKmtZr7XXl2/q++a7VNBm2s8m7
         kVLUYFQxG8rWBppOOveBFfHXfQvcCj+ON2jx+C0arHNrHESkGHWIrzbdwXTyxp2nUGDm
         9CNfrtuV9d7Guq4/K+G9JV7N8RCJpZTaV+rM2kdUXMwjlCjkcJCg1Immo5qTkP2wInLY
         p2CYjZYSihUGe3TUFlLyyTqC+LCa3magrm1sUyTkGylHFLq1aeMV7Jrqn8Q3xT19f7C0
         GR72gfn/h4kL8c11sfrUyIT5GXMzICtk57kzgVD2ZcN2muhnwPJy/fVWWIJWbB/4qkyZ
         2bYg==
X-Forwarded-Encrypted: i=1; AL+hErEjhB5kqtmF334YatiAc/8dPbuw/Tqm5VWq8N78jR3Yo9U4ToPED1N2seBjwd7OftKA6/E=@lists.linux.dev
X-Gm-Message-State: AB4q+uEh+CSuQFFdgMdP8wefteXxlNCx0wuK4PuECRKHLSTbCcZr06+7
	fP0ymvDJqxLdLX1ULTU4GEhsRsialQvi8lwLUHnE9bfjnnFA7qrkfkNse7kMgNIra6c=
X-Gm-Gg: AZFdTZd4/tAKOVB55Bp1eLM0iXebtg5H2OSMqfiBcdpmkt07IAKhzEKRemIT1PG2Qbx
	KxXd5sRsKtku6fIRHkPpLO5lRQTUyVGdD6Sf0cgSb7mNnCDwH1BDWOmXFg+Wz/BzkSciSrY3Urf
	X3eO/YBrk5dW+JaWhSVuUlEMQiwQDJVCbZBd8n3mP10Nz3CtMcoXhG60EtarRWcSvczXE0aaZ26
	bw3o/msN8RhCJfaJ+EcgzdJT1z0qrg+zdDUbsYL0pX9vFidnXootBaO0eJzSe0weR+XMmeFqiwi
	HX/Id3UVxf9v+t32mqNxGKjDQQluJHUPTHiWLwNdFuziuGoLgxFWAeUUtOSk1zYWRS8js+NnhI0
	NUYvilr5t05erKfPaC5YR039h78Kjx5broW8YaaJHqLS/P31zP6zE9qnppCXFy7/Q11Ka5lt3Zl
	mMqr8z5/xwwCFOjbeQhl54VTPxx7Dy7saCqyUvEmaPlt1lKAbp9f2jV7deC0jUhOxHDhzfHN+iu
	hZ/iYrkkAHvWlqPrI69aZgHlYi4EQNRQ2pb1ODtqwIiRCcQd6d98kb/ZmdY2ZbY2ehSPBJPtkJQ
	qvMC/hbkT7hvD4HRZPiuL1M/kE0bIMKXviapxZMmWVFjs0KFXVYKXfZh7jnLF0cpwamkk6FXla0
	dOEmKSOFxfCOPFPh99GiRgpNL3UwtDMrw/Bguh14EVXuB1iICLZvtfdKTNtgOy/0IRWygla9UtX
	T8n3apxcDkkVCAT7x8bR0VBik1oVGgd+Qj5AWiC9rzFg+TGWutpXyeVvfW7t+BTkuJFQ==
X-Received: by 2002:a5d:5f46:0:b0:4dd:1803:25e7 with SMTP id ffacd0b85a97d-4ec1c92bb09mr12901141f8f.19.1797623777413;
        Fri, 18 Dec 2026 11:56:17 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-30-28-88.retail.telecomitalia.it. [79.30.28.88])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea554761dbsm20552433f8f.0.2026.12.18.11.56.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:56:16 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Frank Li <Frank.Li@nxp.com>
Cc: Ulf Hansson <ulfh@kernel.org>,
	James Clark <james.clark@linaro.org>,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	coresight@lists.linaro.org,
	Christian Loehle <christian.loehle@arm.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	linux-pm@vger.kernel.org,
	Leo Yan <leo.yan@arm.com>,
	Mike Leach <mike.leach@arm.com>,
	Peng Fan <peng.fan@nxp.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	regressions@lists.linux.dev,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] arm64: dts: imx8mp: Set arm,primecell-periphid in the ETM nodes
Date: Fri, 18 Dec 2026 20:56:08 +0100
Message-ID: <20261218195611.3026387-1-dario.binacchi@amarulasolutions.com>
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

With this change the ETM driver, when enabled, still binds to the
nodes and its probe does not stall.

Closes: https://lore.kernel.org/all/20261030171910.2822677-1-dario.binacchi@amarulasolutions.com/
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---
The boot stalls since v7.4-rc1, so this is meant for v7.4.

Tested on an i.MX8MP Dual (Engicam i.Core MX8M Plus) with v7.4-rc7.
11 stalls in 20 boots without the patch, 0 in 20 with it.

This patch covers the boot only. A read of any other debug register
of the Cortex-A53 cores with CPU0 in cpu-pd-wait still blocks.

Frank, Peng, is this dependence on the power of CPU0 expected? I found
nothing in the errata (IMX8MP_1P33A rev. 2.1).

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

