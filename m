Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925666;
	b=TZwKCNTAxQ4FO230jQgywP8UbYbzPiQFVurTpZP3dbo4adZbSN89cLUjn9BtI+GT/B3/
	 gy9479siUdnmuUth+EPPfwSo3RYu9CRTek1sNwkEw0wtfTfU1REaeNBsJNO9WgAkeUbgb
	 63pVmbbr1QyZer/c1+DUO3X2SyJDvpaBmUPlm66rf/GkdumJMbqWGKgDwyhg7KICjLwwh
	 4UJLmTsHCfN2h17ObZQaP1FZ43suftXpVyHnMifBXx/zDFhPrDtn2f2yW1okq0V/SetQ/
	 WgzII89GVirl37+RcDQm/rXY2xYSMVllw0LI4bVhg2oigiUlli3u80AQ+AJxyCYPVwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925666;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ESr2ha8a9qJnyLa8fLWRJVQ+Wep+rRsyOLDRHNd6KsQ=;
	b=EjASmOdXdHeb1WAr0jan7WImK8rL+HxbeMJ9oAYcZ8tIGxhZHvIJfdiakmRU/Gk2CwAx
	 Y1PnmoCQCqgkZfmTENvekxjmsCjfpwkjX2yqgJ11x7d4TzlXVzuT9lu5B5OMtJF2f8oyL
	 isjF1vUdDoYwiVo1gryUO7vPRm0EmugmdCNQF8YWdNONpap/mtF9IWklRt2uvl0VyaPOx
	 yT2rDja+sQjLgVnZzBv8pea2lPSwjfuLW69UqVejACEE65AoAGd0PrM5glv/OK+AlcQRM
	 h9pIyWne4w4hAL+2AsrIh+dc7kq984xoWy2MJ07pxm/8SBgloX6l999wBdc4wLKLBqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lqaitKYa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eFHXzPdF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7959F606A335
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 18:01:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7959F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lqaitKYa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eFHXzPdF
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAHWSXM4012988
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 18:01:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ESr2ha8a9qJnyLa8fLWRJVQ+Wep+rRsyOLDRHNd6KsQ=; b=lqaitKYa5/YdAUkX
	OI2+cActCNklF2uRQJvw76tj1voDXLjcRV1LHpRx7HQjbIYe2u8vKRcomSOypFBj
	LPL0v3fv3PkwIVE/p/5tNitbKubv3K5HcyHQFF5TArF9mDZQo2DsxO1YNfPiIOHR
	vsVoX2dstA5gCjuPkBmP78uwK53NFBoP2r6gTLopjHTvgipkH4NAnh36zdZyh6vu
	BhqGUR9KCRu+MdTafSclSfGXNHJyTRAXwVGbA8QrU5m69oKIsg6x2zuR5iO1qEee
	SQtAGUX3fSy9S052K4BZviT+a4T71OVHDjLtaOkgVDe0J+UitocV+nPrZQX78W8l
	1Q2z1w==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpjeb3bu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 18:01:04 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f08491d837so16903225ad.0
        for <imx@lists.linux.dev>; Thu, 10 Dec 2026 10:01:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925663; cv=none;
        d=google.com; s=arc-20260327;
        b=gM3o9kwnoBfivjLfmp2XbbTjWSfgqF/teua1gWXnAIlkH5bFIAVLgjSld+6X97cdmN
         ruJEGdT68YCHSxNLxOF1Uj4BZR6BHFPisTUp8+j69FxcPC1dijFWFxdi+ud+Iq71i7sT
         qtIjUX7cBVx/A+BE2cMP5VwQS83CcJBRSQkkujYI87t8qx9b/ZueEKQzophtc3x2yjA5
         IBw9CmXg46iFCfoBdgYc3MokUahdFGZgSMWoeILiRpgQxzNtY0rOjR0fAkDjx7kKQPgw
         Oeq32q1Cxrbs0BhUNYJkCnaJt6a0rMrz9lBRiWug72vuhElJ7yTDRqCjYFkJOkyBaX0r
         PRvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ESr2ha8a9qJnyLa8fLWRJVQ+Wep+rRsyOLDRHNd6KsQ=;
        fh=wf59yLwAKJhdg4RAL8ycPLN1vocU4B/Qj7AIM22+ifA=;
        b=BBlgXVMLV2iCsLLlrGhfdkVItYWjFK+nVjDWIIhM0PFUFV2TN/Uw3xTJyYxoDFi0bG
         AjZqvp/pNAwemeZcN1vx99YL3sL8pq3NmB6+Rzz54TPUyURR7aoU0X2naKQc2fVk6/3q
         pEyExzFE12qC0UP6OCvzZt+/w1XCYIuc9gsTmAmq8vnaIodLkUVd13SiiuFHbU1MqU42
         Xgtt/JzZpWIRHEBYOMnRoEc3R7cJppbmwqHb9bCFIDgmprEq1LVG8ZToSsATeqrTT5R+
         bobwrrU3tqiDTwjU1MhNjqoFb3rhOvm6EpFfpd6+9h5RU4G7ZLb+DxmJN/HO34kUsPyu
         1B8A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925663; x=1797530463; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ESr2ha8a9qJnyLa8fLWRJVQ+Wep+rRsyOLDRHNd6KsQ=;
        b=eFHXzPdFyFTbKK/96T7rCUbW20ptJ5cUonhP4BWPXl7+/TFfrvb/NYARl2ctgNcJ8y
         fo3E078SR5R9wwQKop7vWddRIiFLR7lSlP5OhPkkTLU1t4ATO4O8yFw7MntIQxoDEt8O
         rfiXIEc/Iy3IXgZiSSYii4NAbGHg9RevdJvYONNwv+NK8WISLY4aWc9MYZsUrqIkzwcm
         0XvrDG22OgoUnYj6BeFoev88XPXpzFMgk4jBgDVmLs6w+fhel5E4ZisjIHm9DrW6SaDh
         mhWte8NlkPyXEbxsi6URs+Ynvc1I3SBRYd2Vd2pMF5wuh3GEgXhJuI9sLVRM/HojatUq
         7K7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925663; x=1797530463;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ESr2ha8a9qJnyLa8fLWRJVQ+Wep+rRsyOLDRHNd6KsQ=;
        b=LxpFcUmbDcAdST7bprKG7nUBfE4zAx1iaLPj3QZyVtDX3B+8xQwH+6VDHGi5p1MtwQ
         OUNoK3UmFU7/oRHtMknkONZe6UkFSvEUQvkfFPpqj6kF8tUnq1rqUYyQQRt+/0h92ITV
         hey3d5IV1ug30mJNYTmVTF0ALyNtcGJAQkKrnkePVSCFKZxrvNKv64rz6uHyqcVc9tpd
         YmF8VdWB5QodbUFs+wEMZlCpRsmoRCEsdB6IrnHQzfLalU+pYCVX4wgvSMssmxc/MFvp
         IluQD+D88Ick91nN7Mb7T2Tt7TNkJ+9sTlwdLuwGa2o0fHu4R0bZjv4AbMde1BLmC7Y1
         buRg==
