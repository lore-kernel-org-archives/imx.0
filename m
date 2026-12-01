Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114332;
	b=k88PwWeGc0UyfVeqTroYuMXb+UUBO1B10BNYY7x2cEE9VAaBBIefKyxFAqBvIUEoVQqd
	 FBB1TVjAKqRMPRpoapvDbhLQv6Dv0spxDFMBFnn2aa1Ckp+6oILHUT+JWAZD9IchUPoa7
	 4pBhBFh9Yh4lE5LU0MSRBGU5lAy9aYDQIH6VO0fgnoKfneB+6g1xAa+rr3yaiy4jtW7MG
	 hDWiHbHbbESQaIyGfRPv7lC0u7dFlEEAlblj+gq1quPjU8IB3srleSpHRivJIsWJATIfe
	 xCpRMRnQfy0ziCm10NXLb1qP03y/2DTKg/Wwqk8AJ9eZ5iRm0wKOsV7mcJgNgYCNIFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/UrgNqU/UaI3X8NKDMAtbVjUT4MQwtDcwfQPWErCG00=;
	b=4vXGSn/hfZsgLhNlYD1BBtT8j5HXxFS6AgOxBLLzjaOd6vGaWbgM/nPYbXWeKdciStAk
	 I+u5wZIGdHMMn2aIrr1lXwXBXF7jGlOv/+Q+CzM6avLzExvXSuQe6Iv7+gqT2n3JOkHji
	 fp1WTGpxsznxd53dUZV2GIWmXfUXeg1jc6lKmzZE/0NiOHOsGKOEzei5DszzI8mHZYKgx
	 xgPKkB1h8YdiyWK6phrx99EZRYMkwm5B0hnp619IKPHHP9CCmm//OeUkB+b+Mf86yUipI
	 uck3xV1UsXNru017M2hUAG4kKXfVmRhmXovSehoktdds744l8QoV0v7On0a50rR+VtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qWc0AMz0;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 493D1606A327
	for <imx@lists.linux.dev>; Tue,  1 Dec 2026 08:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 493D1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qWc0AMz0
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so93080215e9.3
        for <imx@lists.linux.dev>; Tue, 01 Dec 2026 00:38:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796114330; x=1796719130; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/UrgNqU/UaI3X8NKDMAtbVjUT4MQwtDcwfQPWErCG00=;
        b=qWc0AMz0/W7nfgoybdoT9CUu2kw2WXRMYTZyp4ut8IYQDL6BvIzu/9wvILNPc6b56k
         +Tep0NIweeZjL+kdwDIfHDORkjDU4WM1QXphzM94SjBwNtjyMzul9lHDsun975KnE7Uy
         vQfiqJ13xKPLfd/HGCTgztX0FMmbYvI9MzUZxVzrnUmKojggvDDRWgNSNy1kBDnmjzIw
         iREqB4VGTCaGkjS+tXRE0+h0c6m2MoU+NgVTPafOdrzx3FhdJlIG8zU2E0XIfeGsuBKN
         8fwtsUfocXve6Ihd7Kt2pIZPB64KBCxgyFG5unij3rrFRfF6j21ilgPYP1UJJkJ5lpfb
         0fgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114330; x=1796719130;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/UrgNqU/UaI3X8NKDMAtbVjUT4MQwtDcwfQPWErCG00=;
        b=khJ5xdidHysr8oUN9S1zwF6cSiz2ZLvGHT1ybHIt0ptddQl0cqMlNqIY90FlS2w1lj
         YQOeWXyDOUmamiT31lsPuDHvu+i4I0rB5Fy6mB+B7+RkGABg4jpkH4G/5KN7+qWI85/M
         eES13rhvWzT5pk2Nns3lH7HjVdpxphFGqq3BWFmZBqBLUNX/sXYAzEnMymFvA9t50+ub
         6aWh4Q+lGiFNBCcXbL1xD/Q9puOW4bcX1Hup02SALMEaT847fX3q/vwcFn7Hsfo0+1W0
         RlKhonBHHM/TJZzQ8ayBALBeDioS46Hotnxh5FF8c9xLhSepf75IZLzGM+Rd1IBXZKOk
         x7GQ==
