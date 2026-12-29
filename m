Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798558656;
	b=SClNzmfvtM+KU3OCkymp8rcfWus3s8mx4MD1Y3sgFqWYO7AIl/R6dS59fn1XZIfHxz5B
	 2Irdl15/VF8k1/If6EVEOix/tqjXXZwhzcdc/II+H5+PUfxNeNXvFBbVOg8CthVpHpk+r
	 pJR6g0C9A5uRcB1jXxJackjNzqKreA1N9Ci83Xugu4PZ7kCDW5WBsD7gpuKZDjaXCSjRa
	 H7WVzSPHox+ezRg1puDRCoFAVOayYCyJxLXa6J7gMev3MwLi+NlwFbe+M8e+cTgC7/hOC
	 gWG+p9KQvwhakrbbwmY9ZzbuTTvImpFLm3ZAdIQpryeaOXLrkUht0D55UNEPm68BGVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558656;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
	b=0hxnTZGZVMUP7Ux6L463WJjvNY0FxPqh02d2qG48XdmnrtkEFh4IqZRZcLOLgcE5tEcE
	 MxUI4ZrZ7+Y/rEtGV7QM8Cydw8R11URSUG97cVSCLvpiYXVoBdyl3EigiSCRXj8cTk+3l
	 tn1V8MbiAm5g+R9j6SSr0IbPPU8tXOPVMEt4KNiuqR0HDgj358Jk/2g0IRSsKhS6/Smbp
	 YQnbCwBtn6GqJBfFDOnmTm4w8HOcC3milEwMpL8L7y4VK9Gt2I9TQ5wZ3ZH4zUVdltP+p
	 mq5i7J/v99MEM9fXsAOpv+PvrfwBHwEcDWP7z/yo3aSQIS90K+F5iHWXv8+wg5IjA7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="krQ+l/o2";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ikw2Cmci;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EBBE606A685
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 15:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EBBE606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=krQ+l/o2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ikw2Cmci
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTFV3C42047331
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 15:37:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=; b=krQ+l/o232M5hwHF
	73PQmUeRnIBZzK5vG//vuZb9WQnJbfZFCEwJEDmLEZA892dXCFd+vtwP/byTenij
	6QtCM01WdLZNYs0uUFGJcHrJmIy6QkKhfmD0j5hobnHVpoggrd36QN6R7TFm/gol
	YOKySHr7puihUNtyXVgfy4f/FgvbyvEctQtk4LpzZkzKnU+n/rz34H73g/6DX44V
	EvZd2pBdlns7kZ3lyUrcevrNLHs/+57Ip+1qNXxF1uijXnt1KJtAmpis7aHICaY9
	tgoCOVkmtcX7qRNJF//u/5xdLvmkg8/KdszTKbDqi5yHp/M8KWBPlCaIW3o2xsbC
	9Dstxw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwstu8fm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 15:37:33 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f72c98ec39so62785975ad.1
        for <imx@lists.linux.dev>; Tue, 29 Dec 2026 07:37:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798558653; cv=none;
        d=google.com; s=arc-20260327;
        b=GlYh2evVjnxSd6Zy0CiPNB+hxlUbrCd3iBDieyCozvf6tJEvjXuAIFTyzfOGi0UZHq
         p/alao7HI1YMnCKHjNyMjaguX8180AwCXV7GCgCGkQfvQKaMdB0+WKoCwmTE0g65HA9K
         f9/YzqQBUQwd8iB1H9/gwtkkHS6TIsAgSIHuRsL0QL1q/F75mBXcb0VbvFfQZnHd+q/H
         /tiLfpkGCaeahBnXNC/OuLKs2L5AUKig7RzDRaMC3B4aWA6o6vx2aUpGyT/yZ4m0lhEU
         NZqV7KzA0R/4gGeVWQKqr5QStTVdAMjEH4f21iqt8s/CllnilM7rtPl/YM8IIpoBspdo
         VMmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
        fh=Fkzm5hproZ8mqZ1VHt1Rm2KtyUOmLiIR+MZqhGOb+t4=;
        b=Akdus/BfWb3no1hlGa3FkCE7axu9dWBU/7X1ch6dCH83PCj5ByiPRFg2xtreD/wI3b
         IH2BYkz469U3Mu5vrEXUEwmrnkODfbnS9eo5w+M02f5cmUuzo2yZ8vBysOmWSagxAZsV
         cLBiY0Fiu6t/jtlx4WDh4fXUPFP3P3uQjMF4kb7n8jUWmAuPf4gTvFlPuv8c+wruh248
         wQhDue1RINWSe2c6c+/RaCljI5bHJbJSCGe32zxaBnPFA8hyuy0Gryavcr620eKfeoDP
         xZp6R5eukRKXKQrhazqrNOggvzHe7CvxfvTa2IFxeUa8hwuVQ7aCagMREVfWr8ChIEHl
         qdtQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798558653; x=1799163453; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
        b=Ikw2Cmci43hkzsbef3qvK05iUt62zSGFvpbJhhMPQQcMM3JMv4Qt3+Zb3RFGxONkGE
         ek2zM7DG29o11CYKPjlrLDfsd4Sf1nOX26+l7OUNjNPqUO1PXBn86CETFmdExubVM0Zs
         E7OlFJfnAZ5qbCTqNcwB0lSlG9g6hgoiL78XeLyENxUDQJMcQvC721xIbcFAu62VnaBo
         SE1z1fGA0ay8mxImMxpITn+xX66JVwZmONd8Km2MbAzqr1KS2eTCupXUASY5zcwuyMal
         S5xYU50DPxUknmmm0wtc9FLVu2qHqleBqVPgSoYq4pOYIxEfmhUlWZsPJd9YZfgiUjBA
         Iwfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558653; x=1799163453;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
        b=yeDUJOmmpUjJBGH93t5D4hmd4ZxmR/xBtKnVmoEvXPYiiTKoturKv0AO8oGK9o6fLt
         T0qokheREDuq8fnlPm8VDbIYT5Q+ab+0sTI9w7Kf7Imo5RzfwwSNitB+a1yv1FwuL1sm
         5oX+uny/AnnVbZfHxUAsRQ7Ys9MQaYeDW6tce3NRcZUBnHFKKBD0qg/jK3cPGkZ1N4/d
         cPHHR+OGnm2IjLdCo5ikVw7qCkmNZezKlwMQ2MCYAYUcFQIoVUOBtRC26FEpqtyN2T34
         QJDQSTnevwMLfhlzwBWjFjJ7GkFs7MzW2XkZ78hmLQJlHMb8yrmuPLaZ8D4BupNJjA7S
         KVCg==
