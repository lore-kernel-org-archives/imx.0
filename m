Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022514;
	b=NJFqSdROU2I7+tsoObF9PmueLuJni3cpwPd4cgMXOwxXdxCP55/zQWErG6KAdWTWdldt
	 Ltx6KpC4PKkgBfesBPZqC6fzGrwRWF9i1LBTxkpNVLsHZJZeJu2K5TACyhUBoMUwJkhfv
	 80/UNdWDyIaekHhxW1o56RvikbJW6yXlaE37kC3tHtCGOXC/HIUn+Hui+kurmcplM0gy5
	 zEvlwKILPKC9P36wCNfvgEW6U7XZUN1bCrXkRXLEK511RKF3IARTASdAZiW2AzTLrcTBR
	 foKVYKrdQfqsCymaOtvvu5UN/mC255EmEFkwVRJRjH597AfcwsJ8lU1p1PTXSuZ8AbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022514;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zKKe9kfqycUr8GJPgBbCsTjhhTe+UOuCbTr0dcf87gs=;
	b=b/SQ4Zy5gSbcw2vOr0sM7WjPHzaiamFPzGu/RGoIDDYxw7AWz3PTs+l8p8M8A8yXKJYR
	 JTvVFlGUNLn7FFPiDShYLFJxbDMD2nVQkTaWLG52o0ehsKLiPzInxnzebfvB3fEE7BQoc
	 HOs6HphDuJ1MVbrSzyq++V/yN9iuAV6x6nx4Wkl8gevriCr/keZ9suYKoE03cQjR1M1zX
	 7Ip7Dvj60QkLtj9aTeiKndvIoKIbZHCtVcttX8mLJQWi/pab8+xG1ix0EKJNZQoXkf4hx
	 lnzks3qg2C/DvjgyutaX+G8fYcfbHKQew2nuNFdGlhAzS12xM8OZ+uNE0/l1eze0giw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=TqYcDA2c;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC70606A31A
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 10:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DC70606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=TqYcDA2c
Received: from francesco-nb.. (xcpe-178-82-167-143.dyn.res.sunrise.net [178.82.167.143])
	by mail11.truemail.it (Postfix) with ESMTPA id 18AD220980;
	Wed, 23 Dec 2026 11:41:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1798022509;
	bh=zKKe9kfqycUr8GJPgBbCsTjhhTe+UOuCbTr0dcf87gs=; h=From:To:Subject;
	b=TqYcDA2cjmjkuyiVT1r6qEfG/focyf+ooZop6Vc7GTqasfHTYKkuK71kqFuJ7SZUM
	 2ctWEOvqtWVc7SQt7NSlvtd960/w8atbC2lbR8Iikc/P3WKY5iOs5cm+Ll6tfk7d57
	 7WO0CQ1ze/uTsZb/hTk8sSOFsVcA4YRE+R+abgWo5WMKsVw336YRfocRWdAkmppkWC
	 WJXmZ3iVM4W9FuEiSqTOxvtWr0SYnuFcXQub6YuJNRZqOopoH00C4WD4+ZTrkkzGVA
	 zWHhhoQ6YY7sZQuQIN6yLKCP6yl7eoYV6T9YR523GhH+9iTZhKEQdxXvZCprV1PJ+a
	 Tq2gEYXaIyHWQ==
From: Francesco Dolcini <francesco@dolcini.it>
To: Francesco Dolcini <francesco.dolcini@toradex.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Linus Walleij <linusw@kernel.org>
Cc: linux-bsp@toradex.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v1 0/3] arm64: dts: imx8x-colibri: configure pad compensation
Date: Wed, 23 Dec 2026 11:41:36 +0100
Message-ID: <20261223104142.130916-1-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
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

From: Francesco Dolcini <francesco.dolcini@toradex.com>

On Colibri iMX8X the ENET0 and the ESAI0/SPDIF0 pads are tri-voltage
I/O supplied with 3.3V. Their compensation control registers (ENETB0,
ENETB1, GPIORHB) reset to 0x14b0, with PSW_OVR = 1 selecting 2.5V
operation, while for 3.3V the i.MX 8QuadXPlus datasheet requires
PSW_OVR = 0 and COMP = 0b000. Linux relies on U-Boot to set them.

Add the missing _PAD macros to the binding header and configure the
registers in the Colibri iMX8X devicetree.

Tested on a Colibri iMX8QXP on Iris carrier board:
- the three registers read 0x14b0 after power-on reset, before U-Boot
  touches any pad;
- with ENETB0/ENETB1 forced back to 0x14b0 from U-Boot, Ethernet links
  up but passes no traffic with the current devicetree, and works
  with this series applied.

Francesco Dolcini (3):
  dt-bindings: pinctrl: imx8qxp: add ENET and GPIORHB COMP_CTL pad
    macros
  arm64: dts: imx8x-colibri: configure ENET0 pad compensation
  arm64: dts: imx8x-colibri: configure LCDIF pad compensation

 arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi | 11 ++++++++---
 include/dt-bindings/pinctrl/pads-imx8qxp.h       |  3 +++
 2 files changed, 11 insertions(+), 3 deletions(-)

-- 
2.47.3

