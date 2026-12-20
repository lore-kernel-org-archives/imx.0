Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778896;
	b=LYv2yFeOjH8gPrL9kutncr7gtmFxxz8ciBO/Tz8ijUAluBrh8iKqlKI/4j5IV9d/YQfc
	 k68/oCx95c91cYYSe6SxuHEG9v8wR0q9QrZXpLH7CS6ERkMpzcyAuLAy9Vw/IgcW70L/0
	 K1p/vmF2ccdn8avpCUbJDwn2AsIKWAQrKrF0dyd+EsxH3jJ4nkHvYePh8nKQ+v0nLVhF2
	 7HGVI4vCigQUJa3pStQ2SYaLT+mcE684RFFKSq7aimGy6peLEAR4erZd41ypnaMydu1is
	 9lYHP8RVgVJ9MjSw8aOXhjlMo+fKybTCVEmRC5r8PRoLaf7kwNPdDpYXgpIEBA90oLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=45c/RhsSNzZCHAlh+WuFyDnDImBJKPLgNJrz5MYyOjA=;
	b=ZbU16C+TsXjLeSQG/kWnwKqX6Csipt/EycKEyHSn+w32Al7Ao5Nxr+AtXOQLJ1UViYTx
	 b45dXrlnZysOu6Er2ojr/H/0R1FlvPIpmvL7ZwqWD1DDoSwvkjv0Q3m8bCY1jX93mDuK2
	 kCgs62zV3zQed2PzJWdC/jsOOmSzob9JHBcevoNKhhaqtXbtI2r7IevqwCSqYSgxYkiNS
	 4AbHOcX+B6tqlPSj26P38WH1eooC+Ulaa406rR+PVD2cvzHDBvlDqd3iZkbE/87DoKoOa
	 +9aBKd7Fs1HBGLUhVZq6PyjDy/bolrWnfXUzagdbaIlb/MDe5I+z4a0m3fUrP5/amew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8FaeuTH;
	arc=none smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 683F5606A31A
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 15:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 683F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8FaeuTH
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-9a3592a5541so110896241.2
        for <imx@lists.linux.dev>; Sun, 20 Dec 2026 07:01:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778895; x=1798383695; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=45c/RhsSNzZCHAlh+WuFyDnDImBJKPLgNJrz5MYyOjA=;
        b=u8FaeuTHYg/h0CLxFsJFu33ZHd4cRWGLPVzPatNI7AD5oS18XUvDZGid0KOmLb6yhR
         mFn8ggMapps0IGmXKV/2YnVpMdPxiNkkNiMVoOJvHRimzB6zV7NvfK1sKc+9s76WFW8V
         dIfcbG0MgiZ4yUALHcD1go70kSvqjkoPyzfNiHAQ48DXjJpQ9KJnFsJUEEFL4j0Naal0
         bN0nv/X/XJZfS/bt9+TFe0k4r8mPSPlKTpL/hT5Le70jzRiC6L/ZL8HFa+Btg6Xn54XS
         y0A284hwC36XlVSr++S7SamoH1hSvu9X21UDe2QdtW0P3G+aPKuKsxsOwrGSGy0s4/UZ
         2urQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778895; x=1798383695;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=45c/RhsSNzZCHAlh+WuFyDnDImBJKPLgNJrz5MYyOjA=;
        b=adtk/cTzkcseEZtkEaJZocC4tIERHAmcaRPsyvKuo90CR0HF4kXmTBgROHCOpqVIm8
         ZL2OxI3SERxVdf713YecMaIaWlHQy0wcjyB00E8W+qhecs14+sWhmRJ8tq2gZJvUwdhE
         Ncw9r1FugWqSeKbVBNgwysvFZBYvOqa4zyJDmiZzcdh11zk5b39TpB5qXSiM6Ed7c2bY
         CrJLHUv6KJxF3G7F3vazSu1qjFee0mL7Dt6PJo/UarOuruiXzrytv/4xNCPnAOaOhLbc
         TZo8LO+OiKn7mHFBr2w+150w3fFqHnTVE72Q8v5yIiNmNGMpL+8yjfRPWzFqYuwC5wCZ
         pYVw==
