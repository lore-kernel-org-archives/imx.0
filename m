Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002888;
	b=3MH1WgGa7usoiZiF8Gk860LeK5QRAaEKzPttaKgkoFAd/JgvvDDq0Kz+Az4ppwRbpG62
	 xmkfPXCCWcU/2fOYlYKH3uwWUGNJ7d+RI0Gf/yV4LNAeNR8Ykm4EtpEc2tZ8hN50VJD5i
	 xQZuZIfc96f6UGL8Vx9FhvhLSbJnOTMcCwyqJV4Uw54DX+wvLmrVnufFcSI+YAfIfnQg7
	 ClsKbiBb1PZqmkTYV8R2oSabkWmZnFSbMFDH7ImqaWapmU37VSwHVhRbkdSNP63Qsj5rR
	 MViOlvZyJbmIJCEzY9yPFLG82/lKJIBH4O6dFGU0VEHUfBE7+BGVDLEX0IvjvncpTIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002888;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/PhmwFMhVYKQUn21WatO1M8/pLVuIO6w3OBrhYgWJAM=;
	b=ymd8z/zasGWnFb1gGvF4dTSPgmc+A3wrB80DJNhtrdVyXiEURxf2JrGqVwAlQ5akS8iW
	 oITub3hM044eGWSeRx9YZlmuJhbF+OqBAo5DYFuZlmBK0AD1JrmmHKOs6rQdk5vBwdWHn
	 pUdKl4SgknrZA7AZdhefo1voG8rOKOzKilgh+7dP2R7ZuJqIBZ6FONe53n4OeaM9CH/yJ
	 IfYJI8eI0121wPyRSM4XbdBH713mgj92AkLGc/4avYE2o+x/Mfu7HxeQbgeikcWnVWuV1
	 3F7JdrA0vLdEMiSGQ8DUtEoBYzJJwJO1NN58/euNmZx6i0PMuZ6TedNwVewCVLNfLVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dy6U0kNi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YWaaHU1i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C24D606A32F
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 15:28:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C24D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dy6U0kNi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YWaaHU1i
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvgEm2837543
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 15:28:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/PhmwFMhVYKQUn21WatO1M8/pLVuIO6w3OBrhYgWJAM=; b=Dy6U0kNiM+zvQJuX
	KUUMZnOkVRVG5mbH2k3UaRIzCgsOh5MdJTaZDWs2BQDx23tXfO1knMgH3q65NeGU
	DIt2xaR41tkMTZQZDxA39GaHt5GnQ4NL5BXOwqULpziv39U3rwrNWniU005Xpweh
	+je0zBpj/3PcrGpV3FPCXLihuqlSNnHhlAJk/2Wjn0Po/jHiimi5/e3m55Vk1oxT
	u7eNpZcbA/VXe8QYlA8UfYw0vagZnn2PqVPw/CscULjs+pa03D7IR0XVEidqrlWe
	3ZDcqmLsiv3sDG6aACYsXsr1Wd3y94zp2SM7geP2atT/twSMHqliXMElZ34VSRtC
	uRNGKA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1uuy5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 15:28:07 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5c82cf2652dso335685e0c.1
        for <imx@lists.linux.dev>; Fri, 11 Dec 2026 07:28:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002886; cv=none;
        d=google.com; s=arc-20260327;
        b=o1vmIU0leqbCRk5D14tWWjqvOTmWhys4z29L1CZV+VmV0rfATZXxWINYRh2wEFLFsR
         CBGkfF1yvEXi3PKaUJ1OgI+xPi1ao8wcr7k6StLSsws9J5vq0wzqAKtifpfpSh+JfMJX
         GDmYyE6ClIbjyeLHq9pIb6uQmOS9uyseLlBKgYzGIHxpsABElO2asMvYqY4AySKhvIyr
         AkY5Qa7Srah6uyMEtIb6hxf1VnUPCxe0QCdNYDsO5bR24kOZmKzDv+PcCaCto40W4GB5
         TuHnkQ5F0i6dsXYxM7nC1P5VZ2QClY6LCZlTKgZOj046jTWH+E0icAWzqeGHhtk+S6wY
         E7Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/PhmwFMhVYKQUn21WatO1M8/pLVuIO6w3OBrhYgWJAM=;
        fh=jKdp9FC/kPRYL3SpFfu439YX4gsYVT//zSxwucIm+7A=;
        b=cPBVMXYDdRzwjNRPTvLVCSD7ePadiLIIjTPpki+IcLjCf8DRriU1K050UUoRAjkB1f
         B5XUAmJbV9uuYELMpyW1qhD3MYnZv2lwltQYdczRz8qlk4e/RJ7dhzbuFYOOPJVEfjDV
         K2NkB2Nspv5f0AKFK58nHr7lKaGpfpFHBNCUe97Tdv6VpSxXGVHILgA5jwBeS76uWo8I
         m1bBeNXTyHoRT3eRg1pC1Wv0JQUFvYAIIuytYWwiybjfr8MAl0JmNKcf3GNGvIpcfOqQ
         9l6GtytR10wcN5DIycLvYPIV9jlnl4TAK7/snj27tYQJe1EJJ+Pb5LoMd7pF6UINQ/gl
         oWkg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002886; x=1797607686; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/PhmwFMhVYKQUn21WatO1M8/pLVuIO6w3OBrhYgWJAM=;
        b=YWaaHU1iftvyvdTjUhrfaDuN/vI+rscUS/iRvl7COV2Vte+UhZiaUASaExE6eYR/uo
         Btw7JMLrhhT1A7O1BUL8GrSzECjjn6Tn8XDecwi21q0XdzZB9COogFyw9p4DMTOAgZpQ
         9iNLLQHoF5z/4PTTYWdOR7OvN4GSejk1tpC8DtMiYt23SQqoK8tOmbWpvpjQb/yKlcp5
         ycD64Lc2OSgR4GPFaiFCcXLYBftp1gERoxjZhqhNQDOwQ+hon16+YjRy9+8pmdGkAeST
         Aq2FpiZvVZnvwqcaOukMaCBBeb2Cpj/79I7e16oBbsORgQtWKzgkRYyhhe158/0/LXWL
         jzWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002886; x=1797607686;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/PhmwFMhVYKQUn21WatO1M8/pLVuIO6w3OBrhYgWJAM=;
        b=B0EB/cwrcn6hajrI0rpdj+aKnabV6dE4W2SROpeHmm82EHigMD0bDhwHi/P8FYbqjW
         haYvi9TbHYfD6geqW9VqPUfH0PdCbKuWfqDiY39Q7EOjgli2RSgEfnIC+yD/DUZxNUfk
         EvMCPU0o0QFkFfINpXd1P1sXP7hLIH5ZHjP99343WMBBuIZ/B7zEGK3r0O3SAaP8WUja
         uY3cHv6wGhhGTMUB8XHuIsEuCVMQ+Zzga0RGAcaMb0mWWP3lx2h5hrOzsKIXvDOqpT+B
         JFJk48LbPEt9LbK5ZPcscj+1Io945HOvNxvl1hhBG+FCRV/zU8Crv4MSsZoF4v6lsGSZ
         o47w==
