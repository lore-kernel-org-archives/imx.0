Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925620;
	b=4BK3ngDeuXz9LNIFzrvYCqUs6ZK38UiuX5jAxi6XQryro48fbll72i1ZIP2aD970mJJO
	 NSlRfKbLdM3FJmI9CQW//7polQU84T+3Lv7k5O92aWzi+OAI+MzawLi316owX9s1+bFKM
	 aie2EG1p1LVV/NA+n8wNrXq1WeSggCBi41K6Tx6PqOc+PlynJ2zWj7LtRisUJwSAxHhaw
	 1/O94oMWAt+O7k1GzvsdHfcMy9PvoU8eGazr/ULQKqQODFX7kOEoQG/WqTxBWCHfOolLQ
	 M8pPbyNIX14OQiGBYrzewnwCPThULkToeGh1511EbHSzAU4wdNtLdDjOQGQVWa//NbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925620;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bsT56CJCAq5x1o3mCJjHm6qRtIO5Qx2KcVmKKYGi28Y=;
	b=IU9EVEYPAQni0F7ZjuUP87OsSghABmX1OXQjeYZLTn+cQCArLSzf612kiJZmkQSNq6Ui
	 MrxzfMncEoVQ4V8GhdIqTNbBhkILsSTJ0IKsfDPJFqDy7D+yCQAvihbGuq/P9fC9Fp0Ok
	 erZYIFZsFRbO9XEj5RTxpJphyadInjaOyNsT3ZyJNhb1+NTk8N7OXZSHIMleavy8TCL/7
	 HFAcrKlZap1xzA8KEV/K1lvqR0RwB+5dR4LJr2TDUC2Qr3L9DsoC2CbBu5583xiU0RdGc
	 TqTiG4f4wW9rzUjhXBKx/7oVErlaDzyLqRO77N4NsKCK+AVQbY7daTiKwNRbmmMkqOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9rTi16e;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BXyCNQHm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29176606A31A
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 18:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29176606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9rTi16e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BXyCNQHm
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADUeDQ2509808
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 18:00:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bsT56CJCAq5x1o3mCJjHm6qRtIO5Qx2KcVmKKYGi28Y=; b=C9rTi16eBPfU7j7c
	L4em95VemySCiRA0OUR50TFpKax7jzkwzeKvijz3t1hMBp29A4bQ/FkqGsAdlOT3
	YmaH/Za/+8UuL3Uh6sJC15juEKAjVgAH1+zdTCBNJL1am7u4i/OizUreMPSoTekr
	6i9XIFbyc4fF71Dbl4/VB//oWCZVhfU87WGyVeYQP+zUmXEJGPx1I1ecAZV/BYJo
	QOqB97hwSJQ58mhH4HBrmhZRgb3a0pD2/CR3bTeugH0qJ25TFMysD0ogU7u5tZIu
	4uvUgtm+xC9Cq2+wJIuDod0bwk1hJTgVQ5LOb0q/UStQ0vi7iwcZlJAEhBI8OFvq
	uXqqLw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw1ehf2y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 18:00:18 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so55917a91.1
        for <imx@lists.linux.dev>; Thu, 10 Dec 2026 10:00:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925617; cv=none;
        d=google.com; s=arc-20260327;
        b=ifKoZFuEbFSYvZ6WuUb1/IEDvVEz5AJLofqMgPOqztBZ4+41rx+/f1hS0P1vYzKIAv
         YywBbActr5IpFBr5IcG03ktVYKZ/BhMNlDcBlMYXS6i51RBzNlHDcpL6iHFm+JXvbnh8
         rp46ssfsmYohGBRRAmJkm8WOISIbyLHbzjtvnCCrilZAoHUm4gFaHuPX9lQ3+pWZKdcb
         4PU+AGlkWB25PQYBBXlXlFrIFMv55qBeEwxmfx3ijTnm+SkrVK5C+tYxKCn7QeQI+97Z
         ZULb8lm/II8IIYq0Jb1rNZxi5IiNJ5EzxKgbDBtmeNMky0U4Ap73qQOqkni38VEk9shi
         cOog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bsT56CJCAq5x1o3mCJjHm6qRtIO5Qx2KcVmKKYGi28Y=;
        fh=xxsVZCsepw+rBf6svB+j4uxmR1gJF+0NJZ7Sbx2iZwE=;
        b=Y/HFrpmJO3Uyy1JfAsQssDOWfl61dKF6/oMRRRKfnHpcAqN4tXLxDba0/y9zGrPLv7
         q0MzhVqDx2Lyry9tfVK1Wl7MVS3GlbudETaIScIPhJiaxOBNes46zk86wMez2wxxR9AN
         X029otMgOD4w6dO+F/WaU8ZYjl9yTYG5PxlYe9SqgjB9DEXBQWuNR73RH8WJ7vO0756N
         3NoDyFfqq4nLA52JNdvpAzw6xlUyMXj4YNXawou+sKyNYtL7WhIJk+5+fN2tBVsY1RGL
         1/l36CCbKuJ5CRMvaClOwI+NNxTQNg2pzAEL6XSOJLADTfJpbkmYdBGMa4BbxEDAg53p
         mZdA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925617; x=1797530417; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bsT56CJCAq5x1o3mCJjHm6qRtIO5Qx2KcVmKKYGi28Y=;
        b=BXyCNQHm9oTtgY57z9tKXhF9ckrA3yK9WbKkcZ8peEARTwATeY+fQBK9ik9dW1t9aX
         yCcBFF8xBDJPe+aOoktFawgC/HphSEMP5cILtAbBaDpFaNWxruo7m8feyEBkC2EnZ4mb
         djtY0RWK+pNV7BnFD1KThgmPCipE2qRpQ/gwuI6SiOTygdyhkF3Era2Q6n+ZknGNC6YV
         MXqf6KndhifdaPAU0rkwWypTd+agOUqNuNaJPooxpfL6cBs63dI0GFBr+fXPcW3hFgFA
         Wcc5g55HmvdtWUgvJIlSLI+GIqEwyhjirDvbglUM5gi7MVABahy6A58TGGUSt2wpgS/n
         pZ1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925617; x=1797530417;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bsT56CJCAq5x1o3mCJjHm6qRtIO5Qx2KcVmKKYGi28Y=;
        b=Rcyv9TAhJ4M5oPlESdmJM2ow1XuQMcpo3Nnag/1FNh/BdsHhvWfIEFdUBz2Z2Myync
         FWMx4Ak3R+CZTR143P6W1iELcu1A3mv1pJUQP1ehgzFLN9YRV6APbY8M5jFJfmagTAdE
         WVeIh314dpQ9QIftkRzaJ45E5xyzw7He1GGvxuB5JoZxi4ZSISlNMKw7xBC4BFiE3/KJ
         xXHf2e2Ty6dC4SM9Xo5eXsQsiVKZl3bf60Q68/uYffA7/wfyOkPyFivsY38EuM3R3049
         KmF8lCTQajLx+0Tax67QiU70uGcMEy9XIZkY9p3tb3/yn7Ss5uDVi5V5q4CWD99FcHEW
         VGZQ==
