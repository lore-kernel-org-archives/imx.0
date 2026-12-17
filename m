Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797507440;
	b=HJ7FejYF86FHhOS2AdEvZ7l05d4O4d3/MYR2c9y35o6z8QV4/ef4vNQj4spzrFd+rquH
	 e00AN/D/LMbnggJY1VgXaMlMcR704Z91A2XrqyhGzCIiC+wIHKrbSR2f35ZUeN2ZEf8D+
	 /msHXMlVgAwGeC0Q5qehYrWVNUnSCZa2gltrg5X70A3XD5zourM+g9ZUujJPTsreSYnRl
	 PrkrtFoHQcvh0wrx+UjQD4PmFy99eJAeTtTxwgxpM1Oqb1uBA2082gHbKGFIz3CXnk418
	 ItFo6WxJ3uWhfFrEeAzdSAxkDWp7OqBi3fsHRtVtbdhWay8soROxr6sdnA/w061K7ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1k5KYyCkVdTQLwfgCjF2oZmJeXamlD2rZ9zVFJIf+ug=;
	b=fzt95gupechlAy696uwI82kNV8GW8tSRo14BlyNouErh+OksCNNGx3hSptRdxIi9yJdf
	 I9n34yGFvGq2lP3YIq12aXYKcNFMNHf/Aa8F796F0hcixBhiRNfltLbZ9C7dWng/fhuQU
	 qKVLcg2vx78rjyJIE6YiJblkdx5OiavlluWJ14prgqeSP8tCccdBWIGMDIRjA01ttaxv+
	 qKo1mKK1gal81haOTDFW4YPaAFAYPWTyEYHXNRpV+7pv7i34r3PfAXDJFPv0K/Aghrb3j
	 sd0e8FAtYDwNr1T6SbXQsdJOT0ea7eM3Hqj25PIcA5K+iQ/Zou7Yttkft6B1F9yC7KA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I9Uza+km;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ifyzzc3n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C331606A329
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 11:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C331606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I9Uza+km;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ifyzzc3n
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBR6Zd1939228
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 11:37:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1k5KYyCkVdTQLwfgCjF2oZmJeXamlD2rZ9zVFJIf+ug=; b=I9Uza+kmGHy7bdMT
	hiarU9pu67NVR+gRMFlOtSyO8ZxaIILtLrQoj1O1b3Od5zCcbxL/zbab0XL+jPF8
	nwJGxBZOwdRRq8X+srATanwsV/wOrZpjZBKziPmgvhgo/P4rNcXMr/nv7qSuLI0P
	XfJENk/rXSv+67qhx6zU5diOvwgq2BNI1+qaf15D+BpYRTHGNzlc8P+rKXJfLdkP
	kBe7blImG6lWPLGn5FllEIQTHs0yTw5p1R3usCS02ekyNJDx3Xoz1REODN4X+60P
	nTNR2Rv3l4u6pmSO6cvzS7N5ntSMX2J8F/Zv4SHjXDQ4p4dS54oFR6Bg/VZA5yxe
	fZU54g==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxsd2k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 11:37:18 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce139d76d1eso435454a12.0
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 03:37:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797507437; cv=none;
        d=google.com; s=arc-20260327;
        b=n+LEnBzSai7H8bpvWSFkERL4TpHJq1XV7IkSBf58jwA1kRDOHHL86XBG96Sb+v3lnh
         jDjMvYIjjN6sLCs9uSqpqquPCWaNPewBQ7N07rIDE3lKLvMH7LqzA6lwrn3dgj0C6fmf
         qXbb4K66+NgLydwsZKxKhkMc8oEzZUjxkQVQplj6smLzqDGYpbMbD6XqoH31bQnD/ie6
         SSDXhXNyXysZLFGp0JhEXb1ERAeqNLGKr5+G+kazxUnxYlx/XDLzSr7Qb2svsXbEP5Le
         PEkq7NYhK2gyrOhJRC+cwbOih+Wh87uWqE7tmDA2b5mdduExXKX6mi+pxEQDqcllmpwy
         LmLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1k5KYyCkVdTQLwfgCjF2oZmJeXamlD2rZ9zVFJIf+ug=;
        fh=uvIgvRDxNyoPSxxa78g0g6WnzeHDj6uJj26/Q2ykgNA=;
        b=m7BNe8SexEp4H4MJfN+/fsZmvCH8SC2zYFzLW12PRmRJF25vx8PpKoOHemJSns3mDU
         4e/FHBMIQdSy2I4xLGFKBTf2dG5x8HIwyN9FumtYeN+tXkeC89h5kV2mFIDRzpOt/3oK
         GsvqRAS4izTOHfXzhCLjqjhgKWWj6nr+H+uYY6XNYnJTloDGmzA1nXHAoR1/K+hyyCeR
         yGikfdKF8k2zXmENahtOuuCSLxrRb1K4Vv8PQ5oAsflSIiDhS9mEkfgeTdqpqnu9cDwd
         XIp7/0EeOm87IyrUo4gjEBypVm3WayTkbmry+c/i/S+lnX0t1cMPg8y1ksL7R4wpQKAd
         /S3A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797507437; x=1798112237; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1k5KYyCkVdTQLwfgCjF2oZmJeXamlD2rZ9zVFJIf+ug=;
        b=ifyzzc3nkh3JbbcD8MNkw+/ODRJM0PXpF0FbYOhzDPapTOsBe97Mk5Gto40VirFx4J
         X9lWmGezZTQYdR7aYDjlkACcp1lL/a/N/tcaKZM136mXL655tQKTc79DE7qWz5w8wfTa
         Y7/2grMqVzlF++F2pmoY8UPzS3ZMAV0StnNVasa2FwpJ6jQf9iMKoKucp1vUld3V9hp2
         YrsY/BLnJWQHls+hNkZAfEdPOtRgPDYhu6I/CvA7nYyYq8EU3GSszt02Wkp72RQmiAHd
         fJDapAzxf1LG2+LZK6f4Y2UCuigeCtJRQ/XY0esGaaebF7ExLkYMWpq6X3gtHi4hWnlJ
         kkQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507437; x=1798112237;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1k5KYyCkVdTQLwfgCjF2oZmJeXamlD2rZ9zVFJIf+ug=;
        b=hSIetmybaPjQk0cYt8BhsVaZHYE6seW6gHu8zCUk5OR+XnFI+ctI45+Uf9NTTeKtAz
         9ZKzpDLDzTVFwsloHw16Y/m1QndGG0aU5gSuFCin9fM5JahF3IXwJmUZB/Nd6uH9hjKC
         dDVDC6Ys5AWJFsxcctZFtY1LujFf69UkUiKZ12TiIY/49CHdScSeq6tqQEFs4jTcE3qc
         6TGXV7zAcO1vaT/Zj687NCcwuUkU3isNTaBWHbp6zl9atqvpCl7HTXLBk8FDBCtC62gl
         /Nm5R4EjNMrRHM0uRQm2PoRpJiqYPYZ7ix5knM+j+o3hUytLLXyHn4TND/C1gSPmxggP
         x7JQ==
