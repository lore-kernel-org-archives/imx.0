Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798558523;
	b=Br+YI8SHA11Y3wDwAPmwb0Co6VpH2PNlYDhM0L7wuibwzcB9xntEWWmGcX/3db9dG5l3
	 qJCm0dWvRhScKdIhuJtTylikDdu58I0vNn54xC7lfO1H3VQAc8H3DdJWS4BrRUICBR7O2
	 j2+n2JUqo6h0mEIjua5QHYTCBTWc0loaPBkukG+1upsAG6QhMM+mcQ/ugglsuea73ExGs
	 vTZSObK6Sg9F2wJ2/dLMqKpZYakmLq4j0zoefw3sQ6CvCcKTN9mkfl+EXYPBDFGrDKuKH
	 K9vTbKxSWkqC+9O9NfBD+ILxoq9pK6FvOnnDBbFiw6qCUjegT+dmnyYbCIrV3TwVxsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558523;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
	b=We7/rje/tGslmHbFawORewSKSH1pu5W6UlkEgW7vjiAa23em8RIto0U9HGnK3pPdUBcI
	 JExE1PuxKPheX6dCNaYP94HSKiQelKPA4cPXCjp4lh9cqBEw5O+ZZ85iMnHWK4T5RE9+C
	 av7N/T9efikDpPQJ4aWBng2p9rBVWmZwZZRASHEC3kMRcndhWEVM4UW2w4Dft+iz13ArT
	 NCtmcsR9BGZlqGeH2xH/gJ2t5MG2lrnMwCeMA86IKQCuXvC8/naYAhJGhynChxp1bXUiy
	 ikR8DuOek10QSm1xIIZBQxfGVK2vshhAn5tf0LQ1GC+VTl3cHuGDXR8NsvPTS+Ms4ZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NDEtWHr3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cxk5RPsY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D748606A687
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 15:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D748606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NDEtWHr3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cxk5RPsY
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTFVND31334274
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 15:35:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=; b=NDEtWHr3ZwdZ6cTa
	8n+aq7IfDb8NTb1KPYUQaNXRe3ICyuxLtp44WJi4jGf0KhdhKIzWmlDg+pew5Kmo
	g2/mTb3Fwu4u+I6YwP2QmGXdHukvkGuolz8xa3KusoOkHTqL/WP1gcD6X+zc+3JW
	n0zLPq2iE304T58VvICSgadEvbsf7IWvqd/YA1ChtVQDcCXCPp0HsfaNCJo/Ay8V
	DhhqJc5TYZdJKqL6/l7LIBvPVcawqfxx5fxZiQ/FQisLM9yVN6WMIWfdhQ2MQGsw
	5Fe1XHifxvNK0MTeU0YwUh46smiqzI8+Pa+obQs/7r7QEreIKoh0AnLTRRFTgw5k
	nKBBkg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuvs3jbq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 15:35:22 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f7c862f4e7so30825415ad.1
        for <imx@lists.linux.dev>; Tue, 29 Dec 2026 07:35:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798558521; cv=none;
        d=google.com; s=arc-20260327;
        b=bPlddbzA9IdIVWrV6eBx9Ueo1d5bdV9soIjParG/ij6jdUUT+RIaz6JLHpFxZ1BCha
         PCSGAx0fu0e5NtjtTp/eW0JcTCLfdoxzCnTbryDyOkAX+eU3kAYnQuygyX3SWeb/enzu
         +9iADDzCyX47ctIOkQ6CD+AlEVWgc1W2hMl89Vv5fIzZzy+9bHoVXwBNdfGAEA7Z9Gao
         wYC23BsFNqK9DCNFnxSuVOnuLZszUL/POB488p9Yjl6zaIyNNPSC/37eN17OI3oUoVJg
         L4/5Xtkvvb+vZZ9j7WqbC69oJjL3cBGYgD36PTIQfnJoaMDARrzsfSO6senzDJvN9OHx
         WxgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
        fh=chvkYz1B6QAMiX+2WLgMXaNkYJ75Ls0Yepadv+yZMtY=;
        b=qvAilKaqqSnboyhytR6zcQ+/ZCQFODnwLQ/VbnlUp/n1ORQhwN8xAdIeL3eKv/mPtu
         qvPpnEE0w36A190hEoVdxRPf2IbYvwMiTr91hCQGD5PiheoDuJ0HBVExnV//t+3FE5Su
         R9RYqRhwmLAjihqyhhdr4apVM13V0JR3h904rlg6hFX42ECNkDR4kRJudRZ7KEeMEJSQ
         hqoekF9y10WZd3LSdxaqZ+tN+9ELhBHiBR2oB/UUK1dvSP/lqMA31+bkW0GNezboEvaQ
         LAB53zuVzmd678DMXmQ/9BvVQ5vDCTESCYdbr/38aWVIP/rq9OO3NIHkDTkpcg4FljPC
         zOcg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798558521; x=1799163321; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
        b=cxk5RPsYov7N2bo2s7CvyW9HDjku8RCvzkjwO+pdSyIAWbE5ndbTyCeBxYxxHue+5F
         QOv66+fV5jgxKMfmT0G5PdL5Omb1GmVjoHfyVlR1MvDCRmlR0ELZ4gVRz1REhhzv6FRA
         jKghTboFkgReO88EfAk5GyQnQSiZYpB0H/ZGMpoRmYUDEjQLNgZr8dR2F/IllpPhm0fa
         tVFJEH2lV0Ds2N4dtWlBi9KbYORi1RlALMSFS8UUhkGq5ctUDvFC8QLTpdPWpLRHkUhV
         1YzifoltROHheH4hH6PWEXplX9V3bJOW3z2WpYSvj9xj9dr12j2orc4+Q9HhvbKx9o+M
         bvRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558521; x=1799163321;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
        b=0oWNaBuVKdZNiTuFJOzJo3gTR8WvvIQZhiEAnjVf83PuFi2+6DpuCbmDJsfdQv7mIP
         h1ks7S3vpn2zI7GEqIOFd9jjaciFvQ1+aIpjI0SViIldYjd3pWbmiT/dH7odP803XDc2
         hBGQdhvcojTgrr3kpIHxybfYgJRruXLow3gIXIKC7DnFFA2NUB9hL2UG+1v3oakpBpaK
         Ou1TK2T2sQwzaviYjplAgLMVar7xDeRx9Y2Svsft/iYSZUgbTB5qWb8a3mqP2S0E/Plz
         fzvkxCW1FDsTCD7krazuuWZdWnUpC8eWZ8loh8ISRjsNmLSSIF2VfF14F7xxxeH0S337
         hmFA==
