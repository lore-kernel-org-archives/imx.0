Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347719;
	b=M5SZjg+TAdAOVEG3s05ok3X39PHU5G/V0Riz8rLe1C6WfYYc2JlBmokKdlYh04KEDmpx
	 qWxuJ9EJP61y60DQ/2bTYJl0VEqVSK74wHiOsS/AiSyZC03sNDa3ksTaMl1IjNzf7x7nA
	 CKFCF7/G04ceIz5sbGRrgRNjpARcgBSPdAbqk9ZU90EbFNOPyGaNZky48euJnP0Oys9F5
	 tNKY5oz15JHqo2ucCYVdcALpKpIvgLX2gdxvrYeGfAqo7rQBFy1KeFxnIRHbEZahHwdVl
	 3cF3MORjsZuYnYtnFU0jIeVm4/1T58BCptvfza1Z3P4bH5Af4Mc0qcohHmWC/1bX9Aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347719;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sxS+nz3DbAJ5g73t53u0MOibYsMdPAhpoZt3ygcnqtQ=;
	b=SXwsm76B3LRQJGmQQv0xtsCkdqz0gkriqF1lCv8tMQpbZzMF7WuTQNawFR6MJSjYcUiH
	 HSk3ytoxhSeXSiNGcHZrXYgpY4WXW0JOkEp9k7ZdVvNyANpzDsgg3sGq2uXYt5UFEUl8H
	 G2PXVChynyXIpCAStXLqHimRiDEmDkpZCZKBd+gqTkMhdgBIFki3RrqS4YVZE6NFw5y4O
	 xplVEpVf8QW/kUCYfQurhe03YhXkQEOvKPJBlPJI0uqc1bIof5G71kZ+kCZMZCWtw0yrm
	 w42Z6mZsA7SkFD4tVWFetX/UpOjXfT+orWPo81XHME8sELuLDyRYKom2P2v/4gvd7mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yghrcf6X;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=La7AtyDx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C03606A322
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 15:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5C03606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yghrcf6X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=La7AtyDx
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1WkG351426
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 15:15:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sxS+nz3DbAJ5g73t53u0MOibYsMdPAhpoZt3ygcnqtQ=; b=Yghrcf6XE/CTCyq/
	qmJLCQGMOHlDLlYFr7gw42XQJHv/DSyv6iT1wXt37lRuAFcioWgcKmJIZuaTZ/T/
	t8lwdPUELaNks1jS9mcru9z4V415xlB+Vd0c/yoDvxsyWlDIM2eY8smvzVf3YXSP
	Gh7TPXfWPmreZvAHI6W1NmOFPE+/m7/Ok528g3Kw8MSSicY6HL4E+5XUoPR22QTf
	Bu4Vg0+IlN/OUcwpsQtcYUJRTjhr1t7epdA3DGGHj8ca8oKk4Gxgah3rKM769vTz
	1RkpmfxKOIftupmt0uLeMwKP9BWpSgUf6JbDMFRG+4hB7dh/s8Va9zL1GHsN8MOs
	ukTNow==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gv2a5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 15:15:17 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so1134491a91.2
        for <imx@lists.linux.dev>; Tue, 15 Dec 2026 07:15:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347717; cv=none;
        d=google.com; s=arc-20260327;
        b=oRsKSsyBkpsEUmAIfxXSVSDqFl1vjtaTLjvRIEHY5mHmYX+BHMkCUZvMqEopvnqFQm
         Ze8aCvjYLSUyYVD8OMjRsOL2vzynCrNvRM0NtdgyhOW6BGuKdFyzm6xtHlJtwZmNpYDq
         dnUYXivdynrCfdzVtagAeIhZ0FN7SIC7GU4zVdRKgSBXA2y36YAq7k++y3uvGtHYDLoo
         XiVzIo2O6Qpz5YHiR+EqPzyce/H86dQecmNYQgpx0xfNIRviVkS/ODoi+wysFRz89shY
         7yW2KWMeBg9v1a0xHrRKA2dFY4EULxjgVL3B0YrVBoNog3meCWBc8rU8RoPARBjmeouK
         zIWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sxS+nz3DbAJ5g73t53u0MOibYsMdPAhpoZt3ygcnqtQ=;
        fh=Nw5wmup3eq8q52nTVx5f3iK4a0UbHpempYzv2ED7MT4=;
        b=gioc47wcmq/6+1uGw6A+OXO5GJZdttCPVl+JH2iZHrEY0KEwBIX6a7RpAP/APKwJpZ
         HGyJ7g7xVeYW+AA8Zf2Hj4y+T/25VlFWxW8AuviXyCixAivrkO/N5x8FM4ogydZEBh5e
         GOpMs3PNXTXW71kY1+plYNXBhmCMJfhXb5+Z+zCBwaMJW6xpAiejpoGC9AtsD0aSbtRC
         S0CRBG7NfNzX5losxaQQcF1kX8evxAgPBR4C4KOENhMFsE8LGHSrToR9ZhJj0C1prvOm
         5Gm4vfUkiEnvaWqR+QmcFRYtVoob+iapsTTw8TAyERxW4dRFbXW4e0vvpSs7GJrbFyo5
         YXDg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347717; x=1797952517; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sxS+nz3DbAJ5g73t53u0MOibYsMdPAhpoZt3ygcnqtQ=;
        b=La7AtyDxhxFMMiR0qEFUGDcTKRDfOr2s60X9+rUygPdZUrx3jTLfmkJb10ShHgtBXX
         u+jBZgw4mgJmtFT48HzrKK/RZFA3jzDXPS/64754jWgjOitn8HEe0ZXlnkBQ8ooOr22y
         aPFm5xDQb7+Cp8rR8YJbcJt75fKITlFY0aKzvIXT0acwk4WGivQFz/EOymgQPmObtvtC
         AEzF0EHhrjAI1lydQs1tQmuWShANG4R/OuU5viSSZ8TdhHThVAmQZuCi1CFSNdqpWpOJ
         YAE2EpuihZYeJBdjRlGkl5lVkh245tV0F+dfDDlG+Toht1ecq9Dd0YdRCLSXSIdAggPm
         PVpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347717; x=1797952517;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sxS+nz3DbAJ5g73t53u0MOibYsMdPAhpoZt3ygcnqtQ=;
        b=aPTYEZxhXm/fmGYvAK3zeN0lAv86PBfGg79s0tdsSBO19VA75QuEHtVOLXL891yQ9Q
         a+nDTOCLJIhgYv+4/G9M8l/ey9d/1hsbmmyOqGtIbN6vtgIC6tcLpHs49oK0X+zaHjaW
         1aLYbSUUa7w8gFj0zCoTN7LlM1XxEbCUfNJg+wFoY9W3z8QqiPs8K+E5bH6SsmDey/uo
         gD3ZZMO72E0/+HMDXPmPhuMopKqx1d3FNg4MuP/s70FmcYY8wGgw0t/PtUrJqoYAXqbu
         Lg6RDeG+/cfdxjCD0yhX8NS2SBhGE05c67bszwDkk27MdNkE5dlgQ6gqAu3/+5qmXBda
         H/Bg==