X-Forwarded-Encrypted: i=1; AL+hErFQHTsRrat9TSwqR+fjUYUFCMVCXq/0TQj2DCvUROcMC1ikiBMuSe0u/KORGj5J5UjeNag=@lists.linux.dev
X-Gm-Message-State: AB4q+uHqAw6mivMheKKuXIp9kRBHnRL1rcNB16JVEmOC17fgDyNqQHLL
	XdBpC8UHmgXyePpJHwF4/SNUDWORSGlO5Sjfqbvo7tw7QIrtYI7b3O2PWDfKPjDakzy8fF3Ph5n
	j+M4eJptGdAnHAoAulAyIrnjVdCIMrnRB11xoACSLhZs1tzPlL74T87g8DbGMGTsC3er+zk5kvs
	7fUMd2M5dO9VihuhYKRRNZwFYhqG07dQ==
X-Gm-Gg: AZFdTZek87tPpLD0lV2ikA0PTV1lpRwHv4t67LXudMSfukqZsoXFGpKjs5caoAdpRkF
	oB7ImwQOdAH3Ren0kXSeKQxRQoL3CCcv3mOmDiNFduaBR7KnylmEszpoQY9ZkXTOacs3AZ5iybg
	TjjI7vBOSm62/0Poa1dPukSAWHZwSP+shF19pRhIzvEOqseD7o/QMCQxlwVqumO2tcat2K
X-Received: by 2002:a05:6a21:3285:b0:424:9fc7:c5af with SMTP id adf61e73a8af0-429e7ca97c2mr1765547637.17.1797507437431;
        Thu, 17 Dec 2026 03:37:17 -0800 (PST)
