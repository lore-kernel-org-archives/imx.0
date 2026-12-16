Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380204;
	b=FLe7OWQtA1EDFQsks7JnEUS/YaaejitadZ7x7IMy4dV4QoJpYlOiYZQcdfUezObLNuY1
	 kAO3wJ0OJSpCgx6poZUVTkXR/sMyAdwviUshbsM/7QyhQJcLmGe8HHgb5edTATxBIl80i
	 dmC+pb3DORYsuTsJXOszByL4OLUzPeMZbDTImyILRZPR+Zbv0UD0KwaPhs/rIDmevteUv
	 hhHmYCH5xpdH+0tK/ws36j1NQ4Y1X3DJdfpRrr2Nu4scj04ImKJE1ECLyxq501QEHjzw3
	 bW8MM4/Q4DNuvNXTFvbzc3nHg+2ettA6VgPNcqye7scah2Z+Z4/UHkuUhRtVHvnKJCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380204;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=qgORKOu3stJUB5O9+Kr1DbJL/FKTbt23O6j7hO/gEa4=;
	b=iOAMDJxTaD5vj7JadP0cbIpViwcWvrE0QgeiKECJwC2wLKge/tvOBrznFLTltGK76SaP
	 5cflmZeigx2PVA+yXa7pb1h9NZ3nJsOIUR2OSNp06LZWePj1Y1nnuBXf31hHrp01bpb/7
	 NmlMw4e/p4Ij7cBY/AagkMqvuwsZCDBNiBqVnALngT2DtfkH6pwaUEFDWl1llmkvdDnOK
	 3m/Ikj71jBBcsCyCii6GVMVSI6wSXCaFplQA6iN9inyOr9MWeKPGlaoER32+JgnKT0nlD
	 dKpRM9x+TEsBvbTGTBxPy+rMMAYVR9WrEtv3x8JOIVoY4ttvz6lDlXWBb2frcUEMfTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a0+IqlJQ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D81606A31D
	for <imx@lists.linux.dev>; Wed, 16 Dec 2026 00:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91D81606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a0+IqlJQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797380202;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qgORKOu3stJUB5O9+Kr1DbJL/FKTbt23O6j7hO/gEa4=;
	b=a0+IqlJQSOw1/f8WkaIsVcdpdLi95GEVVTaybXL0ETgNT2XV7PZrDDTrD0mw2n0bQsLrPV
	72OGVONYCbjSFU1AjrDCRd3PNEN7I8oGKxP1GIc0G1tZWt3pakSbP5pSGYmXTELDZMSz0i
	gWbGx3iAt07O2TwoNh+yrT7OIeqbf1c=
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-47-6Aog8PFZO3K9IVg7lD71RQ-1; Wed, 16 Dec 2026 00:16:39 +0000
X-MC-Unique: 6Aog8PFZO3K9IVg7lD71RQ-1
X-Mimecast-MFC-AGG-ID: 6Aog8PFZO3K9IVg7lD71RQ_1797380198
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so1705599eec.0
        for <imx@lists.linux.dev>; Tue, 15 Dec 2026 16:16:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380198; x=1797984998;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qgORKOu3stJUB5O9+Kr1DbJL/FKTbt23O6j7hO/gEa4=;
        b=XPVMHQtZhkRKdowndF+vHLT4KwqeR1dN3/bkZEtWiWbe3hqpCXXAiSpz5tCEVd5uX0
         LPXrrUU/UptzK/Ng6g9dieSN4kwyaX5nOSxr1auGZbp1UkqXhfgYQhk2ArWuOA3MhZ3y
         tRxRc86/yyKiI6Ch421EmZnrk100I8gH3+4kvhzI/qNGVI+a2tdoJ2thHY4xQdXLQOSV
         kHEQ2S5ya5n/PYggZUJG9dKpf+kNtfF8IGbKEQL7Tmb73j2oiKRZdf7CT+BzL+xqr77S
         aDYo4k6xC1wh8jIh+Tb6+tsxJlHWkuWzMjDn1b5btdn1FlcU/G5fK2GqFJQI6KntF9F4
         nI/g==
X-Forwarded-Encrypted: i=1; AL+hErFdwh+OgLIklZ2F5wancxV8/UNC6r0HjAX+JWmgmAcRh0gKM0qayeIaJCf7WehVMvQg0lc=@lists.linux.dev
X-Gm-Message-State: AB4q+uE4fEscpMsrIaLEIk5gGT2G0b+j3aBDqmR67xv4n5eNYMMeUCo8
	LaxmA188lbBjcV4q2SCa2OYqIX2ckPK4cP3RAdCbSYkxu+iHZ383LpAJb2OV7MYEMpeS+sc0acK
	/Hk+JPbGQ0pgmg29iC2r4NQpycTh1XQ5+X4JBkdiEVD3G5wDjZrR2vg==
