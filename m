Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797015632;
	b=Er0HmWQhvjqY7aC2OuFzPUR2QGkDlTNB3KjihsroT67ZdFdCHBEhr/SvfHlFCxZErz9A
	 Tl1wI7cZfpSsq68oXzBUP+/ZOfFzLp3un8lE+bWBWwbtp9phN4Y6YDL7efJhingUqMv06
	 BIN53Ei//N2nTdguP8XMnWsjS1Zu1k/wYO+YoQHKhC5U64g5pVKHNN+HE3fcWTjHVDlBE
	 1QceLFZpXaU5c0l8KLcvrAddarUy/Yz6TjYwOr4KLzdDpswW9artgiFpu3OzgsmMuqPeb
	 55WtZCnfQtj3YedphUQ5l8ITl7Xv3rNIctc/gHnqLyR7gdLFtFmZxigK+gzJKcjaYOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DwZvBMZfFjgc/uFSh5xDUQZtaiffsSM+EXpr/CJQTOY=;
	b=UzRT6/kIy03ZKOKtSqaD6opC3VYsEgnrR5rLPLPIFKfFQtKvs3huBN806zotZhJzZMMb
	 yfA4xcjzGhB3xAW+dDK6Wf4jREKyYNK/oMljGb5mTzSD+/AIkueS29F8Lc3XgPvBiiXy8
	 ZijzFHNOWBUXN6Q9L02f1vIIgx2Mv1gaXkTZ1+AQRJje6gt1aA+pswinggD1o8eRZENbv
	 NJkhUZf2wC2c84wmduII7IxUwpcOcCa/o77UzMhzFVv15q9LN6cPt6/GcxbwG6CBCbRtF
	 7oCmkGL1sURJeGSYv7Kl693Gok8DsflS18QnxdurLHPtDD3xPxbGv8Go/sL+ebAdxKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YLORw3VG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ACD1606A329
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 19:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ACD1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YLORw3VG
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b0082525edso11836331fa.1
        for <imx@lists.linux.dev>; Fri, 11 Dec 2026 11:00:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797015625; cv=none;
        d=google.com; s=arc-20260327;
        b=cUnXnLuEBF+R3S2sDAZZ138QZydR9ArH4outQECjCsXwnbLxRMos2ka82sZU+MXauk
         7BQi/nlxVh2Pb1OLT/O5Hv4yjeLCNQ1lzsUts7pdA2yOJHttpyxEBM5UQPkRpqtteuIs
         8bMDQlGO+o6KGPv7mob5za7bX+M9WsuuL7tGWpLNXcjzWj60Lj6Bm51VSMK3rPr49ym6
         cVWs3h17JIl2RDUHlqQBP2JGq1qqsS9/W2npdFL2+pyFFGuTmG6oe2iIJyZG8UqL72fU
         wK2mKgUHrdyfCP2RryLhu4eKdzY3Td/GEoxOqEVacbu6pBcf+XHo2b5E3OXW8y5rvULj
         c2CQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DwZvBMZfFjgc/uFSh5xDUQZtaiffsSM+EXpr/CJQTOY=;
        fh=GV/nC0jSRXb2G51FnqNT4ELXoGMon9d0XTi0yKTyneg=;
        b=NTa5F6wQJbLnNVn4F6n7SRwoT7ri1yWctW6TJL14VrtQGSIuFMkvoiEFckVatckyxI
         ao/0YB/EorrYIX8lfm3sqiQGZlmsXame4bSBGOwqGrRZiQVqaXm02h/Hpj2rw8el7lpC
         6FQCShq8JATYbNpC/EZS8YPwq83ViskL84m7le+sBOgVnR2GrX59KMF+zdxgh2JHCL+Z
         pimwSa6iJZfrGIqoZzf83fmX2VZs7afFmjo2RtoIwss1AFG752svyRP2qcfDCiCDf+nr
         IagMAdnLNAXVRFFDb51AzrLGhLRQIHr3F7atSuwlDkGL7JZ0ZOiPYpYLhH5gTnbDKAYA
         xuRA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797015625; x=1797620425; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DwZvBMZfFjgc/uFSh5xDUQZtaiffsSM+EXpr/CJQTOY=;
        b=YLORw3VGzgZiJLyr3GsTrevOVtFXloRaIuhAOuWV/sxY79VyHlsEdvx0zftul9gGpP
         OJ8wp3v7VYlGS53BwoA2lXN9R+a0o4DS7aQe3qWrjnBT5TJw7rZFuj3vW6nFmAz9fmIa
         j2T9ryyYNZxhXw3JAGZrdb42mnAGmFosiyYQABlFz14KRy+W2E+xe6LcXlulG9zMqdX5
         3Fd6xE/FlFUyZ6X2hJxSkNz29KOm/Pba8R22F/Mp8TUeOLC4d1pyeEXLx5Viqakh58aa
         UgVd7rgp8sXc0dMC/vLJ9S1KufhFoTbT7vApxfH3N7uAVFPf5SMwjNB75wqTIjU6P6l/
         yzrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015625; x=1797620425;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DwZvBMZfFjgc/uFSh5xDUQZtaiffsSM+EXpr/CJQTOY=;
        b=K3dU2na7IJCiH5lkr6wju2IL7QnXef8FUvD7A8asFJoE+1IwxfOwrdbNt8L8CrmKla
         sh/U0qsNrelpRXm7anL0Um+Cnr/njgWnGpzX5lR8Ed+/DqS4mrPtGJG6r+pR/GPxss5S
         MelhcQPHvRonpoCal9iaw8JK2JAV9OUCpqAupFFjh8zOBBwpNNwTea946EA5JRWV3krn
         ByhJUEa5Sj6Sca7KjbZtU5wZgW09ow78tFNJJMymBwvECwQjQ2UQ5LFaoVPbUgWcdoHJ
         in8Cab8lfF4wvE9G4rv6odJIWcqBTpvcK6Y4DkNotikTE94yXr9oxUL9qPJUQu57attQ
         aQzA==
