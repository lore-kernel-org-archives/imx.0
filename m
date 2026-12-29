Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798558178;
	b=mWepQmsZPdAYl9XdqWXXSCf4cGwmg8wjTdDkbm9sfPLvbkOBM2YmQX/lCu/qMlAh8Uw1
	 lvcjMHCDipEL0ZeqTUqyH7aGkA/UDiwAmxbb0Kmj9jPZ7EmAHigPibOR5bTkaj5IoFhvX
	 0X2cuwtO/l7ECet6s1hMxG09dR36cZMxLRDL6TZrHmBXB372kFgK+oGqUXwVcy8tLzyMM
	 NaZXKGOFhgvSUt8jDZs73n8UaBz9sYwk/SJPMJkpMLN/91pAxgSNVEipNHbzWufqQjEsr
	 7BtCtsT/PzRsNL7Mx7R7TTr4x0JiLHLyH7HQzPUJCUVWEp93a278Crtch4a/h+Up6gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558178;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=;
	b=cxxZoP6eWSXJ9EzeiudN9OW6roB0l9nVst8BuPKkPc0rmwxCeFYQGUrcBcnEbiIWeoys
	 DTjhqchqvgEtmviKnF0SfJcaghXiVq28FBs6tAq1JxkAhGTLb7tnhTc0F0i2Oe60W2HWv
	 fKrw1Ls3HCLhKkQ7IVnJ2uHiGFqWDIw9oziTRAVkwL/Kbj353bBWI0fLlfTWv1Xup8yjS
	 Ke9Zf4MB818x9eW6O2PknQOzBW5tO3+cuZwYum0Jxm1jmf+h7EOemNGW8glGq03ZlaYOa
	 tWw6JvvR8TLbHB+/JE1P7UPex36JxD+edM8NEIOfXgCyHzFQaWIkJjiiM5tA9qL4ZDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i5kAFxWw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gZv4+Bb0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D63DD606A686
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 15:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D63DD606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i5kAFxWw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gZv4+Bb0
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkiEw834552
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 15:29:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=; b=i5kAFxWwWakL5r2T
	FLRj92ggShA4YdvsFA+BhIjnTkDJTkmTMlv7EIGO5R0K0pMTj2ObDUg6horztBLM
	1sDfVfavEQ3rvx+uLp1DQeJVtqSvdSc33hY3wV8Fr9oAWgglU679lcEDYRlsUI+i
	PHPu8Kf9tVRVxbwb//dv/dY6Dx94pF+fiM/Ffa39LJF78A4QGVnHfjlrXYljZ1T/
	CnJIHIQAc2UDk/KgXliuwZFET2fFVCPKye4+BEUS6GKYQGi10/xJn2jKWSm2x6zz
	yhi5N+hmQ7nBZt1F4LppT6MU71Sk/gCG+/flMok8RU3x4KZWD1XlByLmID9+sJHn
	fSzQnQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuvs3hrs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 15:29:35 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce138f05715so6061080a12.0
        for <imx@lists.linux.dev>; Tue, 29 Dec 2026 07:29:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798558175; cv=none;
        d=google.com; s=arc-20260327;
        b=cbdrcDrSfuQBjs4H54vWY0xX/lTkQgZ1DRroSAsHJ4edgKFeYFo5h/RjXCk7xtoxqg
         8xEamY2v+VQFj43452ydgnPtQhoUu7mkgCilCeD/+t7XGSIEb+hNIltkXsynjBPDPD8b
         qX5ZWf2UbgdCX18c9KDQyn+qNkXNkALV04aQUQWhHmPNZYltJqhdajo+clB/zl5tbQLQ
         XAOEtgoYnyoc4Qdd2TOxt8t7tXdfAGx4lL0E7BWnmBXB47A8cCXJOqn2NpHzH4H6Z2yg
         rl1RsYhlgGcMXhTnjxzuagCs7hqLKtpiDgAVaMvKCzskyZbZoHLhJGjTqE1m7UhDt1yA
         yofA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=;
        fh=Tf4etLxQIb8c81ZbtewBClqNsPLZ2266cENLOEGk2TI=;
        b=ZaXoLpP069u3MWZhli+jcKFvH2iOxwNnCKPx1/sKEEJQ9mucVFguDq89nq3Egl+SFn
         +4DNHq2IbMvouzEjyXPYJnYCxPL+ZWwuyY8ZtjVLzIIjEMilv4ejPlK83WtDjJEI38cq
         /wyCm43eEgAPJUY1dqrZYLWvZ9h9crY5tyjMIzKlM7eFhcWsOl5HA2ytIha2hZkusyH/
         YwQKoU9ZfNhoX5yH9XzgzvvrZ6DttKbZMGo0t4VcSjC1Nzr7CrhVu/p84O7R2iVh41Vn
         TxVTBN3fP701Hz6BnUIhM6UUoPGIg9Oi7gWwdf6M6zi+1fQ2lVeez378jbxYjoLaJcm9
         pfng==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798558175; x=1799162975; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=;
        b=gZv4+Bb0cSCM0eZhGDU5kXvQSMEh3yNCg8ABuErzREA5E04FOLBvzYVL8OYUmI3IcY
         Lnbrpry3rtI+yWoyi9mHjykFkhiK7sdkm8omuuhcxGcbZmbm6nAsUCC35sv1OdCiICXa
         UFX2S1Sq11iL2nkO31FAR4j8l72EKJp8gfEIR1SngkmG2eE6GH0144dT0LGM/DKJrh8o
         XHwTU6yJvcfNyUuLJszTM4bSVIzIAObHI1TV6YjnJjyABh1ODPXMfIt6tPcya1FMZkf8
         YG78kOkGWvA11KBHIlw6CLwxdSGtbgBB8keZnLy7KedHyM2x1I4zyYE5cqjp8zCc3Wxa
         tDiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558175; x=1799162975;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=;
        b=LPta0v90Qp8VU38mpZ7RPbDmD3d6sglClFJD8UzFf5ZYImHHjhbHt1u4Akt1ooTD9s
         O9UWuE3G7zfPtxrLAezZMyEolKTbXJbvrh7vClFDKsHJF07HPqxpS55uCN8L2sNnOW3y
         CIgo0qVgGxsTys2TZ+h9zkPEz2RG43P6LiwHS1ESRFpj0Qiy9ViCnWLZi8ZkOK56BYEo
         CqgZsJJdPsuLcWz9muUvXBQvtjQPvvxclqQTCNGzNjOvUu1sUwk9y55g9sQkzGpOk94X
         KtBXb3s/b+0vKno9q4HPeFkpGJgmosma6mT++eT0LrqyTHGa1VGAjgArydPNs4ipeoGI
         xblA==
