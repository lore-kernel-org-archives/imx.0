Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647881;
	b=JRCLe4SoBLdgphTFyl+M6IWK+kjoM0Suya/9BjPEc/2QhetdYKF78BqEVCVrLKPTCND4
	 x+afmwvV57+wHb9QwKmNOLiG9yZfKPQRBf57QrTcuhekQGzwnO/OmxJ0i38oT1SlK6LJS
	 gh3OinXC32iIma+ovk/nm5wLQ3NRgloUb7lkHWD3Jp10tnv+FUZTicZs0G90RvH+1xjpL
	 EG3NTDCTA+t3LY4uTszZ2Tbdny+tDDzffjoxnU45bRFbypAzDc6wvD16JvWOsTpiKG5kF
	 7hPbS09e8dLb/VApFu3FcyniKhobpgukS9nnX9ySB9765RacXKfjiG9PfNfeRGJdjaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+rs6oCwVlrIdzchi4q23YtIiHFTAvNDktchlsJmi7Z4=;
	b=eLOPxLdKiE9kOMF/Yny4wGC1SyUlhL26/JmGXr7PNDCLXJ0lU4I5LPXt62QzOW2/M3sA
	 MMSpZoo1TNNM55JtJi9tHyDzOg6n/f1jXZSaION0hLXj3FZ2Vjse+Jr9KRxzDoMAOjv4C
	 iG+rzVe/pvx3/CpAa/dF2Pj8zt4ZedOoc10OUMUKiKYIoReCXJ2/ec8RV+SLi3aKxCvnC
	 qIW1pR08rcnC+heJLIq9tgywtIJod6a0DN2S8JSpuWyNoFVD31IBaMwD5eRJCHH+YA4ma
	 dkiiJC7rds4b8GlwYQ3me5VJKuJXk9Te9O6EVpvxwSaYJ2a0algTtC7oCAltCQjqrgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IeRbHncu;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC500606A31F
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 12:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC500606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IeRbHncu
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso21814075e9.2
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 04:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647879; x=1797252679; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+rs6oCwVlrIdzchi4q23YtIiHFTAvNDktchlsJmi7Z4=;
        b=IeRbHncui2IJ99CqQNJJ6QGadN9LSdt616Vj+Lg8EYNFQTMT8MjJhUH90SrmUoEaxY
         Q/tRv1Hh1hOWk5qpqff5iWfCO043ix/d8+MnQWH75YIGN5eMGWgA+8Ap0Tki+HDJAKed
         xZW3qBOUGJ8c1iX/u6AJeEFM67FjbPnlYrTsyPG0f39LC2IX2/78pt/YGLaEFizEn4Vn
         nVhYHsAFdoNB2apoBTsrtdj0q4CkYYWSrctK1DJ1XNukG6rvbHu3XqhA4yXS/ltFD0LI
         QrF4Q0rr8bq+a/UhOYKIhBRmTkdXVAEgISIkQxOff1tiSYIlxcPHBf4eibNHmXJRLMHR
         Nfig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647879; x=1797252679;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+rs6oCwVlrIdzchi4q23YtIiHFTAvNDktchlsJmi7Z4=;
        b=A2D1XJgzwtO3QaFejSEOta04rFjgo/rYWLd3/hsX69Lcv2arAiBujPkwhKu/kDr2Im
         IvzbKZPBK5Ne55e6sSqxQkaUJEK4Vg2hWpDY4mBm1tenpyQmFNz6J+HbqLJyNLCAgljh
         RebiSBPX4EoM8fYzBE9eD3IZ43rMhXNBjnxfcT7HjcxYQwgV4+lmvtGWVOVNDcjcF5ko
         AJ8Hliu7/ouRES+q7QXGgEZs0WB5G6grBY3EdiKDCqUraZZNKJMSxjietpElz8Gkls84
         jI5e+AFfBQENRk5XiN9mymNtUN9WZzBXrvIRyqRmS8Vba5xOWs5auFB1/bQS04+GqbQc
         vFvg==
X-Forwarded-Encrypted: i=1; AL+hErHJwPgawmkd8c8A1ljgIDL/eKSNlnwiW1D7GmdruPQkzz1DRHr1UgvdxOybsYLKMHEW4Bs=@lists.linux.dev
X-Gm-Message-State: APuU4Z8i4Peg1v6s9ekSEQ7GP5jqbpLYB0ZEKz8zooz7F4BvKzsatSxI
	1uYxaMScPxVHS0/ExttStpk/TkSofMd6V+T04UD4tQHdpvKsgFAhTqoY
