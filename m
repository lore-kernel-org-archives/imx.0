Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797666583;
	b=irETWpSnAsjL/17EGRybgSJV1oaKSuhGZSLo772OH9peDzUM6rK4k/fM9TQ4Tw/a325E
	 7uTwP/7qgk7LB7d70ss3ZGTUcsERH64DWIzo8ggVehgvP6pO/Z8+VsRDvCrt3FuvKuFfk
	 52C9d1uWbK8Ajrd8m+2Met7Q/CKzy6Kf8g23hHHouTFKVXckFplyGfRkOBPatJER+YBlF
	 8Zs8S9rEw8Lo7K1vEaYZkZUJkfNaX6FE/YVE88VGYuIvSNxkzJwNiWu4VeA+gYLR4S9KW
	 8nK0/u9KoUjbZ5oaM4j3n4Ba+8+uxuYOvZUv2MQqe4M+4IZqdrMq/eXkb80+FiBaAJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797666583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/CvHCdjh6cXlSDVNRknESs6MUgqsdpyQHBeUqJ8Vwjw=;
	b=JvJDsd2ON52dIWXq5nZELsJ3ofNEWv5Ky+TmWMfNs2byzXgtzfvgxs40d2C/fFFtyIaz
	 wJuXglSUJl3lQIUu/Tk/d1cyUZ0Y1O8WxMyG1NbAPmyS2zMymAjsoGkjWZExFtwwrxuT3
	 y5c2hNVXle7KhR5IPh8bgODYD31uJbqcepjm/E0u2yLAtDdH0ZLEmL54GrhGeJzJfNRb5
	 LwZQGPHT2A/Y0x4Ch39GzJla8fTyMwyTC1Nh5opsc50tMIjDIXbF0GIr2sx1FfTKqB1WS
	 FzKV+6f+H6+FU2VEMBWxFzbBr1Hefqd64O7vgXeShlryC/68z/T/gCZp42kk8ZIYLDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=fAPpOXjG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15741606A332
	for <imx@lists.linux.dev>; Sat, 19 Dec 2026 07:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15741606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=fAPpOXjG
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-680b9ae988fso2657052d50.2
        for <imx@lists.linux.dev>; Fri, 18 Dec 2026 23:49:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797666582; cv=none;
        d=google.com; s=arc-20260327;
        b=mFh8HU6e6p9Cml3LFALUafBbTQMYt0SGj3+kMzcUbbXKGGaKutl45L8NFup5DnhWfn
         4s8re2Q3BiYlKK83jUjYUKz6ADFumQrXim5UGJ4UllF2yIt+vl9z5k5kJ47qX0hUqt6G
         N5G4gODQZ9rvhBV1esK87EVLKIouGlfmp3texILzqiMMTwVk56pvZ4YsbigAN37lTWiG
         qPMG0VEgndf/0t3qNLrNbzNf2av09VYRlEnhGDakrzSUkHvwUSzgJ/hM7UgPLKdm64h3
         vUg3D+vJzfTOqgelffD4ZXrFJvdq2MpX+zR9Zq5eoQRYxmwDzKnABVUIaalV9dyH8u/5
         JLfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/CvHCdjh6cXlSDVNRknESs6MUgqsdpyQHBeUqJ8Vwjw=;
        fh=10L1uE06USH4kBj+lY8B92W3aUPAHJH/8Nys+X+x0IM=;
        b=APk5uSSXrfvcVA+u+fKFBM49zD/2MKO3CjvWmtOZ0+dRM16yvb26ESMfqQATRVmzKk
         RNJA5QfH17oyqvCILJp2yescP2rC1eu+83dCXm36ptFa8pSGnYze0T3YGDlTGwSOEz/F
         oaviZSzbNqIroQDOBacLXfPr+hyQkGrtZ9dyBOpzyAWUF3QRT5HHyk/Ppcu5uTz9B8vW
         pq0uzY/X3fSoKvJXTkOWFEINWtn0tZAmrTRiqdSlz78EAYVqJ513DqMv9GxMgQ2B3qX+
         gB96cueaaIeVjvD68dYrVCn0KCu2mM9dlUzuaGlxMt615ciupsRSknNX3m7eHfRtE/0D
         EG0w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797666582; x=1798271382; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/CvHCdjh6cXlSDVNRknESs6MUgqsdpyQHBeUqJ8Vwjw=;
        b=fAPpOXjGQQSvmG3TrgA+LJJgIxAbKMzuxQy+FaLgyZgiqplAPooQQ1vkzwUq7nuLyr
         sAVMRcA0SAi6USPMxvHuENQ0HBK7M56hn/KsYJAbfXAq9q0lIedg0x292OQ7PPoDTLCC
         xyCho6pWuqJunQ4cacvD37LsE0nR0L9mOTrnQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797666582; x=1798271382;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/CvHCdjh6cXlSDVNRknESs6MUgqsdpyQHBeUqJ8Vwjw=;
        b=oaC6h7R+BJHpAFFIekMZ8vuj+Ins/RBYVJPNLuSAy1oDYBZVwna0I302FkRfhKxMpL
         HRON72KX+FpUI7bqZXeoh8tTAS3BzaiA3g+CSxpn8w09Aegks9qZkHApc4ZFpSRe4ZQe
         HUJP4eWr/8KPxMJ+76T91+qzYbgbZDrAg7mx9VHn/FPMlM2MZvSnzimwmJO2yzx+Bp3K
         udI9tiAhJFxx8P0TiquhrkL+W4aRrYw+LTR31OpAoCZJUEElypx9sGwElfDSuILO9FdK
         nGCIrx9JtLF7FiXbS4SnZX+8XJpjinoWn4jaKQazLlDSKv39ZDdKymrMWtpK+P8CwFrU
         /0kg==
