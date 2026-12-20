Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778998;
	b=qtpqaJl1SZA4HlW7TlSDPCdv6p5SkwBd+uvCjdpmEsk4B9QtEPM5iA/u1qhD3AuRDdiW
	 dQgWbq538nWzYMuZM5sl34C++zjUdhWT1kJ6TmHvnc9ZkxXLLJFG43FVmA6wr2FTc0fgo
	 MiSvuHe9dnOSqD3fL5zKsRA8sgxSWRx5WJKTydLLBcbqmKtgow7pBCdbAN+I1VbGvZho4
	 7LB81PIbqXIn5a6iPkxn6G0gLG3cjr3CphDORJYg5S7/szShcSgOlhahQQcCnE7RYUQn8
	 qYgUijVx7knQSjq3T8Ip2RukOfY2qgO4U8cxW3iRnOJTCWGG7G0QphXpfGU4/wHRjOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OrlDD+VaPT2snkc1mnl9YHbVq9r2DGp0XZ9NMDmPU/0=;
	b=FBGFbxMRYl6Kf+wi37mJ59nM3gWjXxwXpsOdEnuDUmwuDUQ9eM8My4TJqoBuzSLPLCH8
	 8aip7OwR6araFlykpqcn7KQ/WyJg5zm/RneMDxAjin+lbG6Ab1IkKLDg0KriuLS1q/PqA
	 /tQuS21ErNJ4U7BxHuQBRxcFHApdQZyqRjNqPGj/U/M4K6+yfIwdZEPIa/ukrU8F/Nfd2
	 UXqTWt4SAQNsDkuQAX0J8WITugjRrkaJ19c9UlATr5nHVc8KzEn2HH2IroJUj8ro5eX3p
	 AYmbTUKynAEgyTGeMLVr28jd6FsX0tYbLDmVZFywjr7uA/tGknss0TNvhaeb4nt1QaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J/40CAzU";
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5AF606A33F
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 15:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD5AF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J/40CAzU
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f1c5dd24fcso983044e0c.3
        for <imx@lists.linux.dev>; Sun, 20 Dec 2026 07:03:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778996; x=1798383796; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OrlDD+VaPT2snkc1mnl9YHbVq9r2DGp0XZ9NMDmPU/0=;
        b=J/40CAzUudV1Ed556+fD7ymOqdtL6Esi22sfqfq/n4AcTWzR6Nh6bAu8x/PgT4vnjU
         Yl0BQOgz3AOgQ/lnnt+znmDUi65O+J4tXUqQivZjM1UbJhSEjQHV/aGtHNOei65jQfYT
         bSjGY0tE33ceOjZ94rUV7RfRirtAfs5PcuW3isY6NO6dyovTYSVGyVADurURSloIanNK
         IsbTQSltXo/lyDRYjIYpnJztw1/n2C1Od2lhjKacCoJXPx1LW/eAjVea4fMdyqk2Ft1k
         aPMDBzOF0XSKtX9wKID8I+enbgEfhfEFs/bM5psGQoUa48sWS0qLboR+KPOmV84PWnWh
         H2iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778996; x=1798383796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OrlDD+VaPT2snkc1mnl9YHbVq9r2DGp0XZ9NMDmPU/0=;
        b=H3p6iUFP3gB+7SYku9pcpazqjESUMliQVEFKwIXZuXhxz45AaNUZQvzN3BUqt/rJO8
         geCoxLM4Khtra4zstAC+IKNTcabV2GFYivJ7c91Nv25jCNphCAr3XluAojIyhP6vU+9d
         WKumA7Py5LiS6WHH1x7SVtFHe0pwCqo4W+64RkI5Jk+7y0HN+b5GOl4f2atKnPHyjBfM
         n7alQMmzft91j06qTTJIB8nEQqCIeJOv89r8dk/URgHwZ76NixNxa/J+f/9dk5P6sGXW
         rjdnq0oXEdvkzpoFVNtH2ThKXxinsoWWt8sxL5ybZnvLVX+iZX6YQVIIjBriDFL/WaEJ
         S38g==
X-Forwarded-Encrypted: i=1; AL+hErGbBRMc/+1HwkboXjeXBM8wsydgtPx+IIEk/cbR5mxoBpsv8H8wdll+2t29gqbiYrlN+44=@lists.linux.dev
X-Gm-Message-State: AB4q+uE1e4lmj2dX1W59zP+b+XcV4sXeO1NXPmr/bP/78yXsauf/A/19
	qxUXiOt+gt+olELLCBRqt9EsrtjzXj3I29lL9NrCSp3BOsl0UMv050UA
