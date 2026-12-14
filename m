Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797253864;
	b=FtTdcGaV2kgFDZvOfuOtHOnTnrM3L3VRy7N54wRZMppt6GqLXsFguNHIYfVJtfYyVwEu
	 7U7PGc1fw54M6/z0vjanoHYYfCMcSythQ8yhFEAtrYFdX57AAD7QAoV9LgD+WhzR4bjpT
	 O1mVqAEDK6GcYeqXoZSx1WVJzkyFxMyS9gWWdu46+0Ip/qP8xJRtJOLNV2x1AYdD4qaOv
	 XO4oC4yG6AtVM+2qj5b1cZf3Ao2j+SbKxJWKo7WHX8XmZANdNPTlMuCs9NyRW/74KkdAC
	 P8tHEbLMS9Bm3iwU/ZIHduAxKpzdtf934viPbo0+fSEiHhdDLSa6vLrRP+ImyvWWIxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zw2ufzOFwgzJn220hhMPAsr0gYpuERXI3qqyKd9qeDI=;
	b=nUPFSCe688irkAu4crzu9sNtjFDjSM9IZ4y/mdaEhP/TbcL6e69tdq38MIz+ee7kiPFS
	 F+9mNA9NFmDVGvMR8bXSJgwHvdH5TScfKudMRoQS021Zv808S07AhkFh7jSJtFs5Oly4+
	 qh6rHCRPPComMlrcWKEci+aPaNXjFpVHSVrgqksvN35fkEHgk78CO7xFxU+JpGD8+jl+R
	 YL3zfGZxPUWI7DMxyWF/7ltZ2ZMXcYhFIiBgmO1tVTQL2lJCd5uz6ckO8unXkyBNxF3Ut
	 cnaDtDzn4ELCnxl/fkGOgByeYwMhTnVHcGJa9Jmu0s7uIfpg3b/e6UtYjLl6NtvuXiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bCgQz8W7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09B2606A33F
	for <imx@lists.linux.dev>; Mon, 14 Dec 2026 13:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A09B2606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bCgQz8W7
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3a343c47bso2175007e87.1
        for <imx@lists.linux.dev>; Mon, 14 Dec 2026 05:11:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797253862; cv=none;
        d=google.com; s=arc-20260327;
        b=QWu5Oolf8C1Vs/yM14PgDInd5ccVm1WyMbsQQPd1sgC/AYPuoh5sXHATihFCtlVTRo
         cyrA5m85UWSmifW2fMHpBILE0E3pyxFR5h5llScPXrqEgWXRC3H+qXHcRF7H7/3/QEt8
         N2wvI3RTg0g5dFD569/QJBSjbMnb4upDEwWqhLuik+E4oTL16muF59rndgo8nOb8PMrJ
         iOMfwPp1HvqKfJpY6Nd0HPWbO3NBH0IynIfMck8mPOs5lMPGbl9mRC2OgWX2YT3UyO8R
         r3kcBh4WudFtYk3tuHOlbsoEgX5KTW0gsPcsFdy6z+agpD61sqm97CPqGXlr3IZPT0em
         jpZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zw2ufzOFwgzJn220hhMPAsr0gYpuERXI3qqyKd9qeDI=;
        fh=4Dr5AChwcH5SMI+JQvg3OJVzjwFY+SNs18aYwRCpxcg=;
        b=L92ghIyYVSb8zOEykQzb/hqhpy5YGOcZCK1k3OHFpXXFvZ/kZyRCgyj5TAWiNVg3Pg
         Z1lgXK9pvYarjT+6RpEeGGOHC5lZXbuqXssftR/wz7KYhFnjjzcWL7skecLCinU9ngEZ
         Ql+KwyW8jaIXDdQvieAA1ty67d6pvH0zAwT3gC1jmOgAMbPwNBeTOL14vkfqApJtzQa2
         EG2qR1AyDvXZgQrY6yyVtlnq6hjVsAEKSe4a++rpq8OyZowldVCwp/5gY1KoLwwNt6Kd
         rb2AefPl+USAofoe2bUzrFcaskT6yfIWlMIXfVvAtt9rrd2ghUeE6OqLTCZkR0J1pP5Q
         SB2w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253862; x=1797858662; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zw2ufzOFwgzJn220hhMPAsr0gYpuERXI3qqyKd9qeDI=;
        b=bCgQz8W7Z9cHk+at1bQNjhHah30IyHTab313dak45Jt0jAFj35vNTDWUBkgN3zZkTA
         dFkqWcC5aOQob3hMUmHvJH39oXAU/qJYO2CBXewMZOnVBptCB/PchNU1bDIzbv2Nb34g
         obym6E+MuDLq04OoCNu7O9c3XVgMiX0WtLFKH6sbtsYiQhOlhhxgY4XrGhK40wtcwEnr
         vzKTgURosG4qGdL58sNe7tQhnJRXcCjiKIg/gNEoGMqYStT/v9q9AmEvrmgEUxcmRHG+
         zszR8Hity04I30c9I2am49JuR4vuBIfgmTNFwNYJp7BIL5vD2/vk0aCRajsd4XH6Lj4E
         z1rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253862; x=1797858662;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zw2ufzOFwgzJn220hhMPAsr0gYpuERXI3qqyKd9qeDI=;
        b=ejLO9gpGIZ25mwZJtYyCBjaVOl0uLtZ9Obml09RdECg7WWz+tP9PfVVTvHh4H+k8Nj
         8PjEbci/apuTvlVJIOmLBUa4rIt5tYhKfKYrvXlL6fuGQgjrZUkGgu5imbTEUVV+LM4L
         y/7EQX80VUWbA2QfHiP6WY50u6CZA3Zikeud8BZsiP0bLFc6SW+h4BYwsB3FurHSYDt8
         DN+C+QS0Ca6KGya+HPOKAIs5/MawxQUMreIgFi117G4KSrHLvYv+JEKZT2rSFf0bevBx
         mDvSwqk9v3CqGyJz0ZL7nl73IZMu4xvEzASyChjzv8jkmks1h2wt//g/6q+w8eWBVIaJ
         OddA==
