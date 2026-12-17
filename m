Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797512834;
	b=4wltShGcIyxv+C9Ip488nQhzOuYccNMuP2tAh4EL1GfT7KqB8gEt+RN/QexhYKEDdptx
	 ++gYk9rbIUGWWG4sB5ou7g9sgUHsojolYDz2FzOrUREAOf+fkH8PaKg5phCeRVlmw+3aI
	 +1Sv+swjeM7oSRM0LgDfXy7mS2ilddw4odzGr6e7nFbCLiwMCFUCx6Rm8xFbRpxfPKS/I
	 ps1xZVJjPNpBCQ/TGothK0YcL4aKPFPyqUZf2BQGAhgfVbz2jQlEiTN/JrXn2CF17hlwP
	 tn53OSTFs8UDhfmo0t22LhKPmu7UzYfAqZkVDOjLSn5TgRlWYj/zRNuhmOf9tadLxPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IjriHrdgTKEj3wAPQ3AgS+xY+OfNH94OU/lF9At+TR0=;
	b=nnE7miicXIqk5R5Jao96f3+sHTXj2oHufZ0KQ/WngXfbMedQPbKp1liAmZebrU+YAmrd
	 t88ebGZmjKlEYJCOA7Zb/qmSsRRMZvC58ryuVamNiJZ2sr5hlErG4X4AnV4gBe1IbTO8e
	 lOa9cUdl8Jyncwv4rhD2DdYr7IgO8EBtPmO94vn/LJs6a8jTip4r4tGj5ON5y6+pIbKoQ
	 HFMVSP0lnK1zYyfAhAyNuR5KFO5R/T/uV8oA7ajOUdVa03LhaTsmTr4NwqjJ5sAacCcbp
	 bXVXn7lP0gpAZuPexfV8g/qE5DL+YuM4M15bEBeSE5bI7QZ/NWysiWNB4mVf4RE4BgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="m/HkFua9";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81961606A323
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 13:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81961606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m/HkFua9
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso600543e87.0
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 05:07:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797512833; cv=none;
        d=google.com; s=arc-20260327;
        b=CUl+4IM2QQd1K5bzUAvJv/X/p1/mLBhjnIo6qBY/5a6mHzLwU7uChj0LkjO+Inputz
         sCv4llhehBjCBtN1p4BeL+4XG7K8cjFlRLApIk+A+RjHPV2h7hzH/wnVmT9hjOThkvT6
         mBIpt6v5frLKvijgauMiAPx7Ds23Y1EVsJWCJxfdcgDFELplWbaEgD0gEM1zuVHPXjz3
         ZV56kme92s3o17JdXtr1ptUXYGB3wJA/nqgaxVJB8MxahkTntHa+tuOAlvT45PF8bD8o
         qzr3miM8MbAfd3/7Rt4gXkas531wxk8cA0jEHYYiomJ6cAsIeD+AWRI1islYWQU/hpuz
         tVog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IjriHrdgTKEj3wAPQ3AgS+xY+OfNH94OU/lF9At+TR0=;
        fh=eoXE9lBlajnRh4UWVjJ9vPEAyXryyEnFbs7+tFThFdc=;
        b=pCtfKJ6sCLwCJMlipVe30Wt29vjLcXUSz/04h5h34HMJNyrT5S77wonTxlDCAUSzZM
         itoOdELLkPnEDBXjgIZjSZAJUHzs70yskgDbDPdfDOtJE16avVCR0KeaGwmpyuVB9rVk
         8AItIQlXCmIX/qf+YcRtvmJs922lx8PkgPHL5BuCwg4fXkhKKufVTBd7GRYSqVfyYUh7
         um600FkkFLelvzjtUp1RPYhGTyDOzPXa0AK1cX0fuq7qWkMMLU+19BQrvlGDWZH17BQ7
         PJbLGBon91vTAiGAStx4jwAQTutr+S1aCPZ/IyFwzaikpIDv+gzXP32QugaZ8T0irR70
         28tw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797512833; x=1798117633; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IjriHrdgTKEj3wAPQ3AgS+xY+OfNH94OU/lF9At+TR0=;
        b=m/HkFua9YaoCYWBk0vtrOZNa8b2XC5T8d7v61qfLQolpvDHZ9ZolygtFFcI6GeI9M2
         xfcJ8k0sXR3/t60VI9Dxgz8/Wc9kUbDPMssWhNMau91xoSMGdjUGcyLWrNQB/P+3zh+Z
         j3MWwZX2USrWIJNXGtVrkVnMoPLkos7XhfC1NcRfdzevHJmfwP46Q7UswhuFoG4EKLtj
         ZevmVSAby6hKOV8pXsELVIksZ+q0Fi/16HO96x1QZN+wA7xoT5zY91tPumUZjXczTkt9
         je1ejA110nGWFsSPxXUhq/vStrxmYQxR1I/AzZt/NZGMDNfocoNhXJYiPrtQgM/fOSLk
         4xQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512833; x=1798117633;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IjriHrdgTKEj3wAPQ3AgS+xY+OfNH94OU/lF9At+TR0=;
        b=Rx8pjJO1FxZwQeaxBwj0115bEO88OZfWcjam60deTnLBVkt9WjAP9TTAGdbIeR8mbK
         ElOiM3UyETRPWvj1EKT+GcXjcqzx7o1kr/GN7650IHKKT8QxMslqaTFPByWXLo2P/0HF
         8s3qm3EhXU38NfUL65lhjNQ+1qsnRtzMxxhbMWMbZ+YyAV3wzQR+8x4obD6qEwTv9ZA2
         OsaX5VY6H+PIiDKjdRsO0EPcKGNedalAmFDpDcWLct0884Vf+JF6YRsAKYoBFKc7b7Y1
         4M3k0SMxxZV4Mum5UxnnJr/jZP2mGydy+Bl9Mpbga5E8B4BLpDsCwVrf1h7bo9EyCYka
         QTQw==
