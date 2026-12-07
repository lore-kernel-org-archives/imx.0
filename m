Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664013;
	b=eeMqtI8k8FmVE5NIxOUqTojNjfD3aaqqx+Ia4kcL5HwTC3tO6oJ8j75yUL2f9XsZFJJH
	 qpobcQt+0UhL6JLReHGJlsSVUr+UVqqL08lUM44u+rJTdn2NMBI2kxYj8AbVbm6fgklUw
	 1gjlk/7tRAD0DPpU80gApIZtkxDaLDYxGxRQrlSvpckfcbtwxzMYoiBKkeN//+xxrc5Tq
	 HaEt1h2e+IBMUH+HunpE3n3RQz/9ESQ5ZvTx2+tfJ/SQCvI2eAlj1UASERYkOZL6oYjBT
	 SKXfQUDFf1nQcKziopmfKYm7xK8sXHeHbTDMBKdXN5DV1yWghh4Evyq56dLJpZK4hUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=02i98F1br/Cb0j4A1FC+SeWfn0oZptzp9uL8+ir1QSo=;
	b=QuPHOK3B6icedU471EK6AjIExBGYqQoKy5xEAfTSSJ1UP9jXW/efoKSTBzlDJE4MPfId
	 q7USq/YCtmrMGjo3CNuv+glVhDpdGRutrOSvxpngUdCqHJ3Oyp3h18054g32Hpaf5nhpt
	 ZgtPPawc/beUaL1/hTM5uO6QVY8BMR4RrhZ93xys535mgMrmDtyvipWuKs7ylPgQ96z3G
	 66/jGJPWq1bSRKzd2cVDC9DMbpE+Akjf90glWALodcN04hGx5gE3/zyKumu5CYri8srs8
	 gUNWSMHyVqmmK5eczqo3y6z67qcABNWhM5fNNmdQtCR6Uz5f2MuLfhJwIsMvQR455Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nNDz7oyu;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 249F8606A687
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 17:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 249F8606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nNDz7oyu
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2efe591a1f6so12933615ad.2
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 09:20:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664010; x=1797268810; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=02i98F1br/Cb0j4A1FC+SeWfn0oZptzp9uL8+ir1QSo=;
        b=nNDz7oyuXrXPBdMAuMwSDtoxc8MXJXdJgkMTApeLMLjZrGEJ4D/7HthFFQF/ftuXNe
         TJsU5RMCt6Lfef3C7SmLj7oEDUZgaMVNSugElzroM+L4iOjFd2hHLbFxNArn4CnXfXbb
         n+TnasmigZjAecwjPkL23xwQn46tkboiyhEUPbxjBwx+1zk7V39SyFP3VMv5I66XXlw5
         0oz1R8llUhCUdBe6GwCPsq2sW8qQQJyWdoW39H6fVtpIKHy0wIWid8mT0wFL6Lc3FJx0
         bDYqtDwbXmHc5tWUTrvyYsKEQuP1ERBOEkGhVmC70WPrkI5cyBI4en4diuGMLuS50wfm
         JrdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664010; x=1797268810;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=02i98F1br/Cb0j4A1FC+SeWfn0oZptzp9uL8+ir1QSo=;
        b=VX/0IsMd2xz7z1qlLmmdsxgHLfjdlwkOoteKs3Ra4bsU5f2FRVE5umtwI7ziWrAzCj
         WY5JtT7cwhSDflG6iTSwN1D76vzpubBxTqMXMnXysgvpFNVldnF2n7/+E1z2NjPI7UTy
         98W1BuihPvQjOscIzQDwGZ8JisykcIB0GFB+ynokqfoLXu0eoZxb+QXiCgEPEC3bvGA5
         4eFvikRXIsILvQ3vt5KXU15gm94QI23R2Hkl3MNgUrkvyWtBR7EoQ1+kchKNRdpNgmdK
         2AyK9QDqQD4RNdvqTQWmt6rJI6HkLYccn0wociVnJKi0ozLfo7qtb52fpxzJspxKTNav
         BzQQ==