X-Forwarded-Encrypted: i=1; AL+hErH+/GAE3qlRYVrlfCxPqRJ16ZqD4ZlMtKGpDzjsMb+CTw03DTuYNEEJfMyUdmkDDzUajZU=@lists.linux.dev
X-Gm-Message-State: AB4q+uGhCJr1ACy9PISNFiM8x2FH8Uh4KGYGC1DJv1jFcGVhzjPZh3+g
	XB8mswx5LJbkKcIYPce6ViQmjyvebOmi/i1FrZ2dnkdqJ6oboHkriLmM3rsSHUzZ3yPZomNzv7G
	zZ/jq2GQjkf5339FiwX+84HOLF8o61WPS/ByUe2AKXiwID1Rhci1MMg8YoZRHQRnXAFEcc1BLMC
	ELWlSPxE5GxD1dFPJ77M7iHaHm6pjl9Q==
X-Gm-Gg: AZFdTZfqcn9o7ouS3nnpQPlIn2aomvfT03lYymVOU2jZKcP4opQn84/UhbZ4gq2Z6XU
	lCJboyZlHsFK+uMa7kA7ifFmmi+tfKMdhgZ8XtKqHXw0LUAxOPvPJyan6JidDOUmGCbcRPK71ZY
	RHBROu/ZPPNWbowPFMfuV9JvZ9wzFE0hGd9Z22wxPsZnookdlFQHyWxwCa3g==
