Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796675740;
	b=DjIesLDhL+M6qXSzq0aBxbIX9a1xNz07S4UoXsZwrCSXyDArneEqAkPbHDOxZ0j1VfY9
	 /tfBmnar1O17ItUr37b/STtI1iqHeGLAs/czB9dx5ERoNCgCaF1+ebCfGKXq5UnamfLr/
	 2x+9RFgXfJ4zg2JiEeLthlVZ+Bd94ZP7NQJ9OBeihhYsWEmxuvSK4pr5UKs+I2yKL0BVq
	 y7am8y1Yg23Z0oiBU98rFfT3vE0LdP4w28DxuGgkdovXyR35QiNEDH/kXbYuiNRbY+VlC
	 cD9YZicBr5nPsoBffcudPT5hHctgfIU1qGP4oJqQAbx/YPoxirAAbbhiIEez+4BKHoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oI2WwIEdLWeUWvp/KsLkQlBAd0CarR8ze7oFnaNUIRQ=;
	b=JmixG+MChI82Tr3jvZuKWiJkE5mGJRjK/q41snrUMZ9TFC5jaj9+lPP5KmWjKSUHt63/
	 JG26IQMzAbFDMRZla5vEhTPg1jzk+YmLMlivipdPEhQrKRKyolc8CK2q2geUSoC23+zWf
	 D7v6Irx8KzFjPSi7k1Zfqxig+TlKDKVOjNRkQ6u8parjR3/gLYla6AnO5R2e177lrcrvs
	 SfZlPDDUCcqUlc4qwhjMHzxwMQDTD9KZkmYTlZdH8q9eX2RZzS0ysJ8u6nzVah9j9yjcn
	 zC03Lz0S/qjjl5/DTXXFA8AGSVlFHUcJbsNHInRK3rRJBYjNW0kLI748DGnc4XsquBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gzw9dyv0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC17606A31D
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 20:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CC17606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gzw9dyv0
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3a0d969c4so863560e87.0
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 12:35:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796675739; cv=none;
        d=google.com; s=arc-20260327;
        b=P3JLF2T3InjbBoUfMj7QTrrc2TyFuXtmFxgM40oix9KUjGgrZ3P/zNHdf+k8XoLHTt
         QmJ0S65rLAx3cY1h/oxkIVtGGZEezopOx3cnCxcBdQQv8idbqXoroCCYMBehvTPRUFsh
         G++QVgToUXgEwDs4qJm6K4dYXF3eWVAmtjAI2++rIUkQIgN9K+B4EQ7lEPvufiW47v0E
         N3W21hOTieYSoJf19ZchKTpgz3GTDENTwD0vFjj7dW3JY6llPa7MMBRKaGKrQbonn8bb
         i3PTguQOL5sShF16jWSriA+nGe66nKYYtIs8lwpG79sBNehpUmR7qOoLze58Ot0yZkXP
         f31Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oI2WwIEdLWeUWvp/KsLkQlBAd0CarR8ze7oFnaNUIRQ=;
        fh=QTymWPEQW25qcqrAq3N0Aa2i6Ke06OH+mtkg6657uws=;
        b=KuBrqFQRTfJFepSuGl4mCaZRky3FSXmPownHREwxJneFpK4hlCm6CzXufsk8qHiMMB
         PKRpxLAw8TiP5bNz7Pyq6v6n0jwCWSUtO6OmH+YqTKrmGkfPPjgSNgADHh5BTXHw4P7G
         Jsx+PYol97bHKF666yOd2J4g+h3QZXtB3MmZ5If4SvI57HIaKf8cdqhtPEirSov2Wmkb
         iDXLLRDlrHYbvgtXRWQMsH8bpSCAMv9Qojn81JNZ/viSBLUYLFd9Bn5Z68ymOaNKV/g6
         B1wOmQEW6M1wjeZPYopcPnj3SJqvNSKw3v/QqokA3yOxbywPL1b+CaBLc3D63JPf22UF
         K9mg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796675739; x=1797280539; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oI2WwIEdLWeUWvp/KsLkQlBAd0CarR8ze7oFnaNUIRQ=;
        b=gzw9dyv0my9S4Qn/656qPbr2PFletImHvylYwInSXBtYxFcAF6hY06ymmVHtMopsko
         ZUYKLAe4FpT7j6hEAW/E5AO/QFpt3V8Fv3R1OTqB83UrCGW1J8VE3qQ97mu1X9d34Nki
         +j7KS0KK4DT8NWtOAqogzW6dBEByuOlGP3rpe17e0Hi3e7omMZUcz/L+GLzX6mVRhJKE
         uOXoz/R8iBNcYitb3xt1bv0F+uW7FzBPNf2BV/KoPI6Mxw+8Dw4GYAuyWxf2MUPaibS5
         7QX8aOCkFTiolLnsKzS7Tb2aDHNcNPx4Kluclu0ijxOZ2GADSENCQEW6uADZcNbusVxk
         TawQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675739; x=1797280539;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oI2WwIEdLWeUWvp/KsLkQlBAd0CarR8ze7oFnaNUIRQ=;
        b=Ghf0+RqgiKyd3dZA9p1dlMe6uPJ1FkPhjF8XdUouJjn6AARUJGnGnnxNjbpc6DuAJk
         hPtg/3/FUeyhEjc+T/ghJBreE73DW9KI1mCmZnjVmVjJfCZFIIHOkeHA70olezOW9NtT
         32K8ECX3XMj5lLNcloZYKgWj7M62THIyxV/C4c516E7CaRlzPnt6/PbjNxInnIUAX+9R
         0a484i2TSPveNmChKrsAxLz77nel79DueJXSNWvAnbTg2eGfWGELF+G9Fx8/lr0vdHDa
         x7fgYvErl9Eh5Xf3h8qcwRCXnABwxUOjaH6Ijm64ARZ7PD/Ehx2R3gwlHVwgX8rMU8Ns
         47hQ==
