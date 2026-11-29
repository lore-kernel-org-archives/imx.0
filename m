Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795981029;
	b=YUPI9Ax7HJV8CLJ0f+NsxNamf+9wWq6Ky+PESgfILn6Cul2oV5/u5SLuL4EoHnquU/vE
	 XvoWaEiQoxFerGTjFvwuvNQ9bRhFzQCnDM6jhiBHcvCPlStv92s83JrJUbDL81QDnha0u
	 XYoyakD2MLZtopnIExrW2Msn00HXOdIn90GVFU8qVpn6Homt95xDMQlsLrBP6/tQGuPup
	 ErIxU9IjzNBa+hsl7Rd11qwGetquKSj6O24bUpElUvSuKQdsMGOqRC3X9zv3l3vTkcllJ
	 UO0Tsq4iGSFahSYq68rvRbuoFUAVSwTVXC14zRnw5N1xkn9r27LiJx8w8WSXQPE9p6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795981029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=72728vM3ISOdgBozCqRuNKvaWv3Ls3xHKtuuw0qdpvo=;
	b=V1p38uXvNaITq9UXQlTLjgkr9OuXxy9v+GhGGdZSdMlRaqM29BGTpElSLxeSvwsLDygf
	 0l9dq3HAobSVPH+lsHUVznBB0G41gWpzQbQ1ccYRCzEfz3cgVtlCpN0CnlFohIU92fRcg
	 RLCq30FhHBWpo2NesTkkyt5ZkMcVFMkuma2zcslb1wniLTDy2WSCh6Ul7btgGgLq/LkMB
	 oeLc7mqPlOWoVDp1BCAltDGV5KyfIa61AkEYfDD/SjJX6nSzQQ5S3kPVdhjpIMeFfGPuz
	 ZLVIA6DjII25EUhmhp/zjj+zm03478mlTS3LY1PxWEOH3gAJjk/PjFFGpjYfKYeBn6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oj2mLn9H;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C9E2606A323
	for <imx@lists.linux.dev>; Sun, 29 Nov 2026 19:37:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C9E2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oj2mLn9H
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ae417eb235so81285981fa.3
        for <imx@lists.linux.dev>; Sun, 29 Nov 2026 11:37:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795981028; x=1796585828; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=72728vM3ISOdgBozCqRuNKvaWv3Ls3xHKtuuw0qdpvo=;
        b=oj2mLn9HGLIIVIVR7aqFKMmwDR0GONEQcKMfcUtdR8J2wq/q6lItJSTkzPf9eY2a79
         y9FF9OJGeB7V0xIckmyMcKp/HqGNqnw6c75WBiR+SWXznt7L6JXuiQAyKs5+/6fuaTz0
         u7lEw/4r5nNM+F/O8yk659dXEQ+n1u5CElAQiutkf2VLno1vpopFZ2HHU4+CK2UjnT05
         KnR208yJDP7VAIJ2Zs8NhaKiHlA0j1q5q1idU77Ft8kdNxELAMxbZ1g6086TLrOt3/XD
         HYI4lbQZqBpDdFu/rJpmfdeqc0gZ5Q25JM7XXhPXw9qA//qP6pDN0popl23nKI3/byCp
         P+Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795981028; x=1796585828;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=72728vM3ISOdgBozCqRuNKvaWv3Ls3xHKtuuw0qdpvo=;
        b=u1QAEWvQOr62YG+l4mGHvPOegOjgpBmz7kQY4QeCTA0Uecc3tyHq47gJdJ0oQiZ+tu
         yt6X+D2cBKuQ1WaaJGNUtEVk+9ZqO0V0Spp1wp/1uv4JJn0MJjNlzCurXeXvLinNs/K2
         ZpGFF9kIz6J/knhKTkzrSy+YkHK5qd/YIAnXLqZ3z/kJFRo0UMquznfNF+1UZb9N+jNQ
         7uYEIs4FWPUx+c8LEUqGHDnRqljNwVTp8bGllJgHJ1VB+vPRsSSD+ip6Rx+rKbU1HUQ5
         ZhsW05QzRjU2WCLXtzVjXKtXdSuhbEyx3gANqF6jWgGa7olNi/INm/ZC218Q0Md6TJKd
         btgg==