X-Forwarded-Encrypted: i=1; AL+hErHxQObC9QDNQr7Uod7c0msVZe9x8alY+1tqII0RzVCl/WA85wavOikSz300GtHapKv+EXA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFAO3eV/CfFT7g2pY7SY1UVm3WLqr0ouVwrlV24XUiuNbQ2+U5p
	Bn+WQHZqIKE3Rl2yieaTGVlLxySTUMJWyeZHcpWEENM+yjFjxIdkrzjOv0jfiKYXzZQiHWDAnl3
	TCT4ixb8qnDJ6wJ50qxV/IRGpmmEWGjXgf1SeapYGgugAgUoQwya/qcxAbst1gORAmkichJcO+r
	sBSJoUF8eK2ZcPba2z6pRNB+4J4ot8CA==
X-Gm-Gg: AZFdTZe5dPUTkG4looCDwMhnNQyCkfwwDLd7RJ7G9YxzqbFWP9q96K7yY926WUs4g4Z
	+IW6JGvgNWAuvcT851SuIFOWTZBpNVMhY2TPRQDnFkW/1TDdZIgNiha4EEfc4NTfQbayTAUX5EY
	4i3tMDmHpUjjytJZ+OLgUqwNeW2GwkkzfEjzNAjHCO286Wdmv+E9DoH+xfj30sMCXqjWTD
X-Received: by 2002:a05:6122:e169:b0:5c9:66f7:2f23 with SMTP id 71dfb90a1353d-5f067486912mr2454289e0c.2.1797002886310;
        Fri, 11 Dec 2026 07:28:06 -0800 (PST)
