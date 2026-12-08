Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753443;
	b=YGkP6j+QCcogtBB7/BBnOv9I/qBAo03xWm1lNmbbK5WyybY7ypW3Q9nLx5kDQgmaSLE/
	 2/kGRfIjZfQJTsHw+q8xDW/6PQr30UX/InTmLsxELx0Ej6W8nrBza/c0jYls8JxKnkjnB
	 Bux3RGV3Cx3OUfj/F/anoGt88sXlJfzNzAujGYKsdM94yh+lnvNrtFEXIcQSo+Tsbyq9s
	 AKXEyYXj/ERsOTWd1Z6W6mmc9OuHcy00lwzROgFIRYMBuIsJXPfhU8Ysa+6ypF1wsUVNO
	 dtk7vkjaj617pZ3j/IByJxaG9mayTfM3r7UsXBg7E8Asj/zZ5BL/DgKy15RI15VsYuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PqpmE3SlAO2bE0PwlVcZTuVB7jyIT4j/vHqCuf7TB98=;
	b=rOmbJgmKHDQppG64hZLWUOxSE5Z4HqcpUp/Juomjl9oC0izcbohUIWTeYTmv7k5LPEZd
	 eUe2rsytiJ2j0SNvEe8sRXYXYP/rUDSfYPxOQz8pKbw/rMfwwI0weHPlwW7hXDNkAa4la
	 5tjswG4/O50/R2WZZyrTm10THJb1a6L6sQ4YxEda/7D6bAalbjZbdvVK79NSVJdCli9sx
	 t/GQHdQijRjFTcp6Swmsv3SWPAP4OsZietJzQy5gnf9cuis4ot+L9QjzFz2o5wnpdxAYm
	 1+21Ir2NLo/ezkwyhNvEC6ET6o2mk0AGKl36OkHXhfkMLX8ikgGwDcpzI2/f118kRkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0S2bplkW;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63FE2606A33C
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 18:10:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63FE2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0S2bplkW
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so63655e9.2
        for <imx@lists.linux.dev>; Tue, 08 Dec 2026 10:10:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753441; x=1797358241; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PqpmE3SlAO2bE0PwlVcZTuVB7jyIT4j/vHqCuf7TB98=;
        b=0S2bplkWvxsWyf0TtUU/4q2xBPHmpacuikuT8CJmEaAp/H5eIRee5AjDZQoUWX3EOP
         ze5cOiZiVJV+6/VtTrszOQDHD/H8vD6UArvstQVihP2NsNlcOAmpuNT9pscsWOBZd7X9
         p4RQCn1eXmcovn9VQ4eeWFGkSjBJSGYr88YuBBRvjdR9CH3aGWofqX2T2T2bS83I1yfS
         TAfwqUQDhdR005BlHZPkBeE7PXeemrRAWkyxTGJHMJS5gAWmcNn1tHyd1j+yYyw0SUBa
         /+kwuhPWmbmtWa0hdIQDXTFVM9fmnaKz+QSTBz5Vm+eCjOc+YNKe5W0OhB3EtS6xjfao
         8A6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753441; x=1797358241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PqpmE3SlAO2bE0PwlVcZTuVB7jyIT4j/vHqCuf7TB98=;
        b=KPgHNIKlhmu2Shk/4thairQUa2Cn7ATJRqoB6borYFO6Flz1mHwi9aAvTHJd++1mzd
         TGbeKHSwh3hac7lLL2RR7/IQVFjMAZ5kmEbUySilS/UtVJMXi+A+AePNPm3ZFKyxN9ir
         jUovSZKAbULYBNu7q9HR4rjlYxnGCEm1c2pTyuuOpx9rsqxNmuaWpQHMbqXsYWTKCYpH
         HZTkro0IVYB4z0lrdFo2vsCQySzAJhWeZoA1/HnKi4RvgbQ9Y3ESTNzYCX2zV7mtlPfV
         CJhBwHw80tnnBkgO5BSIGEzWQKJTJZlbX0PLNwPKOEAzNcGtLxCBLggmblmSVeu/qybB
         cQdw==
X-Forwarded-Encrypted: i=1; AL+hErHR6Um5dhCqC0cqoliaMGNaNYxJ+QX4PThuoDK1n2RmmXkymFkhJUGoZtP0BmwBuyjxBYk=@lists.linux.dev
X-Gm-Message-State: APuU4Z+KuChRduLPsGTGks5XTnhHC8EWZPSxZ+I3yCR885Wh3Ydj4cJF
	Khj4qeyrtSfE27VZ68PV2iWdsEIkLu521kzBJcUcu+Up45JFdlHw9p1g
X-Gm-Gg: AZFdTZfjtuSK+BJthPTG/86v7QR2xC1gQBB+2nitwDUWEgAr5TsDpyZHEXJlCouQ1hl
	vZ6nW08RUGDnbKfybUJ54nFPVHNPYcsNpSfzlQw1AMsX3T8VnaEmq4mrj1xMTbqhuVU3W3afHan
	dvGGgcCJzm/KslCRE1KhmIzQYXOQ6bzWvXopvaeTagcoBTMGl3feqBnt/ZGxHpvfdDKfvNiiSNg
	pMuOzO4slW5nVa8HZxgYh82xWRvk/I1yUAUMKptiP1phGEXpi4uZvUaNGZhQY6GG/j0zDsPB/6D
	JmapAuKwS8XdFgkvEtkuYYqzY252poz6dLL10MSe475/9I7+Lb3JncaFv+KqlgY4d5ti1XyWtht
	r0KndSPwxiu77u+V/a8IKCJ461KwbfvcSMpGb07MhmXUhRIWPhgGVycJaKwc6Ep2SZb9aP7D/rg
	kHXFv7XUII7YRDWqIXpXwKGuScymO98xh5V84ukzlSR4t9qF3FsUAjhTJ7i0xXW1xtLiMOSEI6w
	w5ewJYfSjlHXhWKpdoBYSI8PE48GwvH2DyKcRzoo+rhKv3awkmEvxckb7CWL7xSD3/+KBDCyQlh
	oC41C/tFE9CmkE/KP+/Ls+kxTjsvpdz6gfk=
X-Received: by 2002:a05:600c:620f:b0:4bb:e25c:e9f6 with SMTP id 5b1f17b1804b1-4bc0ed34186mr3024115e9.30.1796753440675;
        Tue, 08 Dec 2026 10:10:40 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb97a8sm2446845e9.12.2026.12.08.10.10.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:10:40 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v4 1/4] i2c: imx: do not carry the interrupt status over to the next transfer
Date: Tue,  8 Dec 2026 19:10:33 +0100
Message-ID: <20261208181036.1795541-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208181036.1795541-1-mehmet.fide@gmail.com>
References: <20261208181036.1795541-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

A failed DMA transfer, such as a DMA write whose address is not
acknowledged, leaves its status in i2c_imx->i2csr. The next DMA read
then finds IIF set, returns before the address byte is sent and reads
0xff for every byte without an error. Clear the status when a transfer
starts.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index 89f2b764bbc4..f20727ffb5ce 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -1657,6 +1657,8 @@ static int i2c_imx_xfer_common(struct i2c_adapter *adapter,
 	if (result)
 		return result;
 
+	i2c_imx->i2csr = 0;
+
 	/* Start I2C transfer */
 	result = i2c_imx_start(i2c_imx, atomic);
 	if (result) {
-- 
2.56.0

