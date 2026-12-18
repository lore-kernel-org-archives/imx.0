Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588253;
	b=jl/FYIMS7OHet4RsE90Wxxl0tLmfCj0DJAc5Q7VbkBT7DSsKLulV32cBPbImT0Wqm/pJ
	 1FmnHxBEd7Tj1EY/o7f5WomhDrCXfS2GNaxfdyS0YcW1HlLaSIK1aDsK5qWeOBvdMqgHF
	 KerQ51GmUqUG+2zYm25ne5Es66Vi48tLJjZ0lHgsbl0bStQxMy0BV8+NK/zITJEHRiqeH
	 /0xZ71++mjQOJd8DSOaXhd86+I3IoYoy4z7yGYVk/HegAJq4Gbfez4+OCDx8Awavbas/J
	 CB2sSdgtk14qkiLuxOaiNb8ANqWw61NnrYZ7nerUm3nrR091/2TbbaBvtMpH0IXcMNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OlRzHD1GlqPG08DgtdypBSBN4+H7ygeoiZPRhNCOgHM=;
	b=jd8OnhZ9URRGuFasxSGQBa4KhcJ8R5ZAyLlRD/d8J9ca7jtPPtSpPuw6XACvwNdQMr+f
	 IIiLLFYQ+LSyMaDd6ffUltovOou4Uvujy+4uL7hSSSCUsRcVcJ3XvcSI7oZhZ2eJen/Sa
	 yWNWIHqewTxnfEOTijNTKKbr5Nt0Lse74izrrz77hq8v3zPFmRe+qT8a8U8EXtHOlXXol
	 yOHxeuzKvfu3U+J4GEVMYbHdTqqmFl+qOio5N44qqhC/cW+zXLWn4eJLIPaLRDkx9rtOt
	 bm/1DVP5g/nfYfqu3TdEOroeLCh4jj1R+rCZlyFhsqhVlUFF34SE59hA8ayL+0+IbWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="MNR9p/h/";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0480606A339
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 10:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0480606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MNR9p/h/
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso336221f8f.1
        for <imx@lists.linux.dev>; Fri, 18 Dec 2026 02:04:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588251; x=1798193051; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OlRzHD1GlqPG08DgtdypBSBN4+H7ygeoiZPRhNCOgHM=;
        b=MNR9p/h/PijLz6ebp8MtOo5YVYN2gWe7++gJ2uMEKgMI3DCSq5hF0LUWPZ/1gYq3QD
         2CyUn0BUGNyKnXYarKC3i4qP+/V0GTkcFJwsKGtVmWSjw0/+XnSRyqdsOCI2QaJGdkMu
         I2AGqp24kfqAOzZV/wERAdBGtD1VS11/2/KNJUMC91xzqucbm2baDPA+HN9egMqKUTc2
         t7uadxuCeqtoCH/2+1ePu1Rhq3863zJ0hc33AR6cKHKL+SS4jSGJkVyUYl9iWERigX35
         zL5AOHTxRGrTmznTRSp0SVQH05WEVF8/EICram4FXpkrCcBA12jLfcxtw8ZurMfDYJSq
         jb3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588251; x=1798193051;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OlRzHD1GlqPG08DgtdypBSBN4+H7ygeoiZPRhNCOgHM=;
        b=QvERp4ncE/q02UWrH5A9do6MeCa8L2QBjB3n6gdDM2o3tMH4i62NSlix8sGsUSvX/n
         L9Z228swbTYS0udKdr0i/iG83FrkxFQW7OjXJBnOGWBgzczsOt4eFyok8OrbDbsmZ1DL
         sYP65Q7Be42sLBp7XI1ChOsGYpFVP7w0mEWj1xVadFNmjc83mXu6YfRDKx3WKrbibVX3
         SntAy3qVnBEe8Bw6qjTyGZUGsWUYNzfIAb7jt0cH1sw0U27YBXYudsoC3pHkze+rMDZ4
         MTI8K3U+eYh5ALVfE1zeidO5Mg/uBOPbwVdVmhFy7m14wCgstWxssm/pqUr6xrAs8RaE
         dSrA==
X-Forwarded-Encrypted: i=1; AL+hErFbN+Lvm1McmoiCtixbC0AtyeqO7wC38NQaaDJF2ZanOqMB9KyPbrqhWAhGP3QuuhzqmMM=@lists.linux.dev
X-Gm-Message-State: AB4q+uHnkfJNOIlMGelRD1IXzOFCYbkY9xTGgSlcjjtIAf5/Vmm50TfX
	HAzgXEAk2A40OyJXMboesvHAo3nB4qb15tuctl/P4bYWiudqCxpjapbBS03LfH2z