X-Received: by 2002:a05:6122:e169:b0:5c9:66f7:2f23 with SMTP id
 71dfb90a1353d-5f067486912mr2454261e0c.2.1797002885847; Fri, 11 Dec 2026
 07:28:05 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202131826.1333736-1-stefan.ghetu@nxp.com>
In-Reply-To: <20261202131826.1333736-1-stefan.ghetu@nxp.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:27:52 +0100
X-Gm-Features: Aa3M54qPycbs0rtmelWtWLuhtMMtmR1ItcpfZYAeLFs02dyCgcRI-QPcFNTdFHk
Message-ID: <CAPx+jO9aCjLKWy4ePQ0eUHCineW67Wka_37QyHvz5LHQFZ4reQ@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: imx: scu-pd: Drop unused IMX_SC_R_MLB_0 domain
To: Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>, Peng Fan <peng.fan@nxp.com>,
        Dong Aisheng <aisheng.dong@nxp.com>, linux-pm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        LnxRevLi@nxp.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX8n7ZgXrjza/G
 xCeMf2zy6BtTBbrg3n5o48VJ3GHcbQo9dwLuamqksqMutTedXrv0AFTF1RKfFkxEFHQOyhFboo8
 5v0q9e+Diy7iUvDmFWSBsQ9TApB57BHgkEweqiM3czSWV5dumlwZ4gpLH82JUR25+9BAnKqa9p/
 B8SKRKOom4oCas0wySRtgY7z2Z0xsQ5OBWR2ncO1x7f1ZNgKiq/jQLbSocXpIuW6Ll51DHSHChW
 cM8UXl8GzqCheGOFGoZhr0lkB+O8HpJpJRHSn7AHzIQdDhxZhMXOcUsOVdQS1QWwyoBtQv8URE5
 Ga/CNfZXEcbVAKZIolOq3usA17GXw5NxkQ53HiKv8/3oOdcQ7zqhoB2kOrzNg/jIs04rQFUsJfT
 DeklX06uAzcX9kGvsIXGOwPU8XqKkvD4HMRvp0KcmizNXHNafOptcuNJPHRyU53noUsYexXREuK
 6pydFSEAIOyrTCDjurQ==
X-Proofpoint-GUID: eJ8iykHlkbBVcq8_-oyCY5KnM9HFGFfM
X-Proofpoint-ORIG-GUID: eJ8iykHlkbBVcq8_-oyCY5KnM9HFGFfM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX4jrmT62fxTh/
 XcndAxRBus/jv7IOwaCut1NrVmGkh8Ua8rQRQURUPhfZTppUNmwS16EyTAJpgEKP1zlojhGZORc
 wDdHlxLVYR0m24TWY9rs2Zk6Uan9Amg=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1c1687 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=8AirrxEcAAAA:8 a=4369U8d5dLiIK6wLjN4A:9
 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061

On Wed, Dec 2, 2026 at 2:18=E2=80=AFPM Stefan Ghetu <stefan.ghetu@nxp.com> =
wrote:
>
> From: Dong Aisheng <aisheng.dong@nxp.com>
>
> The MLB (Media Local Bus) resource is no longer supported by the SCU
> firmware, and no device tree references IMX_SC_R_MLB_0 as a power
> domain.
>
> Since imx_scu_add_pm_domain() skips resources that are not owned by
> the current partition, this entry only results in an extra SCU RPC
> call during probe. Drop it from the i.MX8QXP power domain table.
>
> Signed-off-by: Dong Aisheng <aisheng.dong@nxp.com>
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/imx/scu-pd.c | 1 -
>  1 file changed, 1 deletion(-)
>
> diff --git a/drivers/pmdomain/imx/scu-pd.c b/drivers/pmdomain/imx/scu-pd.=
c
> index 32864dd7d17de..d02941db1c181 100644
> --- a/drivers/pmdomain/imx/scu-pd.c
> +++ b/drivers/pmdomain/imx/scu-pd.c
> @@ -139,7 +139,6 @@ static const struct imx_sc_pd_range imx8qxp_scu_pd_ra=
nges[] =3D {
>         { "sdhc", IMX_SC_R_SDHC_0, 3, true, 0 },
>         { "enet", IMX_SC_R_ENET_0, 2, true, 0 },
>         { "nand", IMX_SC_R_NAND, 1, false, 0 },
> -       { "mlb", IMX_SC_R_MLB_0, 1, true, 0 },
>
>         /* AUDIO SS */
>         { "audio-pll0", IMX_SC_R_AUDIO_PLL_0, 1, false, 0 },
>
> base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
> --
> 2.53.0
>