X-Gm-Gg: AZFdTZeVfVfKMT0OO6YS7zY3XEg2i32wuTW+QXMWC7BU7VvNcz8m7PU6t4pBl8WUCxJ
	4eoZYJPgAO+M4TeXDw2RhhsYRMnxszQgESs67j5z1YBdBjDac0qFQR5Fs+QiUSRCdiExTeJA+Td
	GQPF/epmeyDfazWb3qYYR64p6Bd6I1g5HNGTF0zlHs8Xie756ngAFHIMWy70OX8nIN1ZWErlLvc
	TXSVoKQp6apQQHiCmztPc9S4o/6aygE7ntahlkgQ1+/552i8aRP5hAkkqHp6ni9q8UYJ6pxXCqc
	Es1R9IL2VdB8oLpLzpGfL7cEUoPCA5nR1Y2paWzP8BIeI+yR49zsN+jlRIvIeSPOWwNtMdl6mzd
	nuQXHXkuqo0qHtclc2Wtim8fYJKJ4PHgfj9kAEyEnUKAvyKTFJwf+VtjqIVCGGZBVxAtuYhYkPU
	oh6tpC1AsB9pdAuq+R97lsdSAq9xa1sjwUeIk2SkfDCNNdgAKqRaQIvjMbEIIM0huX+k1rnpCTI
	k8IugPRiSxd8UfefdiBi3PNZy5a3p46ocAwojr+VkYdKnXIpwT3fl9HOXl2ABYC4w32TjCNs1UT
	NHL+XOuB6/Ip1wobfNzxUIA8M7jYgcTUsmKwMcGXMDdGQlcm
X-Received: by 2002:a05:600c:354b:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bbeb8d43eemr206726885e9.31.1796647878933;
        Mon, 07 Dec 2026 04:51:18 -0800 (PST)
Received: from salem.tailf58dcc.ts.net ([86.125.23.23])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm530297f8f.42.2026.12.07.04.51.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:51:17 -0800 (PST)
From: Lorena Tanase <tanaselorena3@gmail.com>
To: bjorn.andersson@oss.qualcomm.com
Cc: dmitry.baryshkov@oss.qualcomm.com,
	konrad.dybcio@oss.qualcomm.com,
	linusw@kernel.org,
	arnd@arndb.de,
	luca.weiss@fairphone.com,
	ebiggers@kernel.org,
	michal.simek@amd.com,
	sven@kernel.org,
	linux-kernel@vger.kernel.org,
	imx@lists.linux.dev,
	tomeu@tomeuvizoso.net,
	frank.li@nxp.com,
	daniel.baluta@nxp.com,
	linux-arm-kernel@lists.infradead.org,
	robh@kernel.org,
	dri-devel@lists.freedesktop.org,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	Lorena Tanase <tanaselorena3@gmail.com>
Subject: [PATCH v2] arm64: defconfig: Enable Arm Ethos-U NPU driver
Date: Mon,  7 Dec 2026 14:51:06 +0200
Message-ID: <20261207125106.11928-1-tanaselorena3@gmail.com>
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

Enable the DRM accel framework and the Arm Ethos-U65/U85 NPU driver
as a module, used on the NXP FRDM i.MX93 board.

Acked-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Signed-off-by: Lorena Tanase <tanaselorena3@gmail.com>
---
Changes since v1:
* addressed Tomeu feedback, modified commit message to specify FRDM
* dropped RFC tag
* picked-up Tomeu Ack by
 arch/arm64/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 331ff5827dd6..0565af5624e4 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1089,6 +1089,8 @@ CONFIG_BACKLIGHT_GPIO=m
 CONFIG_LOGO=y
 # CONFIG_LOGO_LINUX_MONO is not set
 # CONFIG_LOGO_LINUX_VGA16 is not set
+CONFIG_DRM_ACCEL=y
+CONFIG_DRM_ACCEL_ARM_ETHOSU=m
 CONFIG_SOUND=m
 CONFIG_SND=m
 CONFIG_SND_ALOOP=m
-- 
2.43.0

