Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980996;
	b=Cr5V20vGrdwP5zt5r6A2aLYEuBGl+8JNTr3pMnAzqUYPi3YfxvCLoRkXYq1GLOpqCj2r
	 rpmo0pyfC3lk3zl8ZzSSBCIc/136ti6MMWLYlgpJCfMMTwnhxFflBx9S9GphszbP1xxd9
	 hTGBQInBV4gAvzT/Trf9jib1uQwTCCApYviA+lGn2Xl/N7fuchSEZ3wKUchu0tVFjDJWB
	 kOLYxeLPrYNPagRE9qc9qVam/W5ihgtcR+xV1Fh0sCE4hJf0/f+SvagJuRBIAsed3ZmN3
	 REFaWUt7nLi9Dho00AOTKVohDFaUmk1a85LQRPx9UoQBvhswoBXxOfigRe7+9PK6qyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6x0/C9S2y6k79/F7KFlRidVzFkHM6V+ZNeKpAm59pkI=;
	b=WJa6oVVLLs0xALLt6PmatCb+FAJtu574d+Z/ykIMF2FB9S7v8j8lsBUah4+B/8zC4d/Z
	 4UrjtJJJzagAZ75HZ4N61k4wInk/u07DBZ8tz1y3g6fO68xOdZCgp3afvmOll69YvcStk
	 tCoK5quXt9JV81GE7+0SFS1K85SRd+sQVdkkfbQ7znPtQJYlufXMTF9qJ7mKk9Ywb/fl6
	 0dmzcoK7SEASX2ll4gqVmn+a49jJQExSoocDDaGJ21/IqBZRk4ItGobJ5evJGGylgNuw2
	 FnUtAeBUczPYbylsb89xU/Xx2GN7SXBbycqRLuzNf0SfwvhRRq+DrGj9X+/DeHMCZXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ecd9BpLu;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74819606A31C
	for <imx@lists.linux.dev>; Sun, 29 Nov 2026 19:36:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74819606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ecd9BpLu
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3afa1c39cbdso43119291fa.1
        for <imx@lists.linux.dev>; Sun, 29 Nov 2026 11:36:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980995; x=1796585795; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6x0/C9S2y6k79/F7KFlRidVzFkHM6V+ZNeKpAm59pkI=;
        b=ecd9BpLuhR5VSzEp4D/dMlX/jnRFZOIr67e1eCvq8ue/Rmm2liIh03P1J6APPFfCOl
         GdHBf2ChWef0aM7pgl5krJ5kgLB1L+VaAo01yaH727AIlLY4qNlLvoFTiD1VDr8d30vm
         fvLq2b130eX3vPeJ5pZRT7zh7CJ6azjeRbiS2P8tj8C0BrMXjgBLtbpVgz3NAE6xvQTt
         txnjESdBht3sBGFXl71YZf/bzAUHOwAbj7Rci719XVlnoMc3LGNtJRZDqIxotfwAzUkS
         Re/j23aHeIdetU+5TqfMRIxSCDzTDKyWC0YNUw/DtA3MJxVA16lNcySFdj7Dt7zWMdyD
         jhmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980995; x=1796585795;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6x0/C9S2y6k79/F7KFlRidVzFkHM6V+ZNeKpAm59pkI=;
        b=dp8obrDpmzXcR45MAq4fb0L/FJpdpzGfQRdr9ejRIpWIjppPYjDBicSl7eDCsBRmk+
         7LFa+81F98JH/EzRWeJ0l7kUGGp+OZV27ZHHKh3AwjvEATKNtPqxfMBDSpLJNuMXvT+H
         viUBMMDBEz8o1wKQ+Mj2o5Cd0J0LBQsf+zd9VEmdCzxtSxQL7nPjpv7WaE/mZH1FNhFr
         D2rdAL72mDPrZwqrsccWK4IoW8Pk8tc2kSuOdKVSiUy7fX9tH0LB34jhX0nK3nt12rUa
         dLM00/5O34Yh2iyzxLNLv5gXQswH7/UL+ZBwkqH/dNc0+VY+KqPydwaBok3d3eqw4XNh
         THeQ==
