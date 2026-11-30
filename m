Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020600;
	b=ZzxJ1qnkBAEsrz01TtomakzbUjIKPh/20SI6hadKCp7fiv6UBubFYkqtRXCP8VRukz10
	 073aLWcfl8aUFeL3y1X9xaoDEhbt6Rt2eNnrilzAUfUzXBO3+cb0VfQMawirAxceg/NIv
	 KyqSbpQulcK9zbKTgX5zolboLiWofYf2KjovbwJQoAoD7y1abMRySueDtmNcVirHMf0qK
	 Vz0kHa3Kqt8E6qOmVEY46a4kuUah6VGiYKTkfVzq6rhfaAVxSVLpoHUj/wYRs2TboRhBM
	 8ZWbiA5sH0MIxQvmB0Xq0evfDwWhQfDBpjLzNDwwvp+opBQXnWcpWptROUlX99NRQ6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=37Yw/Yh5Rz5Fzq741ubEI/Rr+lL1nn4+JbSz5DFAcwM=;
	b=XjCGnYzpb/Z2L87xVvD3muMEOv3zR28l32JJVbVDcCS8XhkhGHzbM7+RmeaGcuLXy8Gb
	 V91pbNrK7wwBz+4SLnC8BD6VDrDnfTxtSJSvDJT613pGOFuUKVMHdNabOsFWYBeqd3LBR
	 E18R99uAKPXgwAea0lT9PieaAtE94inPy+mKTdhdOMA/htzGsPnsy5zCrbzqOHT6XYiPL
	 iHAP7EBdyoGy263UFwQ5cUxqiA0otTkGywkexYvGE5S9+YS0hpBVPWkFKadsxrqRwGLAd
	 a0x20hDWlO4wPNNywaC6a8TiyZC2HJcCOIMJdQY//SM2L86+RdnIdqAc/jM506WrfbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aMX6u1JE;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD02E606A683
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 06:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD02E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aMX6u1JE
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cdb1199bfd8so4626494a12.1
        for <imx@lists.linux.dev>; Sun, 29 Nov 2026 22:36:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020599; x=1796625399; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=37Yw/Yh5Rz5Fzq741ubEI/Rr+lL1nn4+JbSz5DFAcwM=;
        b=aMX6u1JEskSMx/96n2bUp0lOsXWKSu9YWUucuO0qX9ZSA7eaZ7jFtMT57k/mAB/oLy
         kF5Tz6jQhV42otDe2x7wghM1xei7uNi+knco2XVb4lJuFpkmCNW7sgSZqpdP+/n7UbM0
         bnmqXEWNBL+aPkRxGRkrh7BmlYyVXXu4kFfglajdlnrxu4EyRsFFcBEQbFRBsAMKzBln
         5UU8hBMCY4WWgXDOVOQrGVzmAbWhMxNCFJifJW4lWOEr6/siPG5IUiAjEUu5uVhC+pMP
         w1BiWX6CvJ38y91JEzU+8aJ/WqGSHVu2Kyd595skkhstlrlx9DSCOhSxc6akFRj3sEY0
         pIMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020599; x=1796625399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=37Yw/Yh5Rz5Fzq741ubEI/Rr+lL1nn4+JbSz5DFAcwM=;
        b=eNN01RjrwqbJLxsST/cI2KtJ+Y3L90REWMDdMOeThSC4wKPcxaVVkNMG3Rb3bABGXP
         2uPBYcPjJXR79u40sI7SGnQoE84ZYPK+7Tj7bm2QjMaF7TDEV5PanVPZWtQmEp5fRP/y
         5sXalBdcLhPkYa0MUpfVB3n2MTm//uQcQVbmoqppg9UqlFg9pEQD1r3X1uqg9tVEDiLA
         qKudZ1eY5fdsCzahE4+KLynlbmPSbGkI8rdGDeqHngokPDGZau3HUOJu+RJ8kgG76eK/
         KZqilnAXbsw1jUV9dtlbZ/RXY3n/SENFEpXyCwKhI6XOtEBgkVSpTV0V6bIKv4BBrABE
         cyUA==
