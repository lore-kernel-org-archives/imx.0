Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778995;
	b=xoMaaxe9dsRLc436SHOu7SmV9KOfKJg1GvCxEw2ek5w0W/mZXcL+ia17OfRxhDyAR2ab
	 j60aPpUw7XilGAEISVhAIf7cGzhSX0KcFIWqRAxzQJRe7tpUc2RxIMnrFkSfC2Yog37hf
	 lwghfKNG8F5aPPARq865Gg12cncBMsyk0OChh3zo2XkiYR9rgm6Vo+Tbg94LRk0xDRnnd
	 YTvBiblr+0+MqxAnjjaAYvCciJOj9XDYLTeWo9cM0yO/b0UtIJYxSr3mQDkz2h2lDwOaA
	 VTLpDEGBpWvnGsUzYj2clLojMAhtyeR7lz0Js12bgCGQOpgCxlPmPdXekeJACTiPIFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hBjFFMvZ2CjDfom8Uv+IjXh0dU2Hpw8FaKPjxBSNBuw=;
	b=tW/0Uz+Ncye//2pLJ87Gpu5js4b3ZZQFHtnqKRNiKDKqftSSXW3XlweOL0KKDfyD7OYg
	 L2iD4n2LV9AzbPV1Dy/AnYt9FCWbe3P4RMMg/l1fmzxzFiRHy92oHWwOErMXf1EtXdfie
	 yegsQ+AFccI4oMGGWQhhwSdGAX7y8xh0pxpHCCcGJFpkm07QL6565oqQmTiHBAekZZu9C
	 XZQwbdPc5E6eX1etCUmcZZhM8CCmmSEHXSV+GUOuJbG1+UthePRFzOyXJVncLwe6yVRHy
	 l+SBhP4v2UJ9OcwYtpSUI51Ti3/cD0008UospXB4Wd0K/4Q5+vqfC7rBLaxy+Tp4WQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xNRpPdLV;
	arc=none smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A6B606A33F
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 15:03:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73A6B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xNRpPdLV
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f1d7e6b5f9so960606e0c.3
        for <imx@lists.linux.dev>; Sun, 20 Dec 2026 07:03:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778994; x=1798383794; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hBjFFMvZ2CjDfom8Uv+IjXh0dU2Hpw8FaKPjxBSNBuw=;
        b=xNRpPdLVxXFuTp+pFt8Xhp/oHP3Dy6xriQopscCPhfa7TSR95RayOv9Fn56YSDhwZe
         FMCBHVHT6hff4Uy5ywKzYsnRXb9FdrTjfK7bTCg6fo0ij9cNcFnY2g7uCCIV/HXiBDed
         59C2FKJ5aXXWIVi09IaQ3xxkZg8UIO/Tm6TLb17+dgFkGKPRYpCZcIrKg4pkMNFpcmuj
         Q2w+dMxdXmBe/+sxjS6GnFLXYJdLC2v6FC4O7/fvLhUjuQZwcYjBjpWXpVxYtsrLrSeu
         GjZmrk8bTy1iDo83lWUykUFC0AIaSNntAobnL30vREGtRooGhFpbDlFXA+tMJxb+yEVH
         smig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778994; x=1798383794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hBjFFMvZ2CjDfom8Uv+IjXh0dU2Hpw8FaKPjxBSNBuw=;
        b=muh/IgN/wi268k40xkjlGxx2ftKtKzv4HIwfM6NmXNoPwGRI1nXf91RgEgtChke82z
         4lwjYlBYKmTykshwiiitU5Q8uUmd+BHpMpq+RALSZBSsCxP++BFNxiyOCpJ/eGdN94Py
         J0DvkKhOn25Y0+sZlL+dnKdZrwBqHi5KfZIxQwKYWBlOsX1o8h7UMItYLkiRZ+nmc5I1
         DtDyxaZmwpk3Vpu8yQ6L83MAKbEX+UpkzgAoK5AQvJRzVF9n7iI0sfXEKgEnCYzP5FWa
         EJN1sDNx1HwgarxDqG4bV4O0n7nGB5UusfaKP9NMrvWiVlwNSOqb3DUSXQL5+1+CNH+9
         V9Hw==
