Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871191;
	b=OPrPGqjFHQljk83y3OenCFtV/B3ekfhzCEiXgyulUHQAQTEKK+Pv5SXAI2IRBxTGgKlD
	 7nxNvq0IAvAio5GImod2660i+a3pAovxSWjdOYG6vQfhe1zdDpl1JxQ7Orby7T44Y5zsD
	 kXvMX/tobLqXotH8XwRB5bODI17BzivOFx0puRYOT/fSRTI/aGZEy2tlOyOJZXynU7gVr
	 mZCWoWaoIJ+SVCo8AGjjSaPk4o0IWlo77e/0SmXKBgNcfwqwUN92JVtX0gBcyHGm9mgM+
	 00bS7zbcNny2+4xfuiGWFWC3di9xEGdPcHTzoDD90y3Bl7pbu4p51gAEak3X8+jdCpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=e1nzZ+i2IcgB1TanvtASmUyjp7NfEknOFmTlXJtQEK8=;
	b=hKvylQWgtaWErdhauGwdAANklYV5FX7QALTKRWPSCAvp2XoN/x3QCGHw9eblf22xLTDM
	 2xR4GCO0FaOL/+OyWHQgH//WMCmZyC7/b0dPgPne7Xf033yaboYRxll6kvepnOvgSuhU8
	 LwvW231UJQ21wQwatXwD/9da9XzczTDtn/0DeyKYVepq+Bz68g50CdkoFYxbf2faYZ2YF
	 QA6VSRM0wSu0Xf6gj11GLuEzPu2r+g2ihNVfypQmKRn7IgMlfhyAeac5IBXpwy2yXRFkV
	 W67DV3nD9UVjxqjfuIEiGr/hTqbpjfy0dPu6wKR2UdIuoqCMC3VlCdh9bEr53WlvwdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b="p/dhTHgA";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A64F606A333
	for <imx@lists.linux.dev>; Mon, 21 Dec 2026 16:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A64F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=p/dhTHgA
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-681d7999c8aso1571783d50.2
        for <imx@lists.linux.dev>; Mon, 21 Dec 2026 08:39:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797871190; cv=none;
        d=google.com; s=arc-20260327;
        b=GKugiOCeoDeg0LiRE0AQe1UGobLiNa8JAYd7wMDWC/lbgkhox/Pyf0UazICPPC6tiV
         2V2cZmMtBDAJ0lyWmGXazls7oDEpzIDZS6VCZGym0hH+d6vpa/X1SQyvJ77dj3kIzrmr
         YPT4r2Qn5puLF734UC6DhEUbE3BsvckUnd141+ro6J5DFd+NVVD/f45/yfOf6P6jSZHS
         lFmt7vjASpEreRY1/yy3SkDbiGBOuZJeR7H2iNjgwmf72csa7G65Dt5LhrbPse4cSPk4
         M7Jzbgb8zQ/k9D/Eej5aMMIxsRQJ0PVuylWeNwF7vKlzzxlWF9te1RdsMosqjq1uWnhB
         qYYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e1nzZ+i2IcgB1TanvtASmUyjp7NfEknOFmTlXJtQEK8=;
        fh=RFezuq5stMkHP3g9XXTmo+qoXUPYxPLqfrasmE2bTWk=;
        b=Z3AZEdt32PxmvXMfx6iMfI8UVbI3KXef048yl0WiRrFAXjMwlu/C4hHALLC1qNgVuW
         JBJCe3UkYUPCX0N2WqqfUe5jtIeRPAccQpehrc66W01+b986qG9i9jJ2ZZ884SFsppNU
         SVKXzsX89pmpQMfjDOnpkkru4oqBf/vHbcPC7zobrbtZS9z094yRsWlCa1Sr/luZ+9fS
         Ll2LIVqSkLjdByJUjbkRnX9xWS8tPT0OthzdLq2R2ohuy2tEzVHSGXBn0Q53Q5P6K8Pa
         Oj5MfapNi4z4izT4khTvgiwJptyiM76oJJ94Y87d7ZnuhOkhT2ZCWVEygqoEvkGS8vQj
         y4tA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797871190; x=1798475990; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e1nzZ+i2IcgB1TanvtASmUyjp7NfEknOFmTlXJtQEK8=;
        b=p/dhTHgAdYJT45xqWoNtHwmNOtyR2m3CDUGYB9Es7ej3uJRS/4A+yIVQnqHXRJDJHQ
         liA/7DOcSgVj9NHCfN/LjhThxIVYEluMGlziMnY9IUYpIsAnj6/IFgtM7b13/P5rPBhN
         aGBWePZwjP+fLqq/Koman9XsT5sdEJXJMiKxc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871190; x=1798475990;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e1nzZ+i2IcgB1TanvtASmUyjp7NfEknOFmTlXJtQEK8=;
        b=xs01p3Iqwhn3fHzVsgk3yKA1MOY0W/hg2CU+HcswxTe+bWz/KrERHxdoocF8HD4Blq
         VyJdWSXIsjRHN276eyMoH2lp72mA5HL01E0PpY/4rkEeE9xTcCMMKzSREEBgB162k3e+
         1i75JGvR+DBfzNNqGBe50v7AVc/4DS21wFB4IwP+P3QN6vqH8WkxGgOCABVVIVx4AmTU
         adCuFgzMsQZVOW01sfBeHLQQo5rOfw/pDEL7oUGYlS4dGV6X7oc/Zo5AHXXjbTvgyDyl
         yAWF1RKUQ6xVY+eKcqHWtq66OmO3SFRi7JnSNN5c1Ehg2r/g6qAe2PY8V+oT1Knd7ABW
         BDew==