X-Gm-Gg: AZFdTZfN1RVxAlRMVXBnj7OgyJBqVvqmlQ/1yf0kUJ/TOtnRPwKoBhqh3WFI8xQmV4G
	u1oLdJDitrrdzX7w2Tn30eIQB0qAoNA6GT+VLgkUt7OLIzYMKiMXRolD+7E0Cie6Op2cXbVp2jA
	qjiyDrkn19Egl1W6LnAP3gRKYLIktAADQ7va9IZ/OTyQqWNsV3/6dNKwsfmK46YIqLl67C1au6A
	p4PICrlP5cbEOYAbX1/CO7btgxjKMlqeIrS1+vdPbPvBQxZkJSSqFXjH5dT04kQl+00WKAwvxmx
	7UyaKpwASXKnTIFjh/jNPnVUPNWCO6bzqVqxz0JNbeLXHpiAavZJmOdBb/ul5OkEu+U22AaGg1C
	cA9aXb3ZertEPzo/J+lMjr4oAT/VdhSThTrZdZn4xpktc9zysNJU8/28v1RKbpvb82Vi3U4LcIP
	dUhTbPtoqcU+YSJMxsD8MR7sdi7saLUoHArZ5aZ3VbuSJQvtCWOfcPOciafHhSJtgbbr37dU326
	Qq2w/JtyY0hY/EK2JRuE3+Xv6ymktDUYWh1XmqU81gdXxL5j4/7g/EBI3Q4DefSAMUWEooZT+IZ
	BPCfQRfsXinbKq+zCpn72M2u94Dkx6cQpEQTgFApbmbujQnRQP0RWg7ZMOjeuQMH4R+koIy+JA5
	Z7g8aeaqhnp026JfDcw3dvUH5lMTGHT8wtHhtUpKt8B6l02UJiXcT+fRwIN13mkwomHyLQUCT8n
	OwPkYU9Iwn00suPsiuVVRQhw==
X-Received: by 2002:a05:6122:3127:b0:5f1:ba8b:f4ec with SMTP id 71dfb90a1353d-5f1d89592e0mr1155572e0c.5.1797778996495;
        Sun, 20 Dec 2026 07:03:16 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a36b2a17c2sm455766241.1.2026.12.20.07.03.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:03:16 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de
Cc: linux@armlinux.org.uk,
	kernel@pengutronix.de,
	festevam@gmail.com,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2 5/6] ARM: imx: src: bail out if of_iomap() fails in imx_src_init()
Date: Sun, 20 Dec 2026 15:01:09 +0000
Message-ID: <20261220150110.17055-6-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220150110.17055-1-davemadmaxxx@gmail.com>
References: <20261220150110.17055-1-davemadmaxxx@gmail.com>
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

In imx_src_init(), if of_iomap() fails and returns NULL,
WARN_ON(!src_base) only logs a warning and execution continues directly
into readl_relaxed(src_base + SRC_SCR), causing a NULL pointer
dereference.

Return early when of_iomap() fails, matching imx7_src_init(). Also check
for NULL src_base in imx_src_probe() and return -ENODEV so the reset
controller is not registered with an unmapped base pointer.

Fixes: 0575fb754dbf ("ARM: 7198/1: arm/imx6: add restart support for imx6q")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
v2:
- Add Fixes: tag.
- Return -ENODEV in imx_src_probe() when src_base is NULL (Sashiko review).

 arch/arm/mach-imx/src.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-imx/src.c b/arch/arm/mach-imx/src.c
index e49525276..000000000 100644
--- a/arch/arm/mach-imx/src.c
+++ b/arch/arm/mach-imx/src.c
@@ -172,7 +172,8 @@ void __init imx_src_init(void)
 		return;
 	src_base = of_iomap(np, 0);
 	of_node_put(np);
-	WARN_ON(!src_base);
+	if (WARN_ON(!src_base))
+		return;
 
 	/*
 	 * force warm reset sources to generate cold reset
@@ -219,6 +220,9 @@ static int imx_src_probe(struct platform_device *pdev)
 {
 	struct reset_controller_dev *rcdev;
 
+	if (!src_base)
+		return -ENODEV;
+
 	rcdev = devm_kzalloc_obj(&pdev->dev, *rcdev);
 	if (!rcdev)
 		return -ENOMEM;
-- 
2.43.0
