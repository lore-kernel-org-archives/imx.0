Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.203.31.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665387;
	b=03UaJdTZet2OJcAv+CU5b9DECuyrxotWp1vy9f0/OD+eOi+kOZZcVPR8Zg0YtnyaF7gU
	 HWeXAvcwObSavYq5O68XuELVmxj3hJ9y5HcnZ4+kVQ3cN7pVl5qQhPf74WTB9RMpuxQDl
	 QVW2L4MVtjGL5eh6vIuOpRyzxLccMOnxj6EoSqmcQCiUPPQAYREt0XJ2r9z7pd4ie5kSV
	 0GM79ZrLOAP2r1GNT4YF5TgI1jpG+K0559NJJFMCT/ImS9xISlqiMWJ/+pK2z5JVPvcci
	 SksiW5kJw1982lnXCn71YbUAz0zV9Qd/MIhkhVussqcI4wEqVrymueVE/yivEOZtKTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665387;
	h=DMARC-Filter:DKIM-Signature:X-secureTransport-forwarded:From:
	 Complaints-To:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rinHp8aolHfqJdTqJc3KrR/MclE1GdlI223DJLhCS5Q=;
	b=crY/pPUkI5pC5udcTvq1r722TNao4viu+Wtf5IafPuTKhqpBhAQtJozHvjPRTybn1FJm
	 YtE800Rhj6AXfnCksjRUxoMRjvXU0L6ZaZc1s5OC/sZZ9RrZYhC3Wt9QswMk3Kg0UHWRT
	 GYwdFwWSRihJN1R/uYrepsq+9jP4r20LGTdnn//ZlGAG0S4xdONGZUGgtcrLR+Cttj5Dv
	 eLKhdF6XZ5XyYQ0oGm2PDX091GjCGObccYw9Mt0IhNDgSpWUMzAoDrKViUQovH2eRUfxN
	 gMqfhLyE81pLTMp1lrHTgMeVP1tPlXgcR1I763YBwQiQ0baDNM1W3HJuqAZ1sw2eD8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dh-electronics.com;
	spf=pass smtp.mailfrom=dh-electronics.com;
	dkim=pass header.d=dh-electronics.com header.i=@dh-electronics.com header.a=rsa-sha256 header.s=dhelectronicscom header.b=UXdKROVP;
	arc=none smtp.remote-ip=116.203.31.6
