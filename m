Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797553194;
	b=q36OZg04H6GjITJ+pH1fdq06tmTC2QeyGQL8v/hql1vgIQghC3jczZwBmhIQD2T2Z4mG
	 z5v7RLnUDYl2kVZjfpsH1xkCZEyCkZ6TSNPBG0M07J6D/hMAPtEiZzrNmQk3faBaNXMz3
	 A1tbl8odXCAyV7aaLdasZFYvof4N2gqCuoI2BnZvPtmdKaz+54458hz5Pq6WqLqueXjIf
	 rEkYv/4kNtuLOuVsx2U66FwpEUkuLYXRJyzzAagk54m4kpHxpXFBc0Co5e7z+QTpmF9dv
	 q9W9kXz7cATId9AfDGKV+7T8dg0z6rKrQGX/jwBXTP2sHK8H5i+wzDIUNSBUyNfi+cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QFbzCniscavJoUlpcMLEfQh1a9JCIMZDDuDpwQy/xBM=;
	b=dsWWOX2ys8JLcew9hLllGFjTVajmpJP+Fd2FU6W0fBnGFdn6eqM9MU7uPWIUMPr1pWsb
	 DgrXwYBJzRU/iMPROOQ7QIS5GSauv2seMXapP8lc4yNywKGmbwudPyEqXLrf9ROHA0JA5
	 qIOb0qrKykDUaqIv4FJ8c45baPkrZxhi1JxpKF0Cl2bsXedRlfKuzZ/G0m/CUmH2S2pRG
	 WyANy9nKpcdpyc4FtQjc0f5CvmqZa/iCyctLRkRIzWAaR/tdAq0GHLnRiI02WaqaRMrUd
	 ZsARJgEYPz1G33UXcix+Z/D+kGfejho2g8QdoPvRhhwo+PAF2OSJEVKhjaQeyR+zScQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hiBTzO8Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C17606A329
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 00:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70C17606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hiBTzO8Z
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3a79f3793so1150780e87.3
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 16:19:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797553193; cv=none;
        d=google.com; s=arc-20260327;
        b=Tubn/x9IdMQPlprgjuLlf6vd3xiVM4PAn8GlZJI+uDhQzETvWzfs7IS+N6SfManAHp
         9fTr1b0i7PZ7QNthGYU14bLKLNkGS7SUswRAqRJaBJ1ezVDYBPURjAu3zCIOQJgPID//
         maTmBXIuH3/EJO8LXTs55yBcPUHI14EE9p5ATRqeurdjj3BMknV3ypBnZeAXPVyadKdh
         bHSwneGuHYfr02Xxw7y3zj3YMJc2nBqs8bsWkWymqpKaoWt5E2+0yo0QPZR5WZyNT02L
         0LuCUtBS4tJY1agn0rgdENpaJq/d99jCHEtq9k/0Pge6IkM0nTephsR7RUj0rra1s2rS
         zlLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QFbzCniscavJoUlpcMLEfQh1a9JCIMZDDuDpwQy/xBM=;
        fh=Zx+rWTpnDHQSDaUfUyx1Mkg9RHWvh+5RQ/7k4NU3rds=;
        b=jeqmuGDp0+bc9VilwHoPJ1pcNy/3GyC10o9zaHPj+7/MTQxgNdXkeBQsnQKvJYEBwm
         flg5y40xYwASA0faKEyFAMWBDYM96Ugw/2tJ1m/KByI58mU56+fmQhoZtIzyCznM8pOz
         NOayUT+T4iYIDz8tytYh9rdeUel/G38e8f3DY+0cK1LTTX4+qXtT3/MSjYGssxxd0865
         tkLFbpfaANMbWY1vybpbeRQENN4TtGoDl88NdMps01XoQD8nhU+IQmuIZxcJNcKsnk1o
         YeeuKyQSrU0VnLeb61ZBRRc5/QRTzRzx7RIQvF7x8sx4W+fAfAnZHkmZYUx8aDjU1l3q
         Yj0A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797553193; x=1798157993; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QFbzCniscavJoUlpcMLEfQh1a9JCIMZDDuDpwQy/xBM=;
        b=hiBTzO8Z6N34kRXkgYQcLyMMvCYrFVIehE10nDG34nWI2iRPZyZ8FiBxLVYvIeJ9wH
         JPinF2tY1pYlq4ko7Affu3X8ztBR2Rqxvi9RmxHGCDnvzwM9/j6GmO45j5QqrPinj90C
         yOzISR8p/cVA2iGMbNSuelp7AC1NFnQvF0CKtgkrx38nYcDSC6Tq/aSz+J/uou7wBaJW
         stw2tzcXP4Fbj3lbbFgmFfouxbMCNSW3LozvHRxtX185UotJmT9XZK+j7eIsX5brJ5bg
         uhjxtPRS2YuWSD/1ZmGJYg+Ff7ZsBCzAs3VJEsQvSOVeXfD7c9FjHyHH+iyI0BTex+ZC
         yvHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797553193; x=1798157993;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QFbzCniscavJoUlpcMLEfQh1a9JCIMZDDuDpwQy/xBM=;
        b=mWvdPyISKhRvBCaF3c0bmjyZhyhjlLjcul2atPMEltsI1Z5rK96V3tZng6vnpGxwsd
         CBs9aLDfTMvq7rmQ4NSLvwsaFq5lLof/ZOIsUseBoeCBHBBdIu/QOha9qLTUZZTsButs
         thk0X+xs5bjrH2SUORapfRhiB+BSOQrxHkz+n3o99CB6fNY76VCCGbqcdQcnOOGPlMBF
         OJGZUM+LyNM1ixjgqIXYW9OrpBnoD5NVQMd93T/gpD+mOIV68qKCdx+yCs5O4IZnPSUV
         8gHtFTq4Y/hpvyVwAbOqFMtr0ky2PgX9WKnWicNvqvGsYw6HzH7TpSLaEOE00URJnBnr
         rxWQ==