X-Forwarded-Encrypted: i=1; AL+hErEh1PaLncko45p9mRSjqnnmvyWTcUzDVvkM6dGEoUi4pevG31mImt66hJNRnKPXx7wiEg4=@lists.linux.dev
X-Gm-Message-State: AB4q+uG45Wwz6SjKwdMqvC4TBPC+21WSeb67pSbzyTIZcHFt5jEZqfgG
	nmZXQshSooIgMjI19g8PvpVHDSQb02wja7mYsF8/F2s8wgRrXJHqgavRO3Lg5yfGMjAv+LTTkDn
	dnQVXdKW4raUyEE5BG9WFY+wmsH/wTchMPdxzrBXud5fuFX9IxpPQ48FpI9IbpcRTiz/90cc91n
	e1g/qPG/iCmcfIREwyOn0oZ4Ouk8Sjiw==
X-Gm-Gg: AZFdTZfayuiFxdEVFg7bOtlhwffpXqW8zBPeunudjBdEOqCP8UvV2XtM1iX9ymDysnq
	SFhOGEux5UjYdhS5j1l6Par/K9dL8qAu/zFfur+sdgUKRoP6Kfgvicur0lggwhUS7wDfsRnZPSa
	Eg0XYFe2OE/GcdX44eeESyk0fSd99kmjDVNr+P9wZsXiKI+dT0WJpFLe3wqSwm3vO49Djk
