Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.126
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002939;
	b=WcGzOe+U1151XlKjJzsjBaSwIq7QcybAFSS8nt9ZvhjKTQWjd09IWX8TWK7AgP+4pO1h
	 rkB2hosHM3eRQBVyu3c8FvP0gyYLH/cbH7XeXLNZj7K6rne25AlXpEzLVGuhRL9tcTTK2
	 SsHC6KEAyb5saXREKCH35w6JIwvW0dLXC5LHx3gaoHUIviKyski1GChTqAJWrfl++xypa
	 f6M6bb4sCae1MF6ObyAFMI22EuSZwuEDQ1WpGnKzvY8IgZOZfRLYRahjJCBP4f05nJ3VV
	 QefNHuNKZlCvTW1ttf5tVUkY5T6vECGRPnn/jGg2wGMum6db3nBC9GEUEjHbe48PN/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002939;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=EBDiCe3P6He2XZJV3Cr5m4hxLll5ZTuHlW6WHpPQCA0=;
	b=VcHsJNQtHM/Roylecq/xLTsxp+Ep569MfYgOKv2xl64uytfGjjVkC0CJnSpsb4j3t82H
	 Rw5BjTHGTCFb9bTzKMdlW/pWhBl0t0fZnNadDV2o7ljB8Gt5BY085IBr76oS0WLYdCwjs
	 FJ+GPet6Ag0CCzQCP4gsKZn8E76BkrnDpFMVfRGXAfLUIf2xtjcJmpqMTOFCAkMT5Ri9a
	 cpzyzL+MAQddH8zxplvez3TnTQel8Q7otNhalUhiCz0yrEAnmc0fIla8Dx62AXQRxhmfe
	 buJcZjfwVE3UUY6ehiR1JaM4zoM1OrsYQyu1GSnbBn+3SIudehUeVxAAOrdWtqPdTqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=variscite.com;
	spf=pass smtp.mailfrom=variscite.com;
	dkim=pass header.d=variscite.com header.i=@variscite.com header.a=rsa-sha256 header.s=selector2 header.b=GQEToOcL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.126
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11023126.outbound.protection.outlook.com [40.107.159.126])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9343A606A327
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 15:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9343A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=variscite.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=variscite.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=variscite.com header.i=@variscite.com header.a=rsa-sha256 header.s=selector2 header.b=GQEToOcL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oN6lvX46K6OU7etjan1W/1UtquzyuLv3q9rbNT3kX9A116K40fek53zm5vwQXd3MD+012H3adD2cMAnngJNJrXBjTdcxgX9uj2WObmLS4dx3ofu+MKZ4ljOt95aLegBspH6DLYIvvU9onbwXsFxgqE0A/jUo2St2AtFlCJB5N22V4sLbMCUQZJH+CbOCiO4Wq2hiRlyVsE1wbGi6TjTEBsAGijkrzpo7UEHJ2HY1+mRZGcdAPRjIT5CXzcAoT+/7KCTpj52KlEOGk/w8mkQFtlg/a52ctCFvtU2gygnyS/6fvdni24U+hT9Zk65D/6/IN1hM6aM8YT5Ov90VaIkWfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EBDiCe3P6He2XZJV3Cr5m4hxLll5ZTuHlW6WHpPQCA0=;
 b=moH28T0HTB8MXnGyPN44lWZbr3l7/PaDWuSp7Ic0Nugory6kESTQRAnyqFxMlfhML/iyqAe62acnjHQjz7HxWNQI+jfMUBbl7aNy3WWRHf8rtUESR9Fa+0nYn2L0FCr2D4vv8ji5y2F393lskJfLVR6WWziRF7MgmkQ6h508DYoCEmxqA7DpUg4oj1zZv8S/ZRYf8Zrj4kjCn9eVhplM2Qk/JiGr/a+mbupjfkGxDtJgL4POCrZEk/OltA+2dcvcyEtBouc+tTcUPB5MTAmSDIXmxEkvJGSrdWhc2IayWMMaz2jYl4fK7KLzLUCuKVQoTAjvTO3JfU6A8Y2OE2n8eQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=variscite.com; dmarc=pass action=none
 header.from=variscite.com; dkim=pass header.d=variscite.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=variscite.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EBDiCe3P6He2XZJV3Cr5m4hxLll5ZTuHlW6WHpPQCA0=;
 b=GQEToOcLriGmSALvZrCNylSx772bDPT4tMQ09chWghUEuSN2jph+o2FFUlZw25em/IF6m9bKHVgiYsaTcVeTgMoqcDz9yYkhrbCUikAGNUvh1cVrWmbV7ahevb2Ue4HC+37kb9dnFy5P95y06ZS2ifodbp7VIjyOdEjgkbcELdJxn6DvV0UsAMXT/tJw0359Ef8KSn9a84qowNcbb108E2qZXUqpE1YmbcZEf0lGQWU+yzhACX1IbTrg3Fj3HCN1cquNibgiDvNLctaICCmc8yeKuBdiLyRbcKd6oTI/QTr8c6ze+Mq61pYt5IHSGL+6uj6kmGU65cLNYOy6DF/cZA==