X-Received: by 2002:a17:902:da89:b0:2ef:e864:e0fe with SMTP id d9443c01a7336-2f47b7f33e2mr1567445ad.25.1796925663371;
        Thu, 10 Dec 2026 10:01:03 -0800 (PST)
X-Received: by 2002:a17:902:da89:b0:2ef:e864:e0fe with SMTP id
 d9443c01a7336-2f47b7f33e2mr1566845ad.25.1796925662844; Thu, 10 Dec 2026
 10:01:02 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <179598034233.2.15063208684049946861.pattern-ext-127.22@gmail.com>
In-Reply-To: <179598034233.2.15063208684049946861.pattern-ext-127.22@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:49 +0100
X-Gm-Features: Aa3M54pg-IepLPLDh-SoOo3lFTf9QAad_IYSGL9Dl1mxTiE5LZfL97jsBe3-Tb0
Message-ID: <CAPx+jO8b9YibiANafkVurFTMZxfuVv8Kw1MOzeJr8cC6fz5JYQ@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: imx: gpc: Abort power-on on reset clock failure
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>, linux-pm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1ae8e0 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=pGLkceISAAAA:8 a=5tpE74kzeM99d_dEk50A:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: 195XA7OuJ2Jer_GtM5PP1Mpn9MHl23KO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX38634oLr3uYG
 cfEO8m4J15W6NVCXZjzwjph7sSf24etnK88+tdveJ7OkmM0D/6oPtaB9BXpUGdN3hn0BaAuaQiC
 q819FPFoiGtVZKLwoXHH2bBNBUeg2CeqHBNlybAr7YOQlHUIZh2YSvAYJ6Be46WA7fZpEaOCzd1
 9KKnILHEZ/3C+lcEvnA7/btVVpRKnhjrGYy8omq+UOZ91PBYAWYRfgeSZi5c5/FuhEPKYtzHSLq
 5OTcbs+QPU2Flpmb1/M2/QZzdFOt6db1jEd64+5TP7t12qI3IiyJGC03186SteD2fWvlm7/kUeb
 D168csH17cw2IAKCZqTmxmvbtRH/mIUqm/ZXbUh60oFQhBkP+Lc0u6sS64ptfsWSuQRc8zb/OFA
 X55zZ/OpqC07dZFzfepPr+hxWGeiL1DGVj2vv6gdSvgS9KNJjS11966NwBT5BjwWU39BsE21wr8
 UU7A4Q9cXBJEauHK5lQ==
X-Proofpoint-GUID: 195XA7OuJ2Jer_GtM5PP1Mpn9MHl23KO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX2KQiS2XI5Kpa
 /xPgKnC2MwxPQBw4/cY7J6kGUxUCPAeSdINVN4uiDVgfyipNPhugaVNfi2qGbMXi5F8TNtPk4uH
 HZUEZCkHC3GSXWLecxo/1kmO0e58g48=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071

