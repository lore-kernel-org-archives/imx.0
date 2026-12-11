Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796980224;
	b=CKuNHbvy4QxHf8kf5ahIRKgCtJZgsvORH69Jx5Juv2dK5/geuIYowAA4O+FncHkCetAE
	 yAE9lCfUNoue08or6oxe1wW7O8mVCcfKndjV2n3l+JX9dW2lPu7OBFAx+86WrrmNP32Lq
	 6aA8M4V05YVH+ZCWPizPdl4/vn4/q40kh1YfzKU9tHkK0BmVjvybnMYARqWZu1IDew5i5
	 vDtpqQfXBqYSB4DSNK8JJW4TR1DKY7CNsguet/Ht/qao43TQ/8iOEj9KwXgXWGGFODXaS
	 1Trr7Ql/lRa4Q3mw6XnaXV1fMI6CisCn+qZO+qhqWFgdup1WRSe/Uze28yOYc/ZKoIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
	b=K7qrxVrKBlb+9bJv6LivKaFss/+yGXkUsYGNU1gtPMNmfvMPmM2d8408ykOlarLDD3H/
	 0rcl8KaGjKq/XsuTS7QadGyebdUnTz4HnF5Qtq/dfzVOs8ndxKVwJJsKLBmmSLMIdYJ/s
	 Qnk5rdWT27udY8S98nmiPMG7ljPfK057AVR2oTM3p/QzHn5bRCyUthoEzLrx9U27rnyCU
	 Rgo7EcTcblsuCaYCsHzDIHxyXyY4U/r2vSQa8HPC/b7EcyRNuNJPkSeq0opwUfptcx+q1
	 9F2pglFuD2wMcvQbIPxEOTiq0CSlpJ/s086mOzb2vlfyDhn3I8BnO/qtE++/hzJo7GQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=SICU1Dlc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE95606A32F
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 09:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCE95606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=SICU1Dlc
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c525b413cceso82821566b.1
        for <imx@lists.linux.dev>; Fri, 11 Dec 2026 01:10:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796980222; cv=none;
        d=google.com; s=arc-20260327;
        b=rXY4lIF2Cjif/XjbMpT6E1ZubWO6uOL5YZLkLRaMmO0CvK88TkgVky0BicTLUKT2MI
         gKGcgKIo5BKtNIkH0bZDZcSmAwx5dq/Uz/F17mBKKBFS+q/g7htW+McyfmSCE2AVRhbq
         2AM7mqr5o5xzbdgSA9F1MSMWTH2Q23DPb4UjfX2SaFP6irsfSc1J4RBK2GZSgW8fo4T7
         VvxwnhZKqTocj7PgGBz1f8UfmC0Aq1Kt+kSka1BrpiIMdJlQdvzxrrDBBTh5xut9ujmR
         vOY54oJVqIRMLEwI3F2TTMdyY7YYE9yv5Xp1G43kqT0lriRxdihC4/jvZIJ1+hj/r8BG
         Jx/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        fh=EakVkw5jKCMxgVQCigwxQOXS23NBuNM4iEwIOyNYb5E=;
        b=bQwsyTzApgVW+deXBFSzXXTYmKxLvxU1mLUv3QJvIZriz6x32agQUqyj0wt9387dJ0
         MqWMaFJpYuv5WG9o2jyg7JQYWV+yDQdrBTgFDcOyUhI9GhpQZygV7uM/uxz9a3/lAF38
         N1FPfGoZ4DCzxVAF0mTwaJDCMvQ1u2SEIYE3W7eQ/Zbdxj2fluSB/h9Fq1qXFxxgrCJR
         sQV/al4s0JgdOgKQPciFadoSIbVDRCkiIF2q/yvNqvqJBeuPC3z49prhp6QC+26SRWZT
         uBOktHh8MlMTGDujrL6bltFnxKBxqCpE0BkbrSuelf0BEcBcerCzrmrO2GWFcrEuEHCI
         Uq5w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796980222; x=1797585022; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        b=SICU1DlcOUCGVFGPrSLD/H8TR1sTS7GDyDs0frTx5niRSNwb3Or4yKVJvpj5rWelEp
         avlI8gqrUXBmLA03S+MMi5J8nTB6BQ83bJH9cI9nxHnYL8kLjdy/yb7bxGjXv35VVhoP
         zS78nz4wO3RuXiLy+xQYzyOlSSmv+MdBtwKp3t5V+KcyrWskeiNemTxbDABzQ8OTPBiQ
         z4mmgLuCVtMCqOhCX2HwZj+Jd3WXhEMP1ncaPI7wJ3FufkMxjVCcjNNxomBDtHpG6pRB
         KMgyFkHYDJD3zbUBCBf6bB5TPRa0zeUTepFS3JxKGy0xOtOHR7gVFOmgvuHFJVHpUev6
         ltnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980222; x=1797585022;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        b=sbq7nKVVolIzyrh4GxD8WXGrjhB+7XViyQ8Lo52P90RlLUQdiTVXhczv+8WBQcKdp1
         jydOy8MzVWhGFPNnVe1yFmqwuZhXy6E663RuhftOAZbiGZ/wEHkh7sCWWoa1/4ug6k0m
         06viPvViE2Zr7Q/LSYgwNt63WoRYNl0MBVMlYF+K4JHrbaeHYyttCOYfqv9/GXtaAilC
         B9L+RLvAfD4OrNvrF2ubmT3+6G2YOfSc3ANijxeQCS2oJrWS6tN3bCIjw39pmM/V7lsJ
         T2Ug4gTqYHH4fGltbUXdp/L/RCZN9MxFlsad+BBctGa7kHqqZtlwDeizjQSQJ3xHZ8PE
         eEcQ==
