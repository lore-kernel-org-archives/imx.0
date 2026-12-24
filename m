Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080481;
	b=fAx9BfrVPbpwvdeMt8vi0MvZ11YS3ZCReyhuXQ282i0yylL6nJKZBs3h8pHM3dfhrjHY
	 YcYwrgomxHg9MxDgR5R3rfIRo156BkMWnTDtDD8m1TczvYtbtcZph4YVRvKq/m0oGTS6F
	 +oMlzMBeExVI6tnC6HBO0QGoCeXwZKXMIYkiamtXW3Hy6QZKkRfuoRMweSLMLlBOoKY9y
	 7/kdUuCPbZdCwkw8zlmhSfLMDfd0jOiqL517dXn5lDP/tNf27oKEe9xxBI7J/GR6hMwt+
	 a/yPgLDkJ9O2s/WWI1gSe4YaLw8n0dC6QeYmGa24UWVIPjMtxrnVRWqzuFqv7G/+Fmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pd4HzXk1X2lI/hFejYvU9nPgiViM1mtFwVilRx6xwd8=;
	b=t6wRps7+llHc4hEiTr8MbUYD06NFu5PGe5szuYN3c7lDjJb3r4yiTIIQ+9R16iN2lr4m
	 9wZdxFD2cTpNdlw/PuTNQbYQCCwXc8I25tHOjd8OWETmpzmYJTi4FpfOjY3OljGvefNwH
	 FGOPsGhR4nQvMU6WTQEsd9IoaH2YVFyPXIAkYIBGnAIASr9T339nObyqikXzEU1yPQF9m
	 BWC/u7U+hyc7ytznYZh2ZKNYsCfDr0HVYI8VZE9Pzs8VQvNpxRdwJz3ZwhBhU0GWJPYCs
	 5KficaMwJd53J6ULHvsSWzarmK2Qhbcwq0MMeiVTAB++EEXu9kWFWMdIlHrnaWF9nFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vct0fn6m;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63DD1606A31A
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 02:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63DD1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vct0fn6m
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8dfd7870927so1417022b3a.1
        for <imx@lists.linux.dev>; Wed, 23 Dec 2026 18:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798080481; x=1798685281; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pd4HzXk1X2lI/hFejYvU9nPgiViM1mtFwVilRx6xwd8=;
        b=Vct0fn6m1eraWmNseDkQl9yOLgTpzeZJEKKdWQFYLvJiIxnD8BeUdyfkOpumUcP+OG
         o649NgaIYYvAzsVMKsXL8P7oHsjV4emvNsN7eGukiV2OAF44o4dtTBD6QGR7K5AItcQ9
         0JwDLbfFKiBV5d9SocQykCrXmQlx0VOKiln3MpGfC6R7IEpX4IALgMxKRM/+WxWyztG8
         j9fpQKk63Kv1Ln06oD82WVBmUMZs87dDpUSlVqddYdNEaMpKwsKPiRnSGTPffKBxhseG
         AL5ae7vdbNJORXdNbO7zAoMfcNBMpV46pNvpv/sizrx59RJuGeChyFZeHThvsjTOMHMz
         rlGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798080481; x=1798685281;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pd4HzXk1X2lI/hFejYvU9nPgiViM1mtFwVilRx6xwd8=;
        b=dtTHOAus6nkTJnsOLdhaJ803IvIZVeWEgbdQGD3xMQIwCwB36/yESXN4dC9FIqN3Vk
         Z7qG6LTgXJ7/TiKAzgQae26SjXGe+8MBxV2yL/C/OZJ3kSAHriZXhrMrD0xjOa9SL+Bi
         JEoBoiQMvxaVRxhhyHxbP3nNu4Gff2wtJmcrnho3Dz+p3u3zUDQxWVkyEavhv/sGhLy1
         QGBQ4Ab4+p89+DPLrtoNIyPKQUhpuEgtHsaFgd/HzbQgHkaSKh5gM8ipS6PuTfRYKqvg
         33EPn1DPYqF/bUsplBfj7m0ABsMDb6JcOzHkP49dGPgj4ib7UjWLEr5PQqVA3VOT4aC5
         uKIQ==
X-Forwarded-Encrypted: i=1; AL+hErHofTcyDfLfASd9ZRgHx5BZZxAK6YQ5poSjX+56Jj9b9bBjPQEqGTNh0/fd5lAfGDR89KE=@lists.linux.dev
X-Gm-Message-State: AB4q+uF2EQzXMpT3kQDqO35T9q4JV2oz1uiMHOQJ5U0G6qaU7tqI1Ti8
	VWU0WESzlTDvzizYsJ394BwtKkqkSOh3tuW2vGfxrSPdcLWedlbWDnX1
