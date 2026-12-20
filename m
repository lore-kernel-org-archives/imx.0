Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777586;
	b=gVmwlobfKwCsXZ6AklQpQSoHwqECGtEd25HKySPabV3MZufUTEctmN42ZoiI2GlJ5ZIL
	 cBzp/gEtZsDzTeXnAhHEsJPrvJWEnjztTzKXhvurj9fe1CqkVIzDYwnECWmtWdYZOsYUA
	 uYGeqHsl+2jIMTJ5NxpKMyi14MgDZJKvKjU/CLMKsW62DpitbUx6CsVygm5hRHLfYzpZW
	 UDv5bsDLg5ICytBEPK7cBAOgiyhB3F/ROzZRY9wqTkM4LZWuxCLnFxKivdkE608kQK8fZ
	 l4mK4OJADBUnzZkxL89X0fW7Cc2H9zwz2Vw7EjtV1Qql75YhTAI4QXUnZCmZSW/B9+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qzaLPgdnVg4I9xv1UFOlosFv0boyRuzY2WMcuLu6Kcw=;
	b=vAvJ/KzJKsmrg+a0ZLigLvS57M2N4ie6cYNN5XDAzneQ3dmUT787LW0ZUYS5AvZVqWDn
	 Jgr75yoekmbRjoog4tFifptjFHmtV09MXPt0HjZGA5y5gLD+P1FyCcC7D79oZlP5+CS86
	 29yEw+0f8XhPkUM0Ph8PAB5aALs1WGIDI8yHylgT7JzLbVE77FfNRLPImSN9wUuvkKbFK
	 h2csyyCMej3f8OyXyAQ1zuRxK8o0Mn+nHgQygiEAgmSxLfNssbzpDPOnlcEowgCzam6Se
	 QSmeLzIvRnuxowabEKmZiBcPHZz8ii6W784SHYzqRs8DrCqG0tzCpuP0mFdVRXP7GFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zgqH1ALU;
	arc=none smtp.remote-ip=209.85.221.177
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD89B606A325
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 14:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD89B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zgqH1ALU
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5f1c795bc47so1711939e0c.2
        for <imx@lists.linux.dev>; Sun, 20 Dec 2026 06:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797777584; x=1798382384; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qzaLPgdnVg4I9xv1UFOlosFv0boyRuzY2WMcuLu6Kcw=;
        b=zgqH1ALU8wjFWAjprj/Cqx1M58qi732+CpQs+xTSF7nOHA/EiiIdUH9jz5calHaAmm
         ouy4Ipup1Jfq/7WXevnSptqWWPcHOgeSg2ejL1dKThD5bmokoU4IYrUja1N7cAuYccFw
         2VxY/6A8djmLnCBRwVqBCuzE7MiclhjeSo9trBoQDC86Odf8IXKPlwZ2suN53hpQ2fTc
         +47mxb8Xly3bG1u/qxx9enGrZbCFqox8eUhCu8Ufo23NQLBwnZ7Bly8vOowDXSwjLWw7
         fJhCx9SNXOj4fEa2ADP+qeEPcUZ7hUuM0oLsYirA9FpYy1B2WHZiwGFm6zqgXGmlR0vW
         B9Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777584; x=1798382384;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qzaLPgdnVg4I9xv1UFOlosFv0boyRuzY2WMcuLu6Kcw=;
        b=CSGPsCLrGLDEQzDpwEhLHSUMNByuQuQe54jDlwGBCsPB20xXPTB7l2T7XyAtY3qVzD
         ieiwTeZhiF2DpxSdvRHCz4Z090iri/3R2fv0ZIqzrd2/O2rOobTHYHMlgZihY4q1ixqR
         HS1F4rqU8UwC+RZqgkz2+h4k2T9ir7pNT5oEfdFNQNXJ60+kPGVigLuuENQJl/dq6wAH
         LZiC5CXmcbeiH2cyxaFGoWc56togOFq43zPp4zlkyv1xjH9L/Sh/WObypdEGVooi8fZB
         MqNtXvbSqyesgtZfNxHfYWIHUSQizajU0PY13G0YXKOjbIHgogphbc1u2aKxHZk9m6IO
         mMyg==