X-Forwarded-Encrypted: i=1; AL+hErGXeDMF0C45LSpH2o43h4BZTK5yla0g3UjHkt0le/pAHLzo+9IlF+acRZetc/AwLLONEcM=@lists.linux.dev
X-Gm-Message-State: AB4q+uENDcVlsTtTX5nBjJbh3b4g51mVy0j+pPX7lB8DIKjEdFRPtB+n
	PTRusG4ZiW7viCFvRVv89Y8dD+QwuuSz6tL4BK99XgthndM7MYwLvRYJ
X-Gm-Gg: AZFdTZdXY/T+KrVoBQO7y1g3E3NF1rJRdjp+WiXhFdiuZLdAf8PFF/BUFhit6wRElxX
	Ik45aziQeWiloQpYJ7rwRSXdGp7tUgS5H0JpxTHLn7InC+O/PZhozt9cKadICIL3Hh/InpMI0CO
	R5GGEcm3WbbZ3b34A/3FDsaDgtBhnFCkrxrYxUFXmULubXWKpZy8r4xaiYyOUIXFLt6+fF5Wg9m
	FcLO3isbxZBSuaZ6Pb+zxV7OSyXgqzIWj1gPqhWLSRo/NOXyiSOhrvoH7eIoBF/8V5arPTYZAJx
	YOUb1ib1iubsLgPB5tJt3BYLBeRBOMANHDY/QSr7RngYc87DpL8Q6mtz+ghHlcNZqVsPCypau0p
	h9uAcwr2jtSlCec3PXy/1t95HK2q7B3WW80/tgWo0VO/IK544Aa0labF4XPW11ZjDEbRMVW7JCc
	HQz4EVZS6732EFZZmBFCdEPCl4nu4CR1HOp7ThRf38WgxLWCZnn1H7lF3vPVdVmmwr8Ok/y3so7
	cdVKVaXnMNZKEsX+02Suk5JL5rkzcUXit45flVWqM8hxwH8YVd4wjaD8ma2e+4rShO90YF6aUmo
	OpIGGDe4JTOd7lkDEE+Nes2yu6BBrjahWGYvqCka99DOPYX1N2JlC0zMYE9FuIW/XnUxC6Oz/1v
	nKXeDZ4vuoVL3VkiJYXwZnOTWN2hai1n7kUGdFZRXRhHsX1if4d7YqYQnljW0djSl
X-Received: by 2002:a17:903:1b4d:b0:2f0:22fe:65e5 with SMTP id d9443c01a7336-2f1ba231805mr107076625ad.60.1796664010223;
        Mon, 07 Dec 2026 09:20:10 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-592e-19d3-d0b1-8e30-d4e5.dynamic-ip6.hinet.net. [2001:b011:2005:592e:19d3:d0b1:8e30:d4e5])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e830sm54546955ad.3.2026.12.07.09.20.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:20:09 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Han Xu <han.xu@nxp.com>,
	Haibo Chen <haibo.chen@nxp.com>,
	Yogesh Gaur <yogeshgaur.83@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-spi@vger.kernel.org,
	imx@lists.linux.dev
Subject: [PATCH] spi: nxp-fspi: Fix runtime PM usage counter leak in exec_op
Date: Tue,  8 Dec 2026 01:20:03 +0800
Message-Id: <20261207172003.59613-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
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

pm_runtime_get_sync() increments the usage counter even when it fails,
and the error path here does not drop it. Use pm_runtime_resume_and_get()
instead, which leaves the counter unchanged on failure.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
Found with a Coccinelle script that checks runtime PM get/put balance on
error paths. The patch was prepared with the help of an AI coding
assistant (Claude).

 drivers/spi/spi-nxp-fspi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/spi/spi-nxp-fspi.c b/drivers/spi/spi-nxp-fspi.c
index 66cb58f95fdb1..814b4feefc8e6 100644
--- a/drivers/spi/spi-nxp-fspi.c
+++ b/drivers/spi/spi-nxp-fspi.c
@@ -1136,7 +1136,7 @@ static int nxp_fspi_exec_op(struct spi_mem *mem, const struct spi_mem_op *op)
 
 	guard(mutex)(&f->lock);
 
-	err = pm_runtime_get_sync(f->dev);
+	err = pm_runtime_resume_and_get(f->dev);
 	if (err < 0) {
 		dev_err(f->dev, "Failed to enable clock %d\n", __LINE__);
 		return err;
-- 
2.34.1

