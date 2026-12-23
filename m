Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006654;
	b=A0TjYbnqJlDEDJyOfaV5dIaF0m3atCTUPgQVFeGzS5zzxjseCfj6rcO5yk3VdZKA9RuC
	 pP5A0osaQ83joWg6TFWgUpPMJ6YSqDoHVJ4yY3BN6S7lGPFV0a5ftNyp35CcVEhB7h3MA
	 FCQHVjmoJzzCiiGYxpqZVpJc7vAlstiAOR6OlhSQDI2vXlVi3oVRQA7sjNnjMyZhIw03y
	 kL5uvcG61g1DjYnikKBqZB7l4dSK1A7hhngwQf2lJ35j0ouWDG2DNNR66ribcmt/wrwnU
	 e49l2ujkrWRLPLSlfhqd+fd4tRKfGtEoHvprLUIREjBWjeMlG7w73g8F2nNtYskIg2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/BmKwOqALn6ak3zVnXEDq746DxMRpor2R5NVFc8iziM=;
	b=CjrPel8g796DX/UjLl/KGAqRttH3n7FQhGL6kSFnB2eqRRJsc0BYT/l2kq/ThPcK52US
	 gaFa5cQ/75/PBvK3lFwDfo0J1ZanqVkAfB62r+TRr1QDpayOY8VU03yssArozWnUlbCon
	 4m/zlm/D07LN19NOO3QWARTh5aQtCF0hCFdv9XGUABsZzKEM8Pa+AdrqxnJ3+tXnOM0/d
	 B6NwJkzKz9/EKl4eYVx6lsCw9Hy20Q49BOgTvMA+KblMNBsuxtPKwgAJ8MdeygYJ2OLA1
	 9KAWVulMXokM1rPufbwlm5+f8g1wBgb9sLqj3ToPveTC8jW6R647pNp973oGiKKzkCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WXl2j2mp;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1111606A334
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 06:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1111606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WXl2j2mp
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-517cc40aeabso657056fac.1
        for <imx@lists.linux.dev>; Tue, 22 Dec 2026 22:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798006652; x=1798611452; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/BmKwOqALn6ak3zVnXEDq746DxMRpor2R5NVFc8iziM=;
        b=WXl2j2mpRkwOCCBGIfEARPuaZHQvuJje01/WChTB/khtAHdamFkQS/KTb/Le0/gJyJ
         HdAP+fmWY+dPssKNxioQWCi4snInR6wzFhpMaigWF1Tb4rSyC7z3AImU8WyBWXAWDM3t
         o00Gfw/TJBSm5rbi6X6DC4WOM+nz3iwz2AmWHSNzifxtElwAfAar24QFb324yF9P0lye
         v4mQQ+as5w+0vmHHqPCV1idjmWsBAU1pZ8GvyVmRFpHPL3tgQd02RLOS76Sx+KT8RdaD
         ns3IqzUU3LjpGyQ32tYaIjbMI+gO/40PmT/ojdV9LUeyvEEKoPsW3LB7odicOCJmiAaB
         rk+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798006652; x=1798611452;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/BmKwOqALn6ak3zVnXEDq746DxMRpor2R5NVFc8iziM=;
        b=h1ysR77eUEkVIXSATs5v6ncBJZnnKd7kekoH8g0krk0F5okDcBQOcXc5yCoZaRAGCG
         cCxu8AvgJzfCAm4qe5UmlBKUlQ2prT8xmXybvD+CD1kBD0i4y4a1Qf48mSJNwzIUFRnG
         LItA+I0aA2gRerO76DLnGquv6/p8ChEPN/oDSXaD7sRo0PXOz92RxSXkTnd6a/S/XJnP
         KqXtBBdzWxNW1nCcoMi2fUq2UA9yEUsgmWvnix/ZplnprkF5ztSAMrBXS7JrOqGdkko+
         sQcJqFWZtoIsLyeWGacNSjreGSaoO06TsvIU8bcjNSqRIKCHO82gqovz2kxvvy8z7/xk
         2BiQ==
