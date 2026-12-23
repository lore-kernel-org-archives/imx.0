Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006658;
	b=AR765bdldUNZ1sNZH+3ZnK+m1Fv1uEcR+MAlFDMZqE/L2dYZRSDN3sRrO011VL79d/D4
	 LXCsDnby67G73zsETzPd3+KVE4WXSqNT1C5+9cyTijwzmyzhtd2zL2aBK6xZ5DwmhkccV
	 3FCtMBRyZtJgtnWoa8aauU9ZkLZ6K29VI86gVesJBZdihzd3JtYPJ0Cl74yUzkAs/HK/k
	 oM9XoV+bugx5L1PRob/gH+O9dAyEXUASnRZO1zk/uIL1+Vh6vy33JJb//GO/Rpug/mO7Q
	 vFGgANT87xoN+4SlgIpMJ/QNWYy9oiRt/Xn6mLYlvxXf20alBoNZpbe/C08x+twmDbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EDTs9iMk1hghc5eOvgMA/rZNVTqwgsclVLAzSvb+b8E=;
	b=fB8yoe1uNyAKCqscf4WYFlYchs95wGsm78FSkAYF7XtIxqsgob466W3QVljH4LN/GXnp
	 +xxGIbvgRA064aiXgi26WQd2IU8+IBxxaLzG55zH7GDu1RFLl4HWiKYC/1BsGOcvbFo7l
	 3/Tjh81uquDKqcT+vgifB/ciHLc/d3ett0jwXu54y7XS+uiqMr+utz1cc+aE8zwoNyW9n
	 vgq+E4g6qso1CqKxEML25RGhbreNA7rP9X6LaQhhvXN/xOUH7pLfEG//Aq3kIhuoOczXQ
	 hCcVmDN3u5YmRvPrTQNLGDe/j0FBnfobrpTbpH8G5ipXDRsc1/ncBukbsVAkc45coVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BcJPuozb;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B545606A687
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 06:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B545606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BcJPuozb
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-451a49abd8aso817912fac.3
        for <imx@lists.linux.dev>; Tue, 22 Dec 2026 22:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798006656; x=1798611456; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EDTs9iMk1hghc5eOvgMA/rZNVTqwgsclVLAzSvb+b8E=;
        b=BcJPuozbbo6geOVeQDZgFpoJVpBkvdmP/ysaak7fnOF9amZQFyfCaK3WnXlsF8jxuz
         kWUdTKsHDcimH15gm5jEYDl+6/oN7qjOExmqxvQzeDEDfEq3zczxVYs5IB6gsN7Bt/+m
         MaE0xFfRL0vSj0OSDtRDirEkP0JAbvF/n0z59nqkhrusYmokaC9SKwGl+9WROaPCO11O
         7b2x5KGK9YUdJ0AyUbN765MO29pMF1cIGkFfwbDFiKtlJdRXGFWDirm5XWiyW9ZtCRmg
         ZTSCYZITRE8ODaXLTDJ9qLR8RjG18R+QqkSnsVS26pc235LjckcEbg1B2TmffLmFZSMi
         fcxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798006656; x=1798611456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EDTs9iMk1hghc5eOvgMA/rZNVTqwgsclVLAzSvb+b8E=;
        b=Glae8o9bRrz13lPJj6LfuBZJmopEfQkMKOFcQL9UNSTga0QkuztAbnZO6s9brx3mYR
         xuxUK5atDzHk4cueSg9BNv8US6FqQXRXE4ikN5358944Djodk8e5PAkWrOcx8bCG8+T+
         AVgIy6t0Bid0dub6VvOon9mzd2lomuqgeuuLyVGrfMieTMCSx0svDyEMvEOXja+YGXHw
         Lw7D415yaHcv/3teTLIASZ21rfxMu6k6DzZ+4yVhGwsn9BL63KzO7X+/OhYd5iBNrntg
         I+y+rx81esTXm/cr6FcXE70lxtK4nKQ3es9pHu6iyShxEGT9rI6bv4rAkjXyUP911Vzz
         SmXQ==
X-Forwarded-Encrypted: i=1; AL+hErFmPlko7Cv2ckM/pCeGhyFq+bMXh2yTk5UupV+kmcXcdhWBpVIBqJPAN0qUeCGZHs+uz68=@lists.linux.dev
X-Gm-Message-State: AB4q+uGBk1Gaf5BB4k77CmVREgJQqBMQJeJr6GRNENcrs8vu1xJAUfhr
	LSWP93E8F3NQ9mk/WnaUAqL7QjtJ4hUniaUGomcVnXeLkKp7Kj7GE+jv
