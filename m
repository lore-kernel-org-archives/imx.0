Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548828;
	b=NL7rUcJRxHL7MLB9mf0WZBtsh/dIRDa7AgLybNnvp6jdn/4da2PVvJVSmNgHK+0wZRpT
	 5y491WEv5WevLE+dhQ7WeLW3qo8vh576aT7GsIcG2oqWiWLWtmqWVSrQAQq/rUBKq6yeS
	 3bV9LY97STYKrxIP7pHc/0e+awbjb7NU2gpOFxQZ35/SiknDRsisVPGIhjrC6YtcJkLIf
	 Iw5PxO8egWuse2HmrlDq9IVzVYXmp+kEuwgX5esuViGPij/o8YtZk02xozqsa1b6Aeakx
	 YPsaTOzM35vK/kax82fJho6/vdPYaxdihN4tUVhfMlt9fvMFb8d8p9K1PPNFLA+Xuvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
	b=bHdqtVux1JTlvikoq1UzY+tHKM8yc/gnRrO3lWMUY6b0SuEg9Fimc19r73Bg5Orjruww
	 rrVx4ywGFUFCbcLb8gSDEXUyfaYXZnQ3LvVehLAD4TB79wFTF2N57LcQUXlGvPufsHrqD
	 9QS7ggV4xIJvQAgmJ6fe9GnztW5j+eONVdd/pHQzXiWq3cSUNACXUNR67gaouUIuxG6D1
	 FGX0dX3xKUPOM8l+QgWNd962SWYRh2k/6L9ZdEt4uzJv1pX1VoaU/aJy4O+0rey9lC+3J
	 P8Tt5C/jCeoa/laprCBg4B2H8us9o563xSfRiZkfADD7Fo+ZPSC6DQ4fH+/8YwBeI8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="BL9/lGml";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UqOHXsYm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C779F606A698
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 12:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C779F606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BL9/lGml;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UqOHXsYm
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkUA12066336
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 12:53:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=; b=BL9/lGml4/oWgZ+v
	BCqsjtawE3Fdc5sA7brgstwyg0E1muz3PqpkMBr1VwB5OW8c0J2BeU6DzAPjvdKf
	LLRc8dku+eObq09TmneXFTb6m9FD6ve9g/HtOLBq3V5s8ioiPYwozOcYD/R5GyB2
	GsVz1qrgnLs0k8xbF814jT+NOf2KT49GBUr50r9W3VPiDaGEDxZDHgmIq5PMXO2e
	YqDJrLhjYmRVIWV7viHQTuW2lP59wTrTI7D4mtjV2NeLH3jBhmX8TPmHO9ZzoLof
	QS3tShhwLMryIQ99aZd4IKdgsOiHncmMzaEZzj3IJj0rp8OOvWu5nEZ3MPlyT0mv
	xNBDDw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuyd2ycd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 12:53:46 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bc1569e8fbso3745186a91.2
        for <imx@lists.linux.dev>; Tue, 29 Dec 2026 04:53:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798548826; cv=none;
        d=google.com; s=arc-20260327;
        b=njilDD38CZsp+5h+dVttq4Jo3roSUBoIweqB1X//N876kfi/kIYRKi862cal1Eg3Cn
         3PbLC0qr7VaBtPSRDieruuiDp8zLJqGLaAHX9IgDcQCjYX0MyV8IYLC3I3HCh7AZfZjR
         2u/ZpBGhhse/Cc8BNgKRsRdsJiyLu09hIdbwZ3Ewr/1SrF8Pl5fXi1SzSPAZUM0T/a9+
         z4I/nbQOClIMs+lovtfkd7DvUTxC9jkIjQdOli/Ij2mbnztJaAhQ1yr3GqlfrWQq7pib
         KRu1bjR1is3scjaQNiRQwTPUyyHpBOEgEZIGQbk370DHqbtWTnHKHo5Mb2VN0jZi2BAA
         qZAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
        fh=MA3PJdrtKKPD5Fw+zPBsPkpsmb9OeGUloIDQCjUZSwY=;
        b=GGuIZn3k0SUKVNL4VO3c7wwYlwUJq05gVy6DQbigHMKGzoJ4tpCQ7bhHlJxoHHZzHB
         huPknAn3AGveZHzCSJofMKJ/eyc9Fe+E/xygNF2sU5csPqhcRz5sAqZpP3drMPojSFBi
         btd4ir6KSDcqPGHUeAlBdq1xIFwmPMLvqlkhE1EIMP4ZqnKOIJhmkwjvNpI6aUPQmHGT
         lnx2kqN++MZqXvHww6noXuiWMq16lpuOGoKRGLLmeLcsSdoOyANo7s5WvaBX16iz3M2r
         C+c/eEr9RmgfePzuzd+QkfZOpTwC5x8Kl+gJUbKOEhIhVy6peGQkiF56e++br8mY/J3a
         e0zw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548826; x=1799153626; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
        b=UqOHXsYmDEGnkYBcctiMFUIYzCp4lfpobrNfs9Mi61vKRGRwSFJZ2GVLkSG4WzjpJb
         NvHX/2zcdHCG4vLdLN8CsfeauvmMT088XE15R04MlHk6+2QPk5QCLgyHJdC4y/FKx5B2
         nA0AEGc8tXr/v/R7cF98muLqZEU5KjRbmSyPK8m2UTvlMWJs5ZkpfPhoSRy57jNNoOwS
         GuIe6dkFtYiItWM249JEcW+J9/8PuoxdLPoDZwx8WdHC1ryYvSZ0bgwqZzm4UgX/mrJS
         c6KGo+zQFQv2b/Hx6yUYqivNr5lYowDa8ky5CUM8gFomcqQYMUVBolPz6frDNpK1Qns9
         Bpfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548826; x=1799153626;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
        b=e7+vigVzdg4qEVcVLn1Hf5JriEZXc0hfpRrJ8hR9v4zpuhhLjZzE5Xnr+UwM73/edI
         c6RXtQzFQYKtUNY1gxZhhY2PCN8V8CQpS2zMw9hUTeiilrcN2C5BMCHO6jvUuJjBvkiZ
         Li6YDk2DAm54KxJI2RAJ0PYhA2DWojLre1s3C4dnEvSXgvRT59Vdf/fokujyi3ki3t7m
         GQnRz4lbYGGgokaEeFkav/gfBkZoJhmACnBcVw3sakX2z/LChXf9nLtAbrfFW4yCvsOi
         FmMGE2qLJFxa92tUQqOKH4Oe7ms5uRI8XspXblnp+AghJOIO9cQfDyeGuktsB7R4ss3C
         vhZw==