X-Forwarded-Encrypted: i=1; AL+hErHNP97nrxHPaY3bmhJuTrZ2/b2CyYQ5WLKFXjeVNn1VwSmFywmCGPB/9F43Zjv6LX7lKHg=@lists.linux.dev
X-Gm-Message-State: AB4q+uGsIxVT7F4UjNuTcVFRYniTiJ4W4ZPfXy2OBAy/35yg5Q75wKbg
	MjeQdIPAJM0wBM1cJR6cCo5sLXzm/SZLzKFEeyY8vJH8+SEc02mq9HvUZntr37lpMEdJeKnFPTt
	+Vq1boneo5WLegVAXhokMMWeMEweWNzlYjklThYrswNiL1lkLpao8/z2tyUYHFOaEXGVPiBdgit
	Uy06VxMaAkbCGZG2U4TrWah0L7onb71w==
X-Gm-Gg: AZFdTZdDIiLrBg/U81TWUPT+ET9MQKRPA81hGJZ8DVj2Zm0gMULyGN0Nx8R1AiKvduK
	UYXK7G6K5rpFiNO0YP+UNEQR4wyei9x7PJXo+zD7zC1K0QWiP8y4a0f7bT8hDYLCQ+hW+Lj3Yfe
	g+JVwd7+22gxjdR/LmCkFahep3LoEpSmfvfEaBDxiHf++ZAl3V/ZXiFoiLJQ==