X-Gm-Gg: AZFdTZcOsQeWKdRQ5QIH8rtChTlJeDMrFgkHARUu0HFT3s/I20OaaZPnSROcKQtIAdI
	t+BuuppaiEhKS6tG+FJ5LNInAdc9MxUgZoht7mdGK/lgVYGJXDqX6aall/7u5KoWWRRL/K0P2sI
	WtEQHczS2F4kSFaNZfA5zEGDqUAe8CDOOKYLw3YTORAJoFVBvjIz7SPkS81+XNYBoE5894bAg3e
	5O2MYKCvirWuh6KBbOaU3mrpXrcKP3Ba+zTCAx7nCs+LXQJuAvM+uHqRNVaaQIyuAESgPixEbZm
	Kr7Twuz2L6WRoUL0XXSlE12v5W/XcBHk07lKS0J14Ey/UcqcCvjpOeKfdvmljJhqSfq1RCJKmTp
	uFnaNcbPWbiTta5T12TfvF5nFw+7FMs5cF+W4jcu4iAQDFIGMlV35plY34qBIfsbejlFjShMPIw
	SNIkzuNRAgS0vZ0RJ/D+h1BH7CcuU=
X-Received: by 2002:a05:7300:730e:b0:38a:45de:f6dc with SMTP id 5a478bee46e88-38a577b9953mr454202eec.22.1797380197870;
        Tue, 15 Dec 2026 16:16:37 -0800 (PST)
X-Received: by 2002:a05:7300:730e:b0:38a:45de:f6dc with SMTP id 5a478bee46e88-38a577b9953mr454156eec.22.1797380197253;
        Tue, 15 Dec 2026 16:16:37 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb ([69.43.42.202])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm7884798eec.6.2026.12.15.16.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:16:36 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Tue, 15 Dec 2026 19:15:58 -0500
Subject: [PATCH v2 2/3] dmaengine: convert to
 subsys_platform_driver_probe()
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <20261215-dmaengine-subsys-v2-2-3b1313a6c2cd@redhat.com>
References: <20261215-dmaengine-subsys-v2-0-3b1313a6c2cd@redhat.com>
In-Reply-To: <20261215-dmaengine-subsys-v2-0-3b1313a6c2cd@redhat.com>
To: Ludovic Desroches <ludovic.desroches@microchip.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Paul Cercueil <paul@crapouillou.net>, Viresh Kumar <vireshk@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Andreas_F=C3=A4rber?= <afaerber@suse.de>, 
 Manivannan Sadhasivam <mani@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Linus Walleij <linusw@kernel.org>, 
 Zhang Wei <zw@zh-kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org, 
 imx@lists.linux.dev, linux-actions@lists.infradead.org, 
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
 Brian Masney <bmasney@redhat.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=1446; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=glb1tefg6tnOrey05WgYD/KGe8MNed3/UOoj5APyEcw=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIVbwRPk/YrvNO0fANbaMPFsw9vvPjpPCnUZvW/tjdr5
 I8YXJJw6ihlYRDjYpAVU2RZkmtUEJG6yvbeHU0WmDmsTCBDGLg4BWAiG5kZ/ulum3//9f5ixfLF
 /Q01n96z3D/8ovPmmtCIV69M9uvt9Whj+F8ixjB3jm9y150ZUZ/F9iw2/eF/ueFgkN+j3K1mr3u
 THjMAAA==
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: YBUdWPSnmZfQ5v4fuvhbxLdPVEGyLZ-kq4_bNkVmxLM_1797380198
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Reduce boilerplate code in these drivers and convert them over to use
the macro subsys_platform_driver_probe().

Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/dma/imx-dma.c   | 6 +-----
 drivers/dma/ste_dma40.c | 6 +-----
 2 files changed, 2 insertions(+), 10 deletions(-)

diff --git a/drivers/dma/imx-dma.c b/drivers/dma/imx-dma.c
index ca1d08e90a06..edec09a8b4d1 100644
--- a/drivers/dma/imx-dma.c
+++ b/drivers/dma/imx-dma.c
@@ -1238,11 +1238,7 @@ static struct platform_driver imxdma_driver = {
 	.remove		= imxdma_remove,
 };
 
-static int __init imxdma_module_init(void)
-{
-	return platform_driver_probe(&imxdma_driver, imxdma_probe);
-}
-subsys_initcall(imxdma_module_init);
+subsys_platform_driver_probe(imxdma_driver, imxdma_probe);
 
 MODULE_AUTHOR("Sascha Hauer, Pengutronix <s.hauer@pengutronix.de>");
 MODULE_DESCRIPTION("i.MX dma driver");
diff --git a/drivers/dma/ste_dma40.c b/drivers/dma/ste_dma40.c
index 531d1066f6d1..0991f910cfcd 100644
--- a/drivers/dma/ste_dma40.c
+++ b/drivers/dma/ste_dma40.c
@@ -3982,8 +3982,4 @@ static struct platform_driver d40_driver = {
 	},
 };
 
-static int __init stedma40_init(void)
-{
-	return platform_driver_probe(&d40_driver, d40_probe);
-}
-subsys_initcall(stedma40_init);
+subsys_platform_driver_probe(d40_driver, d40_probe);

-- 
2.56.1