X-Forwarded-Encrypted: i=1; AL+hErHXur6q7JRG2O3iHI72dvKuHNarlqZUX8iZmNf4/PzH4prTcgf2yCNOeuwXh3TAww+FDjk=@lists.linux.dev
X-Gm-Message-State: AB4q+uEkftz60QIF70VbV1EU62Kk4X5H7lon0lQnivppdRxGIcOXr8SM
	24YY/u+JRdY/4sOSpHm5G24C8k/NucNxzVrLFaaVL5yviv0girmHWnt5rlIHeOeaUQlaoeXE5GZ
	9Uyja7PCqEDddE4uIPYpKCBF29l+SlAK8PNywAB0xyVBlMWAM61r0lT9s35+nnNzQ5pU6f9Lcd2
	oAd5klLNXCDTurrNH41Sf7nlwu5dHIiw==
X-Gm-Gg: AZFdTZfoMvSnuRteAGMaATZoCv9ZbAhoOuREjzwKpwZNJwkSCQsuNzjVBr0lH1ycIEy
	RO+5XK2XlMgrKBUz52Zjlb7sdYASfxW0I8ds3CNHanMl0O7xHBoF90YH26cDA199/KIHpcY0J4y
	gndXTfKJU7NR+xOxNZi35BcZEV5+GOBSiGBDJv6M3Ytmlk5IJ0kNu8T1xhXsw9gCXVjpJC
X-Received: by 2002:a17:90b:3b4b:b0:3b5:cf2c:be6 with SMTP id 98e67ed59e1d1-3b8ea0305e5mr8446500a91.64.1797347716742;
        Tue, 15 Dec 2026 07:15:16 -0800 (PST)
X-Received: by 2002:a17:90b:3b4b:b0:3b5:cf2c:be6 with SMTP id
 98e67ed59e1d1-3b8ea0305e5mr8446453a91.64.1797347716237; Tue, 15 Dec 2026
 07:15:16 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261208142201.19467-1-francesco@dolcini.it> <AS8PR04MB8820E6C86F3E51D20321F60490552@AS8PR04MB8820.eurprd04.prod.outlook.com>
 <20261209122313.GA73904@francesco-nb> <20261209124154.GB73904@francesco-nb>
 <AS8PR04MB882067CF6BCDD5F1E229909690542@AS8PR04MB8820.eurprd04.prod.outlook.com>
 <20261210105221.GA52368@francesco-nb>