Received: from AM6PR08MB5256.eurprd08.prod.outlook.com (2603:10a6:20b:e7::32)
 by AS8PR08MB5878.eurprd08.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 15:28:54 +0000
Received: from AM6PR08MB5256.eurprd08.prod.outlook.com
 ([fe80::5caf:2af8:a051:9b55]) by AM6PR08MB5256.eurprd08.prod.outlook.com
 ([fe80::5caf:2af8:a051:9b55%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 15:28:54 +0000
From: Stefano Radaelli <stefano.r@variscite.com>
To: Fabio Estevam <festevam@gmail.com>, "Frank.Li@nxp.com" <Frank.Li@nxp.com>
CC: "robh@kernel.org" <robh@kernel.org>, "krzk+dt@kernel.org"
	<krzk+dt@kernel.org>, "conor+dt@kernel.org" <conor+dt@kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH] ARM: dts: imx6ul-var-som: Encode Micrel RMII clock select
 as <1>
Thread-Topic: [PATCH] ARM: dts: imx6ul-var-som: Encode Micrel RMII clock
 select as <1>
Thread-Index: AQHdiYLt/COPcK+fukazTceuv5bRPrdX9CUG
Date: Fri, 11 Dec 2026 15:28:54 +0000
Message-ID:
 <AM6PR08MB5256E48C6C062569F854DE52E9532@AM6PR08MB5256.eurprd08.prod.outlook.com>
References: <20261211151831.898287-1-festevam@gmail.com>
In-Reply-To: <20261211151831.898287-1-festevam@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=variscite.com;
x-ms-traffictypediagnostic: AM6PR08MB5256:EE_|AS8PR08MB5878:EE_
x-ms-publictraffictype: Email
client-request-id: 210297cd-b843-4222-8e87-c5b6fae7c581
request-id: 55d30bfd-bcad-4e27-ec43-08df579b7799
x-ms-office365-filtering-correlation-id: 55d30bfd-bcad-4e27-ec43-08df579b7799
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|6133799003|3023799007|38070700021|18002099003|22082099003|261102123227099003|10067099003|261009223027099003|261021121427099003;
x-microsoft-antispam-message-info:
 uHCIb66CNuYz/X3DvEGujD3C3K7euLlQqXQs7MZedlEcNUHi6y26XaCTA+SIXUQf1UYCO4Q0tQVF7Hf4OPYNZ2/1Uhb5roYgrwSu/rByEFrVQaDOHCBVdwxgIPBvmqUWfjep9Yw03aSFee/oNwNn59krhlJVGizZ2ZR2hYpbqzKH9f1KbiICZMSZNDPlFAJXlygeafH37d+Jwt+RfYi7vS82aF6qSwwoFRFnhIPL3CASHC5HP9RZ4MQdI8R8hcdVqKLUmS5By1Iww60n7cLS5N+rX2jBxsNaEI9T0EEtbrKb+d67wsHhELPumgmolYNcYeJgXdocqdz0hHNqJkPlT5EhnkW+Qkr0WNe8LQyPnhCQUAa6po9FcoYe/HyQqap6EvAxTyh7j2icQRZNNaOsLaeXPJbIfgb1XDk0PX/TSZ1R8GsVhcxkEV/0UiJ/rnwyEDR97OUmhsontW+gFWdTD23rI4vmxhv4ZspRVTlHrGcmj8DKeKxc1azHKcN+YGxMfV39vAnVKIcYF2vqjL/PHFwBemqYeMWl4cwSpZbTJ2gaGnZx8iytooZOXUXWZ0XvX+/mAaNkDnsuGYnAZml/CN/pkyrj5mIJkfF2tXVLQ5LL1ZvUJQnkOBD76nPuqt6/XpdigpV/SMs8HyWzaHIbJpDpygxTidhvnk4Xg2k8AOkh1kVOA1yGjDMeVJ9QXP0H3jqtjFJN63E3ab6NkyE1y/qTslhzW/aMOh+VykGSDlc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(6133799003)(3023799007)(38070700021)(18002099003)(22082099003)(261102123227099003)(10067099003)(261009223027099003)(261021121427099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?B6RGIgBlazA2olEruFKNRVEzKzR6ACruShYRvzR83IYQ+itxCq9SkPHdN+?=
 =?iso-8859-1?Q?U1G5r5VkuwkWw+Wdf8CiAFcZx+0RjCgAOLG+BUKruZzUdqrJOXqLUpaEMu?=
 =?iso-8859-1?Q?D4DEEvVRzPlHrlqre03BGK/7Z6Blv126u2c51gS3qiAoJ4leSFVKMEAKB6?=
 =?iso-8859-1?Q?B5rc1Ki6FZV/LQ5+kcKY9+KHDimwdaubaXmo4f0pcjKZXlEur3ThN2VitQ?=
 =?iso-8859-1?Q?GnJiU1MSbNSQUtirZexf7mArOaIjPZSMShwXPFN9RTPMBgIp4PXIPRxtNQ?=
 =?iso-8859-1?Q?ifXDojJVFB3tKgVbPhPcngfNYFSdN3mdn9cu03jfnKbACvihwT1sp7l3kM?=
 =?iso-8859-1?Q?PSosIehXXt58DMXsyxD5zFLs8hHpPkVM8H1dnfixNorKbDM1miu0t4MNdE?=
 =?iso-8859-1?Q?DkiCqcEO4MBhL3P9iSSrnN/yaNH7L3h/oaml3dXY44DxgWnr8ifpGMC+Gw?=
 =?iso-8859-1?Q?5XVRjknr6I+pKvsVyQ1U/GC0DCANr2W4ORWcXVoMDNFCv8Tsa8RySjGp8S?=
 =?iso-8859-1?Q?1Le5WHyTzHoO7B+xCR5cbvLTA1K/0G1JxOVDRTzqs+7yXfVHgfWRb+1xaf?=
 =?iso-8859-1?Q?zBOFX5+QQO3fCPvfltVwPmdPV6zRC5Oe0iZH1BV8Q4VpFhNUYmV1ShCoPK?=
 =?iso-8859-1?Q?RsOaADW+fAAw4xvaj1ZCHQ/CFZzXF+19pNzgv/Do5OV0rG94EuBIXUdqwo?=
 =?iso-8859-1?Q?gBZ6EWz2z/LvgTwOHMV2L16geAl6vEBbS3j60Oy3DZw+TBNi2Wm+OtBeeA?=
 =?iso-8859-1?Q?FfIoII3GpBKGY8HhEm+2FVzUTCM0Zh2etzzOM5D4Oso2NELo2knwOLzx2t?=
 =?iso-8859-1?Q?lOgnldTOccFE2r4ntvHnrOnFW5ykJmHwwUQQgXxe71vyQfAeoEBIx/7Ez4?=
 =?iso-8859-1?Q?5q8qOfPInnYkqgx2FTD2gcMl2sfTX4vh3ScYfWww9nqkvA0M/y1V8BWb+l?=
 =?iso-8859-1?Q?fUfK1LPjzLob7zGZ8BcMmx9n+MGWy2//Ex5K+/sSk190temNOp6YSIq4Oo?=
 =?iso-8859-1?Q?koM2UF1EQlZuseIKAIvy8HBNzac5m44RqYNCKUitdOYdZxOyqRfMDuEuWN?=
 =?iso-8859-1?Q?quhc4yL6B7oYTmoTz5A5bZEdzUR5x/j2KrY7Z418SFQWa3NDMWA6RNwOW+?=
 =?iso-8859-1?Q?E/agQOMw5DV7tJABeInvGyOZVsA7HC7X18FUBxaqywui7OjpfagSZM1FSY?=
 =?iso-8859-1?Q?lRd9eB/pPaauwdDmmQKpY1prDMYKT5Vo22VPMJ/f+Od9K1CkGs+QBQ7oUj?=
 =?iso-8859-1?Q?wTbZLeGvP8fwUToSWehu+9O+H85t0bvixj1zbeonKarJpQUb5rpQxu9wlj?=
 =?iso-8859-1?Q?ZnvkBu+ubrMcktc7OuYBK5Z5EpFBbWgzjC8KhGiRpQuT9u/3J5GPV3n0e7?=
 =?iso-8859-1?Q?EbXslQOLf+YYSwOk2mK8rNqw6QI/7eyPcfBlSbaYWj0TBYr6oYeC07czMx?=
 =?iso-8859-1?Q?LOPmEgemm8CeYQnu4tV4ieKsbqpnEpCDw4xkCgZnohq/t/NEbS4vR/BZR3?=
 =?iso-8859-1?Q?3IBj5KwQSDF9d/ls1DxQ4LyhpP5Kinsg4M5/UkRjb4opkJ+Adbtkjo0S6F?=
 =?iso-8859-1?Q?4n+eUo0cEYrYQVDiiDE0XGor3Mti3X3Ny6DQ4rAWw7ubFVuGdkO083cB6X?=
 =?iso-8859-1?Q?qrLCaChx83Cf0G5d/uqU8qjoldYdHXPb4GEMQz4AeFYarU4uCeMVWmERjh?=
 =?iso-8859-1?Q?rBOGbyW0248N4MwTlJXVr3YBjk9GGHnAVNfC0VdcOZBl0BvUBdCX989EY/?=
 =?iso-8859-1?Q?P1g29nvzIQeCPgsq08OyesWsbeqvU5O4nQrnInksS0BiE6olKAgwxbaffm?=
 =?iso-8859-1?Q?iSzfBgFnpA=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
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
X-OriginatorOrg: variscite.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM6PR08MB5256.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 55d30bfd-bcad-4e27-ec43-08df579b7799
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 15:28:54.7025
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 399ae6ac-38f4-4ef0-94a8-440b0ad581de
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: G7max3/hfTBuvlQZ6ceaFSUnRCTx1Ewgf/h1N9DUvO14t4ucaW2UWV2cso8e9Kl1zgqEmMcAW16DEDjysLDaCA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR08MB5878

> From: Fabio Estevam <festevam@gmail.com>=0A=
=A0=0A=
> The Micrel binding now requires a value of 1 for=0A=
> micrel,rmii-reference-clock-select-25-mhz. The shared Variscite ENET1=0A=
> and ENET2 descriptions still use a bare flag, which triggers the=0A=
> following dt-schema warning:=0A=
> =0A=
> micrel,rmii-reference-clock-select-25-mhz: True is not of type 'array'=0A=
> =0A=
> Encode the property as <1> in both includes to fix the warning.=0A=
> =0A=
> Signed-off-by: Fabio Estevam <festevam@gmail.com>=0A=
> ---=0A=
=0A=
Reviewed-by: Stefano Radaelli <stefano.r@variscite.com>=