X-Forwarded-Encrypted: i=1; AL+hErHs4MLRhlviFN6vQ5mHn4cuD+fsAKWaIYsKnpFXmskqSg3//A5VtKyVZw8gY2+tJoFZcnc=@lists.linux.dev
X-Gm-Message-State: AB4q+uGNzISkEvJ3rrPPrWMLafh6c0jxGcpyzkDqMdmkE3XEw4Kbr5eC
	DRXXS1yMZB4jsqr4L/BqYB5g9LT0UQx9Z0frs7vrMoNqSceU1fQP/3tTk+5Dn7DPEtLEd2wb00x
	znIw5kRkFZ1FyIIrFxJ8TM9wZXczrwuqmoGoSGygKCUAk1MNuEVaJXAw2gcu5YFUFPcom7zuA4y
	5P8FPSzmL7ibf6HLcvPmkvQDH0FIAtEg==
X-Gm-Gg: AZFdTZfy6FXZxE3oDBSczanz2Y1b5YsGBv0FuTqKTC6bnVpmtV6Lx4HwUKC5K7/zJ7s
	tyd0cQGg6iTv8Fe/LQhYHeaNqizy89hMxxdo9xS8nLQTf6QWKeQGxoENF9vPRin7Vvg65WYhr9X
	wKWe39YMH7gYOZysIOzkYlnHpKje9vU5acvBCbkr1kx8TrjVA2QO6Okl+OBWHX9aViDZNa
X-Received: by 2002:a17:903:178e:b0:2f8:c96:1800 with SMTP id d9443c01a7336-2f80c961b7emr63969475ad.38.1798558652984;
        Tue, 29 Dec 2026 07:37:32 -0800 (PST)
X-Received: by 2002:a17:903:178e:b0:2f8:c96:1800 with SMTP id
 d9443c01a7336-2f80c961b7emr63969115ad.38.1798558652507; Tue, 29 Dec 2026
 07:37:32 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-7-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-7-5990a685ecc6@redhat.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:37:20 +0100