X-Received: by 2002:a17:90b:564d:b0:3bb:8e76:56c3 with SMTP id 98e67ed59e1d1-3bbbb7b6ffdmr19132129a91.43.1798558521467;
        Tue, 29 Dec 2026 07:35:21 -0800 (PST)
X-Received: by 2002:a17:90b:564d:b0:3bb:8e76:56c3 with SMTP id
 98e67ed59e1d1-3bbbb7b6ffdmr19132106a91.43.1798558520925; Tue, 29 Dec 2026
 07:35:20 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
 <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com> <CAPx+jO_F2QmryCDdxO=yvgjgt8TdODFD+ABJBnmDT-57i0r=+Q@mail.gmail.com>
In-Reply-To: <CAPx+jO_F2QmryCDdxO=yvgjgt8TdODFD+ABJBnmDT-57i0r=+Q@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:35:07 +0100
X-Gm-Features: Aa3M54okDkDl-ZEX1SCyCBsQNKqPcCfh-BmU7Q5WgaDVOTNgtRlErihrtMPtliE
Message-ID: <CAPx+jO-G6qvHwVrmVpG59sUbQzPHd_94n-fG2EJCNwUXEa=HnA@mail.gmail.com>
Subject: Re: [PATCH v4 4/9] driver: core: add dev_shared_sync_state()
To: Brian Masney <bmasney@redhat.com>
Cc: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Russell King <linux@armlinux.org.uk>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        =?UTF-8?B?QXJ0dXIgxZp3aWdvxYQ=?= <a.swigon@samsung.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Maxime Ripard <mripard@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        driver-core@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfX24K9O9usFI2J
 Ejp6ulWr7mmHmjCkHvUl3HSANrvQUVBQi0rDdw3tJ9utAIUlXKja6/nRqr1ZIkznfvLicbnZJPH
 rhPNy4y6qWhCwcZ5fTUzjTK/mQLBok0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfX8OVAGgz1TRHz
 7NQ53i2otY34649ZmSa7PD98ovp3TK7paetMo/azwcRNHWtpL7aEWbYQgTMMfegk1DX4QUwr3Dk
 DwFjitL1l16Aga9LEXBMgIHtAed8QRoeosq3eL5ZnLPty9EK271ePyh/l+TG0NKZi6dzuwigMUO
 2n+iyQaPBNhkj3/gcGERV6RCR8/otzCo0ElkdA1kUOnjKASNmQL05QdhTcaoXLDcBlYpHtn2+/d
 MNzGU2axG/yp1/LsnS7TN3fDvxxrmnS2kXPm1rTI4T0tYWc+4Xf43cFn0ac8vaS1RGnvc6JfIbT
 EYN1CT76A0TntcezzzaS6/YAb/vc1DAACLJM8LZoXt2Dh19aoAnD2p/aakI0MewCvaLWMa5Ulhe
 1axSTXvm570aAOZzbQfV6UA5cGUydO9rL/5dBH96yaCxm8z5G/6dn0NQEOnUezipiFyNARJEqCp
 CYlrzh5P5mzYoA1BkSw==
X-Proofpoint-GUID: 5a1Zu5EQWtRVuOwIyOubfQQBR_kb1FWS
X-Authority-Analysis: v=2.4 cv=fYM4WEQF c=1 sm=1 tr=0 ts=6b33d33a cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=OGjWj8McAAAA:8 a=EUspDBNiAAAA:8 a=20KFwNOVAAAA:8
 a=OXugWyjw8jQUkc8W5_0A:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
 a=UYjydHh6ynBBc6_pBLvz:22
X-Proofpoint-ORIG-GUID: 5a1Zu5EQWtRVuOwIyOubfQQBR_kb1FWS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 impostorscore=0 malwarescore=0 phishscore=0
 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290061