X-Forwarded-Encrypted: i=1; AL+hErGm5zTME8kxu4J1EGBqe21YIq39oanhBGuYrzvHB1dLQq/lpnL6E+ujXTRdqRIbDyrbw88=@lists.linux.dev
X-Gm-Message-State: AB4q+uF82f2rffWqLmB3fhzp7Qr2mBeSbxq6C8Xc2Zf84Q2Ttfb4rv7d
	7xCaO1lVcfoiFo1ugvaOvbvrqFafdHm+WnwXVKVysjyCrmRRAHW6AF+B
X-Gm-Gg: AZFdTZfndcpKu8lRAad518m/kXOZ7c46GiiJBgPxH7eTn0mtt+4UNkd7gi6lyQqSEM0
	xTNPJ9tmoyZyaSe0cO+z4te/xjCPJFjZh5CT5YnJTBljUNHL4HXEOEoZKrTGspsD8xNOWHgEBag
	nrQrZAuQzQ96Zp8qSF8BXrQ6yVoHHOUTIW4gQkfMNmygMKJrgMGSGPiTxex8rT7GZShLmdmhiMN
	EQzlet32Sztr/A0XspWO7UNmTNL5fAB2L6OMCwk71VIZlenj/l9grFjan1wu2zfagjHuUOYzeEt
	B1zdsBoQ+HJ8C2hbF0LBOIV9re1dBW+9thNmV4vS+l7caXYnExNN9UJJP3/rKsM2BENZLJKkX6A
	UN92XPcL/FT9yOsBQuJNCM8mPmf9t5+FTj3csjGJjLYwAzxjLvwn6Qc80lV6itUrb2hdXIrqloN
	xhoNdlX5Tc+Se8X9reUiqGFw434lwSMS+O7IWxq3j/UOhr9aPF0npdkE4aA3U/0fs0Aqx8/4cin
	VpPVfRdLhfdk9z/y5bfogdr5FhXbShsXVBIKaJTO48D2TrvQ2TAz8B09ta55GnDJms+0cpOUyEh
	gRKSGADiOj6t7rydGS2w8vtLsBeAUdhFG4V85rH2BM5rIViMkmqW28poVd6T/BfhQEuWKfZJBCE
	liD6LVl2vzKdn+lqPnv0DgQwSomHGFcer2d5Yg+Ix80CNcL4QgCjN96e5bpgg0AYWwNGnMpm3tt
	9ZkNGpuy5JW+s9
X-Received: by 2002:a05:6870:3191:b0:513:801:5c5c with SMTP id 586e51a60fabf-51a781e2bbdmr3929208fac.31.1798006652483;
        Tue, 22 Dec 2026 22:17:32 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b71c487sm11282617fac.15.2026.12.22.22.17.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:17:31 -0800 (PST)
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
Subject: [PATCH 0/2] pmdomain: imx: Unregister the power domain devices on errors
Date: Wed, 23 Dec 2026 06:15:33 +0000
Message-ID: <20261223061723.2810326-4-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The GPC and GPCv2 drivers register one platform device for each power
domain, but never unregister them. When a later step of the probe fails,
the devices that were already added keep using the regmap that is gone.

An LLM helped write and run the reproduction tests.

Tested on next-20261221 with KASAN, on the QEMU arm "virt" machine with
test-only device tree nodes whose registers are plain RAM. A test-only
kprobe makes adding the second domain device fail. Before, on i.MX6Q the
next probe fails with "cannot create duplicate filename" (-17), and on
i.MX7D the first domain hits:

  BUG: KASAN: slab-use-after-free in regmap_update_bits_base

With the patches the next probe works in both cases. Nothing was tested
on real hardware.

Yuho Choi (2):
  pmdomain: imx: gpc: Unregister the domain devices on errors
  pmdomain: imx: gpcv2: Unregister the domain devices on errors

 drivers/pmdomain/imx/gpc.c   | 11 +++++++++++
 drivers/pmdomain/imx/gpcv2.c | 10 ++++++++++
 2 files changed, 21 insertions(+)


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.56.1

