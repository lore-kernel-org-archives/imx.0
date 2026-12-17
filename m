Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797514132;
	b=4FzXU8QSrmqdJoHvboT78sbjIXF/9CA8gI+AjzcsRGiGqgtAok7sQ9ruXF288UJlyL2W
	 34+2+btES0tizs0PhYAnH/7UiTgiInywk7clAd42atL5aHJ+vgbZ8KX9MRJ5PXIZhrIF+
	 DAZEv+7PTgqsKXLrNmOeBaME3IHiesWfOqBeWEdjh3G0cDPces3rokdeMPyokdzxO1tKU
	 UwwGx2TxJq+P7yUEQA7S0Dgac8WahFo2pisajKK5z+HgsQIvckI9IgvmSxf8jcSU7ein4
	 P7NqTTjAk9muMwDVjKXiKUCTIOyiTbgq7RjCaGv1EfkVVB93AK2V8QclrWOJSZbVxeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hhI0qBI1CvynO33D62M73nfoS1XXCZVZlwFuq5fvjnE=;
	b=0M3B0NS1w38JiJBiKGl2CiVYYbzoproVTpkE7tbaImowhPHlM6jH2L86Xpva/KpEUUhd
	 G1SqZNQqDIPdrkxkw5dWALCFhkMCr8tEq8oIlWdvChOho4ITYvtpKTD0GDHq6k0nCOa00
	 e4T+3A8mTq2i/dv6CV/j0hLq9holhn0KAxJ4uRmn/wYLE28wGgKyKGpRiDGYqFwu9kmn+
	 ZtB8WHHsoklRJjeuVVpy1XI7P2EcxVhLU09imEmGdujI1/bFgfjZYSE7bJrNZc+J5/oIK
	 AbUTWRh2wiGvfSK4dyrrsqXFcsZCIZ0simKz5kbK7WnXLcOH01cit9vF/KySl+MC5KA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mLjp25MX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C55D1606A323
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 13:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C55D1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mLjp25MX
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f53ed6a424so4983995ad.2
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 05:28:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797514131; cv=none;
        d=google.com; s=arc-20260327;
        b=KE0sanWXF6vybGvSJc/oLmiXIf2Nz4YboIXRXeUvPtnPkgW4lattat9dKR/ZV90C4X
         kKHgHmQCAG0hjfRH8y2svqTFxlZkQRVdr261Akbj4sLXHJL0M37ti29eG5XCKCyOvaB4
         N9itPtktOZl3gxPT76+XMg6Fn8gTCTXvpFVPyuiw+nYFzwXixzh0UZVhD/UUiURWBa/0
         ltTG1/hG2fyd9zizoM9nn9mjcyOZp7r5g/lK5Lv2sanWdTXMYroz0pOw5YnA8wgWOhGG
         LfXqFuBZRR04DCUn4XzTb2JezF/2cQItc3IiSfGYqV9edDfO9H4xWo/JyLRhDo+9BuR3
         s1wA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hhI0qBI1CvynO33D62M73nfoS1XXCZVZlwFuq5fvjnE=;
        fh=4LyGJtYRukAehvDRmd/zNgm1ypORSuM7PK8GY1fjTuI=;
        b=NJgwl8SQ84F6z1i1Jlda+CcCujjk+v0vfv50xe4qzEIiKB7N9thyzOsNu1oTH+anKk
         kRzaMn1uqM8XlHZy/szeFy/2bK5FcKwu0tUrwxcKqsf7KmTp+gbINbq5CfBk3ekxqXOk
         ZEF397apZITYIg2K+vFgKiUnDOi4t6SOclZYazH4heN0e+HHrqzbSOG6MDeERoRNs6Vm
         tmuuxxcUNEuqnx8eRxD/oCdLMY0PdiM2XmZHXJANZS8cZDT5FFdhY0Xo+M6WcqiQACDW
         YuJ1y4Y5SONrVICRN7CpYi6rEHzBH+9zGeO+NQzqYoBmtfSMKbbVuQCER9nGLVdjWcnD
         Ih2w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797514131; x=1798118931; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hhI0qBI1CvynO33D62M73nfoS1XXCZVZlwFuq5fvjnE=;
        b=mLjp25MXOAud4XD96mX4g+e4XkU9qRyKYly7tjWGTjY4fZcjTVou03SzXCvkg7sVqF
         n2+ErLYprORSk7bu30Z+ZgLj56T1QCoBbVjZ18e7J4eA3E6lY9frOc4CZ0Lxiy5EB/Np
         JCQUwYJeXPWe5raA3PkP/WjcNpo2+Bjt8HmEtt9qyI4psv5jjuHURXWzs2kPYyVzJYuN
         PwEochFom+RgxMu+0QmHq53JHuYW+Kc219UlOPjPIw5bxeQWpjsVS3VOQkZxLDh7yD54
         qIFWmzk/uKgQz3lMgZWbPkJIQ73ypo90aT0itpU4Ukiqx6EPABVXatyufDaosfI0gkDN
         5MNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514131; x=1798118931;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hhI0qBI1CvynO33D62M73nfoS1XXCZVZlwFuq5fvjnE=;
        b=GhfQ2sp8nI7n2GMGKctNs7MMohrgZS8TJoPoNLdGaA3lcmDA3LUYMzPcmt2Ay7SNqD
         nOH17gWOwZQ5lEiUonMS127PqgU1PICnzkePT0dRWstkmmo/mcHnG+XdZFmxNhQJOjho
         JArhHhK9rl1l3U/Cq7H/A5p5Pugo3l0VnVX3rCzcNtM91RJ/rdHyZxxx5SsS6w9zDsvT
         RLy3FppxRHA8EU5L3ZBW1q4X/hOcVMIAXENmQ6bnQvyGlePz4nG97kccy1CGPWBGOeM1
         b4hah9qlmYMR0zcWenZfxyLAqbobaLyf21xCYllJ7rwAgSBatlTxNgrwTrJ0dLC4wFwf
         BB/g==
