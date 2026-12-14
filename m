Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797266453;
	b=0GSfv8ZSt6xAnlsdZP2QYd9cXBNmFOtBE1vt2+hUYdBhcN1tlIcpv0uRdJF7rknl+RDL
	 Od37PgCLNwwRqqmbOMQNjmiAmJXHCDSGRdKE6ppfpkFl4WhvctZgrs3RNSfoBf7udWUe3
	 GK0cYRuAGpOuxm1LVI8xU+VNb6l/FXTegh4zkbneRmR68l8NMaoDYTNG4egbjQDbJpWLF
	 F5qqCmDm0g43ZxfvuzLeiWNO+yJMabt5yp/QnxQShq6jGX3T1Q23rttG3EZK+gBjWBgB1
	 QBbR1XaUgEZG14fayWCk8QzCYFuS1Yw6Lo+Xd4olpvPnNKSq4geuDWcGwp3aSc3qmdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266453;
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
	bh=h50x0VWAvHLHIv9iT6+EwdhgO/AhExNiWTyQqP0WdlY=;
	b=l2r8cKM+fbDDLUgdY1BwYFUszSTxAJh4+PT4VFHYouDsuI5H4LGLu6ijTts9lDEQgXQC
	 mvDusag2U3kPRnQe8kLiBEtTZfYptPZdNC3JePnZ2RI04jql0kk/7s9A5CRmkxjlfQzR8
	 YJIclq+SPjkrg/WNyAsgzppHr7VybH7hvsIcWyheOzHw/q0C6P/TN5pcaue0Bq6Aqcari
	 vMMhmS5FCM9qKsJwhIZkw7OVokL/r2DPUUFoD7b16EpJWK83BlzsJ1wpouKjrwgeDHGum
	 bkFftBNhJRwEaQPyY5ctehBINp7xQcKqU4wirwSv8OL2Cczs78f8Sp/RGJin9UOAOTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=variscite.com;
	spf=pass smtp.mailfrom=variscite.com;
	dkim=pass header.d=variscite.com header.i=@variscite.com header.a=rsa-sha256 header.s=selector2 header.b=ES15+2md;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.137
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11023137.outbound.protection.outlook.com [52.101.83.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8EF3606A327
	for <imx@lists.linux.dev>; Mon, 14 Dec 2026 16:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8EF3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=variscite.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=variscite.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=variscite.com header.i=@variscite.com header.a=rsa-sha256 header.s=selector2 header.b=ES15+2md
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TmJYkyBt+5w0xV7K++C6/8qUrgUrorxqlCQFvV4veUyf8DEdzeOIcaB2LbNRKjKwtwsKAk0AmdEn4dLdyzoyIvcvFN1myplKWwulQJmclRLLojhHbFmwETJaIxTDnLJBQSp77SFjCLCcIVXNzLN1SJvJCoJRaD/Nx3Ym4nb2FKDNXXHZuuImwrIKvCELIdLhSHUm83X1YbbsrCcuNLY+ceb6R16En71+S+++4NO6JfvPYNsTqxoYvY+bTqpkrcmAcDJGRtIDcbvj6/qU8DrtK8IuSQtLIDmqNgncVnzSf+8hQ9WpUYi/+fxVPw6g8F78yXz33r2chmUZdF1XTtJvrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h50x0VWAvHLHIv9iT6+EwdhgO/AhExNiWTyQqP0WdlY=;
 b=Gxy2GVkMgMruQzxNnSrmNdF0GB6l2dxOtzwvdF2+ftoBrcrdUfJdFpO62J+/FC/sOaLPk8M5O9nxectF7FhfkaZkTwlb/CKlDKqQ/GZKRANkkKCpmMH6VfOGS7gJxM01ngJv/Ziy0bOYwht8AbI/J6dcafL097MCyJr2uN+SZDMkAac0HxL+X8NiRS1YyvfFSPmZ1K4Uh5MQNOttF1h8g3+mq3za4949K/VTrRYoEbZpQywLNcgjIqsrw2C8JlVCb/6sTnfLEzl8b4ahCvgwqZT3HmULt+FihGczEtjQ8abPA1SiqTwHqWyfiadLp0uz4gUdbjcp5vz2zomTEQV8pg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=variscite.com; dmarc=pass action=none
 header.from=variscite.com; dkim=pass header.d=variscite.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=variscite.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h50x0VWAvHLHIv9iT6+EwdhgO/AhExNiWTyQqP0WdlY=;
 b=ES15+2mdfFpQtLBOyUksx0yQKYuXpBF5gIQo4gXKu9BvISSXT2KVzDpHug3HFPkbK6tzEBSoNIEXGnfPj+yjObQBYWP1tkdteLe+tnpIPoew9BGUegBiJ/rw6qY4Jj2lPTAWOmHdeSY5/DdRzb8RKmG/w684dpVcltdfWqplzdO8hi/ReGco5ldpSWgsiNSm3fOTEAZoOe0zbxU5PiuQETgFFjz9BW8JcqLcCl1VccJfxuX1OtP2/XOdEYFLKxeQ//REvo7J3YV6K21g5Ag/UGc3M+DXcRpfiCL8y8xU2inLnLn2wXw11uMziCZ8/V2mLm+9JgXgXhc6tJ+U2R9zWQ==
Received: from AM6PR08MB5256.eurprd08.prod.outlook.com (2603:10a6:20b:e7::32)
 by PA4PR08MB6287.eurprd08.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 16:40:48 +0000
Received: from AM6PR08MB5256.eurprd08.prod.outlook.com
 ([fe80::5caf:2af8:a051:9b55]) by AM6PR08MB5256.eurprd08.prod.outlook.com
 ([fe80::5caf:2af8:a051:9b55%5]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 16:40:48 +0000
From: Stefano Radaelli <stefano.r@variscite.com>
To: Fabio Estevam <festevam@gmail.com>, "Peng Fan (OSS)"
	<peng.fan@oss.nxp.com>
CC: "Frank.Li@nxp.com" <Frank.Li@nxp.com>, "robh@kernel.org"
	<robh@kernel.org>, "krzk+dt@kernel.org" <krzk+dt@kernel.org>,
	"conor+dt@kernel.org" <conor+dt@kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "imx@lists.linux.dev" <imx@lists.linux.dev>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH] ARM: dts: imx6ul-var-som: Encode Micrel RMII clock select
 as <1>
Thread-Topic: [PATCH] ARM: dts: imx6ul-var-som: Encode Micrel RMII clock
 select as <1>
Thread-Index: AQHdiYLt/COPcK+fukazTceuv5bRPrdZGCaAgANt6ACAADo4mw==
Date: Mon, 14 Dec 2026 16:40:48 +0000
Message-ID:
 <AM6PR08MB52561FD638B0F554BBAE9260E9502@AM6PR08MB5256.eurprd08.prod.outlook.com>
References: <20261211151831.898287-1-festevam@gmail.com>
 <20261212084842.1569261-1-peng.fan@oss.nxp.com>
 <CAOMZO5Ae==w4TtAEfy97VfuH_p3=VXKO_sgrQCnzMzn1nO-0XQ@mail.gmail.com>
In-Reply-To:
 <CAOMZO5Ae==w4TtAEfy97VfuH_p3=VXKO_sgrQCnzMzn1nO-0XQ@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=variscite.com;
x-ms-traffictypediagnostic: AM6PR08MB5256:EE_|PA4PR08MB6287:EE_
x-ms-publictraffictype: Email
client-request-id: 5b9ec479-24f7-4bad-aa55-00cbf3e337f9
request-id: 60ba4fb4-1c5b-489d-8c72-08df5a0101e5
x-ms-office365-filtering-correlation-id: 60ba4fb4-1c5b-489d-8c72-08df5a0101e5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|4143699003|38070700021|18002099003|22082099003|56012099006|261021123027099003|10067099003;
x-microsoft-antispam-message-info:
 JXH88mrfyAOMcYsU0yffP+OAQ91raQeY5mGgq84lNxLR3gwwDEHZajSb+3LRkG0lOn5O/mV2SZhl7ADq4af2lUbYTpVtzw/odJQrg08lgz02tt4YA1gLPDuXz1KLcVpuZ45k517QR5B6xgDDOXGcoZ8vOHJX1/bE9uHgYQUwY3SoesTJRwF69jmHLo+9MkaTrIjXVXQXkfAE3eX/5h3sxBFoSb5N2PEzB3e4L9yhF43NJGryjMJ510Gu+Gx7cLdJwHo6Y6EpQTTqf1xthyD1KvwzVcVswAGAt4ezDHT3pflF3mkNry5ApHUNLuBCSwj+61IL7ocVuucAd4iA1yeShKrTm7lt+FA3PG0ABfmyVq3svIaHrolTBChnyEp3nys6OHhY+617l7jgiy4Vw4IMioSH2pMWxXJYqYsRpDOXF9Dc9iZoCZ1zLYgijxzHRfSmwkCCLzxb4+VEtte4kDPpjKEc/mtVrUw7B+/vF5FymtaX8TgEPv9DYBQQXq0dlJKts0o6LTcdZgRV7N/sVG5sK/N5S8GkvLBFL81GYEr8Gte7JuARjUNZl7BkC4rcuv9+d++yHs6pYw6r0ePMjRGiBiV6gC2woyeKeU2tBNiUSeYv9Ng+TC/0wbmvljMP9jdPguT77tSsS0ODA1aRKT9xV9FUX2w4Bka4Ht548zO9/00Z326PF3gLOGhlr63ynYBcYtA82fvuhPcwfzp15iGVqEIaHfVqnpySTzRKDH/l33Y=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(4143699003)(38070700021)(18002099003)(22082099003)(56012099006)(261021123027099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?Windows-1252?Q?xO4d4C78fKNKlO0tVlNRzjSbFrVUrUQ6c2+OmPYn4oopakogV0W4gsKT?=
 =?Windows-1252?Q?KIEEJk62oG0ZcXPItIdYoKVo+KpiISsR05VX9LK09d+OBym+lwXAianU?=
 =?Windows-1252?Q?c6yXrQtI4niz9wjK9kT51j6TAq8K502Dw/msuMSURQyWJHLudgYRMrlV?=
 =?Windows-1252?Q?mkkXsZdireIRwVZlwWhaXs7b1QBlMY7NrzYaxXJnMvmZp0ffhY070WiB?=
 =?Windows-1252?Q?M0p/AeoFJDr/9RZCAm71XizIXZlbSDlnS4/TOal5OX/wq+ppFxaNFqpN?=
 =?Windows-1252?Q?t9ODaTLz9Os60yntPk5HhfOonAX61WLQyYl6PQ6uDWvAM4a+1W14xCk8?=
 =?Windows-1252?Q?MhL5opJ5lB931A6JUc9Nj6v/BSMqKdhg9AFyftGF0RB+aipTzX6aixwq?=
 =?Windows-1252?Q?fIR2loFw9ZfIehf5ItmArPlGWzjMefOhrBIS0j0n8JQimo1Ojat2dv+C?=
 =?Windows-1252?Q?l9WCk3fhZUkouNDtFdzin3VFcrAyvrpom22JgDVg5/1VzOp6QdrZAL+F?=
 =?Windows-1252?Q?QnM6BezemYK/4OyBkU+rE/r07iB49Pgfqx2DI1JMw9O/oEfl3isMBtjG?=
 =?Windows-1252?Q?aftQl7n4WBdYnmJREQcxyXG0BbHPluC9mcaDfOLWd0O+t8bnEIb0d+h7?=
 =?Windows-1252?Q?K9ijb4y5HnBPjDRXDWzUTrn1aeWXTTyZRaHkuOwlIG4VkOAUR99UTp7Z?=
 =?Windows-1252?Q?l875pB2zrOwm/6sFFuscANKBPbPzFoVwyM+JIZFXSd5j38vxp1jJY19V?=
 =?Windows-1252?Q?jGy+jibikWM7FlESE454qO/VnOzEI8mihYC7DtyQ0KSXToJ7oG1QdFdL?=
 =?Windows-1252?Q?9PvAFSlDtuuDB2ZHBF73TMMGMavM5tREzqAEBGJBnOyz4qvBNXCsfG7t?=
 =?Windows-1252?Q?VLspC/NkDaaKnYCqF80O5cJn3quirnxzNeXpySwu8A9tHDEOusM0nhgl?=
 =?Windows-1252?Q?vdrfzVZDNGNGWw0QcRBcTQI5BjZZoj52YyC9sLX1TZQ2BAGYH17d/3y5?=
 =?Windows-1252?Q?Am1qy+tllug/uKLYJjJa8VjViwXr6nzhEMDEtLN1Vugar3qPEpOBg0ia?=
 =?Windows-1252?Q?dWaa52WbiIxjC54FbA796PpsQplC7Vl1dC5lYzI4kC7Iv5v9CiMDeb3Y?=
 =?Windows-1252?Q?4BRKtGJ3nY9xfOT7rPYLY4BB9DoV6JOQs1FS0BdaKeVkHUW9F6hMhP+L?=
 =?Windows-1252?Q?5ekNgjfLiSjBG3t8ASSVnZohr2UbY4y4cfW7a3w9xjlWoUaDoHvuJYIY?=
 =?Windows-1252?Q?uFuIMdju93jFAuaBtUkUlEjY/BYZI790s9VIZK1OsZGWBvNnY3C0W3+l?=
 =?Windows-1252?Q?w2Hg19dHuhg+OD0G1yrtJzx9w3qUMKUBkt3t0dbELBbACgVfYTHbXNgA?=
 =?Windows-1252?Q?kcRNC6VFgLGn8QC/Zp0nqozdB0hccpEpkNnfT/xd/9cpWPk0dV1rZajO?=
 =?Windows-1252?Q?YZJ+iRpjcAKmJc83/s3+8CQn/AGfYjE3w0c7HopU/LwabtvdM0gvHJcB?=
 =?Windows-1252?Q?s4IM4AxxCUbhvHOebQJbqEZep3Nq7rij6DKg/cCFAxvHgwYKUePHFEtf?=
 =?Windows-1252?Q?rLai9142jqm2of6NTlXjW7c3wCY4btu4zlJPp+oXEAm1ouJ8AXdqXn5P?=
 =?Windows-1252?Q?6+PcpJdtnq0S7PPS7NI7P4pzRejrcBBexL/fiFpx3+qn+sWSO58Kov+p?=
 =?Windows-1252?Q?tl7kXWn0Xpfg93zkhqmaggwYfZvci1JAmmbqvhKgrv5krezawgxLWHNC?=
 =?Windows-1252?Q?zD2MJAncMsLGnSP34KrYyQsZxTAjMnEQ8X8DWFAkhX03gB/XvnYW/kG1?=
 =?Windows-1252?Q?s0OJ/9S+HcPI6CtjyquwRuxLjzhFk87sMF4kEYURnIwJgfWS29gOcBKp?=
 =?Windows-1252?Q?MJC8RVyJLSPFcQ=3D=3D?=
Content-Type: text/plain; charset="Windows-1252"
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 60ba4fb4-1c5b-489d-8c72-08df5a0101e5
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 16:40:48.2325
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 399ae6ac-38f4-4ef0-94a8-440b0ad581de
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Jx34WJeF9+ywa7I06woWQYCcJuIMWoAgwmy/GCZRS0tHslXVI/54upoWbN7Ux2wVXSK6jTDS34dr/h1jNZmF2A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR08MB6287

Hi Peng, Fabio,=0A=
=0A=
> That's a valid point. RMII is driven by 50MHz, not 125 MHz, though.=0A=
> =0A=
> Stefano, please confirm.=0A=
> =0A=
=0A=
Sorry for the delayed reply. I=92m checking with our hardware team to=0A=
confirm how the PHY reference clock is wired on both ENET1 and ENET2.=0A=
I=92ll follow up here as soon as I have an update.=0A=
=0A=
Best regards,=0A=
Stefano=