X-Forwarded-Encrypted: i=1; AL+hErG/Gto4WUptlblttzYeBuQL7qiXnjYLO8Xca8aUGFWBYGNAXc6WjMvkwvG0DtJq50o3vNM=@lists.linux.dev
X-Gm-Message-State: AB4q+uH+3br+1BUX1eVLjJby/ldsMG2pMVOAGIWl0D7HqZFiwqcYGMMZ
	X7panWiv+QjgIop+fhWgPwdWs5IG8xC+iT2Foazl7bBjbhgPg0CdjxPizdTei+ZMWXtpZGPDWhp
	ZgSYeC6WYFgk8jJyp9RtU824ueRnMXnh2oA==
X-Gm-Gg: AZFdTZeXbxXqil0BAYmmnuBFbN9svfuCXFTc0CG+Od8sMO1t2vsLCCGJqiMX0S+2xwN
	De1ntYHGlCjY/0lekvhIugV7pJzg042hU8sRQycceoCdFnXvkCMawh8RV9cl9vFGffMFB3jqdCu
	LHWt0Zziqc2ivADbJ7Q3EqdB4QVp6Yu7Nemp90pF+QnrK2a+pgElxaLiHwUsWvlqQxwPzJc2skI
	PC4arqWasSbQZTlCtpIa+DvFwyvzecvMGQ0HlaY9nUZEhWeJrUylK4FEuCAWNvsiyMPy88YKcoO
	tW9Cu1qv/bz/bWj7DGAMZhcL8RuZ4I6ktjHIqNQINmGdVeFRwjkn4IvhlSBfd/Q8s0t3OY6rIN0
	Hv8n6/WYUy+NnhJ7Gwdil0ifBviUSqENYd7iVDYPs0Z2x9PPQv19ARoU0ywZ5vd8wIslqxvij5h
	17uvp0q3T9bS3alv9rgy2ddBYxFA==
X-Received: by 2002:a05:6512:124a:b0:5c3:94a3:883c with SMTP id
 2adb3069b0e04-5c51836048bmr1650657e87.4.1797253861539; Mon, 14 Dec 2026
 05:11:01 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211151831.898287-1-festevam@gmail.com> <20261212084842.1569261-1-peng.fan@oss.nxp.com>
In-Reply-To: <20261212084842.1569261-1-peng.fan@oss.nxp.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Mon, 14 Dec 2026 10:10:50 -0300
X-Gm-Features: Aa3M54qA2x0a4PkUjFjLr9u9cVgd_jRVSZkYSpoKZhxi4tSOKCmpGO6Buqq8Yyg
Message-ID: <CAOMZO5Ae==w4TtAEfy97VfuH_p3=VXKO_sgrQCnzMzn1nO-0XQ@mail.gmail.com>
Subject: Re: [PATCH] ARM: dts: imx6ul-var-som: Encode Micrel RMII clock select
 as <1>
To: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Cc: Frank.Li@nxp.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, stefano.r@variscite.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Peng,

On Sat, Dec 12, 2026 at 5:52=E2=80=AFAM Peng Fan (OSS) <peng.fan@oss.nxp.co=
m> wrote:

> Per the schematic [1] [2], this board is not using 25Mhz for phy XI/XO.
> unless I checked wrong schematic, otherwise this property and the
> rmii_ref_clk should be dropped. The XI is driven by SOC TX_CLK 125MHz.
>
> Stefano may help confirm.
>
> [1] https://variscite.com/wp-content/uploads/2019/07/Concerto-Board-Schem=
atics-VAR-SOM-6UL.pdf
> [2] https://variscite.com/wp-content/uploads/2017/12/VAR-6ULCustomboard-S=
chematics.pdf
>
> Same to enet2.

That's a valid point. RMII is driven by 50MHz, not 125 MHz, though.

Stefano, please confirm.

Thanks
