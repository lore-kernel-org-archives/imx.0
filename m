Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925658;
	b=0GNtpyBcy3FqFu1rVgGfAPNy3RuL4nKgSfRFnIu+kmS2otof4HXOrzDj91d7fckjE8yM
	 5p7fAY8PzniHy5blYLWC/Hkmh+N8SfCUtn6jHFX6IiIcJbGBKCrjqeEBSFviGNyUVWx88
	 0UG+EFw041QqtfByJqZb+yc/tHgPWDQXzsI1t7NM1chs+j39txsrC/Nfdk0hsZuSs3unT
	 9f2TN0KHqiKVux6KW+T0YdDyIoxpioAbWhYm47yJhnVyn7lAKFlO2qN5PzsIDYzU4FyJg
	 5Hn8g4eA1X4Atl1QgoJ1jAT60MgArDzYfEBar9JKnIRo7Z9V4hJvO27tilr1ezm71ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925658;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CPWxTDt+yPjjMgn2GhvFvshYZmZar/0NRXQumTH4eig=;
	b=tp7CfHk3LPcthjRCASd02sEZKSacupfR25eQ6AWUeZX7KqhEF2/vBFdZrEpaWxxLQ5mL
	 rYCf8gnVuGMv/eZm0k3QtYz9RNPrH77gDJRcX5SYPEqHqo+F8yTLcSfmFJuBWO5RIJknw
	 YVA7uTNYTkjoB3m527dQQj+09r9G4pPhnWMHjwTnlUDhhWA0YEKQi2LErjQl2onBGPMvg
	 facZzhQje72iODL0ywN3/1TKApInFM2EXRP1yb6CX82Nus7jPKQbhibqfWm5lbFqLLAB1
	 4mxjxO/sf6ijhRUEAMBCRaAJAMQtu9hLRvFweW9wfXwflKKRNryvrSU+FXDEHGaG03Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="oQOzA3A/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j7FZXh8e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96254606A327
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 18:00:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96254606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oQOzA3A/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j7FZXh8e
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEvNeZ1930574
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 18:00:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CPWxTDt+yPjjMgn2GhvFvshYZmZar/0NRXQumTH4eig=; b=oQOzA3A/xaiv8JxK
	u6tIuF9OpGYtrU2ZEeYvtmrPO1OQ3qQ+XW6vtIbagEy6KipFrDN+6gSmKkJq5C0C
	srlv50YOtbjkUAFLcjd/OmAAcMDkhx2C60I2Zf4b0KblorpSsGMZzJx+8jPwMlAL
	fBiXAZRowK1kqOJde8m0nOqjygFC+3A5P18Q2lUF8WrtePeiXdme3ZgKrxMH4rDl
	+VnzoXTRU+UaXbRb5mWBWcK3mLNMiZfn4psdVkr8RAf/cc36uzAIa0O/ihCs4Qc+
	WXIYSPOcq9OdRTwbVpzDhTT6AHjkJrUvG65OgaB9Ai4h+tqnw6B0Cr1J/yr8MNsn
	ZzOeMw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfxa394v4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 18:00:56 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd5fd34fee0so79571a12.3
        for <imx@lists.linux.dev>; Thu, 10 Dec 2026 10:00:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925655; cv=none;
        d=google.com; s=arc-20260327;
        b=W5rVMHlLM3YwDK40+Oia+xGM+P2HPP6L5InlmatBRVi5LCrATLfk49GWscRzrmwb2i
         Q664Ztzkiv21U+UVK+cKAgpEodrkzNU4dG0NCWdFexMz8jlvZ+/ee9J8P4wIn/IvqCu0
         LTfUr2/V6rgWVemsWwr3awcr79u0bv2l3QcJTkIehoG+0pG2Nb/NSOHY+Gf9u47v/AuE
         QDy08rkP3FZ7MmLXlXqIph4hL/Lglx1JyagcwSK+vwiG0WkwdLB2Lo7cL8gPjS7ydP5E
         tjluieXRWb81Lt5BwutgGbEhDP29hP1IBYVyEtH13sWQZtGmE4ay9YVgmjBaZSSwbcZg
         4oXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CPWxTDt+yPjjMgn2GhvFvshYZmZar/0NRXQumTH4eig=;
        fh=dy9XFnhRaHafzIqxQ+gX+WIdlAlJItPz21r+G7rOwUU=;
        b=qeB8oFOHpGwSkxGfIT/Ywk0kM5QwqwKLhuUUBfAsxFib5VcThnFxzfXDWDMt8GZCHa
         2gAAcs3zD/DWM5gDoqUQcBUysjumwzxkmsWGIpWrFOoBHezBz17nxF3hs5xOTwKUshjB
         wwV6Y2JX4jiPYzz2Jb8HK8N3y+56NThaTpBsY9C/Pd2rGp83BLVxt/ORfgYPfx0R90Ks
         kbQTKfDDoTrSZY1ZWojtACUvyw2K/g5AvWzwaCQGJAA/4+tXne2teZ2r4jMUM2EgFeeN
         bUePhxpLT/ruaWJcFgraxPIpjT61XC5pu/OeBQbwRrM12tfn1lN0swcWf4Ai2KnaPcmh
         nz/Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925655; x=1797530455; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CPWxTDt+yPjjMgn2GhvFvshYZmZar/0NRXQumTH4eig=;
        b=j7FZXh8eDONmacb+ENB+hoNlne0cw2aB7MFFsVIPmlo6K5CV+QLWbwGbBJZ5M7qFN+
         UcYdBaJHqWBOfIlG4CIc7QGUufnjiSGTTadWaUjG551iF/c8QOQ5NLKZKrulf2Ha5WEx
         Us9Zr2xKlmKQCBecMCO9x/IjxBo3jIVdQfZbLovVRy7kHoAei4azGmk1NJZwFRsMKHrv
         ke2jnbCg0sOpriRvxg7TvZtOHcxv/8Bht/o4tQb3AZgRUgIPNxArODFpuWv4eLk/TeMu
         b3nKtaNdBOVA6qzOMMOH145a/MtmIi7bhF+D40+hzKqXJTFDQDRQT3mJMrWjWkN/M3e9
         BTUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925655; x=1797530455;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CPWxTDt+yPjjMgn2GhvFvshYZmZar/0NRXQumTH4eig=;
        b=H8TJzMmffQiVAupCf20XYb+raSDUrjohWtvucSU01u+WZ+8d3lRjZUxczhYwqYJ4BM
         C6G8o/30NPxpfEzxN5+CF/3Vx/ybfM1sWccdD2QsFxyihlciSKfdKHInq+Ae1ekRgCiG
         FCA1x5wzqT3jmBPaHoYeLVkmbXnr4/z+nlkX0q4bbmsr7GTLybQzJKwZVYCKi7xOHbon
         He7PBukCpudk1yf/ZMoWSjtN9vSEFWyI3S3ZUCjKL/RNJd8ynbFVHdI2q6sJMPxVqwg/
         VvfbbafS5PpjsIsz6KnYgRhaAQhp+nRSew371QfgHHDOmKkJEdpvfLCzalBgtx1I826O
         Qb/g==
