Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796672280;
	b=rtRJblY6THg9Svw7jO8/tgEJ9zMt3o5YQQxqawh4+xgVPic3azoC/ywkOSqFt8o9N0GN
	 bsbKF2r5DEz0s8z+FKtbKuSw0/puEkG++UFOprGYbVpesKZ5v756frLrCCRW5IiMTwq+I
	 YZUOmdwvBZOVaCYytyAz0tXwb6j2XbBFPGD4efAMJ0fGeum4B7Gr/Z+UueeAVefeCfP6F
	 JK/BQaZe8fJrRmCQtG5+C9mghbkpXJn6oF5X94dOYdd3VyTDb+14iRV4wXyOylaSgKkIE
	 LPFKqgWaxH1a6frJmR8pupm3QzyBOWbc4RYvFD2LszHzvwYKOyD5a5FQ7FoCymmwdUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bTt7ZbFw6HLrOeTDnGPY6Qhk/zY2Wvu0k/RJpBq3HyA=;
	b=3HQWGoAvIWlpCA46aIdTK2Dat/GrLqx4HF04mnsAXNP66di+Put5XUroywV9vefmBmxO
	 hmFcO3nHjObAvvJWhoHgvG5Zo77wDY5qOaJFTZS2FsC0eXjXcU0o0gm38E1SEmf6em63/
	 AjeNfEEIueQI2lnzVPnGGaC4AvT4cHKEjPbyZP4Tg6VxiBNGjmNkYD8CVZUf1cjnVs7JE
	 7Gx0F43ghesF7apVdg/AB+BJqr0efzRb4MxKvny1fQidF4hAirXcRLng9tuin/WUblW7P
	 8JFR8q1TdJgyaUse0ZbY8eZgeWTJ24N4tBodi9wfu3EbShgPbCDaOXeuJC2aOPVmoQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QHhryic0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08082606A31C
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 19:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08082606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QHhryic0
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3a5476ed9so673983e87.1
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 11:37:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796672278; cv=none;
        d=google.com; s=arc-20260327;
        b=gzFBmHIECb51FRMjelykCtL6dwd74IEsO+YyBabP9ILgM/sJzFT8mTY/MpO/6SHRl8
         fT7UsXiVdhyZciux0fnU6rYtZCuZN6VhE4FZvdjwitcnw05ge9gP5jrVTMbR6hGay9/Q
         dSx1RntArHoMm9gjToRqb+rjnZv2nlC/Cu29PGZn9thO8El/JEWvOxs0k7MLns4v8OYI
         v4FgWY0STXCruLNQnsb3NKk2J57ln37WIdAf54FyhiC1QRokGg6mEDnJPq8Wy5BmMDgL
         XgP/DzLq4IaVM8b8FqqUTckXZRErEdLbrSLa/29KumsV5JCk82p1GuEH3Hkh0w54OceL
         8XLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bTt7ZbFw6HLrOeTDnGPY6Qhk/zY2Wvu0k/RJpBq3HyA=;
        fh=EnXbOlEUbq6bn6BWwqXW/wI90K2hWwcfxGMtutaiYkw=;
        b=W+wYDMLy7AbmORR+S2QLtItial7YJrffoQtTWdrKLcIPqfgC8uNUsaDCgUeH8kIKJk
         rC25qPHCMX+h+6WPufEaamCrEU9vWIU92y2BXPZSq9h06iTNXqUeKlnPgm7Oag4iApG7
         vcSs2rZ9ozfTBNO37/Ve0Y0KHhM0nQdXV2Zlaq0Z/nCaMNhx+3tOpsp+Lk0l2Ar9hkWs
         noUXCMUtGQt/+B48Nr5MbHKRyUSLS+7ncSoB2uBvf+r1Fwm9BvJ+1MsBOJRToGpwjj6i
         dK7onYCd6jVh2qn1xauFJRB4o0Klj+GWgbniRqbf6ivkSicL/3ZSW+G91IBsr9ae0neW
         J7Mw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672278; x=1797277078; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bTt7ZbFw6HLrOeTDnGPY6Qhk/zY2Wvu0k/RJpBq3HyA=;
        b=QHhryic05Guwc2p8yHwjCbeqkMJ9dDHSap6yCzmrDCAyZD3yaVr5VEcqA04GmTSuPU
         DrIDkp/QTmVBHjz7W7UveO+9PCmT7nMVy8InIns0g+742QAUZA7wuUQkzTpeZvgCANIV
         ySnyXQv9pyOQ6Ln166gt3pS33HOpfNgpxVBJ+iE7U5IYAGk6ajetwrsO2Xtiai87MY/H
         Gznx1t65i0aAdU8/r5KKv2Lk8onBIM8nP4xUy4TjwGi2EF9deTl8BL/HQ3HzyrzLVfZf
         GhAk/47D/mO4KGBRUvEeYiA8qVTHrktdMhw9jrnhbjQF9K5X238a3QhqRyjhp04skd43
         SSWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672278; x=1797277078;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bTt7ZbFw6HLrOeTDnGPY6Qhk/zY2Wvu0k/RJpBq3HyA=;
        b=Oce+9/1BCBi1M72e+R7duhpMNF6QaHn+gmj7PyG2DrJVLj0EpfhIneoD6y//0c8PFM
         BriirXW2YkzY3gUxlCZou43Sj70rYP5EiES+4XEI8GkjlC440iEUg3lVvZq90j0YclB1
         p9vUQPwL55y+17DH06BnwZsgfnRUR2lwSVK1iXcWeOrw8zIDLo1p2+RkCH7I07tFp06t
         CKaK5HLlEj4lUIbKp7Z1xr+8c9CGHBjipwLcOsmNt1DojQI/r0TBsfRJZaFEg4IODUYL
         bQDBwVe+DGpOJUd6klffjByHT52Qjp9unPxj2X+2yga1q1i4Bb/eRtC5yxSkZgjmc/bH
         jaMQ==