X-Received: by 2002:a17:90a:1c0f:b0:3b8:7038:f234 with SMTP id 98e67ed59e1d1-3b87038f5a3mr4412754a91.2.1796925617175;
        Thu, 10 Dec 2026 10:00:17 -0800 (PST)
X-Received: by 2002:a17:90a:1c0f:b0:3b8:7038:f234 with SMTP id
 98e67ed59e1d1-3b87038f5a3mr4412716a91.2.1796925616531; Thu, 10 Dec 2026
 10:00:16 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261122205136.138173-1-dario.binacchi@amarulasolutions.com>
 <CAPx+jO9kioaEq14zdqVRp--eqvwS87MG7j6Ztg30Xs91wdOEHw@mail.gmail.com> <CABGWkvqv3HEL+=-bd7XkWvW=05JjNmK7sZqt5vMtyPD-iUXYug@mail.gmail.com>
In-Reply-To: <CABGWkvqv3HEL+=-bd7XkWvW=05JjNmK7sZqt5vMtyPD-iUXYug@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:05 +0100
X-Gm-Features: Aa3M54pqED9IBN8istJre9AkXezpCxOPWt2xpJGXu4e5Cwx7dwPf_XfhFmR7gNE
Message-ID: <CAPx+jO-q504FfVwMug3dOmPWOC_uza-LvJYA9dqOsdoYGj0prw@mail.gmail.com>
Subject: Re: [PATCH v4 0/4] pmdomain: imx: Keep the domains left on by the bootloader
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Lucas Stach <l.stach@pengutronix.de>,
        linux-amarula@amarulasolutions.com, michael@amarulasolutions.com,
        Peng Fan <peng.fan@nxp.com>, Fabio Estevam <festevam@gmail.com>,
        Frank Li <Frank.Li@nxp.com>, Jacky Bai <ping.bai@nxp.com>,
        Kees Cook <kees+treewide@kernel.org>, Marek Vasut <marex@denx.de>,
        Ming Qian <ming.qian@oss.nxp.com>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
        Sascha Hauer <s.hauer@pengutronix.de>, Shawn Guo <shawnguo@kernel.org>,
        =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
        Xu Yang <xu.yang_2@nxp.com>, bui duc phuc <phucduc.bui@gmail.com>,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=DLQacCNb c=1 sm=1 tr=0 ts=6b1ae8b2 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=r4OjQRZgDwFT0wjx:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=iP-xVBlJAAAA:8
 a=EUspDBNiAAAA:8 a=KD1g33ze4SQHK4YAthYA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=lHLH-nfn2y1bM_0xSXwp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX3Nlt571x/90M
 0PXZb6kJ4xvYqMXjuxYcjT7tPz2RGt/Fr3qqK19rEC8Cm4RKaUI/Np4kIYQGPWjxnDUkM2peoU1
 jfKst5WO6uS7UmbBua92QzIQxkO0tVE=