X-Forwarded-Encrypted: i=1; AL+hErGAplYq+xoc1fKkzr7/jQLN+MJsgiHn8gGr2+9GyyYJIme8br7GSuiUZ4KCS447cAAfHcE=@lists.linux.dev
X-Gm-Message-State: AB4q+uH/dCE8e1bnhbcO1YG934oPb3yzugdrEEmw0KoSktBMqLQrehES
	Homr5EpY2LEd25SSjZlNElB4wwtdDnlx3iwyYh6nYhqa3TjD8MsYLlBLqOZ/lYoTjrMQXa5nw52
	NfAwUJgreKZDbXqxQwrRV61LEdKRQRCQz0xqGczVfQg==
X-Gm-Gg: AZFdTZfnag+ikuswRXyDdG8KimeJJJXSqwoUjL9IxAsW1y7XyazBKJzx/kY5xssfKVN
	YxCK0KKlZZ5nnAkkPCHAajajM10W5rw0yuaplTT3m8bX7tdvhM7bxCwEkA/bWy/FKrlUSlOWHtM
	GloZPEV1QJ4sZDyPG7ZAMwxPP2wmZB7B1jn+3xtT0hT39y27r/9RqhZeAD2SPoI0bw9/2FVwVWz
	XjCw5q0YdCbkro5/EjN4ilAxykL/XIdCYNDbK0ylI/ZSMYpqf+Hfwps7Ibcd5HqZOpqexUjmRj1
	SolZPjoJyFBOGb4YB0ncjJc98esPWbyP3KRofa/RRm/osN3A1S7RI+gMc/dEH1XMqvM9j9POWbU
	LQ/TRaJ5GEMmtLAhnjyNBGjV2XsxVcyS6wkeBicU9PQ3EF7hsqUY10OQwV16ZMtulnSh0EQOeLp
	dmdqWjV9Nrn6LgRhw=
