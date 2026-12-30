Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649571;
	b=DqfFe2rO5947We3UZYSGwr1C+B98EuSeyMLpooEEx/YxLFwNO1svB5sbicALe9RwA4TA
	 NOSpuCTf7p8xgcdxT0VtCnZh8sYPE0kSFMGiENfHkwRVsXYb6VEoDp2HBJMxNujjyGekx
	 +VPCE2fghMjrw9uRlfww1GjunfvzhL1cAuH1GjFBTXkCi8FZtbG8Cr/E1mOvwpdZ3E+2k
	 MkRXsgj7MVnpLdhI+XpaaEuecFcgQsvE0OY1nNk7WvCLf7z1aF5FSOYsBY0qKD1VoJdHi
	 VEyX532B95qK005mLFRRmJX1fs1/YqkwEFIUBxwRriS7sygOsCjYqICgNDsgza6i2tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6dr7+0UuTS307wg0prnnXHWBYD41FlGOhwlGRB2+i1s=;
	b=OPvcFHD9hVrKGeTp6ZttT9fGZ+70ARXVsuVr+Yg4QBvXu0egNSdWZcMD7SPLdLrWAJvI
	 lVuhtZwIdfbGXwhXxAVh1+zDJ5M+avrxTO4sn2UGghI0e2B9ATCo7R/is3C+c6ViJfJPM
	 OmXlEY19CFvH/MStaMlAwwq10VfwNUtEssXWqNclHkjVkkRikArvtYdj1LsNW4W/5yVnQ
	 wqxM0/jW2LqQ5HTz3P3xOwfdAHnxGhhuxKL+/zTEBTdJa3d8nWidLdfQinhEJpwjzjCzF
	 okW2fqV+XWhMrrTK6ib20FhQBb7rtfEGqCa5Uu0eebECmKwGs0fVaTF5PFPteZv8FPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sWZP+Rxg;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74CBF606A68B
	for <imx@lists.linux.dev>; Wed, 30 Dec 2026 16:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74CBF606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sWZP+Rxg
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso48656235e9.1
        for <imx@lists.linux.dev>; Wed, 30 Dec 2026 08:52:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798649570; x=1799254370; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6dr7+0UuTS307wg0prnnXHWBYD41FlGOhwlGRB2+i1s=;
        b=sWZP+RxgYq5sRWUlgnt/JtE6BoI3IYb4HxEB3D+dLZKEx4QU+ENqnrsQflhxD10I/c
         5eA4l0cjnTAEtvlTRW/ceDLe2IrLPxUVSZUaFDi4wQWgbqXyyBb1CymmYZu5RWVFLwF6
         af2OpJaXhoLiVobX7g39GLQS0vTJg++t+0QcpmBAgSsSkxf7hiriwgRGlOucyo7+szd5
         5mvmQqjx7dmsKBaSOyYSvdFYHmYr522WsXxCNnkHAPDfQwRS/Eq330ib36QHlPzVpXkV
         hpuLYBbWw6vkGA2cLSSV4XaS3sGWXI3inPiPy66by2ijtZ1veYuL9n4RR2que0hMaKpe
         nFGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649570; x=1799254370;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6dr7+0UuTS307wg0prnnXHWBYD41FlGOhwlGRB2+i1s=;
        b=uQBTTFefoGUmP6Y8xVz9Is7dwmR/GNM1BEZbwpwJROTjClEjqTSrW+8qOdshgQ6hJ1
         /tvnVWfVn/iv33L015Cs/NeYRoWqz2ksgxZZt4EFMbnHypva0jN8a959ffU2B4bqWbXR
         qLFQ9C1omn8sxP+gaNK2UXH70gGrQJKKnU2XsgxX5iOUuDbAU7/rDVk2dsOLSq7fsb+1
         V7Q+eLC2jyjna1kfnqjTyxfpjRkV6heTqMdme0AeSlm6o7Hlk39eF2ZElQFTWe+8d0CE
         J8r8ygHeJ5t5Zxfr20AfSWdVv+oYVgqcLc5H1RChBdetT+ssefjeZblYy4qSHrbqDmw3
         41SA==
X-Forwarded-Encrypted: i=1; AL+hErGEBxoRpEiF/e6w6Qhpr4XgW2gZGpLXXFONmII9dnYPguNut6EFg8wOM9gtUtvXgd+5mR8=@lists.linux.dev
X-Gm-Message-State: AB4q+uGh6a60da0iMefOgDwU+4/xyQoTm7NiPqRP2GjyF9J2SAaFBTLU
	UdZq5f/KTtIOPlhlPCm6b7ab+R6EbW79naTfEYRVQUdY7FcjocRaqRLz