X-Forwarded-Encrypted: i=1; AL+hErF3owFSFq2VOQ7UWvrqUaxpQtIeVHsRCudNINL0gr5/Dwk1UV2dvO8a+9Xq6ZBL74ZcS+M=@lists.linux.dev
X-Gm-Message-State: APuU4Z/Kra40OzaVHqQZcTcCXZ5kDsEQZkSufDG/YCMVmRbj+43h5jZ2
	+dA2wrwsW8Z3jz5Kz9c6NsdE+tCjVaB6DtNHvBa7+jsgrw4EEisVi5ve
X-Gm-Gg: AZFdTZcCoh/YGDZTTAHcGQht9uASe/Pq5b5E1uhfcfrnPTFQ2V1+iwy0p4zUi8gHoG0
	hluqrx+BIy/1vKhwU3ERQQOGoqeAi+uDzaqk3dtqDOg+HUDEWNxHO5uWvFneRYGXHYU/uPDLbam
	7MBtohJCUH4bH71uKx/3xYIxsoAbUuoPdDxLi/qkoRLamMeX42Udp5dxBM22J6cYGhWsCDU8f+7
	24LRHOJRCSUiojeHLeZE8tb3AN5tFxr7KW6uYk1fZrvXv1moRGavfzJ99k6hF3ADj9zmSydpU3U
	c+12L2P7XN2NN90xRrW7AyKY+bOZUFf80BTFTNL7gQJyL/XlGA/LEaNxb6q4iowvibwppwom/Nu
	xPo9tFspqb8oMK3Ps7MZI7hj34YN1JZEXkZ9PGzKs71WXPE8aGZM7kA0nuul+hNbrOg0F8O1EuB
	cgXDBz1a/sH8Xmy2VxB7RWHqMYt+lYd3mF/X2KnHCjjCYw8pnV292hVy6p5o47oEIdKmxNDdOXP
	Vu4ZqXTMQe2x8G/ODyTpzTRqTOXLnOuiXdyrd3tz8CWf+RZyEuIBObEIpgj1XWnuyIac/WxjKrY
	79EpDM9YmigG3Z5BTVZ3nOf1zeI=
X-Received: by 2002:a17:90b:17cd:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b41c8ffaaamr30984592a91.10.1796020599191;
        Sun, 29 Nov 2026 22:36:39 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40578d771sm52540533a91.1.2026.11.29.22.36.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:38 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Aksh Garg <a-garg7@ti.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Vladimir Oltean <olteanv@gmail.com>,
	Rhys Tumelty <rhys@tumelty.co.uk>,
	Inochi Amaoto <inochiama@gmail.com>,
	Qiang Yu <qiang.yu@oss.qualcomm.com>,
	Manikandan K Pillai <mpillai@cadence.com>,
	"vladimir.oltean@nxp.com" <vladimir.oltean@nxp.com>,
	Hans Zhang <18255117159@163.com>,
	Yao Zi <me@ziyao.cc>
Cc: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-ide@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org,
	Yixun Lan <dlan@gentoo.org>,
	Longbin Li <looong.bin@gmail.com>
Subject: [PATCH v6 3/8] phy: core: Make phy_put() ignore NULL and error pointers
Date: Mon, 30 Nov 2026 14:36:02 +0800
Message-ID: <20261130063607.294823-4-inochiama@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130063607.294823-1-inochiama@gmail.com>
References: <20261130063607.294823-1-inochiama@gmail.com>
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

Add NULL and error pointer check to the phy_put(), so it can ignore
any bad and empty pointer, this will simplify the release handler
of the bulk data API.

Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
---
 drivers/phy/phy-core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/phy/phy-core.c b/drivers/phy/phy-core.c
index efbd7e139dce..5004d28b167a 100644
--- a/drivers/phy/phy-core.c
+++ b/drivers/phy/phy-core.c
@@ -780,6 +780,9 @@ EXPORT_SYMBOL_GPL(of_phy_put);
  */
 void phy_put(struct device *dev, struct phy *phy)
 {
+	if (IS_ERR_OR_NULL(phy))
+		return;
+
 	device_link_remove(dev, &phy->dev);
 	of_phy_put(phy);
 }
-- 
2.56.1