X-Forwarded-Encrypted: i=1; AL+hErFLVrzejiXW9hmReYxxTYODeWcBmsgdxJKQJF1RRpouRF40bb/aVodoNOZtKkv3vAr1sMY=@lists.linux.dev
X-Gm-Message-State: AB4q+uGnipBQIxfMaY0ShzOrE8tiLpUuaQmQ4Lzmyy/slYPi0n010883
	MkWAZjxmntUjz4nI+4DfcI7M+7gFCYyYGm66+73gXxtqh9JaVjU2b906
X-Gm-Gg: AZFdTZf94s7WTfWPsPw3IjRNBfQiZch3T3oSeOiBBKVbgZJPFnWR1vVt3oyw8bZtmE/
	MYdjI+6A9s49nuh9sr5cwguLIb9VCFQAGC3Nara7mLLDehNeh8vRTWJIcSjdF0Jy994db3krLKF
	RNk8ty1HUS/AVXf0t2T3lOOfjRFO11PpJlxshWHzw1N7kX8UKclt/Vvn0z43u3Ejz9dPtmlZILj
	ROWmqWIsUvQ7Up2EpmQVQYMGmcbN9RA5eaql9oRAFkt5IECUd4F3hxCF1NQKyAISuhT1hkIyRyx
	5J2sSt0ZL82eNjRHo99Vz6KC8rFaauUE9uiGAmMsQcge516xgRJKwq7ayHjXqXUHDd5Vb0gKQq0
	oWAnN5BC2NLE4YY4T6w0GMDHKyhhQkxGXg7hU8W76dVeJaHJsnZAzK2MScVY9PDzmaqfjXrhBfI
	m+eEBYolc4pOWIJN2gjXka7f7b5BBFeVJP+os7nPrR1EY0p//osMF8AfbkGilPN5QlnqlqkyOo6
	6kem2lSkTMgf12rygHVCjln6SBEobmr0g9GQjnqhLVrmofmdgUjhIZBd8NwpRhjbz7soJFH7sFs
	reVEuooCMdF1QXcqlGJE0ikZE3dXVmNvZU0vPjLAOm8DVqv1+93X72w/9U5Gz4iUuqdHC7ZS/uu
	tYm2tqBj/BJ/k4e0Kmld7EwPPizSscnMkx5PvdqDTeT/Ijsm0SltBtBU/LmNc6JJsPVUmz8Z0tA
	HoKmptfVjbEQZ6nX/K16O6pA==
X-Received: by 2002:a05:6122:3a07:b0:5ea:9ec6:72b1 with SMTP id 71dfb90a1353d-5f1d89989damr1481087e0c.23.1797778994213;
        Sun, 20 Dec 2026 07:03:14 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a36b2a17c2sm455766241.1.2026.12.20.07.03.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:03:13 -0800 (PST)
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
Subject: [PATCH v2 4/6] ARM: imx: cpu-imx5: return early if of_iomap() fails
Date: Sun, 20 Dec 2026 15:01:08 +0000
Message-ID: <20261220150110.17055-5-davemadmaxxx@gmail.com>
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

In imx5_read_srev_reg(), if of_iomap() fails and returns NULL,
WARN_ON(!iim_base) only logs a warning and execution continues into
readl(iim_base + IIM_SREV), causing a NULL pointer dereference.

Return ~0U when of_iomap() fails so callers fall through to
IMX_CHIP_REVISION_UNKNOWN without dereferencing a NULL pointer.

Fixes: ee18a7154ee0 ("ARM: imx5: retrieve iim base from device tree")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
v2:
- Add Fixes: tag.

 arch/arm/mach-imx/cpu-imx5.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-imx/cpu-imx5.c b/arch/arm/mach-imx/cpu-imx5.c
index a67c89bf1..00b85a78f 100644
--- a/arch/arm/mach-imx/cpu-imx5.c
+++ b/arch/arm/mach-imx/cpu-imx5.c
@@ -29,7 +29,8 @@ static u32 imx5_read_srev_reg(const char *compat)
 	np = of_find_compatible_node(NULL, NULL, compat);
 	iim_base = of_iomap(np, 0);
 	of_node_put(np);
-	WARN_ON(!iim_base);
+	if (WARN_ON(!iim_base))
+		return ~0U;
 
 	srev = readl(iim_base + IIM_SREV) & 0xff;
 
-- 
2.43.0
