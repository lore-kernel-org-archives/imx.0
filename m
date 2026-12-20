Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777596;
	b=XQf6A3kDJ8K6mTDB1l9ZtL9N3sf2de7czOlLsSonQ/jtNrbvrULvAQ3mo+B1qeTvZwky
	 odycBE2SUrtg17ynb4W8osJNzOOJHIZ5ndKNxTWS+pyED/rwitCt+gpj6jh2YR1ryFcsI
	 i1eJmF/x+yU2YIAdheVxvRtCZdniy242NZr5lUIWgYq/TWsapuoxqVL2BHyQ+QxWGw+dQ
	 P+gXAo5BOIKO9Wmhoc0S+px1ga38k5ohGTsi5vdfKThLGdh0wsgiWkVFaciRPHF7eD/PO
	 a/8LaLNwNLlQAvRx1MY5R3TaoCug726wr4uShtdi84LqIRzgR1bMKuoZatZjswAZ3ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZqpKFRajPk09/jOZfbmydyxd4jtVhA0Lha978jo6q0c=;
	b=jiohViWwIuORSZd8XpBgEcpANj+SOYBRiTDdMD+yNN0pKleWTzDRwIMGKR8ET6tGMFTj
	 xfYx8ny2ZHhEkzMmxGcD/eSBKvFcYZN/GLWT90CHNuibXGuiWERUEvTyhr7J9EkviMJ8i
	 pW+Ac2VFZgy14NpkkKoouuojbW8+xdBTBKGl05DjBbwgFTDVHYC8kc7ziWYXD5s5M6u/m
	 NtRGrmda/nkjowCLTM1Bcby3UDoX8MZrnGaaueLAveGL17I2jm1eUuMXR6IC5/kh/G/rJ
	 vgNgYyJexh4Gn5DbuulKdHtVqPEIaxPbr97Z29C3aqAJklH5zOb1cEtM4dvQJpgIrKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I2arpyWn;
	arc=none smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E43606A33D
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 14:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5E43606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I2arpyWn
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5ee36376a0dso2105815e0c.0
        for <imx@lists.linux.dev>; Sun, 20 Dec 2026 06:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797777595; x=1798382395; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZqpKFRajPk09/jOZfbmydyxd4jtVhA0Lha978jo6q0c=;
        b=I2arpyWnPhVNNzoMYFKfpcF+N/0zrBYMgAEs/nGwexOTQjCg+5uK4xXhJkTfe6IWO0
         egurJjBufUVEdlxJRDdx+9jXlY2vSvqEB4d/aN2dLyrR1cQoYS9tPJayWSr1d6tX5L7z
         83l3jWQwTTWmlo8eD35QgRdp/T49wVJJXbOFRUP9qR1t00xB5uO6QHhVBr/gi8JwqOsH
         lOdkByHjCxDZq0ifPImmb8KX4K5SWiaGdFjBeZcKE7xu8/mDOHd/NrKzQkAhppkJbMOx
         MLFcuesznEpB2vkIjbfFX/49mAK9FjqpIjOY+rQu4ah8+rdiSoFo7ALThLPpKVVPNrrU
         83xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777595; x=1798382395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZqpKFRajPk09/jOZfbmydyxd4jtVhA0Lha978jo6q0c=;
        b=yjg3mQER2SwjuaPqiBP30W6F0K77FrmAQ2Y/5BWVzY0euyaQPpPt6CQSfNufxOqjWb
         zxWGLFvAbL8H1Yk+U58dXZRxaSXFmhBKYpjhhqILitLOrcEULPRrl/J0+SlBRz07dZxw
         Q4L2VPZ8Fk54fA0gia/r/GLEsvmZKSKIXbGEPGtzkvzT/anfCKUNeZgzv808TVE/5DDg
         gJW2eblRxarYR/9QTgL9re4ZnA/NoLezKUcNJ6kUTT5/RUIcPqk9wdxNKpl+1HXi3TWM
         gufSHmEll/RyXOfGsl1v0nWmbV+q8EZpfKGWwZ6GkBnFUnGJCY1E/x92u0tJ6Tkq5j0P
         WtWA==
X-Forwarded-Encrypted: i=1; AL+hErHZJse2ORXZ3sRI8RdGoc7Vktt1wUAjf7u+y2HijsW9u3qitBtIwXG/dxP/BdxwinN6syo=@lists.linux.dev
X-Gm-Message-State: AB4q+uFwdlap/MGp9jLN8o3YTvCWmbwyOW3ikmjiVau0hEuD0twuRKDG
	wtoOyrYJNidipEPFRVAhWwm2mMhuuGOOZZ1Tl6N2bD5Ue4pSu874r4uW