X-Forwarded-Encrypted: i=1; AL+hErGvzwIQ/6ldJjUxdMwPGx181F62XIrhst90/vX4cAaeaoGVsWGOQ7zXhMEc8TOa5mLPGzs=@lists.linux.dev
X-Gm-Message-State: APuU4Z8QUY/WMpZxYtc6TpVzYGaK8OCVQRJVKDxnD/F2py6CYiMno8vQ
	DI8fjRA6rN8Mf9tXZL6QWgPBJPBHRkx5uC4UKn7PcNSAfWpaldeX5RAm
X-Gm-Gg: AZFdTZe5jmaCV6Q7SOhn8mMgonORZcM2A5p08dpgCRQzIj0OE1X8Gxcvlvok56tvtTz
	KIOzkKefLXTmhYw8Xmm9Sjm0mtms3aiwtbJT1GoHhA9RLRGWDC26MCmQUlP5L5ioM8xxOHyFXFk
	jcywYhH5bIKsHYXFJmEbaQf+y+bERIHGbqpxy3KZ7AmZcR5NEfo35DD0ZD0eKeHPPi30CndcOCB
	/1b869+2ZWmYasyXFFvDWExMHbA5AD97c2eL83/CclHaLc7LapSQXHkffmi3p4SOw7snSCtSRk1
	GjhiXamLpHUv+LLZJUaHStmedA/G0cd7ohAV/JDJgG727RBIrdf1xXu7osxJGT5DZak4ixvr0Ih
	2YhJTtgavX8j5rhJAJYtkPn/27pQB9jGSjE9gnQ997TCyoWArnVaRj2qeiyq7lfHUU2qFxpJiDc
	LY8ZTnt89RnypiDwmgoiMN6E9lMO+QcHLESBY3cPJ9MCfFOEQokJrrkmvIHCGzQR8LVGhxOeeJV
	Dmrmmb3RZxeTaDhIwtnrVf9W4NytWAGN+dKZZftXXakmz/j56kNPjEEwiTptCT+GY7/Ye6BQ9nx
	xIej+E8KVr5oQp2rEXStcnnGNGfw5VJTUY1SfOaepuztNXcRRr/p/7+18Ffaw6A090A+0bfJ0eq
	dHQTTC4FqXNCUKys4C9rUzk0YXaopvB34brX/dwU=
X-Received: by 2002:a05:600c:670b:b0:4a6:30c3:1114 with SMTP id 5b1f17b1804b1-4bb88922df3mr676084885e9.12.1796114329414;
        Tue, 01 Dec 2026 00:38:49 -0800 (PST)
Received: from vitor-21h1cto1ww.corp.toradex.com (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865b1sm1015999825e9.5.2026.12.01.00.38.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:38:48 -0800 (PST)
From: Vitor Soares <ivitro@gmail.com>
To: Francesco Dolcini <francesco.dolcini@toradex.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Vitor Soares <vitor.soares@toradex.com>,
	linux-bsp@toradex.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: dts: imx8mp-toradex-smarc: Add PCIe WAKE# GPIO
Date: Tue,  1 Dec 2026 08:38:38 +0000
Message-ID: <20261201083839.25423-2-ivitro@gmail.com>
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

From: Vitor Soares <vitor.soares@toradex.com>

Add the wake-gpios property to the pcie0_port0 Root Port node,
describing the SMARC PCIE_WAKE# signal (S146) routed to GPIO4_IO00.
The pin is already muxed in pinctrl_pcie.

This allows the PCI core to use WAKE# as a wake-up source, so a PCIe
device can wake the system from suspend.

Signed-off-by: Vitor Soares <vitor.soares@toradex.com>
---
 arch/arm64/boot/dts/freescale/imx8mp-toradex-smarc.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp-toradex-smarc.dtsi b/arch/arm64/boot/dts/freescale/imx8mp-toradex-smarc.dtsi
index f3d21d788b85..46e2c164b56f 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-toradex-smarc.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mp-toradex-smarc.dtsi
@@ -664,6 +664,10 @@ &pcie {
 	reset-gpios = <&gpio4 19 GPIO_ACTIVE_LOW>;
 };
 
+&pcie0_port0 {
+	wake-gpios = <&gpio4 0 GPIO_ACTIVE_LOW>;
+};
+
 &pcie_phy {
 	clocks = <&hsio_blk_ctrl>;
 	clock-names = "ref";
-- 
2.53.0