X-Received: by 2002:a05:6a21:3285:b0:424:9fc7:c5af with SMTP id
 adf61e73a8af0-429e7ca97c2mr1765524637.17.1797507437020; Thu, 17 Dec 2026
 03:37:17 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207171927.59379-1-s921975628@gmail.com>
In-Reply-To: <20261207171927.59379-1-s921975628@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:37:05 +0100
X-Gm-Features: Aa3M54oisJqmrlXbPLyczaQfRsAEMtYJw_R0s--qInm3T25sCv17e9JqH-4L_Gs
Message-ID: <CAPx+jO9kd6MBpVsmrR1DiMc8mG3B9unKQa8uvNw+E07Q0rvxfg@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: imx: imx8m-blk-ctrl: Fix runtime PM usage
 counter leak
To: Yiwei Lin <s921975628@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>, linux-pm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23c96e cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=pGLkceISAAAA:8 a=LBGV95JceFQuPativXQA:9
 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: uxxzy1OqR4hMLaqlsZUUIZjtZ7mJugc_
X-Proofpoint-GUID: uxxzy1OqR4hMLaqlsZUUIZjtZ7mJugc_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfXyr1X67342FY9
 gzyQ8quBsMH/D96cjX8nm9JXxkotpIs9ZnnbHxYzabJoqIUUHRQU7ISsO4WgZmlgBdFnba0/VYq
 +MZiMLbjJEtnT5ZYnMUBg6p6ZHRdsfa6bZ/rl3y8hUTLsBRWE9kJt+ziyjiUZ2AD0aFQsvYLssS
 mhp8iTsjW9KJA/CtNxiihrEEp4IQ7Ae6+qtJMK6sOm2qmR8ulIL3GGGrFX0S4q0t843Rv95eFoH
 aZq4LTdHbgoVJLxJ6H4hddxM7OUK57M4cOYcqfUAmkWUMrfns9Pamp6OwJg4iEMdu/PIQKaaNQl
 f+bWiO5PFnwMQcZ+RTcoTwD1MrdlzJC6OQa62uLKg2eYTyDbtCZuWvvDIemv4lcbuREjd69Jc2k
 +OMWc0GQXJ/NzQW9KR3zVd04ZXuLraN27/GCvtzfFMrg48UHMcfoMIMbwOZE3pqvkx2zmYFdjxh
 2cfjdHBAh6DoQzWMNuQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX5vl+kL9rx0Dy
 8iA6QExQD9Sm93qxjsNrcoVWML7F7aDFDPP8hfYB8nmjq9X0l33VxyHtyvqKcV0NmNyDb/MlslB
 IYZXlyrvzEhGsVUkkX+R493/BCj22Zc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170046

On Mon, Dec 7, 2026 at 6:19=E2=80=AFPM Yiwei Lin <s921975628@gmail.com> wro=
te:
>
> pm_runtime_get_sync() increments the usage counter even when it fails,
> and the error path here does not drop it. Use pm_runtime_resume_and_get()
> instead, which leaves the counter unchanged on failure.
>
> Signed-off-by: Yiwei Lin <s921975628@gmail.com>

Applied for next, thanks!

Kind regards
Uffe



> ---
> Found with a Coccinelle script that checks runtime PM get/put balance on
> error paths. The patch was prepared with the help of an AI coding
> assistant (Claude).
>
>  drivers/pmdomain/imx/imx8m-blk-ctrl.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/pmdomain/imx/imx8m-blk-ctrl.c b/drivers/pmdomain/imx=
/imx8m-blk-ctrl.c
> index 9df933a7a2380..1d93bd6a62a01 100644
> --- a/drivers/pmdomain/imx/imx8m-blk-ctrl.c
> +++ b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
> @@ -132,7 +132,7 @@ static int imx8m_blk_ctrl_power_on(struct generic_pm_=
domain *genpd)
>                 regmap_set_bits(bc->regmap, BLK_CLK_EN, data->clk_mask);
>
>         /* power up upstream GPC domain */
> -       ret =3D pm_runtime_get_sync(domain->power_dev);
> +       ret =3D pm_runtime_resume_and_get(domain->power_dev);
>         if (ret < 0) {
>                 dev_err(bc->dev, "failed to power up peripheral domain\n"=
);
>                 goto clk_disable;
> --
> 2.34.1
>