X-Forwarded-Encrypted: i=1; AL+hErGidwBZ2Qas1BUAFm2v+0Ui1LJIqWxViUHWUcZb7PAYEqeQsif2mKRBphxe+ooR1yMpH0Y=@lists.linux.dev
X-Gm-Message-State: AB4q+uEiJhVDLZldStXiHhjs+idBKC5BHfbIb/pDLaDEQoEMmRXNzmE3
	vG9asPrKIZ1CIRY1N+Z5cXaY0jxf1qrO6tpSO7Op+9ozMBr1xCKTlKhoPA3juSGKNIfr6hs7yGI
	ksXp/6uEYZE49PJad26XYVdrDBiVxRACI5w==
X-Gm-Gg: AZFdTZdwmQqep07Iz5myMgSum5UrQmtGTKJBLiscwzuG+gOWm2X2xdQkU0J2vbAIrKO
	WACxeugbfPvcmqsRoyIUZ713CjSIzvlA3EZwI6h7tojA5HQotvp6f89qKkvRqmvFmGU9tKHRgO0
	JeYMYLbOjqk/4E9DPjzNKC8Q8U+5zemj7dz5iSoA5fH3o6HHjIfPL8tUyRhCM6QbOmH8HczVfVa
	RAiGbPfbm+2XlvaWuTK2fQihJCDpXIOV1RYiV+AP6gRNkCm5FeodxC7m7+Bi6Gxvnz+RkV/GZsJ
	cTrDQrzPlSU4n5aqm9xlbQnIFWITvJiKT1g5vW/hwiZthVA4g3BJl/KalODIYdgB4t9KiKZ37uM
	jTd7LBDux5Dn9Y6qlcEPde7/Iqc/EzFfFYmP9YVrcvVDbTl07bhjIvGmDndv3NwmBqRC4HAU0Og
	TLqyneHMMSk7YMKAsBANuiJwW+nA==
X-Received: by 2002:a05:6512:252a:b0:5c3:5fb0:8519 with SMTP id
 2adb3069b0e04-5c386165aaamr2805039e87.27.1796675738535; Mon, 07 Dec 2026
 12:35:38 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207193010.158276-1-festevam@gmail.com> <axcRKv8CICV28Zgz@SMW015318>
In-Reply-To: <axcRKv8CICV28Zgz@SMW015318>
From: Fabio Estevam <festevam@gmail.com>
Date: Mon, 7 Dec 2026 17:35:26 -0300
X-Gm-Features: Aa3M54qaX5DUB7f-CnCB6-YFXLAY0X3jbp-e1t71tIgOdEtcc-u8MkvSBbXfOaY
Message-ID: <CAOMZO5Bk1+kgr3Kfn=oeJMHC=QqLYRqvL9vq0yX0LLMd+zSBxg@mail.gmail.com>
Subject: Re: [PATCH] ARM: dts: imx6qdl-sabrelite: Remove undocumented 'gp-gpios'
To: Frank Li <Frank.li@oss.nxp.com>, Gary Bisson <bisson.gary@gmail.com>, 
	Eric Nelson <eric@nelint.com>
Cc: Frank.Li@nxp.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Frank,

On Mon, Dec 7, 2026 at 5:04=E2=80=AFPM Frank Li <Frank.li@oss.nxp.com> wrot=
e:
>
> On Mon, Dec 07, 2026 at 04:30:10PM -0300, Fabio Estevam wrote:
> > The 'gp-gpios' property is not document in ovti,ov5642.yaml.
> >
> > Remove it to avoid the following dt-schema warning:
> >
> > 'gp-gpios' does not match any of the regexes: '^pinctrl-[0-9]+$'
> >
> > Signed-off-by: Fabio Estevam <festevam@gmail.com>
> > ---
> >  arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi | 1 -
> >  1 file changed, 1 deletion(-)
> >
> > diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi b/arch/ar=
m/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
> > index 308db8af7371..a94428e3c25f 100644
> > --- a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
> > +++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
> > @@ -366,7 +366,6 @@ ov5642: camera@42 {
> >               reg =3D <0x42>;
> >               reset-gpios =3D <&gpio1 8 GPIO_ACTIVE_LOW>;
> >               powerdown-gpios =3D <&gpio1 6 GPIO_ACTIVE_HIGH>;
> > -             gp-gpios =3D <&gpio1 16 GPIO_ACTIVE_HIGH>;
>
> Actaully, I want to remove it long time ago. But I am not sure that
> gpio1 16 control what. GPIO1_16 connect to PIN33 of J5. But I have not
> found camera module's schemetic.
>
> according to datasheet of ov5642
>
> F9 GPIO0 I/O GPIO port 0 / AFC port 0
> F10 GPIO1 I/O GPIO port 1 / AFC port 1
>
> Most likely connect to F9.
>
> So I think it'd better fix binding to allow control F9/F10, even through
> driver have not used yet.

I'm adding Eric and Gary in case they could help clarify how GPIO1_16
is connected to the OV5642.