X-Forwarded-Encrypted: i=1; AL+hErEV8pgyWva5q8NHjYj3jxctMJ7Zy8I4KIttDb1Wc2h4ygLd+aWPOlRa5Rz8janJxVPxR6E=@lists.linux.dev
X-Gm-Message-State: AB4q+uF35GRHAooD83M33cInHNKYvvA6NN7j6NJ8WJjb/hW6k1IKnBKc
	Hv7IF2hpgAOJmh8tG8YdFCTH3GFLCSq4HGZBfraBmfItZRc2df9cZMNn
X-Gm-Gg: AZFdTZc9EUOoUw1IYV4L0D7lzpKyk/OVrV7FgxakTDjTgLV8tCLh18sduK2FoWZCtoE
	GOcTmjam1wfWuMMZMLkgPDa1Vvr+aavhUG+QpOv7SQuu1bauvSgyA3gMRJJXo9m/EqcAp0COBgc
	sxwvRL95vfcXRDW5Kgf9LSY+Njs7LSYiR/VoBkzXST6QRPvRzv/hkXb/fkuGbH9EqIUq+HOogE5
	Wnq/7JrQZHiTEBBv8pnI6g4MaGT7+Se0kBnk2ML9m+e9fVsJY+bG8g3lysP6nZmRbrQTcXxxvvU
	ra023i+5sztUboBR+MRGWAJSPn85XIxUwlz+1sA1bMNuFyWCQwO6EzGJhABDFc7VjAASEuuYXVr
	OIouMuSnEs6bVVKkPEo4UBnVS+WeRSoTfuaD2P/D2w59lL9ESGUta09/nXzugHp3i6yR0bqISJr
	jS7erYmGo4KQIhFITUlgq+6o2lcslNAAT6lfPVx5XvpNCKKWZIhH6nEiJ2ENj3MYAHBcK8k306g
	ddejMGiHY0ICRtXJFMAxmNyjWQEWsc7LGO0DCwA6pjC6teYy8L+KuhmgN+f1y9P9oKaOJp/nOjC
	8n4OT7JReu4iO69HfLusUXJaSTFyIngybgI0l1CnevuYOODKtNJZnDnZtsUB4y7JeQVw4BFPdsH
	WfSXgLccASmUTCQjppPryPLiiCJseWPpJqI4SOBaGDzgkhLcqMvpAi2jMZpxuNRhSM+DwYmIOQk
	G5TaoKVpmQnPwCuF93Wtff5w==
X-Received: by 2002:a05:6122:208b:b0:5f0:41a0:6063 with SMTP id 71dfb90a1353d-5f1d9f041cbmr1020451e0c.14.1797778895026;
        Sun, 20 Dec 2026 07:01:35 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a36b2a17c2sm455766241.1.2026.12.20.07.01.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:01:34 -0800 (PST)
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
Subject: [PATCH v2 0/6] ARM: imx: check ioremap/of_iomap return values before dereference
Date: Sun, 20 Dec 2026 15:01:04 +0000
Message-ID: <20261220150110.17055-1-davemadmaxxx@gmail.com>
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

Changes in v2:
- Add Fixes: trailers to all six patches (per Sashiko AI review).
- Patch 5/6 (src.c): return -ENODEV in imx_src_probe() when src_base
  is NULL so the reset controller is not registered unmapped.
- Patch 6/6 (tzic.c): return -ENODEV in tzic_enable_wake() when
  tzic_base is NULL so idle entry does not dereference NULL if
  tzic_init_dt() failed.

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
 arch/arm/mach-imx/src.c      |  6 +++++-
 arch/arm/mach-imx/tzic.c     |  6 +++++-
 6 files changed, 47 insertions(+), 16 deletions(-)

-- 
2.43.0