X-Forwarded-Encrypted: i=1; AL+hErHMELwJVjqHDPsAdDfKL1osaQveoNZFsG7eWwJ5LIeruUPKOpCimmieRyARrXk/BLbLqw0=@lists.linux.dev
X-Gm-Message-State: AB4q+uG1QB1ajLUz9YxZoEoKaP9V/dGZEeHLb1DPWFXRmTYUTx2UgYyV
	JmlTDchK+38k9aGJjngRpuLuhfYEf1eoTU5Dg/sNx87S0t4JIsRyVJSmZ4jojDGwrVG0IS/9Ank
	0m0GlHfheSh/7nR14LZqPkC9eBguGiEE=
X-Gm-Gg: AZFdTZcW2lgUWXvwKl0ZnVBGYszKg4f6tkBzP+X4sWa0ERIWPF+eueF2ZDUbMLBzBQ8
	ZAp9QJMNAIwPkBmXqJHhwIgWr0WlkcEdh4sc7W1KM/tXv3U62nBwtnWD5E8aHRDtBFGu7DXAYwy
	ttTxRVSuBU/wo/Trsdezpgb60kDxLPhQVOLFc/qEdA7bwANNFM1L/j+Ep8S1Y4NuvVU7beyFzt+
	thWSKPjeMa8nApf85C92vUxN1MillvvXeZtgfWx7DWM4Hw0NpKyVGWzqnMD9v/OBmXJas9qG3af
	gSSGw1pxYBTBO1YzdDHE84d2MuFJZWzKOKbopFwFWLq4D2uKEGiJ4o+ksCJyz8bIMadTSs7u42n
	O2LfEe4HhlmmsuKTmOZRgI+hNShh/V/2gH8zJ25v/zCI04dbne7KvrZ81/H7mxV1rAjjX4jYpT8
	xwrgwRHhknJ7V6LlgCy7iQtR1aeDVKwsHeXBjYIXm99AWgCIuPlBjYl7JUntOsLz0IIil4
X-Received: by 2002:a05:6512:224c:b0:5c3:80c9:2b91 with SMTP id
 2adb3069b0e04-5c55af1987fmr682443e87.54.1797512832446; Thu, 17 Dec 2026
 05:07:12 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1797508448.git.stefano.r@variscite.com> <90c7d94f8a1f4e476caf3ae1d571c66ce004bd08.1797508448.git.stefano.r@variscite.com>
In-Reply-To: <90c7d94f8a1f4e476caf3ae1d571c66ce004bd08.1797508448.git.stefano.r@variscite.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Thu, 17 Dec 2026 10:07:00 -0300
X-Gm-Features: Aa3M54q0fNvJqo_VZtCTKpAUe0m82tkMAcbwpy5_SF38fh1skeTYsRrhDWpdTx8
Message-ID: <CAOMZO5DiThvK=LOUUnS2ri1cC1Rr2nmq-6wvAQeV1N87Mx1oUA@mail.gmail.com>
Subject: Re: [PATCH v7 11/19] ARM: dts: imx6ul: Add LVDS support to VAR-6ULCustomBoard
To: Stefano Radaelli <stefano.radaelli21@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, pierluigi.p@variscite.com, 
	Stefano Radaelli <stefano.r@variscite.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Daniel Baluta <daniel.baluta@nxp.com>, Joseph Guo <qijian.guo@nxp.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, 
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, Benjamin Hahn <B.Hahn@phytec.de>, 
	Mehmet Fide <mehmet.fide@screeningeagle.com>, 
	Markus Niebel <Markus.Niebel@ew.tq-group.com>, Leonardo Costa <leonardo.costa@toradex.com>, 
	Antoine Gouby <antoine.gouby@toradex.com>, Hugo Villeneuve <hvilleneuve@dimonoff.com>, 
	Marek Vasut <marex@nabladev.com>, Qiu Guochang <guochang.qiu@cn.bosch.com>, 
	Shawn Guo <shawnguo@kernel.org>, Antonin Godard <antonin.godard@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 9:51=E2=80=AFAM Stefano Radaelli
<stefano.radaelli21@gmail.com> wrote:

> +       lvds_panel: lvds-panel {
> +               compatible =3D "sgd,gktw70sdae4se", "panel-lvds";
> +               data-mapping =3D "jeida-18";
> +               width-mm =3D <153>;
> +               height-mm =3D <86>;
> +
> +               panel-timing {
> +                       clock-frequency =3D <35000000>;
> +                       hactive =3D <800>;
> +                       vactive =3D <480>;
> +                       hback-porch =3D <40>;
> +                       hfront-porch =3D <40>;
> +                       vback-porch =3D <29>;
> +                       vfront-porch =3D <13>;
> +                       hsync-len =3D <48>;
> +                       vsync-len =3D <3>;
> +                       hsync-active =3D <0>;
> +                       vsync-active =3D <0>;
> +                       de-active =3D <1>;
> +                       pixelclk-active =3D <0>;

According to the schematics:
https://variscite.com/wp-content/uploads/2017/12/V2_VAR-MX6CustomBoard-Sche=
matics.pdf#page=3D4
There is an LVDS-to-parallel converter, SN75LVDS82, which should be
represented in the DTS via the ti,sn75lvds82 compatible.