In-Reply-To: <20261210105221.GA52368@francesco-nb>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:15:04 +0100
X-Gm-Features: Aa3M54qixYAbarkOvymotEZdB40pw5Ads7VIixYb3L8yYJ6frVEGooKB6eyLMi0
Message-ID: <CAPx+jO_c4m68kYAJASZq8mYiYLzpcLoxSgTHKPk8DcPSREukvg@mail.gmail.com>
Subject: Re: [PATCH] Revert "mmc: sdhci-esdhc-imx: remove duplicate HS400 bus
 width validation"
To: Francesco Dolcini <francesco@dolcini.it>
Cc: Bough Chen <haibo.chen@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>,
        Ulf Hansson <ulfh@kernel.org>, Frank Li <frank.li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        "francesco.dolcini@toradex.com" <francesco.dolcini@toradex.com>,
        "linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>,
        "imx@lists.linux.dev" <imx@lists.linux.dev>, dl-S32 <S32@nxp.com>,
        "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
        "stable@vger.kernel.org" <stable@vger.kernel.org>,
        Luke Wang <ziniu.wang_1@nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX9IIIjKyQ+D/p
 P/t+ZXTyjTtBhXH/bi80oWqnaRdtF9JUzdgOycO1SeEFW76JjhNrArJoxiL628eMf2KtamnQDfU
 qu59RZoTyENY8WbfMPTZ+hYdRAapW2E=
X-Proofpoint-ORIG-GUID: Cy6xQkdvidbRZIMM5Y0BsHL6Auo08JI2
X-Proofpoint-GUID: Cy6xQkdvidbRZIMM5Y0BsHL6Auo08JI2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXwbG5Os8C7Ufp
 chSHDx2f6gTVuO2d4qzBmztTxwqFwQtFihZAo483EEF7Cjb7gHlRV3u3lgfO/RQ2sqLjwRRyweI
 6KNqDWYor5SDZhNcNh/opij1vnHw9uzH69v94AcpwyKz2UgxExcXpQB6Clp4fx/qpYE/vbIFjw5
 ryI0HQ2R3PfbjEApOZAw5To+wCiwVjUbupq36HId5ocKKadfx9ton3JDxa8kgd3i+oxzxydanPR
 X4jbhpVRCArgDwUVEV2F14cz5NMQHA1/tgaftt11/F/K9vHMxVzLBBgOqWqBvnHUApTMpX4ykjO
 PaC+epYFuPQX0rkiVNj2Rsnv03HASZ7sXznxw5GjJE2sAZXH7tgcjiN7QVF0adBsZJSwIEF+Ba9
 N+AsK4cdLXDjggSxvMmjBrOpNwXkBMeVxbGurcB9tOJhprCIsAzYA8bE5l1RsGDgdum8gtIVVH9
 w2DGJTf6Hs40edmETSQ==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b215985 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=72X6XYsr2L6ys7SOXK0A:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

On Thu, Dec 10, 2026 at 11:52=E2=80=AFAM Francesco Dolcini <francesco@dolci=
ni.it> wrote:
>
> On Thu, Dec 10, 2026 at 09:11:31AM +0000, Bough Chen wrote:
> > > On Wed, Dec 09, 2026 at 01:23:13PM +0100, Francesco Dolcini wrote:
> > > > On Wed, Dec 09, 2026 at 03:34:33AM +0000, Bough Chen wrote:
> > > > I disagree with you.
> > >
> > > To add some context, this exact warning on this exact driver was alre=
ady fixed
> > > twice, both times with Fixes and Cc stable:
> > >
> > >   1ed5c3b22fc7 ("mmc: sdhci-esdhc-imx: Propagate ESDHC_FLAG_HS400* on=
ly
> > > on 8bit bus")
> > >   81dce1490e28 ("mmc: sdhci-esdhc-imx: make "no-mmc-hs400" works")
> > >
> > > Some previous comments on the topic from Ulf [2]
> >
> > How about change the dev_warn() to dev_info() in mmc_validate_host_caps=
()?
> > This will also benefit other drivers using mmc_validate_host_caps().

Yes, that should be fine by me.

>
> This is an option. Ulf is in copy and can comment. I already linked the
> old discussion on this exact same topic [1]
>
> Francesco
>
> [1] https://lore.kernel.org/all/CAPDyKFpYDSS04bbWC4AKv-O+tEwdeqWNWrENGo-j=
2nWOcaQWzw@mail.gmail.com/

Kind regards
Uffe
