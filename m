Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972638;
	b=rcn7kS72YJ/1ALXGhdNVu19FaCKAh+7jj/gvDybAo5AGz9I+A7BWM+YWF7YzR8Mzlrwz
	 8tmMWAGWseCm+TFjyNMeGj10KiNkEOyX0HlV5KbXCoYdq1CK0O098sfRbyrSKVioWIo8k
	 TwJPQjUbDrWP9qT+nxjhfzsJyo/+ehZiKXoN/X4N6cC4dR00LZLV5LlN/sAVTvvOpLqFG
	 Kyf+m1cbLN8JlxQsSGTv1iiL2vmNgRikcqWxR/d7KPjBEhRlvU/XUTyrUMLzsdEXXhGp5
	 18qFi5qKAAZVguvrrbYbkrs6sP2LHrUMIYoLWxe0kfIDdAjSWBuzyhGKPHR08Pn7lTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=N2uyl8xd0qElcOf5WUHOuLaoQwNYcWy8690RFz0vdro=;
	b=qURYXiVyJ7bvQEC1tkAjQKiSN8aZDRvwSd3T3sHVoCDs3L6mFImjPJqlo5fLJs112Ygf
	 mMdjrD9eVtBLZgu3/uBsCfdJBzqB0fMXIbpnobvoJr9femkiR3WA2pzCyEa1enJe4XycN
	 r/0EO7aH6sH5MSZq+ogSa//xGNBf7RkwM7ZMzdNbzw0Z3qIuYIGGI1Hr98XzVJTOZpu90
	 96MWpxs8AlpHJveLRHVCxc06bLSZIHaUI6QqQWDFz7sNUQ+MCt4EZkTq50Cl49jaH5D6J
	 RIetkeRocJUBzAA8J7iR9kUAR21W7NpWrrAdeE0woYdnqV+Hm0imlyDZaO0HgEDV4Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QqblSwbY;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4274606A31A
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 20:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4274606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QqblSwbY
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so8863255e9.3
        for <imx@lists.linux.dev>; Tue, 22 Dec 2026 12:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797972636; x=1798577436; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N2uyl8xd0qElcOf5WUHOuLaoQwNYcWy8690RFz0vdro=;
        b=QqblSwbYHJIfPP9ZA72ydmb7OFwW7LarmwQqb84zZmQc/56G1PjB0XPRab7YwNs0e7
         +xVIuIdkoktilC7zLXE3WdODoNd67RK2IhsGVcZkFC5Q4qoZxN19+FZseN3CBhqx5RX3
         AJODcftvZ/pLbkcdoxstAJMKSDXzcMzhStrCzHqRn8vqcB/rw5rSw9v/+NgAvKPrjOIE
         xJyYP9mKbDIBdAzJA3qAV9a7VHmAPAQlfCtUscmuRMGr0JEINpHm8d5Zag54xXJA8Zqe
         1MwIiD7qi3PWWA7GSRnZaT07JI3JDbA5Z9pmGLnLHb+xi7Yp6ryhe/vD/5Ps0qsihyhD
         bcCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972636; x=1798577436;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N2uyl8xd0qElcOf5WUHOuLaoQwNYcWy8690RFz0vdro=;
        b=O+S2L1EUYMu1+bJOlMLJhLNSX6TWRIj6KBk1eAHRQ5V9uK4Wifz2d2LEiR2xICFPd2
         hfwsg6odzvksIqqJ65nWhUlEQ8q+coAOl4oCmsP5zpBaxbEFmv1PHPRzTRJiDAxC6GV2
         TOmd/jIVf8HZz7xqHVjIXCQFjaEYIPirsSdBMx+BpTISS0T3Cy7Qlws2gKlK38eHBofK
         6DmE+SAkanQZ9lvFQePfGWPwv7NRw2Rmf5HmuQJuXywjce8jJA8X7F12WxxAnu7ZNkEU
         xW2KCtc4WL3i/o8BdcZsAdPAxXivq/MfwWdz0ylEGgMTvRSLQ9PxbXhr9pgHBkDf0OYa
         YNaA==
X-Forwarded-Encrypted: i=1; AL+hErGatfcy9buim1ISs6nXwuXMhyCwkOAoc2/FFnDh1Z/jwjUJEVSfuBNPo7stkQXjmy3LQyk=@lists.linux.dev
X-Gm-Message-State: AB4q+uHUh2Errw/XEB9O6CWsPyZfvBxrF3/luUg+8Fc2b+nhDJS8e8zW
	tj1too2i5yAn2JyqX+KJkG3Jo7SLsUEXLVU9j4vp2kIDn+ikbNNIEGICHWXrI4oXdPg=