X-Proofpoint-ORIG-GUID: rd-jFy0iwbj41K1TKxzAFcjUo1diUIk6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX/SX16hI/c/qU
 FA4ECRYud1lEMUFoCDXFe5KXLIhY/4U4+LOneTVhrMpdMmJjU/yKpLVhRygMMNvDcgCPvCsy3np
 MSRJ+6tJs+9rBNN2MWshj+EPDuFUdyWXEqwJ2Zz7ZHi2V3zoXrIshIISuUJwbVX8AhSGu60Do1B
 3lPQXeZxLhZNHXWzNsVw2G5aigYGdJINRqeukMfK44nqSTMPqL31r6h+UvibGSR4irGkD7BzRN1
 GLMY3bF76PpL30qCjGi2J43npZ9+XaU/qWJW34JRxiIPqVxSxzF18ady3rQ2pyosGutCwOMO8Kq
 2n3Zp8TuJGsf5mY1Yn736sgXXm/azRkVUevxBTf2wwx374z9p9NBV6p+YAlnfOi8GsZL5/o/uN2
 TanHZRRvu0NUKFRSS/MD2fjbGwBNBKUhC45fgd4IJNRSD2ONR+WNgs3idsh/Uq3RGJknrU0t/Ac
 9PgOx24t3bzmEly6Nkg==
X-Proofpoint-GUID: rd-jFy0iwbj41K1TKxzAFcjUo1diUIk6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071

On Fri, Dec 4, 2026 at 5:00=E2=80=AFPM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:
>
> Hi Ulf,
>
> On Thu, Nov 26, 2026 at 2:32=E2=80=AFPM Ulf Hansson
> <ulf.hansson@oss.qualcomm.com> wrote:
> >
> > On Sun, Nov 22, 2026 at 9:51=E2=80=AFPM Dario Binacchi
> > <dario.binacchi@amarulasolutions.com> wrote:
> > >
> > > The i.MX8M power domain drivers register all their domains as off.
> > > A domain left on by the bootloader, e.g. to show a splash screen, is
> > > then powered up again by its first consumer, which on the i.MX8MN
> > > turns the display off and hangs the system.
> > >
> > > This series reads the state of the domains from the hardware, so that
> > > the ones left on are kept on until their consumers have probed.
> > >
> > > The first patch fixes an error path of the blk-ctrl probe. The clocks
> > > held by the last patch are released at sync_state, so they stay on
> > > until all the consumers of the blk-ctrl have probed.
> > >
> > > Tested on i.MX8MN (BSH SMM S2 PRO).
> > >
> > > Changes in v4:
> > > - Register the power notifier before powering up the bus domain
> > >
> > > Changes in v3:
> > > - Add Reported-by and Closes tags
> > > - Drop the runtime PM reference synchronously in the probe error path
> > > - Keep the bus domain on while the state of the domains is read
> > > - Remove the domains before releasing their boot-on references
> > >
> > > Changes in v2:
> > > - New patch
> > > - Release the resources of the domains left on when the driver is
> > >   removed
> > > - Take the references once the probe can no longer be deferred
> > > - Clear the boot-on state when the domain is powered off
> > > - Release the references when the driver is removed
> > > - Rebase on the changes of the previous patch
> > >
> > > Dario Binacchi (4):
> > >   pmdomain: imx8m-blk-ctrl: Remove the power notifier on probe failur=
e
> > >   pmdomain: imx: gpcv2: Keep the domains left on by the bootloader
> > >   pmdomain: imx8m-blk-ctrl: Keep the domains left on by the bootloade=
r
> > >   pmdomain: imx8m-blk-ctrl: Hold boot-on domain clocks until sync_sta=
te
> > >
> > >  drivers/pmdomain/imx/gpcv2.c          |  77 ++++++++++++-
> > >  drivers/pmdomain/imx/imx8m-blk-ctrl.c | 156 ++++++++++++++++++++++++=
--
> > >  2 files changed, 223 insertions(+), 10 deletions(-)
> > >
> > > ---
> > > base-commit: d0f871bfb831705d9f55479f5b2b40f636ea7b16
> > > branch: imx-pmdomain-boot-on-v4
> > >
> > > --
> > > 2.43.0
> > >
> >
> > I started by applying patch1 for fixes and by adding a stable tag for
> > it. Deferring the remaining three to conclude on the reviews.
>
> Peng has now reviewed the remaining three patches too. Can they be
> picked up, or do you prefer a v5 with the collected tags?
>
> Thanks and regards,
> Dario

Patch 2 -> 4 applied for next, thanks!

[...]

Kind regards
Uffe