X-Forwarded-Encrypted: i=1; AL+hErFg6uKC9erJRZk2H30Ti1I7wtGibQU2M2JrqVHfIJXUpS2Y1NIePCE/p82lv9VMIth70fc=@lists.linux.dev
X-Gm-Message-State: AB4q+uFCc4l8fYK4mMyvr7A7doFR17ojIH+swIoYTwlmYBl26u9vt9Zj
	u1Z5LWYJAcDHxvAI57Fcu9G2V/MjDrwm2K/VJuTBwP2zKXtshpymky4bOZO3stGAdQO7A0cwwhY
	K1NelUt/OZXRHAWM0eH2LrS/tbPNlbCw=
X-Gm-Gg: AZFdTZf1yYYPA/yCpCVUHfbsqLUkNB/A2h7Dq95fe17erKA98vJk+r2kO8eDWd6FPNa
	ujHuCuHiKGrIixXjPcjFxqKCYpMWpFB3iYG12K7UmFbkOsUBmFMKQ/XBzdqEYmuAO2om31FO7yV
	a733UCn3vt2ekId/jHw49KoKJ2puOk6TK+xf9wEWAcy4i4CDn4m/ILVROQWPWeLF0OX3yrC7eKe
	3hqd3RdY5ZJBJabdlpsaUdVvduNPB3RclXn4NQ7dUbOSURdLjajMdq8XVYu5aWGnJZV+bWV5zWt
	AlyBf3w4y/ZQuz2Q0Q9wu7QvOLC4tIe08Z4DRRw/HIlcqqP7oBR413bRbZ35hGCW1ct2BYkc4Gg
	6bs32fCa3AP75e68yciHiotTBVvpnNiXXSMVl6MM2fKI3IZFJhYq5UPpuHwrZgnwOcT5YYNnoQ/
	bP3i253ObQsf2/wd1YFnbAI/tzWA==
X-Received: by 2002:a05:6512:a86:b0:5c3:35fd:125e with SMTP id
 2adb3069b0e04-5c3861aa30fmr2529771e87.65.1796672277978; Mon, 07 Dec 2026
 11:37:57 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1790693249.git.stefano.r@variscite.com> <9a0f70dc168278a484bb336835bf2e419a9d089d.1790693249.git.stefano.r@variscite.com>
In-Reply-To: <9a0f70dc168278a484bb336835bf2e419a9d089d.1790693249.git.stefano.r@variscite.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Mon, 7 Dec 2026 16:37:46 -0300
X-Gm-Features: Aa3M54q2buQNnGKrMBlpWjhKORxAwk96ChiiYUqeUPeceK4yMDRS2-oCjf3-9G4
Message-ID: <CAOMZO5CEC2x=6wTFNnzE+iD0Ok3pTx_gr_n814vBdppWdD-Mqg@mail.gmail.com>
Subject: Re: [PATCH v4 05/13] dt-bindings: net: micrel: Fix RMII clock select
 property type
To: Stefano Radaelli <stefano.radaelli21@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, pierluigi.p@variscite.com, 
	Stefano Radaelli <stefano.r@variscite.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Shawn Guo <shawnguo@kernel.org>, Joseph Guo <qijian.guo@nxp.com>, 
	Josua Mayer <josua@solid-run.com>, Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, 
	Mehmet Fide <mehmet.fide@screeningeagle.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, 
	Markus Niebel <Markus.Niebel@ew.tq-group.com>, Hugo Villeneuve <hvilleneuve@dimonoff.com>, 
	Stefan Eichenberger <eichest@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Stefano,

On Tue, Sep 29, 2026 at 12:17=E2=80=AFPM Stefano Radaelli
<stefano.radaelli21@gmail.com> wrote:
>
> From: Stefano Radaelli <stefano.r@variscite.com>
>
> The binding describes micrel,rmii-reference-clock-select-25-mhz as a
> boolean. dt-schema requires properties ending in -mhz to contain an
> unsigned integer value. A bare property therefore produces a
> property-units.yaml type warning.
>
> Describe 25 MHz selection as <1> and keep the property restricted to
> KSZ8021, KSZ8031, KSZ8081 and KSZ8091 PHYs, which have the RMII
> reference clock select bit. The driver checks only for the property
> presence, so this does not change runtime behavior.
>
> Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>

In linux-next 20261207, I still get:

arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dtb: ethernet-phy@1
(ethernet-phy-ieee802.3-c22):
micrel,rmii-reference-clock-select-25-mhz: True is not of type 'array'
from schema $id: http://devicetree.org/schemas/property-units.yaml
arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dtb: ethernet-phy@3
(ethernet-phy-ieee802.3-c22):
micrel,rmii-reference-clock-select-25-mhz: True is not of type 'array'
from schema $id: http://devicetree.org/schemas/property-units.yaml
arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dtb:
ethernet-phy@1 (ethernet-phy-ieee802.3-c22):
micrel,rmii-reference-clock-select-25-mhz: True is not of type 'array'
from schema $id: http://devicetree.org/schemas/property-units.yaml
arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dtb:
ethernet-phy@3 (ethernet-phy-ieee802.3-c22):
micrel,rmii-reference-clock-select-25-mhz: True is not of type 'array'
from schema $id: http://devicetree.org/schemas/property-units.yaml

Could you please take a look?