X-Forwarded-Encrypted: i=1; AL+hErHDZew3a8rG6+CC2stNxSznyXOcY6opP9ADfZS9t2DzZpRT6gR+jYgM82OLVAe5Lkl4H5Q=@lists.linux.dev
X-Gm-Message-State: AB4q+uFeecipGJYnIWYVKh8Ndnbg54pz1lej7dgCp4KVhornrCdfP5dK
	ZRuXC6p3o/nS8ZAotl5Ht2olZsx5re4NU8RLEtXH02gVDJ1bcFwGYYCFbY7m/jYyDkq2cDX726c
	ASTD1zlJARmwYDNXAj1VTgAJwuBQ7PFE=
X-Gm-Gg: AZFdTZcXjy6WsZymYUHbKChhyMoB1LdVNMfOhUCXwv+v9pNjzqpvnq65G2NJwvjRhiH
	x+cHzU8RsLRqB9aT1z9drfbwHI37d6Kf6AzOsipGLxzF/dj3kk+070viGXjYroZOoEFkom1FnYa
	J6oUPdw9nYWr88gokQx1SBIyY51aq21RYyIPEr8T0K4+u/Okkq0uP6zAOuUpd3baUQOI+eaDMPA
	5pM9iXm09UGEAM7wLNeKoU7p5SEvlZ5IIxFNbviO3i+f0sOHRV9vGCcaFrA7daXapn9rXdYG/ZK
	HIMfA82dN+QBLh5FyqcDFgLeP76vZWQzlowYrgspbkvDACXrjGY3X5IAgKB4Ix78mhX1EjlI9J4
	QKT7fU5GUgoV7e8FVue1wtLJB1jOgvpkYKALOP6L7Lv6tjID/DU6N2NZDBpb36Nei5cRlcTiaAS
	ZxpJ2/PIY5zDYo59upfUZr25nGqqBHMDr9oA1oBIbUtSDaySRP1id07tI8E1dNlVVlwjk=
X-Received: by 2002:a17:902:e74d:b0:2f0:7a7d:d49e with SMTP id
 d9443c01a7336-2f548b72181mr16556445ad.35.1797514130912; Thu, 17 Dec 2026
 05:28:50 -0800 (PST)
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
 <CAOMZO5DiThvK=LOUUnS2ri1cC1Rr2nmq-6wvAQeV1N87Mx1oUA@mail.gmail.com>
In-Reply-To: <CAOMZO5DiThvK=LOUUnS2ri1cC1Rr2nmq-6wvAQeV1N87Mx1oUA@mail.gmail.com>
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
Date: Thu, 17 Dec 2026 14:28:34 +0100
X-Gm-Features: Aa3M54oEy2I__H3h-QQz2z4XYcJo0csjFnEkOfSE5uNayIMXHzE0myurD9MnCZI
Message-ID: <CAK+owoiOE=gSkBc3ugDHvZSQiyDENMdXUvxqmq_F1Rqz6dfR0Q@mail.gmail.com>
Subject: Re: [PATCH v7 11/19] ARM: dts: imx6ul: Add LVDS support to VAR-6ULCustomBoard
To: Fabio Estevam <festevam@gmail.com>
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

On Thu, Dec 17, 2026 at 2:07=E2=80=AFPM Fabio Estevam <festevam@gmail.com> =
wrote:
>
> On Thu, Dec 17, 2026 at 9:51=E2=80=AFAM Stefano Radaelli
> <stefano.radaelli21@gmail.com> wrote:
>
> > +       lvds_panel: lvds-panel {
> > +               compatible =3D "sgd,gktw70sdae4se", "panel-lvds";
> > +               data-mapping =3D "jeida-18";
> > +               width-mm =3D <153>;
> > +               height-mm =3D <86>;
> > +
> > +               panel-timing {
> > +                       clock-frequency =3D <35000000>;
> > +                       hactive =3D <800>;
> > +                       vactive =3D <480>;
> > +                       hback-porch =3D <40>;
> > +                       hfront-porch =3D <40>;
> > +                       vback-porch =3D <29>;
> > +                       vfront-porch =3D <13>;
> > +                       hsync-len =3D <48>;
> > +                       vsync-len =3D <3>;
> > +                       hsync-active =3D <0>;
> > +                       vsync-active =3D <0>;
> > +                       de-active =3D <1>;
> > +                       pixelclk-active =3D <0>;
>
> According to the schematics:
> https://variscite.com/wp-content/uploads/2017/12/V2_VAR-MX6CustomBoard-Sc=
hematics.pdf#page=3D4
> There is an LVDS-to-parallel converter, SN75LVDS82, which should be
> represented in the DTS via the ti,sn75lvds82 compatible.

Hi Fabio,

I believe you are referring to the wrong schematic.
The linked document is for the VAR-MX6CustomBoard,
not the carrier board used in this patch.

Also, this patch does not introduce any new LVDS functionality
or hardware support.
It simply moves the existing LVDS configuration, already present
in mainline, from one DTS file to another.

No new hardware components are being introduced, and no
additional bridge needs to be added as part of this change.

Best Regards,
Stefano
