Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798681034;
	b=4VtBc7kCRGaf+SCyIG6lUqvyR+iKdwoXkdT7L+MiO0heHUBB35LJXpTvpyYWyTHItVu6
	 p/oy1kS77CyuM6VZGh6MpRa4/cne189uvR6Nc4x/P+oTA8Em2oorUQPP7IrtynSei15S7
	 LM35roinD/15JrfraUH7HepZL5l9Lj0uKI58M82vL6ZBsXSsH+6srcqMla1/WQR/F4jG/
	 suRGDOoQ+TmVjYFRhPL/c1DNFzWvU4Xze+x8nC0ikOdNhC/hAlqUiJE00d0wAesLUTK3C
	 v7gth266lJuB/efNwPP+t+fMtYWpPXTonTUYz4VcYYekKysW6ptsTZTx43ik2PERHig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798681034;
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
	bh=qiF9vwfoHg4AGx/ahZ8xmA2ysiDPZkBct5KkA/CksLU=;
	b=JMTFCVC3rlCVs4n6lvw3ObuYdzpRaomwaYRT5mkGMG0aiVt8k3XQrBg+J5S7rMiKavJs
	 Zuuldf24KQd8NP4eUtOIUhAv0Yc6zn2D1SJ+he7pGxHJkqL1AqD9APG6damh+pdBD6o3U
	 iGg0ckPJ0qgvDAGnXm9Q28hvDvTej3TG+aHywbl8dNz2otwrwcG8HDfKwkBtVeRj0KF5+
	 Y7c4KAbbGK54vhwSVJqbHL+EvKlFb3rB2pBQPamOsZ0np/NkHa3v8eae9PwTyb1zt96yU
	 exL0C+agRbUI9YEZPX6/kb1JD21vEgf+pBzzZJ54YOmUMfPD89Z+vN3H11dRXi/pZBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=lXKmULRc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.30
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011030.outbound.protection.outlook.com [40.107.130.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 821E3606A31F
	for <imx@lists.linux.dev>; Thu, 31 Dec 2026 01:37:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 821E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=lXKmULRc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VYvYwzlE1ffaa4l/mj+UC/26KnzTbpVZxOwaU1BymX/OeZHHb+6Q3MJFI2iQkf4Hf7OPO27xa9eUA6Sxfx4DUF8Het4X54o0u83occddnC3/WRoafYlH7oXfcqUdI7VekyhZcfykJoHP7KtCPQvan2KhBa5OiJW4Nrp7XymyKjBp7o/Gb7GMmq1E+/vPH2CNniCJ35PwAgoMUPnejgj392X9SwuxGioUanI2RH1sAhqJuJc745x/bBIW5ebDRJtgEOIADPuABUcMytlblt06eLAeblDrwJwHtimkE7SM/3RMXbO6Alyq5STlBgaJT7asZlxk9WFyYyKRNUr5DzzUTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qiF9vwfoHg4AGx/ahZ8xmA2ysiDPZkBct5KkA/CksLU=;
 b=Wl2H2zSFpfYVODXOzFHkxwigljOuWXOxO66tQ8XiL3YJBJRCydRvK0uTD5H/DiYi09Gh4T5Lfa0FxSShBqVVVUS+RzX4WeBceEhq25Lh7rwV1n+gIGoXRrK5PqYA9X9NWMveHBC36CaGE2mfMyQyh+dGpZnQK2nrDtJ8YjHM/tiZPlHWBS0KCVR72hh3LSyr6VnVcUD+xq0oMOEzWkPcFe/NyzL5IGge9rEEWWxFvc4LdIW2Td55EDbYKouofIDMbRW3ve3E5QU6vNMGMyUjKC6hGnZwOy/1KhRDpJeVL10bretyJ2PiV6M723swaarcNeVwv5jSIZ29x7OuGfeV6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qiF9vwfoHg4AGx/ahZ8xmA2ysiDPZkBct5KkA/CksLU=;
 b=lXKmULRcX6D2zuMCzuekcG5nS+/EGaOAFz5tjYwIxU1RaByVe7oRWA/S7OoURQPtVkfz4OEDF6bvZppoLw3+f8UhIyVYBKAwIqpZWaA+p/kPoDzzzBUYseWpAzuyyCgqVHAuoIANao08MFODRTmq0yUf9W5za4KaKTMthBwYIEcnCySLsuDsO/fkDd9jGaKKV+QyTfnwmRLV1biFrInfQw24VdQSM1dVuPeTy/dX/iIed0/m4c3EvNYUjTjet89UMG3DWas0sqNJiQV+fisvyhqZrSctCCH1n4LaLNmZoDnlgWfm2qiV9CZcluwUQa+T+GULoZjI8MECvMdt0V98Sg==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by PA6PR04MB11988.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 31 Dec
 2026 01:37:08 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%5]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 01:37:08 +0000