X-Gm-Gg: AZFdTZeCEXI7ojqjmC9qycVjOtWQVVchr7u8QbllGlWD/UhLwEru9o29VHBssgmBjPM
	9V9GL9bWhiiA5HKK3u1UAmLBhTGGVkuqn/m8SF3myCZKyiDkmwmS+in1s0y7Zs+mcHx7+Z9C7wG
	i1vanzYLByn07NSChsYbmxnu/3R+lTKx+f/dhptZhvr9V1c6o2YOtQUfoLbzuW4YhGzACiQItqr
	6uyO92kh4WwGxCgoyDlxxgm1OqeeTv7ZYiS9eTE7vchiuwgh5f40yUHvzjz4QgtLDokxbQ5yT/d
	YQDYIl14ZWNomGOYSunKc5X3FfU0yp0UwFaDeAdCW1KuQgU831Slb1Ut6vlXUFwkKEvWtwsaNYi
	lgFXKBSpPikJjphGJkmixDouOVaLMGN16Pvu/HdzvW/4lGXgiSdYtLrFyPpmDV76poDdrMzYVJy
	VADbgZwwf1ma5qOTVwV/L8F0Wr5p5g3MxjmQGKGWDSRxqG659pGVvUj3MCbnGwFXXn7buTAZPVE
	D+avzPWxBOq+UwW77ZH2kKnTbf2hYAk1wbY0XqWR/IcobfgcVlpmeTTmttf32UV7GXMQu7x4B8z
	xUABcA9XGoe3KoWqtFvUIJP81Ns/VrVo2NcA+YCiRXzt7Wm2vAnxw+1ZqYPQFojjusyAlDKR9Pi
	yK3tnQ2VmOxbOLAgydiXL9u4ITiOy3SW05dB1glUtLvuPIvPdgLDB8J1bWqyJ0LmeKToij6HWxd
	o8r5QHOsRu7cCp
X-Received: by 2002:a05:600c:3492:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bdcf8e56famr428273415e9.34.1798649569630;
        Wed, 30 Dec 2026 08:52:49 -0800 (PST)
Received: from bojack.localdomain ([185.2.144.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm496283455e9.0.2026.12.30.08.52.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:52:49 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Josua Mayer <josua@solid-run.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Maud Spierings <maudspierings@gocontroll.com>,
	Benjamin Hahn <B.Hahn@phytec.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Shawn Guo <shawnguo@kernel.org>
Subject: [PATCH v1 0/3] arm64: dts: Add Variscite DART-MX952 and Sonata support
Date: Wed, 30 Dec 2026 17:51:46 +0100
Message-ID: <cover.1798555375.git.stefano.r@variscite.com>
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

Hi all,

This series adds device tree support for the Variscite DART-MX952 SoM on
the Sonata carrier board. The common DTSI describes the hardware on the
SoM, and the Sonata DTS describes the carrier wiring and peripherals.
The series also adds a Sonata variant for the Cortex-M7.

Patch 3 uses the remoteproc binding and driver updates for
memory-region-names (ebb21cc5d1c0 and 8396089f91fa). Both Sonata DTBs
build with W=1 on the base below with those prerequisites applied.

Thanks for reviewing, and happy New Year!

Stefano Radaelli (3):
  dt-bindings: arm: fsl: add Variscite DART-MX952 Boards
  arm64: dts: freescale: Add support for Variscite DART-MX952
  arm64: dts: imx952-var-dart: Add support for Variscite Sonata board

 .../devicetree/bindings/arm/fsl.yaml          |   6 +
 arch/arm64/boot/dts/freescale/Makefile        |   3 +
 .../dts/freescale/imx952-var-dart-m7.dtsi     |  68 +++
 .../freescale/imx952-var-dart-sonata-m7.dts   |  71 +++
 .../dts/freescale/imx952-var-dart-sonata.dts  | 467 ++++++++++++++++++
 .../boot/dts/freescale/imx952-var-dart.dtsi   | 337 +++++++++++++
 6 files changed, 952 insertions(+)
 create mode 100644 arch/arm64/boot/dts/freescale/imx952-var-dart-m7.dtsi
 create mode 100644 arch/arm64/boot/dts/freescale/imx952-var-dart-sonata-m7.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx952-var-dart-sonata.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx952-var-dart.dtsi


base-commit: bb478272f99552bec6527344074eaa6811bdda1c
prerequisite-patch-id: 143f641804a1dbce61e7b35f686e07709b133544
prerequisite-patch-id: 05af0abb0c658f1a502d11505e71c2110d26c414
-- 
2.47.3

