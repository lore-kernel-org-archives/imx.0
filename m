Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576514;
	b=wyc2wH009EyHZ8jCCsw9YjZzStZ5Vsk18u1/8KMprkEnbxPNS2W3OysUumAcK8R11AIL
	 TWKMv6ToQe3I+Y8+p6msRM99TP3V+tLbCbgHHXOSJcYkQhpdINvONY5pX7M/7HJboWW/o
	 4KGp76aJMQ4gulQXFJQJwiI/hKJZUYqlIPfjBObrgeCmWEH/2s6vjVxmiqWFZimDm8Nbc
	 3yhoF7//0D+F7T+1PnBFNrnrxta/xE/99woRwlpmkjuVr+KeWCJ52i7KRIIxPfyzKdFPV
	 yUIotr9/z2ehIOZFU0UGABxhUp/XSQ/r0CXBxqwAVBfrTf10xEOcG+XbTqbvNqPYSzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576514;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=64ilZX+0kyGY5uLUsOL0RowyDtbFJTjpIu+IYQZ9FDY=;
	b=SDJPcHjeSQOQezzRefOqBSz25tunJEDYaDtSdya9JvCi4zQINFgmU5GNe58y6Mnf7/Kr
	 bqTuA5KUtUI3DTxcwlKwhxDdGuma62C4jUo9upt19FFte8mrM3tRVYfIthDI0IVOUZGhc
	 SH8m1R+joFBm+HC1d7LkncKY/hiEQYYrcJHj8JQ/h3ALcFMeBdllHGeI/2955RzMOwLFI
	 fPhNhSjpqSp+xqxamLy5x7e7SgLCrgOJItfUnLYpg8NOGy+ftJ+C2Ksj5aGdsW8AbIE5g
	 q91140nGZF6GeXgH+G6bEjOSiIVrjxgpIzf0us1EMNVv1+KpxPNTs0a28W5EDSq0aJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WoXngiog;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4952606A32D;
	Fri, 18 Dec 2026 06:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WoXngiog
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 172211F000D9;
	Fri, 18 Dec 2026 06:48:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797576514;
	bh=64ilZX+0kyGY5uLUsOL0RowyDtbFJTjpIu+IYQZ9FDY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WoXngiog/ENi7t2w3ip2iVtIfCBbhtY7QSQ2+hSpyp+2URAZvTvxT/eBVFbb3wEC3
	 UGrJa8zQpI51ygRX/ca8/pHExwSKoq2WLaC87S/cA1Cmy3LDwEHU/9M79SgGHJsXFi
	 LykM1fPVP8Vklxw6EA6dZr6xzO3b3SA9n4JHAcBEyYQUNvQacv3lM0dbNuCmy2zeEp
	 GjiGsAZ467lr8vZrg/XyKrrN9uQEfS+hmov+sGfOP62J88kMfFH4v1HW2Ev4T0rOsn
	 VZe80ZoPT0Rw7YS8PSsY4tMJ3sTob8yqUYK9XQII6o37AHEEpVAwP9P94FlJPsOo3R
	 GBybQoxCViBnQ==
Message-ID: <sashiko-outbox-276852@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] arm64: dts: qcom: monaco-arduino-monza: Add camera
 reset pinctrl
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nihal Kumar Gupta" <nihal.gupta@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261218-monza_sensor-v1-1-b2bc4891c1fc@oss.qualcomm.com>
References: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
 <20261218-monza_sensor-v1-1-b2bc4891c1fc@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 06:48:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: cam0_reset_default uses gpio64 instead of
  gpio65
--

commit 00c7a216f506021f21ee58ad8fbe10d91483ea47
Author: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

arm64: dts: qcom: monaco-arduino-monza: Add camera reset pinctrl

This commit adds pinctrl states in &tlmm for the three flat camera
connector reset lines on the Monaco Arduino Monza board.

> diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm=
64/boot/dts/qcom/monaco-arduino-monza.dts
> index 51e536b6839fc..4315cb8f9ecee 100644
> --- a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
> +++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
> @@ -729,6 +729,13 @@ perst-pins {
>  		};
>  	};
> =20
> +	cam0_reset_default: cam0-reset-default-state {
> +		pins =3D "gpio64";
> +		function =3D "gpio";
> +		drive-strength =3D <2>;
> +		bias-disable;
> +	};

[Severity: Medium]
Should cam0_reset_default use gpio65 instead of gpio64?

In &tlmm's gpio-line-names, index 64 is empty, whereas the three flat
camera lines are gpio65 ("FLAT0_P17_GPIO"), gpio75 ("FLAT1_P17_GPIO"),
and gpio82 ("FLAT2_P17_GPIO").  cam1_reset_default and cam2_reset_default
match gpio75 and gpio82, while cam0_reset_default selects gpio64.

If camera 0 reset is wired to gpio65, overlays referencing
cam0_reset_default will configure the wrong pin and leave the actual reset
line unconfigured.  If gpio64 is the physical reset line instead,
gpio-line-names in &tlmm should be updated to match.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-monza_sens=
or-v1-0-b2bc4891c1fc@oss.qualcomm.com?part=3D1