X-Gm-Gg: AZFdTZc/MA3wG5moW+Hpz7PNTez7jGzdJi4H4+XS7PFU48qGRqxIM0AwVV4UVW9xxT9
	A/5ZhhhmnD00AoQHHpGDRnlcCFw2YoR30/SBGc4EuAA19uxTWaJcDLvaQrmREQeyyhDP/kq1lq/
	vXTnDSDaWE5PwW9tX3OFEFGsgIeli4PPNfIGtQSOJ2FFFB1MsMO++rkZQM7KmJ9EdiLDGNwlUea
	WvA2cWd7PV5fRPWmV6pk6oCFjjnvMzg72LjlFiEN01Nkc6u4i7Sx9Ap7V1KgM1WNFkaQSdJEGvA
	AgkRMHgAmp4oHVmooUM6ZNjROzfB2BgP5T9cWSCM5TShCNFM4KGGSA83ny5O5zsauWQoX22uPdm
	s0+P2ei9XC5QKNrnIu/NHs8p2+XjHAifiYG/NnAAtW4zM+6U4EcfDY4uIh2Cz+82GW1F8BpDWaa
	PLiL9DOGbDgiKgD1I+8nyLslZ2iA8r5kYJo/JlLrl0qW6+h/TMujo3BjMq4HRo5Mf5F82jsjVC3
	/R2RLQUF1tx1Bn1aa/jBvELvUuhWllGrYGrgGjQB1Dbe1g6i2+50/+Bhw0NFETQIXL2vibCiaG5
	P9aPaYPvxVwFSbxxz91RQHJW2doNSjq6DKxJMH4Y6Jaw/QJNav2ctz8=
X-Received: by 2002:a05:600c:c83:b0:4bc:38f2:701d with SMTP id 5b1f17b1804b1-4bdcf8a0cddmr61525965e9.12.1797972636152;
        Tue, 22 Dec 2026 12:50:36 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef510accc5sm26651213f8f.59.2026.12.22.12.50.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:50:35 -0800 (PST)
Date: Tue, 22 Dec 2026 21:50:33 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Larisa Grigore <larisa.grigore@oss.nxp.com>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, 
	Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	Asutosh Das <quic_asutoshd@quicinc.com>, Can Guo <quic_cang@quicinc.com>, 
	Pedro Sousa <pedrom.sousa@synopsys.com>, Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>, 
	Ajay Neeli <ajay.neeli@amd.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Peter Wang <peter.wang@mediatek.com>, Chaotian Jing <chaotian.jing@mediatek.com>, 
	Stanley Jhu <chu.stanley@gmail.com>, Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
	Heiko Stuebner <heiko@sntech.de>, Orson Zhai <orsonzhai@gmail.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Chunyan Zhang <zhang.lyra@gmail.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, NXP S32 Linux Team <s32@nxp.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org, imx@lists.linux.dev, 
	devicetree@vger.kernel.org, clizzi@redhat.com, aruizrui@redhat.com, eballetb@redhat.com, 
	echanude@redhat.com
Subject: Re: [PATCH v14 14/15] ufs: s32n7: Add NXP S32N79 UFS host controller
 driver
Message-ID: <ayrhfWe9YcS5ggNy@monoceros>
References: <20261222-b4-ufs-s32n7-v14-0-3de35659645a@oss.nxp.com>
 <20261222-b4-ufs-s32n7-v14-14-3de35659645a@oss.nxp.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="26wtxk5j2ktwlu6c"
Content-Disposition: inline
In-Reply-To: <20261222-b4-ufs-s32n7-v14-14-3de35659645a@oss.nxp.com>


--26wtxk5j2ktwlu6c
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v14 14/15] ufs: s32n7: Add NXP S32N79 UFS host controller
 driver
MIME-Version: 1.0

Hello,

On Tue, Dec 22, 2026 at 12:34:04PM +0100, Larisa Grigore wrote:
> +#include <linux/mod_devicetable.h>
> +[...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>. You can just drop it as
<linux/platform_device.h> already gives you of_device_id. That way your
driver gets less unneeded dependencies and working on removing
<linux/mod_devicetable.h> I have to handle one driver less.

> [...]
> +static struct platform_driver ufs_s32n7_driver = {
> +	.probe = ufs_s32n7_probe,
> +	.remove = ufshcd_pltfrm_remove,
> +	.driver	= {
> +		.name	= "ufs-s32n7",
> +		.pm	= pm_ptr(&ufs_s32n7_pm_ops),
> +		.of_match_table	= ufs_s32n7_match,

Don't bother trying to align the = if you don't do it consistently. Just
use a single space before a = and not the tab and space mix you chose
here.

> +	},
> +};
> +
> +module_platform_driver(ufs_s32n7_driver);

Typically no empty line between the driver struct and the module_driver
macro.

Best regards
Uwe

--26wtxk5j2ktwlu6c
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsq4pYACgkQj4D7WH0S
/k7PYAgAqLTNAG2frv8awollAms3Ll4ImdsdUrT43OpSCcn2zpDumSuiWQG1SJLO
aUKtsojU48bELaIz8NTiLr/TNN6g/SarzwEOG66eOtqwFA3tj7eCPrisXucMcILC
jVlJxGedzpGrBMxKQok/IHtacpr0735TyUC8iFsaqtZafCE+wJEoyCtNuuepRBFG
og3UTpVFZTAfth2TT/EzHwVpwUq/M+lDLZgJnsVV7XTf0kxWhlaQmpqFM8ONsTBo
lU4f1gkktu3+Q55suJwbTdQIc0xcfSpNnIuB5242peYO2SC0M4fcHlr5LbXxDxXv
JUgcN8efHATco0BAflaH83kGBABl4g==
=L+bF
-----END PGP SIGNATURE-----

--26wtxk5j2ktwlu6c--
