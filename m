Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132278;
	b=VAVfSpkDI2OtBxpWNHbi7IfgNkd1UAFAvmj60rdDFktV9mia1zjGvkWUSuXGqT/82I8Y
	 NBtu+2ixUqPczpV8swfnLa3/keehoxL7+AyyDVIfnS7HxIyhbXyS8TLKaYw5FFcDR2OtZ
	 y3DP3kXVc97kf+dCjH7y3zA90G0tzWNfZNqNxa8QZT1N1mL8T0m6VFG0QKeAOZ1Oy8RxL
	 Dy1tXeAihzmC1ONHOtKrbeeYJlYY+8zr5MROQ+B++Fe6xQwgyxoajNDD31A/I9FX3WG+E
	 cZx48I069aTQmB1A5pUwDu28DmG49qAGfc18TR0JQVPOhQ0cnE6LgtiJDwxp+78n3jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jFj5g+6mHtYjDTHZ/oTy3bP8u4+pIkLuQ79bFNZCjgg=;
	b=0tNl922HTz2UMme/5014gUcOps6mR2XWd5kYQhB5mEHcSWlG5eLCKZTtXu5X4OJulDHJ
	 OZPYLCnJRuT98217j4qVPVZYqjOucCwPONd0/ttGgmsS3i4hgagwaYCpPwSuW244hwZHO
	 DwRAaZrMmDvijrsYTpO59TfSpnEV5mX++HELPyBcZM227q5/kFizMZuJfldLxLQT2QQ89
	 sUkMTW0r2dzh4yDOSz+oQF302gWV6UepHcaNrVdye/bL5jjLmIZZIzIv0B94U8VW4A4v/
	 hpiJI0IIE/XzMKbt85DcCD4kWjdhadKJcrVMDPzQomy0YjY8Ljph5W0ojmuKwYzUJRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=efi5RAPe;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F775606A33D
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 17:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F775606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=efi5RAPe
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so20696755e9.3
        for <imx@lists.linux.dev>; Thu, 24 Dec 2026 09:11:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798132277; x=1798737077; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jFj5g+6mHtYjDTHZ/oTy3bP8u4+pIkLuQ79bFNZCjgg=;
        b=efi5RAPev1JtFJAF7oNLhbcCTzxHh1OCqI8SgbgEUIluc5gJPuWIs9c8lL91J+nm4t
         howJJrHuAsmAaaioIyIQIzuSeTAbrFAsL2IS25gR+gKc7A+fqIZX0Njxmny9vUbBEDzQ
         jnC4A+v8qKtizRtUYec/sJ3FRdfYLEPfQOuwOQcDax/bEhFG2Orky9RDAJGzS3XW5Osh
         wyg3bVnwL2o0Te+7Fp8kIndRXjv8T9KOipJUOECzL5ujcIBL5EDbOHc53/f0XoLM2a6J
         pq3D2haouzTUMAGZ8YubQIe0QVBt/QJjDL9+ttV99cqdE7jmC/MN6iHzRs1ogtnjzJ3F
         2/ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798132277; x=1798737077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jFj5g+6mHtYjDTHZ/oTy3bP8u4+pIkLuQ79bFNZCjgg=;
        b=qZX/P/WjYrA2HuFPFuBtAV2RKCg/RHSsC2zycQ6LtVtvVJ/Hxl6fzmQQnkt8WZ5pDM
         JWTv7iQYTsDDBa31907KzOtXKK4NT4qaGOrizu50UhPUiuXJ/XBE3xqwjkhbf6GNNoq6
         CnctmK+Jey9rzOILftnLtQ0A/cDkDq5OrYSY0++yF2Yg+xc3cpcBUGOhLdK1u+rAErPf
         OwQKSwyOeqSv0A4Cieu1peSwjTDf7OScs4xHXoqho0pwlk0mxaUIb+W3Bs5m/VhiPeU7
         2/g5BhEI3qIjnDidr8HXUZWy4cGr9SwwpQeOjAKbRdlrGUam8ZYAEOuugx/C66TXU4Qq
         io6g==
X-Forwarded-Encrypted: i=1; AL+hErEjcB0XhuS6jP5za5Vp+hrZjyjJw90OIQSvACuDjjLb8ZnuAYSJ6ecwml+0elYUMR5xCkA=@lists.linux.dev
X-Gm-Message-State: AB4q+uF8tahwwtdCqcUvZFIyF4X4Gcdw1kfZ+Ne4vKCaelg7VZytdPaq
	SlPBdGszbKDpQy2It5H/aFRkA/k6NEE07hTONUgsbdC85SMNqmkMNQxi
X-Gm-Gg: AZFdTZfcubtV6SgSHuJhAjFrd83uOy1paQrHp0pfwNfWlmNh8KG3AqIvIeqRPj/x0tj
	9wOPlR7/1oOk1PVoDf1c5xZY9drnrQLB+ieZJ5FoVrnBwf2JNRH8aVOQyuNnAiHdv8IldM1y3RD
	X8ph+EDXYwoLegVALNDK6WKfHpBRxGd6M4d/v2KosgiMNEpGaWq55IAl7BbmyDX313pOae5wFEd
	da+EAQKyToDgb+oqVxyF+l53GejyGW7mh1eN0QLLZTgetVCtD3kH/vFiDnLDR5pPhdGQcHj02PY
	acf6SCGwfb5zQ5YHQSvKOJntsxvrAZBQZ7fr31Y8Beb+kL8gw4crh5QxpWguYbPTQSwgD1JYEwW
	JdDxHDi41WzSICH7q+4uJzAp+ZMw8TjstdXXkvyPu3e9otDyPGodrLyTt/RAehcsrd0tMncJPY7
	ZAqOQ/VC7+oitmrLulVOQVxNWAkljWYkVaPzS2VQAPP7+6XqoItCf8VqUBr2ZHr5BJla7LlO2Xu
	V5idmxPVJdhC7Eqti7EdEN845MRsKycpHrfWGZgN7DQKMnwCXtrDz1Xn+R3fbA+yLs7+nipyLO/
	PoXImIa2mYJge7hso5OxESKCwgpB+WqnM3xc2sUEDM6Y+h4cmvBY9drmralCGGRHKWJTrYj9awl
	A0A==
X-Received: by 2002:a05:600c:3f0d:b0:4bc:2e89:8d05 with SMTP id 5b1f17b1804b1-4bdcf85be62mr141415055e9.3.1798132276662;
        Thu, 24 Dec 2026 09:11:16 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm235276675e9.0.2026.12.24.09.11.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:11:16 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v6 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Thu, 24 Dec 2026 18:11:13 +0100
Message-ID: <20261224171113.426680-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-287488@kernel.org>
References: <20261224153537.321345-1-mehmet.fide@gmail.com> <20261224153537.321345-3-mehmet.fide@gmail.com> <sashiko-outbox-287488@kernel.org>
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

> Can a second interrupt overwrite i2c_imx->i2csr and cause i2c_imx_dma_wait()
> to skip dmaengine_terminate_sync() while dma->chan_tx is still active?

Yes. v7 keeps the NACK in the state (IMX_I2C_STATE_FAILED) and
i2c_imx_dma_wait() tests that.

Mehmet