X-Gm-Gg: AZFdTZd/iMrbGGRYgG2OQ2BpL+s722wxsOCdkBiEagsVOcMveUBz/pEJMOQkPWJ6ti9
	k+7BZyv0lsa+17w5Gznyap1qO7h61ZztREOKDHiSPZsfL4Sd++wEqhSOrS4M1lES2rjGkigffbY
	eVxp3FV56TbYJQWHNQPTksI3ph0w//2QnRf7/kTuCfRPVYGAVKom5p+BxrXgjTDS52Z26zOWBgw
	y0WC2GwiSxJQv2RlXS9GUZ37V9QWOLtjQK4I5zoY7z/4jGIu493j91+O3AZ72mSIge3nkDuS327
	FaN79+AUHTHwOiJ9/aXBskHfBae9VUy73oFLMH4qCg7hzpGVYtZ7B+PDDIhjYSJuJqHI21ROsXr
	rd4wYlXDrf97Py2yIyEfeM1aGU7YALy42TY2XW/6vtXn1MiaeDKjEB5mM4XrP7IjzxawUIj+FhP
	olVQQYkUfTne5/tZU/CVnNrBaAE4b/OHKtf2BysJULMWTs/i3WBr5CldNyuQkHALHsQv7FDBUY8
	hWalsM9xEeC85Y9nyv9SVTNj4+bPGdvaPJXrRsd8Y/MwtEA/6XaOctKrLTeysiRGAfaza0ICmW3
	h3Izf5rezpUiyf+OuKfQpbghByvR5nWyItCabLHbFvcMuy3WJp3fF5y5kLHpjp7RwYoKw+Ugr4Z
	OUvExN2G9mSXT4BFnNFJ+y9LqepUNvjiwCaJQh71D2WOE1Bq++jZLs+/Cj6k2fu8lLUN2NNBXeJ
	cTaXstHhheneTU
X-Received: by 2002:a05:6870:160a:b0:4ad:827b:dcf5 with SMTP id 586e51a60fabf-51a76637b90mr3999080fac.10.1798006656558;
        Tue, 22 Dec 2026 22:17:36 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b71c487sm11282617fac.15.2026.12.22.22.17.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:17:35 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Lucas Stach <l.stach@pengutronix.de>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 2/2] pmdomain: imx: gpcv2: Unregister the domain devices on errors
Date: Wed, 23 Dec 2026 06:15:35 +0000
Message-ID: <20261223061723.2810326-6-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223061723.2810326-4-oss.patchbox@gmail.com>
References: <20261223061723.2810326-4-oss.patchbox@gmail.com>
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

imx_gpcv2_probe() adds a platform device for each child of the pgc node.
When a later child fails, the devices that were already added stay
registered and keep using the regmap that devm frees after the failed
probe. Unregister them with a devm action.

Fixes: 03aa12629fc4 ("soc: imx: Add GPCv2 power gating driver")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/pmdomain/imx/gpcv2.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/pmdomain/imx/gpcv2.c b/drivers/pmdomain/imx/gpcv2.c
index f3b805fb11d6..b46074883ce7 100644
--- a/drivers/pmdomain/imx/gpcv2.c
+++ b/drivers/pmdomain/imx/gpcv2.c
@@ -1506,6 +1506,11 @@ static struct platform_driver imx_pgc_domain_driver = {
 };
 builtin_platform_driver(imx_pgc_domain_driver)
 
+static void imx_gpcv2_unregister_domain(void *pd_pdev)
+{
+	platform_device_unregister(pd_pdev);
+}
+
 static int imx_gpcv2_probe(struct platform_device *pdev)
 {
 	const struct imx_pgc_domain_data *domain_data =
@@ -1593,6 +1598,11 @@ static int imx_gpcv2_probe(struct platform_device *pdev)
 			platform_device_put(pd_pdev);
 			return ret;
 		}
+
+		ret = devm_add_action_or_reset(dev, imx_gpcv2_unregister_domain,
+					       pd_pdev);
+		if (ret)
+			return ret;
 	}
 
 	return 0;
-- 
2.56.1