X-Forwarded-Encrypted: i=1; AL+hErGtspDVcxscbSf5vOtrk/xYVwToBGK0T3vMjFh+qOL7skeGMMO3ITxX1X4j1LvypAQ+H/I=@lists.linux.dev
X-Gm-Message-State: AB4q+uHqkUsEV2cwVMgjyqU5Z2BZ9Ee8aY9i3p2aYFCTSIMa986m6cAV
	XCPbQugj9ycm00M9YlZ4RixA3EYSr4Zkjvn7HrP91zAxSB1wJDeJ/5xiOcE9JI4VjWARtjFAdyv
	VehtB5H04d8CHTsFUKCnLs0MbgMPwjsvRW8WzMBIqbQ==
X-Gm-Gg: AZFdTZccE2m3xETtqSeBQEUDssmKi4CKZQOMK64iEkAPC7Q0GqSlqTphFDE3pLDXxgb
	EHarD/bnXSc+YVzU/S5Mfwh9txznBtWfAe9PTIwONZ0COeYZHNAPh8GqdUynfRmPupZ+6YS09dM
	eMlzEzFalmBtFj9cXz7/l+maHgF4GLD+AMK8mjAl6mTNjAcQaN5z/sBt8nLloXEYKH8EfBWXfNj
	UZV5nYN4ZzwaZxsD1lJoy7PDi2O6My8lLeTefeINNH4+/uzVnmnAsfkftuJTbcwnY31UmrNyxzr
	lisPEa9nZrPDl/nO7Jlg2g9hwRT3zHdvCnQhylDS5qv+p5lEolfHzVcdPY3ygHLYKhPtQZgUJPe
	TE9/+lTlH+s0/H4MB4Cq1gYM3/RJopDodh/FORlPGEF3rdHuitdvwGTCAvzCcB0Uaue+a7kinpT
	vqz4PfcMlL94V1bA==
X-Received: by 2002:a05:690e:4396:b0:680:b23c:6eae with SMTP id
 956f58d0204a3-681da78997cmr1037481d50.68.1797871190398; Mon, 21 Dec 2026
 08:39:50 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
 <20261221101846.GO7232@e132581.arm.com> <20261221-new-sage-elephant-bdcd20@sudeepholla>
 <20261221115957.GQ7232@e132581.arm.com> <20261221-comical-righteous-anaconda-f6c911@sudeepholla>
 <CABGWkvoGch4tV5toNXPzu+L+J56YTzkHnPxV+RGaXWUONDYG7w@mail.gmail.com> <20261221-dragon-of-splendid-renovation-dee2d8@sudeepholla>