X-Forwarded-Encrypted: i=1; AL+hErFMlbqb2gdnJwwu391nrvK2AA16G3CixvL91oM/KTjq9IiT7NxZS67mugqO+b3JHAuQKDg=@lists.linux.dev
X-Gm-Message-State: AB4q+uH2+CjEQ/FZRJ5GNzGqMPbZydnTlQnj9VdZyw4KtHvFEc+1V48X
	gStSf8IWFe6P8B3fBByStIU22KU3tP0aNuIV7cDBDw/2+9uXUTiiJ4fyi+1zp4Rf+bQYghH9vdr
	ftE+1m5c+AD4CH57kSj41BS6z2Jj9bJrbro3F4EDJWA==
X-Gm-Gg: AZFdTZcX2lQYJSgfXASKOnheqEzpf6MW6wNqLLSUin0bHuK4dPA9wnAuzvgPWuUEBW6
	mUuipmHlI/mlxtLAWuQcNaXD6jnkiPM/yObjsQt7dseoWPfCqhNl7z0oIfjDevx6eDASJKfAnPb
	L5br3EueDoGxaWnygryy193szXCJ8vDv5AG9sBm3HHQB+fp0YHjaYUuskrx72RDa7/orV8qTWuI
	XNCyb0Y0mteszq06revva+crcBrRaFPx2qZ+h+UA9ar8tiLuAXCmYNqoSj7sEQGrYIOp98hw1h+
	m6uJK5tC14kmGfkKtPeQ7UZeGMbnMdaYlsKMiKQHhwHxjkSzDboqcM1nPSVocu53aE/loEYAmOm
	Zs0E4a0iu/DmWfxWyusdCk3/iwacdcTHeZ0A9zkOq0aI0e2wOCCxEfgBfB1iNYsMM1wLSfgkK3a
	pVztI7sPCxcchwtw==
X-Received: by 2002:a05:690e:4145:b0:67d:f3b7:4af1 with SMTP id
 956f58d0204a3-681d9fa4a66mr226836d50.87.1797666581836; Fri, 18 Dec 2026
 23:49:41 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218195611.3026387-1-dario.binacchi@amarulasolutions.com> <sashiko-outbox-278613@kernel.org>
In-Reply-To: <sashiko-outbox-278613@kernel.org>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Sat, 19 Dec 2026 08:49:31 +0100
X-Gm-Features: Aa3M54qh3lVG8i0EJ-GelqCWu_MMsFsAHrh70CZpYfcBd2jd-aEHUXJWn_Fg_yw
Message-ID: <CABGWkvq65uLMnEn0vE_EWvPFAU19ZWrCCSQo3wp=2JPcoEG0sA@mail.gmail.com>
Subject: Re: [PATCH] arm64: dts: imx8mp: Set arm,primecell-periphid in the ETM nodes
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, 
	conor+dt@kernel.org, Frank.Li@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 9:06=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] arm64: dts: imx8mp: etm4_probe() can still stall on etm1-etm3