On Sun, Nov 29, 2026 at 8:38=E2=80=AFPM Jiawen Liu <liu1298662399@gmail.com=
> wrote:
>
> The i.MX6 GPC needs the domain's reset clocks running during power-up
> so reset can propagate to its peripherals. On i.MX6SX, the PU domain's
> GPU clock can fail to prepare when it uses a PLL3-derived parent and
> PLL3 times out waiting for lock on first prepare. The driver still
> requests power-up, disables and unprepares the failed clock, and reports
> success. The unmatched cleanup can trigger clock framework warnings.
>
> Abort before issuing the GPC request if clk_prepare_enable() fails.
> Unwind the previously enabled clocks in reverse order, call
> regulator_disable() if the domain supply was enabled, and return the
> original error. Have both DT initialization paths release their clock
> handles and return the error before initializing or registering the
> domain.
>
> The tool traced the error paths,
> ran git diff --check and checkpatch, and built the ARM i.MX6 GPC object
> with generic PM domains enabled and with PM disabled. Runtime and
> hardware reproduction were not performed.
>
> Fixes: 00eb60a8b4f7 ("ARM: imx6: gpc: Add PU power domain for GPU/VPU")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/imx/gpc.c | 28 +++++++++++++++++++++++-----
>  1 file changed, 23 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/pmdomain/imx/gpc.c b/drivers/pmdomain/imx/gpc.c
> index abca5f449a226..d881e4d61a40f 100644
> --- a/drivers/pmdomain/imx/gpc.c
> +++ b/drivers/pmdomain/imx/gpc.c
> @@ -101,8 +101,11 @@ static int imx6_pm_domain_power_on(struct generic_pm=
_domain *genpd)
>         }
>
>         /* Enable reset clocks for all devices in the domain */
> -       for (i =3D 0; i < pd->num_clks; i++)
> -               clk_prepare_enable(pd->clk[i]);
> +       for (i =3D 0; i < pd->num_clks; i++) {
> +               ret =3D clk_prepare_enable(pd->clk[i]);
> +               if (ret)
> +                       goto disable_clks;
> +       }
>
>         /* Gate off domain when powered down */
>         regmap_update_bits(pd->regmap, pd->reg_offs + GPC_PGC_CTRL_OFFS,
> @@ -126,6 +129,14 @@ static int imx6_pm_domain_power_on(struct generic_pm=
_domain *genpd)
>                 clk_disable_unprepare(pd->clk[i]);
>
>         return 0;
> +
> +disable_clks:
> +       while (i--)
> +               clk_disable_unprepare(pd->clk[i]);
> +       if (pd->supply)
> +               regulator_disable(pd->supply);
> +
> +       return ret;
>  }
>
>  static int imx_pgc_get_clocks(struct device *dev, struct imx_pm_domain *=
domain)
> @@ -191,8 +202,11 @@ static int imx_pgc_power_domain_probe(struct platfor=
m_device *pdev)
>         }
>
>         /* initially power on the domain */
> -       if (domain->base.power_on)
> -               domain->base.power_on(&domain->base);
> +       if (domain->base.power_on) {
> +               ret =3D domain->base.power_on(&domain->base);
> +               if (ret)
> +                       goto put_clocks;
> +       }
>
>         if (IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)) {
>                 pm_genpd_init(&domain->base, NULL, false);
> @@ -207,6 +221,7 @@ static int imx_pgc_power_domain_probe(struct platform=
_device *pdev)
>
>  genpd_err:
>         pm_genpd_remove(&domain->base);
> +put_clocks:
>         imx_pgc_put_clocks(domain);
>
>         return ret;
> @@ -375,7 +390,9 @@ static int imx_gpc_old_dt_init(struct device *dev, st=
ruct regmap *regmap,
>                         if (ret)
>                                 goto clk_err;
>
> -                       domain->base.power_on(&domain->base);
> +                       ret =3D domain->base.power_on(&domain->base);
> +                       if (ret)
> +                               goto put_clocks;
>                 }
>         }
>
> @@ -394,6 +411,7 @@ static int imx_gpc_old_dt_init(struct device *dev, st=
ruct regmap *regmap,
>  genpd_err:
>         for (i =3D 0; i < num_domains; i++)
>                 pm_genpd_remove(&imx_gpc_domains[i].base);
> +put_clocks:
>         imx_pgc_put_clocks(&imx_gpc_domains[GPC_PGC_DOMAIN_PU]);
>  clk_err:
>         return ret;
> --
> 2.34.1