X-Gm-Gg: AZFdTZexOTJPIrpD30inX5tkumgnFIqF5X+IWdMQ7pNj9EZJXdKM0qYrDfb9bmRt28D
	HaHu9WsHOCFuRwoDexUf/bigpxHvwhT5HwspTOv6mNlaN4od/yoLswJXpU9zaBWVGGpSyv8Cja1
	qdaX+7C+12wBLL1rAVPNIRB7jA+Fw7TA+pAZBa0rMzfYc8ZPQfx2bPTqjXKzlbKX/LpK36osbyK
	n5GJibf0haGtQvoXwvpA5RA5ydeWDd9N94Z5Si0R3fDNSdzoGgXYHoYC8XzbBzvGfj0VLd8b+gw
	Ysin/bBParNqbXzIJhxtA6PlClM1LCXUn4Kqme8HzVkHaouMBLOTzNYbUdncEVWWsjxQ1lH2Qe1
	9Ud8KH26GT1IuQExd6QETx9HEVCoHpfalP61n5yKwWtzF4BVMwXoaLFdhRAjxmc1wVvXDMJaOv8
	ueWCdoeIi+PUJcGbDpSsFnlpY7DpGYLd9j6Ol5QdnmKDNKGETJFLzSewMv1B+yAEOwyOpECt2/I
	10HXMx8/Z0TyLvP43jZFpYZ5e6bV60A8wQwZ9ILU7qNmBK6L+/pqEbAvkyXCBT8t2HUwj4Iifsb
	hfplkrX6kkOin0exMdQOCijofS5mmShGLeP0sTZqwf7+xeW/Xuonn3MVElFTFREVLSGA8K/mSGx
	1rOZ6TW55SeE/x0STezKKqIa1x4PI+abDd1QaFWTIm8BL/EEANfLi1qzsp9mapWYSNIs1DLIAlr
	PVOcEdoSuw1wA=
X-Received: by 2002:a05:6000:3109:b0:498:364d:7509 with SMTP id ffacd0b85a97d-4eb856ac340mr10906194f8f.24.1797588250771;
        Fri, 18 Dec 2026 02:04:10 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6c73sm19799427f8f.53.2026.12.18.02.04.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:04:10 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	natasha.k@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH v1 1/1] arm64: dts: imx95-var-dart-sonata: Fix TPM reset GPIO polarity
Date: Fri, 18 Dec 2026 11:03:50 +0100
Message-ID: <20261218100350.1485761-1-stefano.r@variscite.com>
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

From: Stefano Radaelli <stefano.r@variscite.com>

The reset input of the ST33KTPM2XI2C TPM on the Sonata carrier
board is active low, but its reset GPIO is described as active high.

Since commit 95ae1ad34565 ("tpm: tis_i2c: Deassert optional reset line
before probing"), the TPM driver deasserts the reset line before
accessing the device. With the incorrect polarity, this drives the
reset line low, keeping the TPM in reset and causing probe to fail.

Mark the reset GPIO as active low to properly release the TPM
from reset.

Fixes: 7122bf640f67 ("arm64: dts: imx95-var-dart-sonata: add TPM reset GPIO")
Co-developed-by: Natalia Kovalenko <natasha.k@variscite.com>
Signed-off-by: Natalia Kovalenko <natasha.k@variscite.com>
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
 arch/arm64/boot/dts/freescale/imx95-var-dart-sonata.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx95-var-dart-sonata.dts b/arch/arm64/boot/dts/freescale/imx95-var-dart-sonata.dts
index ed3e2e1b995c..549f1e9b1c5c 100644
--- a/arch/arm64/boot/dts/freescale/imx95-var-dart-sonata.dts
+++ b/arch/arm64/boot/dts/freescale/imx95-var-dart-sonata.dts
@@ -302,7 +302,7 @@ st33ktpm2xi2c: tpm@2e {
 		compatible = "st,st33ktpm2xi2c", "tcg,tpm-tis-i2c";
 		reg = <0x2e>;
 		label = "tpm";
-		reset-gpios = <&pca9534 0 GPIO_ACTIVE_HIGH>;
+		reset-gpios = <&pca9534 0 GPIO_ACTIVE_LOW>;
 	};
 };
 
-- 
2.47.3