X-Forwarded-Encrypted: i=1; AL+hErGb6LR0BDYR/JpIc8jnDejfJLWeDQBWs9CjVjkesaWt+3kXVdljo9Olo/hNClli00SYrhg=@lists.linux.dev
X-Gm-Message-State: AB4q+uFsv3z0iPrLDDuNBRgTp5z63aZ98xtg8t89SbJmQKxdbs5aGFNa
	HwnqGZy2Y9BBP6E+tulCvuV3zGftlD65KOt3rJMjdPfgMzachZF4hlcSoIZOdDZlAvOZPyEOKoJ
	aipZlu//PtcbtpHdubsIZ+CLu6nUV9DAyGacam5VeJhvu1isnvA8ziXVTKAZuI506W5sT4Wu+Jd
	sfzrcCNB2V5hJJmgxZKT82Z2Q69vZWCQ==
X-Gm-Gg: AZFdTZeVBFR0u0B8/PFDccX7QEY8hL7lQjnctebfujRMcl5xe9r6cKLi3TrdR5Djeq3
	u8J2/mAR8VP3Js2hCqKVTiqoso/qFCU+aOtHVMPOy3WAIKD/Ghfe3J6Afb/qJDSyZ4ixNUABIOJ
	61OTDGZFj5SsypAHou2Mr9d23FV6JxWIRTtOInsJsTdzqOKfzaiCpaWW7vBx00PT40PfAY
X-Received: by 2002:a05:6a21:328e:b0:424:f464:c4c3 with SMTP id adf61e73a8af0-430df6cf309mr19722713637.30.1798558175179;
        Tue, 29 Dec 2026 07:29:35 -0800 (PST)
X-Received: by 2002:a05:6a21:328e:b0:424:f464:c4c3 with SMTP id
 adf61e73a8af0-430df6cf309mr19722670637.30.1798558174678; Tue, 29 Dec 2026
 07:29:34 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:29:23 +0100
X-Gm-Features: Aa3M54rDe0m87dVc94wfgWbEWjC7qqonyp9euip9gXRghSXD63xzU3n-oC6AU7A
Message-ID: <CAPx+jO_F2QmryCDdxO=yvgjgt8TdODFD+ABJBnmDT-57i0r=+Q@mail.gmail.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfX/q4MPRyvFofC
 +dan3h2y9SiGM51mICk1hEecvvFOO788i6Aj0KAkMO078VpJWIfrsyXb4xwj63UEjWnRuU4KD7R
 SCb+Iu3eOMhegzf+bUQGj/kSW6I9laM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfX0iWHtZXPO5zF
 SBc/ium9PjVhcWyCfugey6mqlBopIvN2NT/EPr/5hd2TKhXU0RzGEran+wmUgGrVPt/7Q56qnzk
 qM23HTsCQ7C0yGyMEq3lfyTX1iA0UzOqvS6lvJZfg4w+D/EvlNF10otZedqHmPjNKJjhXmPsQqX
 fDJoxINoqxgvnD+HXlUk+tvlFCZamADwpo7yk/natEoAAe6Vxis4enxFdfRQFTQld8+MwtD3IGb
 HCFn42/+KAqgt5ka8T2C/7/ieRfDqG2JnvWwwz0qxyT6vfSMqoXLsVGGXL1p1h7fK8cP23uR+eM
 6NWLwqgrpSxxccOAHPBHRpARbWTRtqSEBfcVVLB5AfTpJXLQ3061Yma9Z3ilszZWyuvYBALidti
 FBCGoO68EC42iocYzCJW3m+H5u9pILgGysSXwC3skPGPmUPlsdejV0ObKh/7TV8Xt3sXiSn5/fH
 NDta9TkAPU5JYzyPjTQ==