X-Received: by 2002:a17:907:1ca6:b0:c55:48e6:d65e with SMTP id
 a640c23a62f3a-c55d11832d2mr117359066b.34.1796980222192; Fri, 11 Dec 2026
 01:10:22 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210-rk-dwmac-shutdown-v2-1-712cef3a9764@flipper.net> <3261c7ae-9fd0-47ad-98f7-0acfd77f17ff@bootlin.com>
In-Reply-To: <3261c7ae-9fd0-47ad-98f7-0acfd77f17ff@bootlin.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 13:10:14 +0400
X-Gm-Features: Aa3M54rvlOczYqxT9M0pokKvRL9DK_2gin0uIv-Gh1W5u17n_U9v6LQKilQPzkE
Message-ID: <CAKTNdwEZMaXtS+qdG7Z=XqERJvVWcaKaCX+inXMZ2gb2TfCNwQ@mail.gmail.com>
Subject: Re: [PATCH net v2] net: stmmac: Stop the DMA on shutdown of platform devices
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Roger Chen <roger.chen@rock-chips.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Keguang Zhang <keguang.zhang@gmail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Romain Gantois <romain.gantois@bootlin.com>, Jan Petrous <jan.petrous@oss.nxp.com>, s32@nxp.com, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Emil Renner Berthing <kernel@esmil.dk>, 
	Minda Chen <minda.chen@starfivetech.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, Fu Wei <wefu@redhat.com>, 
	Jia Wang <wangjia@ultrarisc.com>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Giuseppe Cavallaro <peppe.cavallaro@st.com>, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, imx@lists.linux.dev, 
	linux-mips@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-msm@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-sunxi@lists.linux.dev, 
	linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Maxime,

On Fri, Dec 11, 2026 at 12:49=E2=80=AFPM Maxime Chevallier
<maxime.chevallier@bootlin.com> wrote:
>
> Hi Alexey,
>
> On 12/10/26 09:42, Alexey Charkov wrote:
> > Close a running interface on shutdown, so that the DMA stops before
> > kexec hands its memory to the next kernel. Do it in a helper shared by
> > the platform glue drivers, as none of them but dwmac-sun8i has a
> > .shutdown callback and nothing else on the platform bus stops the
> > controller: received frames otherwise keep landing in buffers the old
> > kernel had posted, until the next kernel probes the device and resets
> > it. Leave the PCI glue drivers alone, as the PCI core clears bus
> > mastering ahead of kexec.
> >
> > Don't rely on userspace taking the interface down first, as kexec-tools
> > does by default but not with --no-ifdown, nor an initramfs loader that
> > issues the kexec syscalls itself: on an RK3576 board with the link up
> > and LAN traffic flowing, the next kernel then fails to unpack its
> > initramfs ("ZSTD-compressed data is corrupt") or oopses later, with
> > frames sent after the handover found in its memory.
> >
> > Leave an interface armed for Wake-on-LAN alone on power-off, as closing
> > it detaches the PHY and asserts its reset, while a running DMA is
> > harmless once the power is cut.
> >
> > Hook the helper up in every platform glue driver, and call it from the
> > dwmac-sun8i shutdown callback ahead of the PHY power-down there, which
> > leaves the DMA running.
> >
> > Cc: stable@vger.kernel.org
> > Fixes: 47dd7a540b8a ("net: add support for STMicroelectronics Ethernet =
controllers.")
> > Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> > Signed-off-by: Alexey Charkov <alchark@flipper.net>
>
> That's better, thanks.
>
> However I think we should split that :
>
>  - Send to -net the new helper + rockchip using it, as it's the one
>    you've tested on.
>
>  - All the other glue conversions should go to net-next in a separate
>    patch (once this one is merged in net, then net merged into net-next).
>
>    We can't test on all these and having all of that in one
>    patch will make a potential revert break RK again.

Sounds good, will do. There are also some valid suggestions from
Sashiko, so I'll resend v3 for -net with those folded in, and then
follow up with non-RK platforms separately.

Best regards,
Alexey