X-Forwarded-Encrypted: i=1; AL+hErHD8Zn0VhLYdmpyki7t4/o/W4xEi4sefB293jcqnE7jwVeVwfzrHt+eUKIwlmqzZHor9Io=@lists.linux.dev
X-Gm-Message-State: AB4q+uEhFYCwV51qti2bkag2MHeZ4/4C6OPy0CNk39CkHzekLEU9W/tz
	irrmTjLJCxP0tPeXmE+qsxTrNcLaxopnLg5dQUQc843zcEoWR+HLkSWgFZhRf9OarabykOe2/Vs
	/CQWPL27yuYPMn/9hiUMVpjZqaQN4XjiIml5AhyJflHZJNazgEN+UrJkIAgWEOfgsKhycNSN9pu
	swskJnb/IJNqTCdJFpoR58E9VYlvSMqg==
X-Gm-Gg: AZFdTZfMs38+N64XMjvuAF8xn/Xqh9vOgXu4JfVVfq0SlMf2B7mir05p1jPLqzrxzrh
	p9DrrNPi6msTuVmanVa3vJewPA0hHpqQZ/9yXhH3iD1GRPGg5hdE/R6q0ymo8/iowznZXu3tKlm
	Pt/0QJLDoEeYVsjbMWCDQ/3DcvVdT4oEKSsA7N6FLTw/pyNom465t4RnvQoTSUKAp3IU2o
X-Received: by 2002:a17:90b:1a8b:b0:3b9:ba01:b91d with SMTP id 98e67ed59e1d1-3bbbaed1824mr14867482a91.1.1798548826189;
        Tue, 29 Dec 2026 04:53:46 -0800 (PST)