X-Forwarded-Encrypted: i=1; AL+hErHgUaXMMEtDrY++/hazeJcI5OHV2x8iHGU9xhqAdscRwjYNCzBQGudrpPWSfC60Ur9nToE=@lists.linux.dev
X-Gm-Message-State: AB4q+uGYFKId69PqWebhSfbciuV7/hQm6px+SJB39yIJx8DNo7Rz6tWH
	51fKEPrsJxMLkHdhCQ+sxnfmqFvrxg0ZmYTH44S0toIcO/j82OaXXGFa6q21l3VJrxAfQ5mfWp2
	l3Xl1Ds6p97vUlbIWsmvciT/xB6oaD0A=
X-Gm-Gg: AZFdTZceovsTlYAoMdV0I59YRngrwcZa9LBsQtpmyp7va0+f6r6XfvlrU5K8D9zvjQx
	7SWae2y+ulSQ4uILOjA2NOctqytPAympeCrxAjy1Z1lt4oPjFnoEFeDP/XljJmXo4AwsqUCEBkW
	Rs1sqqaa2Psc1bM3IHAVma/gs1+4x5/+aFUe0hQYnHvQY8NIirUWsnvNemid/XaFrx6tUjd3Y4L
	Ee6xHI2OEfXPlw0PiqaWcWw9oX845/oqNztHsVeNoSWr+UthtWcTnpor3IxfwvJhRQ+6XlP+Qdi
	seMVltnSZoUb/qUCp2bQJAFnPur1rXTxyh/KVwizONE++DWVo86GNtiPxHiR6xXLuaCliXHIsIy
	o/ssu3RuBPeoMJ+IRT5VFSze60E+/CXoqArz5jYA39hOil9FbDU5flY+BMo+WBiA0n9yEfg4gLD
	wU1BvJvSfms8bTONSCsLl33JMJ8ZRAY+NVopHK8AX/icTurTQ=
X-Received: by 2002:a05:6512:252a:b0:5c0:13f:9b6 with SMTP id
 2adb3069b0e04-5c55af1e6dfmr951616e87.54.1797553192409; Thu, 17 Dec 2026
 16:19:52 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20260901193720.1066686-1-Frank.Li@oss.nxp.com>
 <20260902-wonderful-tangible-warthog-d927f3@quoll> <apmmRsFTqSIxvfi3@SMW015318>
In-Reply-To: <apmmRsFTqSIxvfi3@SMW015318>
From: Fabio Estevam <festevam@gmail.com>
Date: Thu, 17 Dec 2026 21:19:39 -0300
X-Gm-Features: Aa3M54rr0d2V78Fidp90di-6MQGhRmTyuoKyOY-xG_fwDZnS8xoSH8u3xeeuhkc
Message-ID: <CAOMZO5BZjMCGUyxxJ_jbV1Q+FR7MF7VepmxAixLCmszMcDH0-w@mail.gmail.com>
Subject: Re: [PATCH 1/1] dt-bindings: clock: imx5: add assigned-clock* properties
To: Frank Li <Frank.li@oss.nxp.com>, Marek Vasut <marek.vasut@mailbox.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	"open list:NXP i.MX CLOCK DRIVERS" <linux-clk@vger.kernel.org>, 
	"open list:NXP i.MX CLOCK DRIVERS" <imx@lists.linux.dev>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, 
	"moderated list:ARM/FREESCALE IMX / MXC / LAYERSCAPE ARM ARCHIT..." <linux-arm-kernel@lists.infradead.org>, 
	open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Frank,

[Resurrecting this old thread, as the dtbs_check warning is still present]

On Thu, Sep 3, 2026 at 1:54=E2=80=AFPM Frank Li <Frank.li@oss.nxp.com> wrot=
e:

> > > Without explicit declarations this triggers a dtbs_check error:
> > >   arch/arm/boot/dts/nxp/imx/imx53-m53menlo.dtb: ccm@53fd4000 (fsl,imx=
53-ccm): 'assigned-clock-parents', 'assigned-clock-rates', 'assigned-clocks=
' do not match any of the regexes: '^pinctrl-[0-9]+$'
> > >
> > > Assisted-by: Claude:claude-sonnet-4.6
> > > Signed-off-by: Frank Li <Frank.Li@nxp.com>
> >
> > Then the DTS is wrong. If this device does not have a parent clock
> > input, then assigning clock parents is wrong because it is either
> > contradictory (you said no parents) or misplaced (clock consumer should
> > set it).
>
> Make sense, CLKO may just use for debug to measure one of internal clock.
>
> The boards is too old, not sure if it is really used for some periphal.

I'm adding Marek, who has access to this board and knows the hardware detai=
ls.