On Tue, Dec 29, 2026 at 4:29=E2=80=AFPM Ulf Hansson
<ulf.hansson@oss.qualcomm.com> wrote:
>
> On Mon, Dec 7, 2026 at 2:50=E2=80=AFAM Brian Masney <bmasney@redhat.com> =
wrote:
> >
> > A single device node can be a provider for several kinds of resources a=
t
> > once (clocks, interconnects, power domains, ...), but the driver core
> > only allows a single sync_state callback per device. At the 2026 Linux
> > Plumbers Conference in Prague, the discussion settled on rather than
> > having each framework install its own (mutually exclusive) callback,
> > the clk, icc and genpd subsystems all install this one shared callback.
> > Because they install the same function pointer, there is no collision,
> > and every relevant framework gets a chance to run its sync_state
> > handling once all consumers of dev have probed.
> >
> > Link: https://lpc.events/event/20/contributions/2504/
> > Signed-off-by: Brian Masney <bmasney@redhat.com>
> > ---
> >  drivers/base/core.c    | 30 ++++++++++++++++++++++++++++++
> >  include/linux/device.h |  2 ++
> >  2 files changed, 32 insertions(+)
> >
> > diff --git a/drivers/base/core.c b/drivers/base/core.c
> > index cbe05197d4a0..3d35becbc076 100644
> > --- a/drivers/base/core.c
> > +++ b/drivers/base/core.c
> > @@ -11,12 +11,14 @@
> >  #include <linux/acpi.h>
> >  #include <linux/blkdev.h>
> >  #include <linux/cleanup.h>
> > +#include <linux/clk.h>
> >  #include <linux/cpufreq.h>
> >  #include <linux/device.h>
> >  #include <linux/dma-map-ops.h> /* for dma_default_coherent */
> >  #include <linux/err.h>
> >  #include <linux/fwnode.h>
> >  #include <linux/init.h>
> > +#include <linux/interconnect-provider.h>
> >  #include <linux/kdev_t.h>
> >  #include <linux/kstrtox.h>
> >  #include <linux/module.h>
> > @@ -25,6 +27,7 @@
> >  #include <linux/notifier.h>
> >  #include <linux/of.h>
> >  #include <linux/of_device.h>
> > +#include <linux/pm_domain.h>
> >  #include <linux/pm_runtime.h>
> >  #include <linux/sched/mm.h>
> >  #include <linux/sched/signal.h>
> > @@ -3251,6 +3254,33 @@ void device_initialize(struct device *dev)
> >  }
> >  EXPORT_SYMBOL_GPL(device_initialize);
> >
> > +/**
> > + * dev_shared_sync_state - shared sync_state callback for multi-resour=
ce devices
> > + * @dev: device whose consumers have all probed
> > + *
> > + * A single device node can be a provider for several kinds of resourc=
es at
> > + * once (clocks, interconnects, power domains, ...), but the driver co=
re only
> > + * allows a single sync_state callback per device.  Rather than have e=
ach
> > + * framework install its own (mutually exclusive) callback, the clk, i=
cc and
> > + * genpd subsystems all install this one shared callback via
> > + * dev_set_drv_sync_state().  Because they install the same function p=
ointer,
> > + * there is no collision, and every relevant framework gets a chance t=
o run its
> > + * sync_state handling once all consumers of @dev have probed.
> > + */
> > +void dev_shared_sync_state(struct device *dev)
> > +{
> > +#if IS_ENABLED(CONFIG_COMMON_CLK)
> > +       clk_sync_state(dev);
> > +#endif
> > +#if IS_ENABLED(CONFIG_INTERCONNECT)
> > +       icc_sync_state(dev);
> > +#endif
> > +#if IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)
>
> This should not be needed. We have stubs and
> CONFIG_PM_GENERIC_DOMAINS* are not tristate.
>
> > +       genpd_sync_state(dev);
> > +#endif
> > +}
> > +EXPORT_SYMBOL_GPL(dev_shared_sync_state);
> > +

Nitpick:

I am not that fond of the function name, but I have no strong opinions.

Would perhaps dev_generic_sync_state be a better description?

[...]

Kind regards
Uffe