From: Wei Fang <wei.fang@nxp.com>
To: "netdev-bot+sinfo@kernel.org" <netdev-bot+sinfo@kernel.org>, "Wei Fang
 (OSS)" <wei.fang@oss.nxp.com>
CC: Frank Li <frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>,
	"kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>
Subject: RE: [PATCH net] net: fec: clear staged TX descriptors on SG DMA
 mapping failure
Thread-Topic: [PATCH net] net: fec: clear staged TX descriptors on SG DMA
 mapping failure
Thread-Index: AQHdkeJfVOGCmVOIMUOCR05BK4ZymLdooWSAgA3Ik7A=
Date: Thu, 31 Dec 2026 01:37:08 +0000
Message-ID:
 <AS4PR04MB93380EC07C75B6F8393A46E5882FA@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261222070723.1173791-1-wei.fang@oss.nxp.com>
 <179792302353.3287.10537512240330137459@kernel.org>
In-Reply-To: <179792302353.3287.10537512240330137459@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|PA6PR04MB11988:EE_
x-ms-publictraffictype: Email
client-request-id: 1b8bfe09-f4a7-47ca-a65a-a9911c1da8ea
request-id: ca80deb0-ae6d-4041-1416-08df66de9552
x-ms-office365-filtering-correlation-id: ca80deb0-ae6d-4041-1416-08df66de9552
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|19092799006|376014|261223233116899003|18002099003|22082099003|38070700021|10067099003|261022105027099003|261022075727099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|6133799003|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info:
 Z1SQReTjbcYoB6rtIU9wA9iCHSohEQ3yg+EEK4ieRHitQxvBCxJSnlACC0s2Erxai8h/Xda0ptd3IEjC6pVCFOiAQraBshWZ31vmA1ll5fGt8D2SXpRqbCi2GfG0j9lahIY10gUXvZPrQHxRsIvFaLr2LxnqNh429x4ompjcG730z+MN1UiUEUOQvx/2+P4yEluO4dJ8VZ6eTOG2bIiRQCCJPrajThskh9YB05OppsjlABUPRckScQxNgcXrke/KsutNEtBb8KHuzkbbv1g8WRwZwbrUjz5cOKDSBN10v440AVghG2g9NaF5o6/PO/INna9sIxQAOONhi7Nci5gV/N61Sh7ia2dvvDtnDCFUKJ2oU4LCjPpUO27LByJlhHRRBnCCVnzsVS8+5boelHEtBHkMzTP9ak6zG3i2qMydwsblD/ncxVK6w7034RREVTM1boK+Krsymq17AQTCNCS/fbAqwTraPPuILcVmYujHZFA2cvMCqTxfgSWAGJcDyPzThn9haXF8chfNyIOdLqowfcXxrvZJKd9cMJA+RhVcOSTOD+JmXOb8j4JvEVkNDIytsHP6BuFsBQB1VymajRYoONFabIoY8svoXT7TQAPfSO9RFnQBr5hKKZ4BgJKG2iuVxHGFaxhg3jRQBvDq8u9h5B+WS8/GqZE78skLHxKs94tE4/GrD6sLOqohRzDA8U2EYuSM9i4QND9sdOJ3GmQ1hCPwGfjwb+rzzYCocytYQQU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(19092799006)(376014)(261223233116899003)(18002099003)(22082099003)(38070700021)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(6133799003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UFovYW4zUENyQWprb0VVNW03WUJoVFljZFd0eXgwUFdiL1BReitFM0hleCtv?=
 =?utf-8?B?SnVxQUxITW9PbkpvUThEZkllYThVS0Q2S0QxclliU29ZRTdXUGd1QWVjbndE?=
 =?utf-8?B?M3NYaG9ZTmVNekNpQyswSlAwNEtKUEppek4veWJkUnVlNW95UGtHWlBmM2li?=
 =?utf-8?B?R3hkdXRLalhIVmJwRzZmKzhjTXV0Z3UxTDJ3RVdWYmJiNWdPWVdiSVpXb1hr?=
 =?utf-8?B?aHF1UXcrVVgwUHRFUXJaY3UrTFhZWW5OcFRsdDFlenZ4bTRXd0swcmN2UW5r?=
 =?utf-8?B?cnZrUEpWdi9Sa1p0a2RuNVBhaFVBNG9VdlhhQmlDTVI3WlpEdEhhS1RUSGp3?=
 =?utf-8?B?TFBUUktYdTdld1g4WTlJNmY5dnRrNmZIVFY5NjROb1JWRm1KWUxCZ2liREdI?=
 =?utf-8?B?aUNJV0drUTBDd3QvU3gvckFWN2R3cnNYbXd0am9xOW5wWjVIMzg5YWdXa1ZL?=
 =?utf-8?B?ZWM5R1ExdU9temNkSzRIZmZJTTNCS2RIVkFvZ2FFTFJlQkJUVStYaHBYVzhr?=
 =?utf-8?B?QkNLaXN3SFRsUGV0aTVmV3ZSNktycmVZYUpsWTJkSmwreDRZRU1TS3h3REcr?=
 =?utf-8?B?bjlFYW1pdWY4Q05HVGx4cngxUUFUTHUrUTZibWRISDNicE02ZVlYVFpIQ0pp?=
 =?utf-8?B?Q245YkVqV01WZDhaYXRmUEtyNmRncDR6V0FRL05QU0pZMWgvVHRMeGF0UUp3?=
 =?utf-8?B?VlFLZ3FBU2xOb0p5MWI1amlKMERqN3paV2xHOXpZZ2FpdEMxWHR3NnYxb3Mr?=
 =?utf-8?B?Y1ZiR2pDMjVTMXdlc29vL3IzRUhoZ0d0VkNLR1lXS1BwYXVMcEV0M3ZGS0dj?=
 =?utf-8?B?V2piQnZNRVEzcHdFQ0ZIMk9LY0gyME9YNkhvQzJ3UTZrVFNPSWRuWHhPNm1P?=
 =?utf-8?B?dFF3cUtEV1F0cVMzcDhad2o4U1dBUyt0OHo4RjNuWGZqZmFHcFZLSWI4cmw1?=
 =?utf-8?B?ZTdMMEdrL2E3bS8rNWJBRkxIRk5NSEVuamp5UkZHeStUdElQTUZhcnFsbUtJ?=
 =?utf-8?B?U3FiMVJ5dzFibHhad1hmTThpUTFYTjNJd1NEOEJ4Zi93WDZNZEMwOVBNQXcw?=
 =?utf-8?B?c3lEeEplTldXSjZZWCtmdlVXSk5WaXVjQU1Cd3Zjc0RrUDZSOU5lRWRHTDla?=
 =?utf-8?B?enJUMEZKaUhtOUsrUkYwNU9VL2lUNHNxbmxrK08rY3hEREFCUThtQTBoMlRm?=
 =?utf-8?B?dkhzM1NsMXN5OE9oQ0FZakZHMEQ4ekZmOXNBU2dnUE1YbWNHdGNQcm9jK0Ux?=
 =?utf-8?B?aTFXYXpXdnlnREFZRDlPZW53dVIrTHIrSkhjVXZZbW1WZUY0c1BZaWVUOGsw?=
 =?utf-8?B?UmkrS1dIK3N3L3JYaTZORWVyQjRObWdBWU5EMjYwZFlRL3VLcTlvRk1qdlZM?=
 =?utf-8?B?RW83VHpXQ2NwcGhuYVNjL2o2KzNCeWczKzhXc0NZT3pIUUdQUUd6eUtmVVF5?=
 =?utf-8?B?Q0FmQ1FkTTJlYmo1a1Y2NTFLTU9XR201MXowUnZLUFpRSG9mczBtV0E1VHNo?=
 =?utf-8?B?eFU0N2VxWVZMY1RQcUtUclMvWmN0US9UVU42TFk1NlBURFlQUmNtS0ZyVHFS?=
 =?utf-8?B?QndJNXZSQ3dTYnNpR0xxbFBBY1Z6RW9tV1lXVUQwUlFVUGVNYU9xdWxQWVBS?=
 =?utf-8?B?V3dmS1N0aUp4WFhrRGZWbEQxSXJ2cUNVOVdKamtTdE1yNTFCK3BDQzNScE1V?=
 =?utf-8?B?cU9MSUdIdi9WUjRnSFdjajVDc3VoZ0MwTE9DM1huRzZaSDJEdEl4Z2NkNGZ4?=
 =?utf-8?B?WVNQaFRqekVnN3RQUUZkQitCb2dwOTRJK3dOV3ZDMkcrMkhFS0ZlY2RFbS93?=
 =?utf-8?B?TnVQMWpQK3lqN3A0V0g4WG45RHhZdXVmLzVrclVvWWNnblNNS1N4MmE2bjNS?=
 =?utf-8?B?YkEwVTFNQ2llQ3dTNzRZSmZjcm9BN3hHUVh4VE9kU2VYU0NwSlUxeHQ5TmRS?=
 =?utf-8?B?WTRzMGRTeWhRaHI3VFNuZUdLVTZqaEdqak5ZUlF2ZWxoS0kvcnk3R3Nrc2U1?=
 =?utf-8?B?UkpjcDc3UzNGT1pLT2hkS2drWUtHNC9LVEtJU29QOUpmV0VhbCt0dXNJY1dM?=
 =?utf-8?B?bllEbStZRXNGQ3pVNUNvd3FMZElueWt0S2FjZmVoZnNHNTl5N0NtT2wyUXNQ?=
 =?utf-8?B?bnVtaFhIRjhBL2xnR1dVMU8vRXFZMUNZVHdnb09UTGlEOUY5QU04bWMvb3Nm?=
 =?utf-8?B?L05VcllGTGpKZ2VacGN2cEs4VHFlQU9NbFJXbG5yQzQ3SmFSRkNsYlBycWNV?=
 =?utf-8?B?ZVIxbXpYaldJcW9iTnF4a2x1bUM5cmpkazVEZVk1V3ZKOGhFS0lwbHlSanFR?=
 =?utf-8?Q?yQ9U7U26pVtadaOzv9?=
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
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS4PR04MB9338.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ca80deb0-ae6d-4041-1416-08df66de9552
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 01:37:08.3494
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4kCOKUk+e2IyzbJ6JCzlOHVWJjm2PGQiK5QzVq/hNYPTiLuV7fc58TxBKz1jGmakIbqObh5iZdEoqgtRPHIxKA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA6PR04MB11988

PiAgLSBIb3cgdGhlIGlzc3VlIHdhcyBkaXNjb3ZlcmVkLCBlLmcuIGhpdCBpbiBwcm9kdWN0aW9u
LCBoaXQgZHVyaW5nDQo+ICAgIGRldmVsb3BtZW50LCBzeXpib3QgcmVwb3J0LCBtYW51YWwgY29k
ZSBpbnNwZWN0aW9uLCBMTE0gb3Igc3RhdGljDQo+ICAgIGFuYWx5c2lzIHRvb2wgc2Nhbi4NCj4g
DQo+ICAtIFdoZXRoZXIgdGhlIGlzc3VlIHdhcyBhY3R1YWxseSB0cmlnZ2VyZWQsIG9yIGlzIG9u
bHkgdGhlb3JldGljYWwNCj4gICAgKGUuZy4gZm91bmQgYnkgTExNIGFuZCBub3QgcHJvdmVuIGF0
IHJ1bnRpbWUpLiBJZiBpdCB3YXMgdHJpZ2dlcmVkDQo+ICAgIHBsZWFzZSBpbmNsdWRlIHRoZSBz
eW1wdG9tcywgbGlrZSB0aGUgc3RhY2sgdHJhY2Ugb3Iga2VybmVsIG1lc3NhZ2VzLg0KPiANCg0K
VGhlIGlzc3VlIHdhcyBmb3VuZCBieSBMTE0gKHJlcG9ydGVkIGJ5IFNhc2hpa28pDQoNCj4gIC0g
V2hhdCBoYXJkd2FyZSB0aGUgY2hhbmdlIHdhcyB0ZXN0ZWQgb24uIEZvciBkcml2ZXIgZml4ZXMg
cGxlYXNlDQo+ICAgIG1lbnRpb24gdGhlIGRldmljZSAoYW5kIGlmIHJlbGV2YW50IGZpcm13YXJl
IHZlcnNpb24pIHVzZWQgZm9yDQo+ICAgIHRlc3RpbmcsIG9yIHNheSB0aGF0IHRoZSBjaGFuZ2Ug
d2FzIG5vdCB0ZXN0ZWQgb24gcmVhbCBoYXJkd2FyZS4NCg0KVGhpcyBpcyBhIHRoZW9yZXRpY2Fs
IGlzc3VlOyBpdCBpcyBoaWdobHkgdW5saWtlbHkgdG8gYmUgdHJpZ2dlcmVkIGluIGFjdHVhbCB1
c2UuDQpDb25zZXF1ZW50bHksIEkgaGF2ZSBub3QgYmVlbiBhYmxlIHRvIHJlcHJvZHVjZSBpdCBv
biBwaHlzaWNhbCBoYXJkd2FyZS4NCg0KPiANCj4gUGxlYXNlIGRvIG5vdCByZXBvc3QgdGhlIHNl
cmllcyBqdXN0IHRvIGFkZHJlc3MgdGhlIGFib3ZlLiBJbnN0ZWFkLA0KPiByZXBseSB0byB0aGlz
IGVtYWlsIHdpdGggdGhlIG1pc3NpbmcgaW5mb3JtYXRpb24sIHNvIHRoYXQgcmV2aWV3ZXJzDQo+
IGNhbiB0YWtlIGl0IGludG8gYWNjb3VudC4NCj4gDQo+ICpJTVBPUlRBTlQqOiBJZiB5b3UgZG8g
cmVwb3N0IChmb3Igb3RoZXIgcmVhc29ucykgLSBwbGVhc2UgaW5jbHVkZQ0KPiB0aGUgcmVsZXZh
bnQgaW5mbyBpbiB0aGUgY292ZXIgbGV0dGVyIG9yIGNvbW1pdCBtZXNzYWdlcy4NCj4gLS0NCj4g
VGhlIGV2YWx1YXRpb24gaXMgZG9uZSBieSBhbiBMTE0gc28gaXQgbWF5IGJlIHdyb25nLCBpZiB5
b3UgdGhpbmsNCj4gdGhhdCBpcyB0aGUgY2FzZSBwbGVhc2UgcmVwbHkgYW5kIGV4cGxhaW4uDQo=