X-Forwarded-Encrypted: i=1; AL+hErGvFDOPJcp2nIdQePBSJus47BCyxnuinMNrweIR6MV7UKCSJoZ2VgsGimgWVYuTmSZgsrk=@lists.linux.dev
X-Gm-Message-State: AB4q+uF2uAkaSnxoUXxL0S88bte07fPHdURPu16UP9YQs4IX3zrw2IO/
	vVnHoeG5U5j+OL4urB7zBgRUwtRADyL/zInyxuFWYPOGwP49aK3ZTPMKm51njM9GLFykbnUiSDW
	YHbrZaadvcasru+P734ej8Ev2xNpOOQM=
X-Gm-Gg: AZFdTZfnrqvY5tuDGdVoORSHDG3EZJslKi+/G5WWDCgKnOjmbbIL8FJSaCU92JCWYv2
	6KV0B6Yv43LW3vCTwBTTootPWUNxiTTMM/Hnn8ztwtNIvWAsvDZH7LxmtnMq51AFTDDDUmuwnrk
	vR66UXG1hzY82DXNtM1BOVK5ody6Wamc6AJzkpRWeOmn4qhcpKrFtlKx8TxbOwq/0LFwaVcQpfc
	3/P+FemKj/bnV4cpwpIhRpOeiLaX9JOxMzuU6ewchTIStReIVWn1+eTGnD5w3H1/xRt5ijJfPnE
	XoOWzF7tHEyWV+XIaLiMvHL8czOGKeQ6lNeqqRxGXKnlPtGcfRwoXLWaEWIrfUJLyPCM8gB/tu+
	VEPF6tS50bW6ADrRwF9HqPHB8iciOtA268EIraNhnXBpcuOveDHBP+9D3+roqkK1x92VtNA==
X-Received: by 2002:a05:651c:2110:b0:3b0:4733:85cd with SMTP id
 38308e7fff4ca-3b2abf2eff6mr7856641fa.12.1797015624534; Fri, 11 Dec 2026
 11:00:24 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211155536.916824-1-festevam@gmail.com> <axw0mJn6rK93onna@SMW015318>