X-Gm-Gg: AZFdTZesP35+FrBOMZRFAJqXSaZY2NtEYKFuF4feiG+twH5hCVbMxM4na+ydOh1aFsY
	KHXkYiZu/BTsLNdoQBQFXphEeu/a9i3Mbl6ToMlzKu7QGw59kJY9kIR8S99IWHXSa8f0aE7fJPl
	kgKtyLxJV0+vIZtnya1OEAA/KB7gounsN7E/fE6cIfXzliJmiIdMETU0KkAEevh57q+JTErjKt1
	h+anTvqTWCvungOzqvihoRdFHcUCRJ2iAxtq9H5M3yGXByI4urPNkWQpVnHG07u7fC5gk5BCVqX
	z30cKaEscnBzZNd0l2neGBlEaBuJZmKVtwzyCqJmH0s1A8JKQVN6BwaGzev9WOf+bofs7dpUaxw
	XRLPG0G+dmtlOpdwNA0S3TWTIYEg1uNheHMfIvbjXRJr8lR1Ggt9SehjQaJk03ZWV+PwlGMLVaZ
	kQqPrnr7Y+NgEXZv3Ihzw+xFQCqf5n/h0Zld3RR6ui+CQBQaUx6jdRu7SeEWu3rYls5dpn58t2K
	vLw76ZFuH0wpIHTzziDRtQepH8XAecJf4HYqDLAtI8gHgoW2HsrKwk//w5wFWA6gXcvimyYBLfW
	WYb5Bmb3YSmGjO7MesRw2j2otj6Hg1q26QU9IWjY4fjF7cpdqUesQQvIeUdLfqecYJzMYlRWqrd
	cnQzLbfDHWN2/ceB4sz58yOs=
X-Received: by 2002:a17:90b:1c91:b0:3b7:e5d3:2f29 with SMTP id 98e67ed59e1d1-3bbbb8e30d5mr6392610a91.58.1798080480534;
        Wed, 23 Dec 2026 18:48:00 -0800 (PST)
Received: from [127.0.0.1] ([2a09:bac1:76a0:450::57b:76])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm20908486a91.13.2026.12.23.18.47.53
        (version=TLS1_2 cipher=ECDHE-ECDSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 23 Dec 2026 18:48:00 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Frank Li <Frank.li@nxp.com>,
	Xu Yang <xu.yang_2@nxp.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	imx@lists.linux.dev,
	Zhiqi Zhang <zhiqizhangg@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] perf: imx9_perf: Check ida_alloc() result
Date: Thu, 24 Dec 2026 10:47:50 +0800
Message-ID: <20261224024750.33264-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

ida_alloc() returns a negative errno on failure. ddr_perf_probe()
stores the result directly in pmu->id and keeps initializing the PMU.

If the allocation fails, the driver can create a name such as
"imx9_ddr-12" and try to register a PMU without owning an ID. Check
the allocation result before assigning pmu->id and return the error
immediately, matching the pattern used by the i.MX8 DDR PMU driver.

Fixes: 55691f99d417 ("drivers/perf: imx_ddr: Add support for NXP i.MX9 SoC DDRC PMU driver")
Cc: stable@vger.kernel.org
Reviewed-by: Xu Yang <xu.yang_2@nxp.com>
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
AI assistance: I found this bug. Codex changed the code; I reviewed the patch.

Changes in v2:
- Add Cc: stable@vger.kernel.org as requested by Xu Yang.
- Add Xu Yang's Reviewed-by tag.
- No code changes.

v1: https://lore.kernel.org/all/20261222082138.2240-1-zhiqizhangg@gmail.com/

 drivers/perf/fsl_imx9_ddr_perf.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/perf/fsl_imx9_ddr_perf.c b/drivers/perf/fsl_imx9_ddr_perf.c
index 739c6567cd..2fc4d35009 100644
--- a/drivers/perf/fsl_imx9_ddr_perf.c
+++ b/drivers/perf/fsl_imx9_ddr_perf.c
@@ -797,7 +797,11 @@ static int ddr_perf_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, pmu);
 
-	pmu->id = ida_alloc(&ddr_ida, GFP_KERNEL);
+	ret = ida_alloc(&ddr_ida, GFP_KERNEL);
+	if (ret < 0)
+		return ret;
+
+	pmu->id = ret;
 	name = devm_kasprintf(&pdev->dev, GFP_KERNEL, DDR_PERF_DEV_NAME "%d", pmu->id);
 	if (!name) {
 		ret = -ENOMEM;

