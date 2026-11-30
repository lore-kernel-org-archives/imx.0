Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019538;
	b=mSJUGe5uatgD3M4aC5V2ex93bgXOwoxnIGm6L/AVNFxzW7vR9PZSWLbrCdIk7LJeURGS
	 XKCOoRj0khYvKIZmRGfNboQy0NLApvHX1VqrcknXbIjaGad/WOsiEKRvDyaW/2nUZxLvO
	 O3mAnR4W3tbQX4QZN3dCxfH7iMSFqWaatQfJzTNSZpjDL0cR6+4nr0fi+pa1eOP0YlVdr
	 2hCwmu7t+40zOCZUQUzW4T2KJtEImjn+nrrxbCk1fGP0vA5QxavIIhmNyfCyMoSTbYxHY
	 AM1737kuOUXBOI2GoKt/qXZU8CwPwakKT04Cv5VueWoOvIpXpg/irm0uOw0prq+Bxdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O0v5ArXMW7bfT+IGbXaP5YzOTg1bdOp6RGk68PTjTQY=;
	b=G+Dz9dP/C4gNNnkykGImi2LrAzAW79G19FU4J68To23i56SYsbrcoy1oi2dAcrRfFCtW
	 2649ryZ6OuiFyKaZEPWoQhggIkhFJM2UqurOmVm7PZ2vUg/6mCPTpJoeari7TtWKL17Qd
	 13AWcMyt12QSJKPjS/aaKCQLXwvBiowBDjFXgxVS3enZSDIE8+t2RByVzz8e737CS0j1U
	 LCkcSSGSH2FWSs2BJEvFfvq8aTJhL6pxXSppqQsHitqnlJ3svKQAtthDn1jjyy3h2bp8j
	 dfFJrTndcX+JHQ2hL7+Pp6neQU38DuXfA9kPKbr/INUGJd5CFLRmjgAUOsp/huaFTLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owptlCrl;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE869606A31C
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 06:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE869606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owptlCrl
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b546061d58so3189595c88.1
        for <imx@lists.linux.dev>; Sun, 29 Nov 2026 22:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796019537; x=1796624337; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O0v5ArXMW7bfT+IGbXaP5YzOTg1bdOp6RGk68PTjTQY=;
        b=owptlCrlJUmWvXIigvb1KpFsu+hRX1I59DZ2RfwWX3w2e7LsKApMWm3u2EG+z8a8Uv
         KtDPoQqgW2XAU0KJBli7k3I0EN/3L81a2R+DBNrvJfIInfwIA19tRMv1sbweH5WrZ5m0
         VP3n8kRCQp+eGGvV+gjz1xfyOg+FEJf7NDBTaaGjlKloi0riU11np1MiYRlq+/VLejm9
         OaYjNqFVM88rKAgeKWagmDRRGcoXaDT7SoLfpboS3bu2N973bh8y6wnKj2V06mCYm518
         VEm3CzQiJ8Ry5qUR4rRKFg/qyESeqUY5RGydH4Qn0i6ZCcTZEgh6orDrN2fj60KqhvYL
         Druw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019537; x=1796624337;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O0v5ArXMW7bfT+IGbXaP5YzOTg1bdOp6RGk68PTjTQY=;
        b=GxOoxZJfioiNMNYpcIJdK1rRK25YpyuXRca3tOJ4moQgGOfKF7NkbrLf/KIYV6warh
         I2z+jPgy8DFbyOUlbmM4BanomfE3/IiPpMt/SUWq7ku3E8IZZcUsZciKzvjdEnt63G6N
         XAlCkFIo22VK1pgKDw/GytWAMtHbhXSkirtOweJhSPBZu+KSyjmKaR/JGBR3AZSzrZqJ
         pMUXP+ZQpcl3GOU/xIqLGd04DCOMGwXmf20Bd0Ga4xdyPF6/KP6/EVs3FFV8z7PwNKhh
         lUAjrO/fNpTnpfpBnQ+ERc/TFncCRK71S0gszHRiElvTa4x4OMMlWKdVoGdiU1xxd89n
         f3YQ==
X-Forwarded-Encrypted: i=1; AL+hErFmxb7cItKaWbUk+s90IRVVfQIBmIdcLu/5CmgYSo/9KWUhdHoiAK8VNb0/EjmXucGdFAk=@lists.linux.dev
X-Gm-Message-State: APuU4Z9DS+6hhQkb6QFO/Lxh/QWzAof3cO18DFUZ+DD9j+cjwqeR/eKy
	LdPErmdw80Fm9khgRQuSZAIeEvkfqFgxH9LDyap8qeZcKJS6b9U9o0Y3