In-Reply-To: <axw0mJn6rK93onna@SMW015318>
From: Fabio Estevam <festevam@gmail.com>
Date: Fri, 11 Dec 2026 16:00:02 -0300
X-Gm-Features: Aa3M54r45rFHdLzIlGEwsObNZxwqwp17ilLMz_OKz5s9_dOYXbQQTLoz3goEiXc
Message-ID: <CAOMZO5Cfsbj5YvSMNoaGxV0LnXJpan+iOPrzwn2vQeWVX2xSog@mail.gmail.com>
Subject: Re: [PATCH 1/2] ARM: dts: imx6qdl: Describe Boundary Devices PHY addresses
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Frank.Li@nxp.com, gary.bisson@boundarydevices.com, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org, 
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Frank,

On Fri, Dec 11, 2026 at 2:36=E2=80=AFPM Frank Li <Frank.li@oss.nxp.com> wro=
te:

> > -     phy-handle =3D <&ethphy>;
>
> Needn't phy-handle now? If true, use sperate patch remove phy-handle

Yes, FEC can attach to the PHY it discovers on the MDIO bus when
phy-handle is omitted. Russell did the same for SolidRun, where the
PHY can respond at either address 0 or 4.

commit 2cc0bfc9c12784188482a8f3d751d44af45b0d97
Author: Russell King <rmk+kernel@armlinux.org.uk>
Date:   Thu Jan 14 10:53:06 2021 +0000

    ARM: dts: imx6qdl-sr-som: fix some cubox-i platforms

    The PHY address bit 2 is configured by the LED pin. Attaching a LED
    to this pin is not sufficient to guarantee this configuration pin is
    correctly read. This leads to some platforms having their PHY at
    address 0 and others at address 4.

    If there is no phy-handle specified, the FEC driver will scan the PHY
    bus for a PHY and use that. Consequently, adding the DT configuration
    of the PHY and the phy properties to the FEC driver broke some boards.

    Fix this by removing the phy-handle property, and listing two PHY
    entries for both possible PHY addresses, so that the DT configuration
    for the PHY can be found by the PHY driver.

    Fixes: 86b08bd5b994 ("ARM: dts: imx6-sr-som: add ethernet PHY
configuration")
    Reported-by: Christoph Mattheis <christoph.mattheis@arcor.de>
    Signed-off-by: Russell King <rmk+kernel@armlinux.org.uk>
    Signed-off-by: Shawn Guo <shawnguo@kernel.org>

diff --git a/arch/arm/boot/dts/imx6qdl-sr-som.dtsi
b/arch/arm/boot/dts/imx6qdl-sr-som.dtsi
index b06577808ff4..7e4e5fd0143a 100644
--- a/arch/arm/boot/dts/imx6qdl-sr-som.dtsi
+++ b/arch/arm/boot/dts/imx6qdl-sr-som.dtsi
@@ -53,7 +53,6 @@ vcc_3v3: regulator-vcc-3v3 {
 &fec {
        pinctrl-names =3D "default";
        pinctrl-0 =3D <&pinctrl_microsom_enet_ar8035>;
-       phy-handle =3D <&phy>;
        phy-mode =3D "rgmii-id";
        phy-reset-duration =3D <2>;
        phy-reset-gpios =3D <&gpio4 15 GPIO_ACTIVE_LOW>;
@@ -63,10 +62,19 @@ mdio {
                #address-cells =3D <1>;
                #size-cells =3D <0>;

-               phy: ethernet-phy@0 {
+               /*
+                * The PHY can appear at either address 0 or 4 due to the
+                * configuration (LED) pin not being pulled sufficiently.
+                */
+               ethernet-phy@0 {
                        reg =3D <0>;
                        qca,clk-out-frequency =3D <125000000>;
                };
+
+               ethernet-phy@4 {
+                       reg =3D <4>;
+                       qca,clk-out-frequency =3D <125000000>;
+               };
        };
 };

I think removing phy-handle should stay in the same DTS patch that
lists addresses 4=E2=80=937. A phy-handle selects one specific node, so
pointing it at any of the four candidates would break Ethernet on
boards strapped to a different address. Keeping the changes together
preserves PHY discovery as we replace the addressless node.