X-Gm-Features: Aa3M54rUKg1KDZym8WouohKDGoU6Gbw2JJmiyQZ_-kwrG2DC5SCRDC2f0xtd4dw
Message-ID: <CAPx+jO-pULVyQ4ZBEq8pNJ0Qu6eNWma44Q8Js8a5icoi6cyUtg@mail.gmail.com>
Subject: Re: [PATCH v4 7/9] pmdomain: core: use dev_shared_sync_state instead
 of genpd_sync_state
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfXz63ZYpJBWoq0
 g3ncGOZV/EDmneMtC+B8vC4lyZT7s7oOwk8b1gvr9GohgsAw+kQDfvINVvyRLz5A75qz833woao
 jiru91iLbN+L+NlKckGc0gAPbrAO9X8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX1PuhWCL/cjJ3
 00rJBfzvNqitUl1cS7jcA29EDyAhjCSwqotmYpAtH5E82wpd7IWsrYEESB0EHztiti7SFVqZsDa
 gYMB6+asoSOETQdGv0ev8JcxjW/QN6uxUikyVZLdmliqREJbuhkvdtoGAaBC7hOEYHwD1rBfR69
 ROYxvhhpYVQN0OEynJVEHFKpZBLei9mBflNTmYjrStnaBpMnJVEw2vfUiADgcaMsXYGsULU/A19
 MEPcj4OQ21dM0MOLg89SAWKbQQiIj4L8RyHxle+bKzdXFX42N3rchplGG9rJ5UpPPTDGWimeePl
 reRVQMxKRbjXD7PVFHjf4b5G+s+m9oM6s5/t3/I6gvTy+6uvEe6Vdt5em0wUiZZGUBhIg9D87Qn
 e+/T3Pb1ut+2jqMRST1pzH09NjUeXITpooLK1Eq6mwZ23jjhdWxajGYlHb1ICsJyPbI1SCANi6C
 2jqaq/9bUAsDL0PRIrA==
X-Proofpoint-ORIG-GUID: 8VQc8MDVy7M-RgFuPGJvBHUvTWGrHepm
X-Proofpoint-GUID: 8VQc8MDVy7M-RgFuPGJvBHUvTWGrHepm
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b33d3bd cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=20KFwNOVAAAA:8 a=MEap7TFmD-h8dawPTwQA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290062

On Mon, Dec 7, 2026 at 2:51=E2=80=AFAM Brian Masney <bmasney@redhat.com> wr=
ote:
>
> Set in the core pmdomain framework a sync_state callback of
> dev_shared_sync_state() instead of genpd_sync_state() for all pmdomain
> drivers once all consumers of that device have probed.
>
> dev_shared_sync_state() is used instead of genpd_sync_state() since a
> single device node can be a provider for several kinds of resources at
> once (clocks, interconnects, power domains, ...), but the driver core onl=
y
> allows a single sync_state callback per device. Rather than have each
> framework install its own (mutually exclusive) callback, the clk, icc and
> genpd subsystems all use this one shared callback.
>
> Signed-off-by: Brian Masney <bmasney@redhat.com>

FYI, this looks good to me!

Kind regards
Uffe

> ---
>  drivers/pmdomain/core.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
> index fb40827895df..737ee89f849b 100644
> --- a/drivers/pmdomain/core.c
> +++ b/drivers/pmdomain/core.c
> @@ -2816,7 +2816,7 @@ int of_genpd_add_provider_simple(struct device_node=
 *np,
>                 genpd->sync_state =3D GENPD_SYNC_STATE_SIMPLE;
>                 device_set_node(&genpd->dev, fwnode);
>         } else {
> -               dev_set_drv_sync_state(dev, genpd_sync_state);
> +               dev_set_drv_sync_state(dev, dev_shared_sync_state);
>         }
>
>         put_device(dev);
> @@ -2890,7 +2890,7 @@ int of_genpd_add_provider_onecell(struct device_nod=
e *np,
>         if (!dev)
>                 sync_state =3D true;
>         else
> -               dev_set_drv_sync_state(dev, genpd_sync_state);
> +               dev_set_drv_sync_state(dev, dev_shared_sync_state);
>
>         put_device(dev);
>
>
> --
> 2.56.1
>