X-Forwarded-Encrypted: i=1; AL+hErFq1lBduXtUBkXQgZJgSfZ/sXsKltQ7siyHllJwp7tFrOstvNupv1bUf21Df0ZhwcQwLOY=@lists.linux.dev
X-Gm-Message-State: AB4q+uFHpdJtnutUfgSejQHDR4Z+6BGT13iomDqOdtN01fyOnpA/EZan
	Dqrm5XcsqwUJBY5KqB+YspE4kqW8f8sYUTfhvuq8SJlPj+A4Eu6WPlReXDXAtAOagmbLfnmg5Oq
	B7pjYmYWogUhb2jy8E1k+s81icBTb/jSw4b6Xf4je3B2a1eLwnp6VPEDTYMJZA5lojuIRS//Ppv
	qYva6tv5d99QddGLLKPunHV1fsHOcv/A==
X-Gm-Gg: AZFdTZdPVX+Lepuyd9XbYVFvM8HSKV1pievlJN6rS7lCNfb9u1L2wc8lEkb2J9xvBdn
	rxZBA/FEKLTxVQg4tfTxwvgID/7Cj+pBRwRc5TYWChj0drzTzmyT9qLsAexe5LCnwxz8rnK+mw6
	H5DOujDTkGrmqXsUpEvV3TWsVVor775oiqFjI4PNdYU05ykll6J49mnwRepA==