In-Reply-To: <20261221-dragon-of-splendid-renovation-dee2d8@sudeepholla>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Mon, 21 Dec 2026 17:39:39 +0100
X-Gm-Features: Aa3M54p5Mht9gzLUKu8cWFKCNBZBDHz97KFlijMhsKmPNTxeNRR5xSJPWfBlLEw
Message-ID: <CABGWkvo9TmHUO2q14eioNNaMWGcjzJR8xdLhZ95hezX-WwVOWg@mail.gmail.com>
Subject: Re: [PATCH v2] arm64: dts: imx8mp: Set arm,primecell-periphid in the
 ETM nodes
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: Leo Yan <leo.yan@arm.com>, Frank Li <Frank.Li@nxp.com>, coresight@lists.linaro.org, 
	regressions@lists.linux.dev, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thorsten Leemhuis <regressions@leemhuis.info>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Ulf Hansson <ulfh@kernel.org>, James Clark <james.clark@linaro.org>, linux-pm@vger.kernel.org, 
	Mike Leach <mike.leach@arm.com>, Christian Loehle <christian.loehle@arm.com>, 
	linux-amarula@amarulasolutions.com, Peng Fan <peng.fan@nxp.com>, 
	michael@amarulasolutions.com, Conor Dooley <conor+dt@kernel.org>, 
	Fabio Estevam <festevam@gmail.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Shawn Guo <shawnguo@kernel.org>, devicetree@vger.kernel.org, 
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sudeep,

On Mon, Dec 21, 2026 at 5:33=E2=80=AFPM Sudeep Holla <sudeep.holla@kernel.o=
rg> wrote:
>
> On Mon, Dec 21, 2026 at 03:31:00PM +0100, Dario Binacchi wrote:
> > Hi Sudeep,
> >
> > On Mon, Dec 21, 2026 at 3:00=E2=80=AFPM Sudeep Holla <sudeep.holla@kern=
el.org> wrote:
> > >
> > > On Mon, Dec 21, 2026 at 11:59:57AM +0000, Leo Yan wrote:
> > > > On Mon, Dec 21, 2026 at 11:33:54AM +0000, Sudeep Holla wrote:
> > > >
> > > > [...]
> > > >
> > > > > > The change below uses a CPU hotplug callback to read the ID on =
that
> > > > > > CPU, either at device registration or when the CPU comes online=
.
> > > > > > Could you confirm if it can fix the issue?
> > > > > >
> > > > >
> > > > > Well that is still not complete solution as we may need to take c=
are of
> > > > > the same in CPU suspend/resume path ?
> > > >
> > > > If the CPU is already online, cpuhp_state_add_instance() runs the
> > > > callback on that CPU. If the CPU is idle, it has to wake up to read
> > > > the ID. So I don't see how the local read could race with CPU
> > > > suspend or resume. Am I missing anything?
> > > >
> > >
> > > OK, if it is always local read, then it should be fine. I was thinkin=
g if
> > > there is any sysfs entry that can be force read on any CPUs.
> >
> > On this SoC a local read does not seem to be enough. A read of the etm1
> > registers done on CPU1 blocks while CPU0 is in cpu-pd-wait, until CPU0
> > wakes up. With CPU0 offline it never returns. CPU1 powered down does no
> > harm to a read done on CPU0.
> >
> > So here the access depends on the power of CPU0, whatever CPU the ETM
> > belongs to. I asked Frank and Peng about it in the notes of the patch.
> >
>
> It is clear from the DT, the cpus can independently enter cpu-pd-wait,
> but if CPU1 is running and shares some power-domain with CPU0, then the
> platform firmware is expected to keep it on even if CPU0 enters deeper
> idle state where that shared power domain is powered off. The platform
> firmware will retain CPU0 at shallower state though the requested state
> is deeper. This sounds like a platform firmware bug and it just seem to
> be showing up now but I still wonder how this hasn't happened before the
> commit that moves idle driver initialisation early.

The commit changed the order at boot. The AMBA bus reads the IDs of
the ETMs in pl330_driver_init. With initcall_debug:

  v7.3       pl330_driver_init 0.837 s, psci_idle_init 1.092 s
  v7.4-rc2   psci_idle_init 0.609 s, pl330_driver_init 0.972 s

On v7.3 the IDs are read before the idle driver starts, so CPU0 cannot
be in cpu-pd-wait yet. On v7.4 they are read after it.

The problem is not new. On v7.3, once the system is up and CPU0 is in
cpu-pd-wait, the same read from CPU1 blocks.

About the firmware, I tried a TF-A that does the whole power down
sequence of core 0 except the final power cut in the PGC. With it the
read from CPU1 works. So it is the power cut of core 0 that blocks the
access.

Thanks and regards,
Dario

>
> --
> Regards,
> Sudeep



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
