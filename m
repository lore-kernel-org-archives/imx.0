Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407633;
	b=JUHWMO5T0Gb0L35qc6llDJ/j+Ca0Ux83Vue7D3dAKKF7XP6lSutfIee5PeYaXvl7xrD/
	 4hFuoXv337oJDjfhRNo7Qm05h+gphW7yH5OXLpge5fuCxA8/U0lALCIwgz5p8Wmg7c0Ya
	 7JCnXxgYcYfnNax7C9To2UnfiBP2qb8ex0EGKX6NsTurd2oDa3Jv6aWmzp1+vobmjH2fe
	 KJvH0O2QUbDrhVP8nTMBR3zFEu4JRlY9LXo7/pim3EINan0NS8uUTlXm2bb4Y8f2weVTO
	 kTeRR4LkFequQr3KlJIZ/fRbLaHa18bMo/1T2tfnFHGvGbICjt4gvWhFKerdLxosQyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407633;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=kSgYQs6NWnZakphZJhb8w9STlveiMAitxHEC+Imy+OI=;
	b=UjV0ajS1i0gqScqCFSVYAqArF2SxuwyfjlUm47eDUhFqpk8QoKzaHXOpqx4PwHsXVIcE
	 6B4kfAi5/fYy5mle2egthrSt7vu7i90WfdZknUVy7Itlh7yr+wEzyhddYAiMeKbkI+0tc
	 jkV5b/gzDed/GI22hG+qqIjIMUU0c3m+SRVDhllWFGNp9PA1bmv5os0/0+qpGMLtfZmza
	 Y5kPwWtygg++wMgkY8T2om9Z4UsyUexdoxZlPJQYiVKZJLL3R9d3DrCd5Nys8yNMWLv5K
	 zl4iyPIACfgRkF3qLxakAi7dVSelevMQ5WyJ4TxKwQpt8PszTNoDBTcJcWv6OEDxrUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UveXfKRt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 938A6606A32F;
	Fri,  4 Dec 2026 18:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UveXfKRt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0BBC1F00A07;
	Fri,  4 Dec 2026 18:07:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796407632;
	bh=kSgYQs6NWnZakphZJhb8w9STlveiMAitxHEC+Imy+OI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UveXfKRtS7Y3dOl7NcuOzynJFpYWZeSCnGNGM8Z5vikMvPYzAHd/Hhp93yxMN+Rc3
	 gtcVdDx2R+h75yhyOwNL+TRAK3XrfRaLkkRZZfz7jgkfFgG+Ph5IZpG9k1bm6mhbGH
	 q2GzHFMSatmkKwpfKX90i/COE1PLgZ1dtSsyFDw3G9TPxNODHOGyHqb2XLSHnMYnHL
	 sM8/lcKd6YIK8fhxHnnLhp6S7SZwZHSUDJTS2HiOBPZfKNcpyqnlJMpLaUANq7svDI
	 +fGGHBemifhe3VFVyKoiuWZpZXOb5++pdw4zVCqU2UZHiybx+RTCwPcaCezSJmvoB4
	 AblsCjXmvZd7w==
Message-ID: <sashiko-outbox-250374@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] usb: dwc3: Allow glue drivers to override all
 dwc3_properties
Reply-To: sashiko-reviews@lists.linux.dev
To: "Thinh Nguyen" <Thinh.Nguyen@synopsys.com>
Cc: =?utf-8?b?bGludXgtdXNiQHZnZXIua2VybmVsLm9yZw==?= <linux-usb@vger.kernel.org>,
 =?utf-8?b?aW14QGxpc3RzLmxpbnV4LmRldg==?= <imx@lists.linux.dev>, Frank.Li@kernel.org
In-Reply-To: <155384a42eae3bd8648d79a7435642190440984a.1796406074.git.Thinh.Nguyen@synopsys.com>
References: <cover.1796406074.git.Thinh.Nguyen@synopsys.com>
 <155384a42eae3bd8648d79a7435642190440984a.1796406074.git.Thinh.Nguyen@synopsys.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 18:07:12 +0000
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: dwc3: commit message omits skip_phy_init from prior glue
  properties
--

commit 86587dd39d82581e92a54f369369fe7ad4a83b09
Author: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

usb: dwc3: Allow glue drivers to override all dwc3_properties

This commit replaces the struct dwc3_properties field in struct
dwc3_probe_data with a fixup_properties() callback invoked after reading
device tree and software properties, and converts the imx, ls1028a, and
qcom glue drivers to use it.

> struct dwc3_properties holds all glue-overridable properties, but glue
> drivers can only set needs_full_reinit and gsbuscfg0_reqinfo.

[Severity: Low]
Should this sentence also mention skip_phy_init?  Before this patch,
dwc3_get_software_properties() also handled properties->skip_phy_init for
dwc3-qcom, which this patch converts to dwc3_qcom_fixup_properties().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796406074.gi=
t.Thinh.Nguyen@synopsys.com?part=3D3