>   with CPU0 idle
> - [Low] arm64: dts: imx8mp: missing Fixes trailer for commit
>   ba345b77fae7
> --
>
> commit d23336c52b83ccf80b46f1f0aede67f5a41812fd
> Author: Dario Binacchi <dario.binacchi@amarulasolutions.com>
>
> > arm64: dts: imx8mp: Set arm,primecell-periphid in the ETM nodes
> >
> > With CPU0 powered down, a read of the peripheral ID registers of the
> > ETMs blocks until CPU0 is powered up again.
> >
> > Since commit 65705b18162b ("cpuidle: psci: Move initialization a bit
> > earlier in the boot sequence") CPU0 may already be in cpu-pd-wait when
> > the AMBA bus reads them. The boot then stalls or hangs until the
> > watchdog resets the board.
> >
> > Provide the peripheral ID in the device tree, as it was before commit
> > ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid at etm
> > nodes"), so that the registers are no longer read at boot.
> >
> > With this change the ETM driver, when enabled, still binds to the
> > nodes and its probe does not stall.
> >
> > Closes: https://lore.kernel.org/all/20261030171910.2822677-1-dario.bina=
cchi@amarulasolutions.com/
> > Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
>
> [Severity: Low]
> This fixes a boot-stall regression introduced when arm,primecell-periphid
> was removed from the ETM nodes.  Should this include:
>
>   Fixes: ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid=
 at etm nodes")

Yes, I will add it in v2.

>
> > diff --git a/arch/arm64/boot/dts/freescale/imx8mp.dtsi b/arch/arm64/boo=
t/dts/freescale/imx8mp.dtsi
> > index bec64cbb36347..96d49defdd9b4 100644
> > --- a/arch/arm64/boot/dts/freescale/imx8mp.dtsi
> > +++ b/arch/arm64/boot/dts/freescale/imx8mp.dtsi
>
> [ ... ]
>
> > @@ -431,6 +432,7 @@ etm0_out_port: endpoint {
> >               etm1: etm@28540000 {
> >                       compatible =3D "arm,coresight-etm4x", "arm,primec=
ell";
> >                       reg =3D <0x28540000 0x1000>;
> > +                     arm,primecell-periphid =3D <0xbb95d>;
> >                       cpu =3D <&A53_1>;
> >                       clocks =3D <&clk IMX8MP_CLK_MAIN_AXI>;
> >                       clock-names =3D "apb_pclk";
>
> [Severity: Medium]
> Can etm4_probe() still stall on etm1 through etm3 when
> CONFIG_CORESIGHT_SOURCE_ETM4X is enabled?
>
> Setting arm,primecell-periphid skips amba_read_periphid() at AMBA bus
> registration, but the nodes keep their reg resources.  When
> coresight-etm4x binds, etm4_probe_amba() maps drvdata->base and
> etm4_probe() runs etm4_init_arch_data() on the target CPU.
>
> For etm1 through etm3, etm4_init_arch_data() runs on CPU1 through CPU3
> with local interrupts disabled and calls etm4_init_iomem_access(),
> which reads TRCDEVARCH, CORESIGHT_CIDRn(), and TRCDEVTYPE over MMIO
> without waking CPU0.
>
> If CPU0 is in cpu-pd-wait during probe (or during secondary CPU hotplug
> in etm4_probe_cpu()), those MMIO reads can still block until CPU0 wakes
> up or the watchdog resets the board, contrary to the commit message
> claim that ETM driver probe does not stall.

Yes, it can. In 200 boots with the ETM driver built in it never did,
because the probe of etm1 runs right after the one of etm0, which has
just woken CPU0 up. With a test delay of 100 ms between the two it
stalled.

I will drop that sentence from the commit message in v2. The patch
only removes the read done by the AMBA bus at boot. The dependence of
the debug registers on the power of CPU0 needs an answer from NXP.

Thanks and regards,
Dario

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218195611.30=
26387-1-dario.binacchi@amarulasolutions.com?part=3D1



--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
