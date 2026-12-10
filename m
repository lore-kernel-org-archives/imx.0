Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926264;
	b=qf7LVhr0+WMTks1XQIKfHqmHdfXWYdEmN+1P9qJUu6pbznb4A9pMYQGIdkh48AF2z1QC
	 TNsoKWdZO0kZMtv5JN+OmtqILvRMhF+9sQS0GE9ycDB3+rDuy7w8ANjEQ4buau8ThqYvE
	 n+FaM2fk4PW2Zak/ev842aCQOpiofXpSfDbGRbL0gOwsp9Y5tzDibUW3pIpeCZS0Vl/iT
	 XsU4QpVxeXsuPT5Z24XCLur7K/RfDSpFCuNEwoNbhLbuo3j3Hx7p9KMOpohh8pBvlLBy5
	 RDl65nYtORwB7UK0BQ2YAo2L7+2NWQqqvJI6JF79SKLK211VMmcoKqOugSRTQvX3Wdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926264;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=kryhTstT7d8Hu8RSRGJ9j0FXKUt38jMlXFQwrevh5No=;
	b=deDmFmgGLWj2Tydeuik32SxBxr85l/LhdAp5HSZ9CAl+NynEuMbGjPxnVb4QVQT7kpVS
	 4swqRzTpXLGc6C8D8NJRUg+JRfnI92EBhz4mZDBN1B0h0fU5GK/8LheFLkdtzbTxA4+BX
	 ZitPWWo7LYiO3xJQebb97WXyXaRngCaFZyPQ60BWsJux3QlfyKB3BXrts3IhvftLLT1tX
	 rh6T4eljdOAD5U8sUqNGbl0vaLEPYJlbPSeBOzpaczXPPyPmPYue6OxkKA/v6u8zQuPV4
	 5XPImrG2Y1abuoEDN8HlfGEQBsc0hy5maCRNxQT6tzTq6wGxkyLY8AfDx51zKWW0Hrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YZZPmTfN;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 741B8606A684
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 18:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 741B8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YZZPmTfN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796926262;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kryhTstT7d8Hu8RSRGJ9j0FXKUt38jMlXFQwrevh5No=;
	b=YZZPmTfNIuIg5H+hbLVD0N2VU49azrmBICERkh6DLH/J8otKVMVK4UnoNhzoy8h7fsG2cs
	1YTAX8MuI+WlNNotfICuQkPPZwktLHtPTy88O8KN7WP5gJy4vcUe97BF+m8yoOt0KHKhcs
	P+Vttk95525khUetKeHzTGVelI8MBhQ=
X-MC-Rep: binary re single
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-374-EMpnGncDNKCBBhnO975ATQ-1; Thu, 10 Dec 2026 18:11:00 +0000
X-MC-Unique: EMpnGncDNKCBBhnO975ATQ-1
X-Mimecast-MFC-AGG-ID: EMpnGncDNKCBBhnO975ATQ_1796926258
Received: by mail-lf1-f70.google.com with SMTP id 2adb3069b0e04-5c1492c2cbcso149377e87.3
        for <imx@lists.linux.dev>; Thu, 10 Dec 2026 10:10:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926258; x=1797531058;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kryhTstT7d8Hu8RSRGJ9j0FXKUt38jMlXFQwrevh5No=;
        b=1004tfVW+xbCl3TKs23u0b+L7EEdFgzO88SeLYhopDFO/GjUSnW9TQ8Ootqw8ixCHr
         9UvdoYcPR6+SgXdEdE+Kqes9iTQSk5pQiR31xFf79DytL9fZrz2GW/dA+gOSxBtI/pbr
         f/y+xot1RxKUR668G7AJ6bwC2s4KlagGBjAo45oyhIPsCXyhKMhTUHc2Remmgg0ijPw/
         nPhg1D1fBO8rXgrSFeOdSuBvpimjGrQbWukgKeCKd72WTJQmevVBVA53/mpg8EjjH7E5
         mEQO6eWYAKwSWoTVLSgevetUxjA8MwDGdt+yuu7PSJqyn9ksOhvJA//knZa8wFGbjeKQ
         NiZw==
X-Forwarded-Encrypted: i=1; AL+hErEAPrjB2V72mDzEvyg6Pifyxgm3x+D3e3yAocOUK1o2N78ZYIUoUhb7NzH5lUKc7p6KYnk=@lists.linux.dev
X-Gm-Message-State: AB4q+uHMv8D4S4+QfTziP+x3iF7XO0xhEfQMeY1V6/U0sfGM3JKW2ioN
	hHEDiEcLxMkEbnJnD+o5aU3QVJbZwBuKw/mSFpxFs3gwORNwQJdbfXiws5NA38JXZ57Q3ZUjZu8
	DH1wjewE0y5NZ1iIItBa4uYyAb3yl/e31/ofbfQ1iF4MSg2aE/wL9KXeZ9P/LUw4LYIeSQgeyqp
	0xmbOybiaJLy6lD+LpETgEO4LX6PvL
X-Gm-Gg: AZFdTZeU5wP4wEwfdoCuSIfNswMfkmpIGGazDtHH8K/PpSjx1mv7Gt9tkw8b6faHZ0T
	rOEfQ29NpnaznFuIp1UCFT3xHlCy83t92uHKf4uPIDA7kpGOXvxbIVORCmGaeK4Y57S5XWLI+L0
	crvktVulcwS2oehYsxZwe8Mce+npi07GiXZc9JK+CpPRzDO6ghyceXheLd
X-Received: by 2002:a05:651c:a10c:10b0:3b0:19ed:2bfd with SMTP id 38308e7fff4ca-3b2ab573a4fmr23791fa.1.1796926258310;
        Thu, 10 Dec 2026 10:10:58 -0800 (PST)