X-Received: by 2002:a17:90b:1c02:b0:3b4:d4a3:3639 with SMTP id 98e67ed59e1d1-3b86f857ca4mr6849731a91.62.1796925655110;
        Thu, 10 Dec 2026 10:00:55 -0800 (PST)
X-Received: by 2002:a17:90b:1c02:b0:3b4:d4a3:3639 with SMTP id
 98e67ed59e1d1-3b86f857ca4mr6849675a91.62.1796925654150; Thu, 10 Dec 2026
 10:00:54 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261126164058.2373605-4-ivitro@gmail.com>
In-Reply-To: <20261126164058.2373605-4-ivitro@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:40 +0100
X-Gm-Features: Aa3M54qLf067bpV05BHirxb1aHq5JRwOSHL0H5uvmiRanN31hfVGP7M2jvOVJTw
Message-ID: <CAPx+jO8trn3vjCUfkWnzFo5vA8m011YQMrBd8WpcAUX6-VM4fQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] pmdomain: imx: fix suspend/resume order of the
 blk-ctrl virtual devices
To: Vitor Soares <ivitro@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Vitor Soares <vitor.soares@toradex.com>, linux-pm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, Lucas Stach <l.stach@pengutronix.de>,
        Advait Dhamorikar <advaitd@mechasystems.com>,
        Marek Vasut <marex@nabladev.com>, Peng Fan <peng.fan@nxp.com>,
        Adam Ford <aford173@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX/oDC3AbCwkru
 Hkq30UuPZRBvEmkxj56iDiKAgCrMxsZYgfaL9K07Bq1BJRjJ1+TStWVGCwcQYOxeiSUDeFzvupz
 0/eU6LdAB2SOuQ/N0F5qvuHuN3Pasm8x5svsyG6jIv9FVcFDbJXci99xj+0C9NQE7cGz0zQ71w9
 DNbiqX1+RLWoP/Fl91Ww+wq9VBejBLyBzhd4GCNrMRWkvz5/W8/8+HIPCsdQONtXr5aAG6nRxQF
 l4mmOMOpOiiTKECVpNqhzBbFQvBjO7y7L8k8WWYSA5mp8RdJVnS6Tqzs5C9enax9UwXTdiBA07U
 hQk3tlrZ24i1VM+Syd20PSJOa3ZSAYz66dbTjS4L3jbbeZMwKkoib6/Wb9TmCAFgVj+ViRm6Qz/
 p1+xIZn9QD1uEC+NHjYM6LwjRYuEfoSvfrRl91tPE1Cj3KswSpnFmyd3+mgGDmJeKfOE6kqkbAr
 qN/TU041QrMXSgUzC5A==
X-Proofpoint-ORIG-GUID: 9KhlM155r08kOosHGXNrwx6iRmBQuMD5
X-Proofpoint-GUID: 9KhlM155r08kOosHGXNrwx6iRmBQuMD5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfXzWblPR7elDiK
 mLpTa7R+tXs/aDwCc2T1uGsB4EAgBQN1u+nSiyjg1+T6n3s0Y6phXi9RbJWQx5uZRfmEZEEKsZj
 nYpcYqnMioqkk6VK8L4zseEn2jlLJ0w=
X-Authority-Analysis: v=2.4 cv=XZUcX455 c=1 sm=1 tr=0 ts=6b1ae8d8 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=m8ToADvmAAAA:8
 a=5E67qLcY9s8rdVdcnZwA:9 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
 a=kCrBFHLFDAq2jDEeoMj9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100071