X-Forwarded-Encrypted: i=1; AL+hErFIrtr7BhMh+v45dM1Pq3UCSdrb4SSlSMw8610F2T7OBN6Cm9WV29JOByeiS0ZXclcE81U=@lists.linux.dev
X-Gm-Message-State: APuU4Z/AloSojD5UTWB/1+0saG2ibzSiT/BjivNmxyGjYkqX9P2s46xV
	VPIiUXRmGKmf476cUs74t1zRB0MbS1HBNItAp2IkxJ3Uyl/ROj0Yhm1P
X-Gm-Gg: AZFdTZdw/4l8V/d6OgFbmJm4V77hZvoow00wpCbnUXR0bG83Km1oI94ttmQfeDHIKTq
	dACNkxutKMOvgJ7S22KZ0xt6HIHROKkEIUVAb9DBsWmB3aAb4uFOyT2AKOgFgjyCApr+7LoHGXC
	W0HGdiUyqwO0bvMKCHK42OJi/zxMy2gPyIzKbaM69oVYqbH+1db8pKS/cYS2qeJKkeSTYJ5VIr3
	pDEQl+q95pqrRI9lS/Ln8hHgAXO0juMdQb7DXDuMh3CDV4FuwYFnGmFoyOrtAoqc4XTPEkbqA91
	OtRZ0dSXHDix9QmKK1Ee314t/+CpWZsrIBdxNYu2n4j55A0vz1jOquL253pBzM7Yp9cdRhiwCok
	HNzTHJtNZy4CJUdVj7fCFjiWOhnQPQPYxCpFhTUmN/9oYNPBiWqpOANIZITBtYn6uu5zv83JXRM
	CYqnIm38K8YalIM90o9YVYeuP5WnfEKaTv4pZ8pqgYfHdU5IGyPyef0qbHJF3j1nSy1uo5KjhTJ
	yyfh1TBgajm3e4giKPEV8686u31Ci0lNV6VKIGwBUXcuiw9PkQWaICSa5LOnLwKFVgylNtarLxT
	aPgKIldPtEcUYnjtT/6qLb/fPnn3wg==
X-Received: by 2002:a05:6512:1081:b0:5c1:44ea:cfa6 with SMTP id 2adb3069b0e04-5c1bc7bcc56mr9345757e87.18.1795981027489;
        Sun, 29 Nov 2026 11:37:07 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.37.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:37:07 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>
Cc: Peng Fan <peng.fan@nxp.com>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, linux-clk@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: [PATCH] clk: imx: Drop unnecessary i.MX50 IIM clock toggling
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598034157.2.12985192856369003609.pattern-ext-123.20@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

During early boot, mx50_clocks_init() prepares and enables the IIM gate
to print a fixed silicon revision. If IIM gate registration fails,
imx_check_clocks() logs the error and initialization continues.
clk_prepare() then dereferences the error pointer. If preparation of a
valid gate fails, clk_disable_unprepare() still runs and can warn about
missing enable and prepare references.

Drop both IIM clock calls. The revision helper only prints its
arguments, so it can log the fixed revision without the IIM clock.

Verified by source and diff review,
checkpatch, and an ARM imx_v6_v7_defconfig build of clk-imx5.o.
Runtime or hardware reproduction was not performed.

Fixes: 7a9cc1ad213d ("ARM: imx: add clocking support code for the IMX50 SoC")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/clk/imx/clk-imx5.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/clk/imx/clk-imx5.c b/drivers/clk/imx/clk-imx5.c
index 9c5f489b3975d..a012971e6dee7 100644
--- a/drivers/clk/imx/clk-imx5.c
+++ b/drivers/clk/imx/clk-imx5.c
@@ -351,9 +351,7 @@ static void __init mx50_clocks_init(struct device_node *np)
 	clk_set_rate(clk[IMX5_CLK_ESDHC_A_PODF], 200000000);
 	clk_set_rate(clk[IMX5_CLK_ESDHC_B_PODF], 200000000);
 
-	clk_prepare_enable(clk[IMX5_CLK_IIM_GATE]);
 	imx_print_silicon_rev("i.MX50", IMX_CHIP_REVISION_1_1);
-	clk_disable_unprepare(clk[IMX5_CLK_IIM_GATE]);
 
 	r = clk_round_rate(clk[IMX5_CLK_USBOH3_PER_GATE], 54000000);
 	clk_set_rate(clk[IMX5_CLK_USBOH3_PER_GATE], r);
-- 
2.34.1