X-Received: by 2002:a05:651c:a10c:10b0:3b0:19ed:2bfd with SMTP id
 38308e7fff4ca-3b2ab573a4fmr23681fa.1.1796926257830; Thu, 10 Dec 2026 10:10:57
 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com> <20261210-b4-s32n79-mru-msi-v2-5-1a6a67d990c8@oss.nxp.com>
In-Reply-To: <20261210-b4-s32n79-mru-msi-v2-5-1a6a67d990c8@oss.nxp.com>
From: Enric Balletbo i Serra <eballetb@redhat.com>
Date: Thu, 10 Dec 2026 19:10:45 +0100
X-Gm-Features: Aa3M54rj-gk4TWS3OvNoN6YEQnxaw3gEzAnxem0k6zi3pNAhMT_u9F6bO1bRf8Q
Message-ID: <CALE0LRsrC3Zupr6TLJ_7cxVz6DPxJefPTXO9ehjWdpgVqwONwg@mail.gmail.com>
Subject: Re: [PATCH v2 5/7] arm64: dts: s32n79: add the MRU MSI controller
To: ghennadi.procopciuc@oss.nxp.com
Cc: Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Rob Herring <robh@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, echanude@redhat.com, aruizrui@redhat.com, 
	Radu Rendec <radu@rendec.net>, clizzi@redhat.com, NXP S32 Linux Team <s32@nxp.com>, 
	linux-kernel@vger.kernel.org, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 8Vc8hqhqQ0K19QTcMq-Nb0pX7iVdPzKcBnuTIkIWhI0_1796926258
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ghennadi,

Thank you for your patches.

On Thu, Dec 10, 2026 at 12:57=E2=80=AFPM Ghennadi Procopciuc via B4 Relay
<devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org> wrote:
>
> From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
>
> Add the MRU MSI controller node with eight MRU instances as its children,
> four from APS0 and four from APS2, each with its register space, SPI and
> register interface clock. The other MRU instances are not part of the
> node.
>
> The node sits in a new bus@40a00000 that covers the APS MRU address
> range. The controller node and its children are disabled by default.
>
> Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

I tested this on S32N79-RDB with all the series applied. Those nodes
are enabled in a follow up patch and  I locally enabled the NETC IEP18
node
(status =3D "okay") to exercise the MRU MSI path end-to-end =E2=80=94 ENETC
interfaces come up and network traffic flows with interrupts delivered
through the MRU MSI domain.

Tested-by: Enric Balletbo i Serra <eballetb@redhat.com>


> ---
>  arch/arm64/boot/dts/freescale/s32n79.dtsi | 97 +++++++++++++++++++++++++=
++++++
>  1 file changed, 97 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/freescale/s32n79.dtsi b/arch/arm64/boot/=
dts/freescale/s32n79.dtsi
> index 65cf65e82832..7d36c19d1f0e 100644
> --- a/arch/arm64/boot/dts/freescale/s32n79.dtsi
> +++ b/arch/arm64/boot/dts/freescale/s32n79.dtsi
> @@ -12,6 +12,103 @@ / {
>         #address-cells =3D <2>;
>         #size-cells =3D <2>;
>
> +       bus@40a00000 {
> +               compatible =3D "simple-bus";
> +               ranges =3D <0x40a00000 0x0 0x40a00000 0x2000000>;
> +               #address-cells =3D <1>;
> +               #size-cells =3D <1>;
> +
> +               mru_msi: msi-controller@40a40000 {
> +                       compatible =3D "nxp,s32n79-mru-msi";
> +                       ranges =3D <0x0 0x40a40000 0x1100000>;
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <1>;
> +                       msi-controller;
> +                       #msi-cells =3D <0>;
> +                       status =3D "disabled";
> +
> +                       /* APS0 mru1 */
> +                       mailbox@0 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0x0 0x40000>;
> +                               interrupts =3D <GIC_SPI 705 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x10a>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +
> +                       /* APS0 mru2 */
> +                       mailbox@40000 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0x40000 0x40000>;
> +                               interrupts =3D <GIC_SPI 706 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x10a>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +
> +                       /* APS0 mru3 */
> +                       mailbox@80000 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0x80000 0x40000>;
> +                               interrupts =3D <GIC_SPI 707 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x10a>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +
> +                       /* APS0 mru4 */
> +                       mailbox@c0000 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0xc0000 0x40000>;
> +                               interrupts =3D <GIC_SPI 708 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x10a>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +
> +                       /* APS2 mru1 */
> +                       mailbox@1000000 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0x1000000 0x40000>;
> +                               interrupts =3D <GIC_SPI 735 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x12e>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +
> +                       /* APS2 mru2 */
> +                       mailbox@1040000 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0x1040000 0x40000>;
> +                               interrupts =3D <GIC_SPI 736 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x12e>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +
> +                       /* APS2 mru3 */
> +                       mailbox@1080000 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0x1080000 0x40000>;
> +                               interrupts =3D <GIC_SPI 737 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x12e>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +
> +                       /* APS2 mru4 */
> +                       mailbox@10c0000 {
> +                               compatible =3D "nxp,s32n79-mru";
> +                               reg =3D <0x10c0000 0x40000>;
> +                               interrupts =3D <GIC_SPI 738 IRQ_TYPE_LEVE=
L_HIGH>;
> +                               clocks =3D <&clks 0x12e>;
> +                               clock-names =3D "ipg";
> +                               status =3D "disabled";
> +                       };
> +               };
> +       };
> +
>         cis-bus {
>                 compatible =3D "simple-bus";
>                 ranges =3D <0x4f200000 0x0 0x4f200000 0xc00000>;
>
> --
> 2.43.0
>
>