On Thu, Nov 26, 2026 at 5:41=E2=80=AFPM Vitor Soares <ivitro@gmail.com> wro=
te:
>
> From: Vitor Soares <vitor.soares@toradex.com>
>
> The i.MX8M blk-ctrl drivers drive the GPC domains through the virtual
> devices from dev_pm_domain_attach_by_name(). These devices have no
> parent and no device link, so their position in dpm_list relative to the
> blk-ctrl consumers depends on probe order. When a consumer ends up
> before them, the system hangs in the noirq phase.
>
> Patch 1 fixes imx8m-blk-ctrl. It is v1 [2], now also linking the bus
> domain virtual device:
>
> - i.MX8MM, VPU: the codecs resume before the virtual devices and the CPU
>   hangs in genpd_resume_noirq() of 38310000.video-codec. On Verdin
>   iMX8MM this happens on the first suspend to mem.
>
> - i.MX8MP, media: reported by Advait [1], the CPU hangs in
>   genpd_resume_noirq() of 32e40000.csi. His debug prints in
>   imx8m_blk_ctrl_power_on() show the stall at the first BLK_SFT_RSTN
>   read, after pm_runtime_get_sync() on the bus device returned 1.
>
> - i.MX8MP, VPU: a normal boot works only because the Hantro codecs defer
>   their probe until the blk-ctrl is bound (the blk-ctrl waits for the
>   imx8mp interconnect module), and the deferred retry moves them to the
>   end of dpm_list. Loading hantro-vpu after the blk-ctrl has probed
>   reproduces the hang on resume.
>
> Patch 2 does the same for imx8mp-blk-ctrl (HSIO and HDMI) and is new in
> v2:
>
> - i.MX8MP, HSIO: loading phy-fsl-imx8m-pcie after the blk-ctrl has
>   probed puts the PCIe PHY before the virtual devices. On suspend the
>   HSIO bus domain is powered off first, and genpd_suspend_noirq() of
>   32f00000.pcie-phy never returns. With the module loaded at boot, the
>   PHY defers, ends up after the virtual devices, and suspend works.
>
> On Ulf's question in v1 [3]: the GPC domains cannot be genpd parents of
> the blk-ctrl domains, because their power-up is interleaved with the
> blk-ctrl reset and clocks (see 25e252bcf159), so the blk-ctrl drives

Right, but rather than using runtime PM to control the parents, can't
we use the genpd power on/off notifiers to control the sequence of the
reset/clocks? I did have a look at the code a while back and to me it
looked doable, but I may be wrong.

More importantly, the problem with using runtime PM for these kinds of
cases,  is that I think it just works because of luck. For example,
what happens if user space writes a value to the runtime PM's sysfs
control node for the device? I believe that could break the required
sequence, right?

> them with runtime PM on the virtual devices. The consumer drivers only
> see the blk-ctrl domains. Runtime PM is disabled in the noirq phase, so
> ->suspend() keeps the virtual devices runtime active, and the runtime PM
> calls of the blk-ctrl do not fail in the noirq phase, while the genpd
> core powers the GPC domains off and on through the virtual devices. That
> requires the virtual devices to be suspended after and resumed before
> the consumers, which is what this series adds.
>
> Lucas pointed to v1 as the correct fix in the original report [4].
>
> Tested on top of ulfh/linux-pm fixes:
> - Verdin iMX8MM: 20/20 suspend-to-mem cycles. Without the series, the
>   first suspend hangs and the watchdog resets the board.
> - Verdin iMX8MP, hantro-vpu and phy-fsl-imx8m-pcie loaded after boot:
>   20/20 cycles. Without the series, the board hangs.
>
> [1] https://lore.kernel.org/all/CAAPs2HTo=3D4+AEw1+vcU6c9vt_O2BfF+gv3FFvx=
9G3KLLzCOsHw@mail.gmail.com/
> [2] https://lore.kernel.org/all/20240418155151.355133-1-ivitro@gmail.com/
> [3] https://lore.kernel.org/all/CAPDyKFr9Vzgm2C6Z57Bg5mUQxg5LK6goN2og3+RC=
3BkTZjiqJw@mail.gmail.com/
> [4] https://lore.kernel.org/all/8636fb8d9809aaafbd8274ec0dbfc250e1113c73.=
camel@pengutronix.de/
>
> Vitor Soares (2):
>   pmdomain: imx8m-blk-ctrl: fix suspend/resume order
>   pmdomain: imx8mp-blk-ctrl: fix suspend/resume order
>
>  drivers/pmdomain/imx/imx8m-blk-ctrl.c  | 29 ++++++++++++++++++++++++--
>  drivers/pmdomain/imx/imx8mp-blk-ctrl.c | 29 ++++++++++++++++++++++++--
>  2 files changed, 54 insertions(+), 4 deletions(-)
>
>
> base-commit: 458777762756acfc7d2c20067cca6cc817cc8dec
> --
> 2.53.0
>

The above said, I still think the series makes sense, at least as an
intermediate step.

Due to conflicts with queued changes for
drivers/pmdomain/imx/imx8m-blk-ctrl.c, I only applied patch2 for
fixes.

Please rebase patch1 on my next branch and send a new version. Sorry,
but it's too late to manage patch as fix, so it will need manual
backports to stable kernels it seems.

Kind regards
Uffe