X-Gm-Gg: AZFdTZe95ZIdY+piC/BB9yHviLI6vYWP5Lwhy3c22HklIDA5teTUwIC5zw7dwZZbNoU
	vSY+gpVt4UBgKp2+otvVV445oGKGEtYeZZyYXRBFJlHxLTdrRh4NB09Uxo0n0Mo5JZb1+Afa4PH
	/iWp9tDjuOXeRIWhGOVza8BdR4DpAUqO+ha0X8uv5+Xb84xMXtnOkCp8p/X8xhqc3Tn4FS/nGOl
	vPu3Z52QbGXYkxXUqz+E2VtWBWprna/ggx1CJqM9Hmwne+IYsEgwP9Ht506cPeTfHVeJL/kuwlD
	QMYMqmkRjKa4B2AUzGAHAnKRh2samCcTv8X0M0mYtFSTNE3ZG0JhP6MOnEYsn56af/mlLBwI6w9
	BmFEHrKkilswOCj6W77BiCaCjMsGS4xx2APXxC4rNEZLmY8NnefiNO+der4u3YFTReNQvEpVQVh
	TbvCjO0zCjSR7G3bEtIM257bsr82swjvyUQxzxdVa10unk0D9y/lvgLbyw/OKvnrB7lk+4OdBcH
	R/nrIY2WNjF/BeosW4xeKEEWoLeQwbuaxPREDfQotgcl0jVlg4zHqvuM5P2I7EmGIJDYMcbpJBP
	Nny2VyQpm0INc+zAVsdQqD4AuLl11aaZkHa+oo7nd1hr9BiW65Nex6DRcS7NGEl0HG0qKh66W+/
	2hrYB32tkPxStoDShaD9kQKpjKHzUw74VRN5IJNIZza3ipKw5n+Bt4dXN8KPSEyGd5K9VxhqkPR
	Erk8UA2DRIDwIB6bN15TEttENw/11CZMX3mUYGeHeYgPM=
X-Received: by 2002:a05:6122:d0f:b0:5f0:5036:2fe3 with SMTP id 71dfb90a1353d-5f1d886d813mr1686858e0c.1.1797777594742;
        Sun, 20 Dec 2026 06:39:54 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50f86sm1095160e0c.1.2026.12.20.06.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:39:54 -0800 (PST)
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
Subject: [PATCH 3/6] ARM: imx: anatop: bail out if of_iomap() fails
Date: Sun, 20 Dec 2026 14:39:23 +0000
Message-ID: <20261220143926.15706-4-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220143926.15706-1-davemadmaxxx@gmail.com>
References: <20261220143926.15706-1-davemadmaxxx@gmail.com>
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

In imx_init_revision_from_anatop(), if either of_iomap() call for
anatop_base or src_base fails and returns NULL, WARN_ON() only logs a
warning and execution continues directly into readl_relaxed(), causing
a NULL pointer dereference.

Release the device node reference and return early if anatop_base fails
to map, and skip reading SRC_SBMR2 if src_base fails to map.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-imx/anatop.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/arch/arm/mach-imx/anatop.c b/arch/arm/mach-imx/anatop.c
index 7bb47eb3f..dc162f7e6 100644
--- a/arch/arm/mach-imx/anatop.c
+++ b/arch/arm/mach-imx/anatop.c
@@ -102,7 +102,10 @@ void __init imx_init_revision_from_anatop(void)
 
 	np = of_find_compatible_node(NULL, NULL, "fsl,imx6q-anatop");
 	anatop_base = of_iomap(np, 0);
-	WARN_ON(!anatop_base);
+	if (WARN_ON(!anatop_base)) {
+		of_node_put(np);
+		return;
+	}
 	if (of_device_is_compatible(np, "fsl,imx6sl-anatop"))
 		offset = ANADIG_DIGPROG_IMX6SL;
 	if (of_device_is_compatible(np, "fsl,imx7d-anatop"))
@@ -138,14 +141,15 @@ void __init imx_init_revision_from_anatop(void)
 						     "fsl,imx6ul-src");
 			src_base = of_iomap(src_np, 0);
 			of_node_put(src_np);
-			WARN_ON(!src_base);
-			sbmr2 = readl_relaxed(src_base + SRC_SBMR2);
-			iounmap(src_base);
-
-			/* src_sbmr2 bit 6 is to identify if it is i.MX6ULZ */
-			if (sbmr2 & (1 << 6)) {
-				digprog &= ~(0xff << 16);
-				digprog |= (MXC_CPU_IMX6ULZ << 16);
+			if (!WARN_ON(!src_base)) {
+				sbmr2 = readl_relaxed(src_base + SRC_SBMR2);
+				iounmap(src_base);
+
+				/* src_sbmr2 bit 6 is to identify if it is i.MX6ULZ */
+				if (sbmr2 & (1 << 6)) {
+					digprog &= ~(0xff << 16);
+					digprog |= (MXC_CPU_IMX6ULZ << 16);
+				}
 			}
 		}
 	}
-- 
2.43.0