X-Proofpoint-GUID: Ma1Pvki7Ez2aI_bvdKtuCY9A6_z6WWI1
X-Authority-Analysis: v=2.4 cv=fYM4WEQF c=1 sm=1 tr=0 ts=6b33d1e0 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=OGjWj8McAAAA:8 a=20KFwNOVAAAA:8
 a=4TLvZH70k8p4G6NDsnAA:9 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
 a=UYjydHh6ynBBc6_pBLvz:22
X-Proofpoint-ORIG-GUID: Ma1Pvki7Ez2aI_bvdKtuCY9A6_z6WWI1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 impostorscore=0 malwarescore=0 phishscore=0
 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290061

On Mon, Dec 7, 2026 at 2:50=E2=80=AFAM Brian Masney <bmasney@redhat.com> wr=
ote:
>
> A single device node can be a provider for several kinds of resources at
> once (clocks, interconnects, power domains, ...), but the driver core
> only allows a single sync_state callback per device. At the 2026 Linux
> Plumbers Conference in Prague, the discussion settled on rather than
> having each framework install its own (mutually exclusive) callback,
> the clk, icc and genpd subsystems all install this one shared callback.
> Because they install the same function pointer, there is no collision,
> and every relevant framework gets a chance to run its sync_state
> handling once all consumers of dev have probed.
>
> Link: https://lpc.events/event/20/contributions/2504/
> Signed-off-by: Brian Masney <bmasney@redhat.com>
> ---
>  drivers/base/core.c    | 30 ++++++++++++++++++++++++++++++
>  include/linux/device.h |  2 ++
>  2 files changed, 32 insertions(+)
>
> diff --git a/drivers/base/core.c b/drivers/base/core.c
> index cbe05197d4a0..3d35becbc076 100644
> --- a/drivers/base/core.c
> +++ b/drivers/base/core.c
> @@ -11,12 +11,14 @@
>  #include <linux/acpi.h>
>  #include <linux/blkdev.h>
>  #include <linux/cleanup.h>
> +#include <linux/clk.h>
>  #include <linux/cpufreq.h>
>  #include <linux/device.h>
>  #include <linux/dma-map-ops.h> /* for dma_default_coherent */
>  #include <linux/err.h>
>  #include <linux/fwnode.h>
>  #include <linux/init.h>
> +#include <linux/interconnect-provider.h>
>  #include <linux/kdev_t.h>
>  #include <linux/kstrtox.h>
>  #include <linux/module.h>
> @@ -25,6 +27,7 @@
>  #include <linux/notifier.h>
>  #include <linux/of.h>
>  #include <linux/of_device.h>
> +#include <linux/pm_domain.h>
>  #include <linux/pm_runtime.h>
>  #include <linux/sched/mm.h>
>  #include <linux/sched/signal.h>
> @@ -3251,6 +3254,33 @@ void device_initialize(struct device *dev)
>  }
>  EXPORT_SYMBOL_GPL(device_initialize);
>
> +/**
> + * dev_shared_sync_state - shared sync_state callback for multi-resource=
 devices
> + * @dev: device whose consumers have all probed
> + *
> + * A single device node can be a provider for several kinds of resources=
 at
> + * once (clocks, interconnects, power domains, ...), but the driver core=
 only
> + * allows a single sync_state callback per device.  Rather than have eac=
h
> + * framework install its own (mutually exclusive) callback, the clk, icc=
 and
> + * genpd subsystems all install this one shared callback via
> + * dev_set_drv_sync_state().  Because they install the same function poi=
nter,
> + * there is no collision, and every relevant framework gets a chance to =
run its
> + * sync_state handling once all consumers of @dev have probed.
> + */
> +void dev_shared_sync_state(struct device *dev)
> +{
> +#if IS_ENABLED(CONFIG_COMMON_CLK)
> +       clk_sync_state(dev);
> +#endif
> +#if IS_ENABLED(CONFIG_INTERCONNECT)
> +       icc_sync_state(dev);
> +#endif
> +#if IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)

This should not be needed. We have stubs and
CONFIG_PM_GENERIC_DOMAINS* are not tristate.

> +       genpd_sync_state(dev);
> +#endif
> +}
> +EXPORT_SYMBOL_GPL(dev_shared_sync_state);
> +
>  struct kobject *virtual_device_parent(void)
>  {
>         static struct kobject *virtual_dir =3D NULL;
> diff --git a/include/linux/device.h b/include/linux/device.h
> index 429e39f647cf..6303c99763ba 100644
> --- a/include/linux/device.h
> +++ b/include/linux/device.h
> @@ -1145,6 +1145,8 @@ static inline int dev_set_drv_sync_state(struct dev=
ice *dev,
>         return 0;
>  }
>
> +void dev_shared_sync_state(struct device *dev);
> +
>  static inline void dev_set_removable(struct device *dev,
>                                      enum device_removable removable)
>  {
>
> --
> 2.56.1
>

Kind regards
Uffe