X-Received: by 2002:a17:90b:1a8b:b0:3b9:ba01:b91d with SMTP id
 98e67ed59e1d1-3bbbaed1824mr14867437a91.1.1798548825657; Tue, 29 Dec 2026
 04:53:45 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-2-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-2-5990a685ecc6@redhat.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 13:53:34 +0100
X-Gm-Features: Aa3M54q958zRL9DSI1W4-KgUD6lECfLxSati-5axsD65XxwXzNUXDGwOI4A7yyo
Message-ID: <CAPx+jO_-TgrvuSm3E743ZiG+k5s-GyvMgtLOXJZ3bem2LtS9ig@mail.gmail.com>
Subject: Re: [PATCH v4 2/9] pmdomain: core: export genpd_sync_state()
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
X-Proofpoint-ORIG-GUID: 2v7qfK1lLUoNl6hFPsj4P0u6XavvYEXm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MSBTYWx0ZWRfXygPXVuO4M5zV
 DSGFhSzph4qKSkEBk4aPGYtSh2wgbazDB6A0/021QhTCj/riKiiwNjZwKupY/nSet3SsUojTzUu
 x05MuRuL30UoDkx21AfRyz5OzuPri2k=
X-Proofpoint-GUID: 2v7qfK1lLUoNl6hFPsj4P0u6XavvYEXm
X-Authority-Analysis: v=2.4 cv=Ue7E26SN c=1 sm=1 tr=0 ts=6b33ad5a cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=20KFwNOVAAAA:8 a=LhkHyE_8kmBUCWTFjpAA:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MSBTYWx0ZWRfX8nw8T2OqO5+B
 fQZ4ugROlN2rLOUkq1pLn7ZPUf3UHfO9tUWl2YZ2axATlXS1CVSyGg8/k1UaRIUVRNyG/rqU68g
 e7oI46VrwkiHX28hJsvDoqfKFZYQaC2wvdKM3oqBFWmsvNNLuKMbH2iRDbv76aLXPgqsydyNfZy
 ShsmlEfsiobcUcCIBfbDBRbRtVLVNPqZci/lBZz4cLzssQxU1V0NJa9Kp9JaQtW0bb+Uv4yRK3S
 VgFT0ZxrYMmzsUj63FZHFbimUEXnVlRKgO0t02OVmShQTl0NVxei45iDMNgDGhj+vC0WTeIuaU7
 q+U0zS8OGXkZAYEL7sWRpClGyFPP8tN3pLYEyQEAHcsoIXJLWZHZypO1X7X7N/2YKVUGfwwnh6o
 1OIA8fJ+lWnZiOOzX7J5ghlayOAaNbPa5qBpF02QYEIBFXdMgkkWK9h0lw0tUpGgUUeiEnBLc0p
 oGMbssbZVJ7bQhFf6Sw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290051

On Mon, Dec 7, 2026 at 2:50=E2=80=AFAM Brian Masney <bmasney@redhat.com> wr=
ote:
>
> A single device node can be a provider for several kinds of resources
> (clocks, power domains, interconnects, ...) at once, but the driver
> core only allows a single sync_state callback per device. In preparation
> for allowing a shared sync_state callback to be installed, export
> genpd_sync_state().
>
> Signed-off-by: Brian Masney <bmasney@redhat.com>
> ---
>  drivers/pmdomain/core.c   | 3 ++-
>  include/linux/pm_domain.h | 3 +++
>  2 files changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
> index 964e44c2f78f..fb40827895df 100644
> --- a/drivers/pmdomain/core.c
> +++ b/drivers/pmdomain/core.c
> @@ -2780,10 +2780,11 @@ static bool genpd_present(const struct generic_pm=
_domain *genpd)
>         return ret;
>  }
>
> -static void genpd_sync_state(struct device *dev)
> +void genpd_sync_state(struct device *dev)
>  {
>         return of_genpd_sync_state(dev->of_node);
>  }
> +EXPORT_SYMBOL_GPL(genpd_sync_state);

For now, I suggest we keep using of_genpd_sync_state() as it's already
exported and does the job. We can discuss if we want to change that
later on.

[...]

Kind regards
Uffe