Received: from mx3.securetransport.de (mx3.securetransport.de [116.203.31.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B33606A32D
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 17:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43B33606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=dh-electronics.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dh-electronics.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dh-electronics.com header.i=@dh-electronics.com header.a=rsa-sha256 header.s=dhelectronicscom header.b=UXdKROVP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dh-electronics.com;
	s=dhelectronicscom; t=1796665356;
	bh=rinHp8aolHfqJdTqJc3KrR/MclE1GdlI223DJLhCS5Q=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=UXdKROVPEGTLUy2tw0lGKb8OBSHfWo/Zvk/KYnuyEtCvuf/tnpxAsc5ARGJD/yx6R
	 03sOZcbfJKFk/NtirH04IN2hl40G3ZPwciST4CcleLzmUYrcTTkVqVFszQJ18nhYQ4
	 1Ji9T6si6VepJgFNqxNiyfQSzOWgRDY+U/OH2UeHEvxNvm05Q8SOqlSqCX5ag16qg7
	 QNprCNI4mlsfPycunM54nplEKJ2stj9mxL2UYHT0JDmUVSkLwgOQFptqS9HKoX//3k
	 6fA7mbfFrBJ7QMRkdm+/HyARVpi17pgTjfncmURtGtauiSaK6IPWzf4ggG0yuzrAmw
	 tVwJIJgWKN2Iw==
X-secureTransport-forwarded: yes
From: Christoph Niedermaier <cniedermaier@dh-electronics.com>
Complaints-To: abuse@cubewerk.de
To: Marek Vasut <marex@nabladev.com>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>
CC: Pascal Zimmermann <pzimmermann@dh-electronics.com>, Conor Dooley
	<conor+dt@kernel.org>, Fabio Estevam <festevam@gmail.com>, Frank Li
	<Frank.Li@nxp.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring
	<robh@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, kernel
	<kernel@dh-electronics.com>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "imx@lists.linux.dev" <imx@lists.linux.dev>
Subject: RE: [PATCH V2] ARM: dts: imx6ull-dhcom: Change eMMC pin configuration
Thread-Topic: [PATCH V2] ARM: dts: imx6ull-dhcom: Change eMMC pin
 configuration
Thread-Index: AQHdfNxvka56chsGIUmKS9A5oSlWCbc+vxUAgAFGNICAAAaZYP//+gAAgBHkgnA=
Date: Mon, 7 Dec 2026 17:42:34 +0000
Message-ID: <81a68047accd4ef58e0912922551befc@dh-electronics.com>
References: <20261125125621.6734-1-cniedermaier@dh-electronics.com>
 <a57373f2-dfb2-4344-8e2c-6621a623d170@nabladev.com>
 <4ef4ff8128b049d59a0ab23bea906468@dh-electronics.com>
 <5e607c068ea54d5a859e1de82c1574b7@dh-electronics.com>
 <1ff22f13-08e5-40a4-b061-07b50b0135ef@nabladev.com>
In-Reply-To: <1ff22f13-08e5-40a4-b061-07b50b0135ef@nabladev.com>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

RnJvbTogTWFyZWsgVmFzdXQgPG1hcmV4QG5hYmxhZGV2LmNvbT4NClNlbnQ6IFRodXJzZGF5LCBO
b3ZlbWJlciAyNiwgMjAyNiAxMDoyNiBBTQ0KPiBPbiAxMS8yNi8yNiA5OjUxIEFNLCBDaHJpc3Rv
cGggTmllZGVybWFpZXIgd3JvdGU6DQo+PiBGcm9tOiBDaHJpc3RvcGggTmllZGVybWFpZXIgPGNu
aWVkZXJtYWllckBkaC1lbGVjdHJvbmljcy5jb20+DQo+PiBTZW50OiBUaHVyc2RheSwgTm92ZW1i
ZXIgMjYsIDIwMjYgOToyNSBBTQ0KPj4+PiBPbiAxMS8yNS8yNiAxOjU2IFBNLCBDaHJpc3RvcGgg
TmllZGVybWFpZXIgd3JvdGU6DQo+Pj4+PiBGcm9tOiBQYXNjYWwgWmltbWVybWFubiA8cHppbW1l
cm1hbm5AZGgtZWxlY3Ryb25pY3MuY29tPg0KPj4+Pj4NCj4+Pj4+IFRlc3RzIGhhdmUgc2hvd24g
dGhhdCwgd2l0aCB0aGUgY3VycmVudCBwaW4gY29uZmlndXJhdGlvbiBvZiB0aGUNCj4+Pj4+IGVN
TUMgKHVzZGhjMiBpbnRlcmZhY2UpIHJlYWQgZXJyb3JzIGNhbiBvY2N1ciB3aXRoIGEgY2VydGFp
bg0KPj4+Pj4gdHlwZSBvZiBlTU1DIGNoaXBzLg0KPj4+Pg0KPj4+PiBXaGljaCBjaGlwcyBhcmUg
dGhvc2UgPw0KPj4+DQo+Pj4gVGhlIHByb2JsZW1zIG9jY3VycmVkIHdpdGggY2hpcHMgZnJvbSBN
YWNyb25peC4NCj4+DQo+PiBUbyBiZSBtb3JlIHNwZWNpZmljLCB0aGUgbW9kZWwgdGhhdCdzIGNh
dXNpbmcgcHJvYmxlbXMgaXMgY2FsbGVkDQo+PiB0aGUgTWFjcm9uaXggTVg1MkxNMDRBMTFYVlcu
DQo+IFRoaXMgd291bGQgYmUgZ29vZCB0byBoYXZlIGluIHRoZSBjb21taXQgbWVzc2FnZS4NCg0K
V2lsbCBhZGQgdGhlIHR5cGUgaW4gdmVyc2lvbiAzLg0KDQpSZWdhcmRzDQpDaHJpc3RvcGgNCg==