X-Forwarded-Encrypted: i=1; AL+hErGWnlbjywVCLOwhOaRq54FlBt6gV54cg4WCGyf6n9GdZNm7JUAqkEY66dmhXhUx+X7g4/U=@lists.linux.dev
X-Gm-Message-State: APuU4Z8d7swD5Ir2Yw5r8HNVlaVRfgGPrYGvvkFnw9PnIWQlikBx7+S4
	DOf0FAux1yyIV8EvuqlLd08guX9rI7NKb/DcKuNEtKZ4l5w8+55BW8Gn
X-Gm-Gg: AZFdTZdi1/Mn3dlY3UGwTH60DgDkys1XF+DZI0eJm2HKdCNE2Fyq+97vfa/Fg63huRh
	eyp50BcGDdXPOp1fHXJakkT7r+yfoIpAFOQnNXArwWnUiMfFfN8V80RxfOxZcJ47yyFBROq/MXi
	u37oyVdZxkAnZyZU72KJ6/vHlXiGED9XwdXBRw1Vg//EcTNkq+ZGsDR56r1DMhcUM35QO0GyNM+
	8fSTVsArDIWqmsESzBXA2Zg+KQJb08OqFMuQgXWipic16JYjaDOerPfgbU6NSUpP42IlvmAP4nE
	JTdLX/Vhvs8lEUKY0AggozYxsocm3XJ4JOOyTijTZhnnu3RhBNV1jl5G19//ZLVKaH8ZzTp4iO9
	MFEKQ7IYwvFDDjkL8p0+rsA+/vxzsztvqecefcy2nm6aBKp1RkS5peD0Iyx8V0TFKqKUmQcBfOa
	brEtYxaDziEc8NNRppHGlJIG75530jzixzb0gR1VUAlphZTKdAc3UfJ4IEXv3Hc4aYhlcCUncUh
	B6+uJq/pdPqHirg0twbG+2+qQ2oRvr08ZcgKr/Iy6gLEGqVtUCGbL+8VEa7zkrkUhMCTJ25UYHz
	bMCOkcUqcz+lrn/cb4GaXYhR2u8xqD6X8AIb9IO9qHgaYOdP9ik=
X-Received: by 2002:a05:6512:2304:b0:5c1:ac60:c69 with SMTP id 2adb3069b0e04-5c1bc80a3f1mr9316800e87.34.1795980994518;
        Sun, 29 Nov 2026 11:36:34 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.36.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:36:34 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>
Cc: Peng Fan <peng.fan@nxp.com>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, linux-clk@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: [PATCH] clk: imx31: Skip EMI enable if clock registration fails
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598034123.2.11447790855133926836.pattern-ext-122.19@gmail.com>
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

EMI gate registration can return an error pointer during early i.MX31
device-tree clock initialization. imx_check_clocks() logs the failure,
then _mx31_clocks_init() passes the error pointer to clk_prepare_enable().
clk_prepare() dereferences the pointer, which can fault before the
clock provider is published.

Check the EMI slot with IS_ERR() before enabling it. Keep the
registration error in the onecell table for provider lookups and retain
the boot-time enable reference when registration succeeds.

Statically traced both registration
paths and built clk-imx31.o with LLVM 19 using ARM imx_v6_v7_defconfig
with SMP disabled and i.MX31 enabled. git diff --check and checkpatch
passed. No runtime or hardware reproduction was performed.

Fixes: 95878cbed895 ("ARM i.MX31: implement clocks using common clock framework")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/clk/imx/clk-imx31.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/imx/clk-imx31.c b/drivers/clk/imx/clk-imx31.c
index 962eccac63cea..4511abc2bf7d8 100644
--- a/drivers/clk/imx/clk-imx31.c
+++ b/drivers/clk/imx/clk-imx31.c
@@ -115,7 +115,8 @@ static void __init _mx31_clocks_init(void __iomem *base, unsigned long fref)
 	imx_check_clocks(clk, ARRAY_SIZE(clk));
 
 	clk_set_parent(clk[csi], clk[upll]);
-	clk_prepare_enable(clk[emi_gate]);
+	if (!IS_ERR(clk[emi_gate]))
+		clk_prepare_enable(clk[emi_gate]);
 	clk_prepare_enable(clk[iim_gate]);
 	mx31_revision();
 	clk_disable_unprepare(clk[iim_gate]);
-- 
2.34.1