X-Gm-Gg: AZFdTZc6X5klCjnePjEZ7rJyPwmeKmc68eAsJQNFqWUpIJrJtDh9XyQvrSftiBI9PkQ
	70EGIBr2ssW5odcaAoRvmcacjp7ktvSTkGkV6sEen5Nm+cpyQ/jhAdDyH8is4w8RnCuwZG9+7pc
	WzmrKeM2JovIqD34JCNXNZjjotkt7jveKz90aF4wpBRqK/LEnVqss/xKDIYM92Aur2mbaC0HD6j
	6eblkw9ex5O56WejV5qWsR3QNScYxykoT9KjMnCY/hnUENI+0h4A0jrFjZDzd/bSU3dNTI8pcBE
	3Z7hcAi2jXqM1MuIAIvvKAQk2GPYBars4+xr2vlstrn6Q7koCCq3Fz8decSFIwksr7pe5CQZLu+
	eNn7k+sXikPFb/SBl9CpG+QEwW+AeSk56qRNnHtIHl+v6MDroULlmNRb9xUaNqZSDm3yv9cJjVq
	qjQ44jeuKa5Dqh04yVH88hs9+cxPRAxyZAPWqjxNH/j90/P894MIjVUz33cWkcCRSLSgxGBzIQF
	rkpxETO3X86vAJ9MTdOpSLP8Uc53f9DHK0ssIkpd2MRDQDBvpLCAZxt/iO1MwI7KhppBeLe3TLF
	HAeZ6WspMtaGayamf2vR0Ib9FyJBtjsGZ5z/ZAKYy9O2
X-Received: by 2002:a05:701b:2817:b0:1b3:aceb:b8dd with SMTP id a92af1059eb24-1b556911012mr30368511c88.38.1796019536648;
        Sun, 29 Nov 2026 22:18:56 -0800 (PST)
Received: from localhost.localdomain ([183.82.31.95])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm122120784c88.9.2026.11.29.22.18.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:18:56 -0800 (PST)
From: dineshkumarv85@gmail.com
To: Frank.Li@nxp.com,
	robh@kernel.org,
	krzk@kernel.org,
	conor.dooley@microchip.com,
	s.hauer@pengutronix.de
Cc: daniel.baluta@nxp.com,
	imx@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	kernel@pengutronix.de,
	festevam@gmail.com,
	Dinesh kumar v <dineshkumarv85@gmail.com>
Subject: [PATCH v6 0/3] arm64: dts: imx95: Add ADLINK LEC-iMX95 board support
Date: Mon, 30 Nov 2026 11:48:17 +0530
Message-Id: <20261130061820.66437-1-dineshkumarv85@gmail.com>
X-Mailer: git-send-email 2.25.1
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

From: Dinesh kumar v <dineshkumarv85@gmail.com>

This series adds Device Tree support for the ADLINK LEC-iMX95
SMARC 2.1 computer-on-module and the I-Pi SMARC Plus carrier
board, based on the NXP i.MX95 application processor.

The series includes:
 - Add ADLINK Technology vendor prefix.
 - Document the ADLINK LEC-iMX95 module and I-Pi SMARC Plus
   carrier board compatible strings.
 - Add Device Tree support for the LEC-iMX95 module and
   I-Pi SMARC Plus carrier board.

Changes in v6:
 - Clarify the hardware relationship between the LEC-iMX95
   SMARC module and the I-Pi SMARC Plus carrier board.
 - Clarify compatible string descriptions in the binding.
 - Update the binding commit message to explain the module
   and carrier board combination.
 - Update the DTS commit message to describe the module and
   carrier board split.
 - Add Acked-by from Krzysztof Kozlowski to the vendor-prefix patch.

Link: https://lore.kernel.org/r/20261126160102.52163-1-dinesh.v@adlinktech.com

Dinesh kumar v (3):
  dt-bindings: vendor-prefixes: Add ADLINK
  dt-bindings: arm: fsl: Add ADLINK LEC-iMX95
  arm64: dts: imx95: Add ADLINK LEC-iMX95 board support

 .../devicetree/bindings/arm/fsl.yaml          |   6 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 arch/arm64/boot/dts/freescale/Makefile        |   1 +
 .../dts/freescale/imx95-lec-ipi-smarc.dts     | 118 ++++
 arch/arm64/boot/dts/freescale/imx95-lec.dtsi  | 609 ++++++++++++++++++
 5 files changed, 736 insertions(+)
 create mode 100644 arch/arm64/boot/dts/freescale/imx95-lec-ipi-smarc.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx95-lec.dtsi

-- 
2.25.1