X-Forwarded-Encrypted: i=1; AL+hErHeHW1JjHu81v/nkvkQShyUgae1Gj28UVZzujVIIQ0nBMIUELuvW0r+PlKilWBi+d60Fvk=@lists.linux.dev
X-Gm-Message-State: AB4q+uEDRTSTNCC9f5u2f8hDY5pPY7zak21Zjo0fqTSV9cFegmHBrkXj
	TLu/jHhHEuqXtVNPj0BwpGzWbfwP8Yuw5XlIW/RhR2GYLTJ/2ZUpLFpQ
X-Gm-Gg: AZFdTZdVQyFU+FFoDe1RKhLEIZvmebI8zJ9GBAz0F6XpjqYxKhJDgKLe+pkpwR1OKUG
	Th83CpPPU7KW6HZpyFsEImlhkjVoqmQVr1Df6iPLW4p41tp8CFtTku/P01Ys2T63vkMdFtBzv+1
	u0g1xOZA5B9VjJOFjbVv3S3b/ugDTPkzwbuKllUuxslxU66yZT45iGRVGj0svlWUXAEclJ3qiNb
	mHIYtmSxFiEgi2c7/2llNG5GR/T5wuD0IAqjamjNXSDV/9R98oxwwzPUYgay/DtPWbMvAjhRU6+
	p8CJpyAzcbdAcOWkjnLbmIvTnfMLRLR5eHfcpN2HzjYSaZVXbrMAw1exkmiHqy2r8aJKIESpDMp
	ji7zgwbhLglYt8F0VCjmZn10HEzaZ24TFQJIyylg/lnPlarCeNl1sKv93Qp8I8FEf+AdB08OicZ
	2JZ+JEE543fvSG9aDsvhGUkvHoW0AWFNGrjIQsBQj7B9QEQcVaAb2bBSYRzeG73D6CTGoiIlMCc
	3+7v0FlmBzEBmtkTWDfbT3efN9cwQbdChqzr9w0nbv1C7bD8y9uEiQQFbji6H7KFpW2ngNJqFC1
	+1+f682wiaJyojzGDZ408rvGwa9k9rdqMl2MXSHX+ucmheAw0f2x8zFcnU06ujA073wKVnigl4p
	FFMfwCAPtv0PoMLJL0CaPa6vHSFhHVU2kZkFYbrPaVK9rb2kRmB8f5aVgAcspVxt43tM2B3z5Hp
	sf/Wdgy5n6JYDpnMit5MXFpw==
X-Received: by 2002:a05:6122:3a07:b0:5ea:9ec6:72b1 with SMTP id 71dfb90a1353d-5f1d89989damr1452990e0c.23.1797777584463;
        Sun, 20 Dec 2026 06:39:44 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50f86sm1095160e0c.1.2026.12.20.06.39.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:39:44 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Russell King <linux@armlinux.org.uk>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH 0/6] ARM: imx: check ioremap/of_iomap return values before dereference
Date: Sun, 20 Dec 2026 14:39:20 +0000
Message-ID: <20261220143926.15706-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This series fixes missing error handling after ioremap(), of_iomap(),
and __arm_ioremap_exec() calls across arch/arm/mach-imx/ where a NULL
mapping either falls through WARN_ON() or is dereferenced directly.

All six files were compile-tested with imx_v6_v7_defconfig and checked
with scripts/checkpatch.pl --strict.

David Maximiliano Hermitte (6):
  ARM: imx: pm-imx6: check __arm_ioremap_exec() return value
  ARM: imx: pm-imx5: bail out and clean up if ioremap() fails
  ARM: imx: anatop: bail out if of_iomap() fails
  ARM: imx: cpu-imx5: return early if of_iomap() fails
  ARM: imx: src: bail out if of_iomap() fails in imx_src_init()
  ARM: imx: tzic: return -ENOMEM if of_iomap() fails

 arch/arm/mach-imx/anatop.c   | 22 +++++++++++++---------
 arch/arm/mach-imx/cpu-imx5.c |  3 ++-
 arch/arm/mach-imx/pm-imx5.c  | 20 ++++++++++++++++----
 arch/arm/mach-imx/pm-imx6.c  |  6 ++++++
 arch/arm/mach-imx/src.c      |  3 ++-
 arch/arm/mach-imx/tzic.c     |  3 ++-
 6 files changed, 41 insertions(+), 16 deletions(-)

-- 
2.43.0

