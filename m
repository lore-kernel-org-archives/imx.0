Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797901377;
	b=y0bx5FNIUsWZNoq+AJRFpvl2K2tQbCBR4oTsuj8XahiBUm9aJ3aFAYH5eN5AXWVQguSg
	 EsBwZ8jGoDNjyUPYSsGFSEHpxvUXmdCDwf7jCIQtHXj87RZJHuoRDYTtDBPcZtF+W+CgP
	 dzKl7jfql4eqENh85c+njT5OEK821BWd/wiu8Jusp9Uu7BfSllw0EN1TWwo+oGrQd52Ep
	 p3UosQF4nONiFBNIs8KoqiiKj78Mp2q7qlwlGJnsLFthDZkt13xxIMej9yqPT9bTWRLba
	 tWwX0S/UkK4v5iRNZfRoQt9n1HNAiIsjC5+A8OTd12EiQWdLVSt626YDGCmdkkp/NxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797901377;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:Received:DKIM-Signature:Received:Received:
	 X-SNPS-Relay:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=d9Uj2fRpRNuL3iRKTYo+63pTGbRI6P3jFwPzy1H0wHY=;
	b=n88Jqv3lYhgQTq/UgLPZ7QmUkDDBwXi0Py8jtfyR7Z9y99kL2KsyzXcvEmpgfOdpSIFu
	 UaTdK+8AZZfLhL0iPjA1dUAAbEQ2+HidT7shUFZt3ya7sTxTfiBY6wMwM4pYTvn23pV2E
	 uO151DJ1fura7s34weU12lMaFbHEAuYrAwpiKRnV4mX8mCtg7zOd1iLiglDkfO4iwz4C9
	 jw8hW9VVkdL62T7C6cO2+xuNMhITjg3YGDmN+oVYtBsR0TdifcVo/f0ugrC15Z+EL8PI3
	 faRDZuFmi/VxmekqT/lphKBqvHEnkGAoj8IlqG5KqAbdxjKA8VlPaPwXj6A7g54OL6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=sDJ3fbZL;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=dSohZTeh;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=I65sTFrP;
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9DE606A687
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 01:02:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B9DE606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=sDJ3fbZL;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=dSohZTeh;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=I65sTFrP
Received: from pps.filterd (m0098571.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0nI9h4065813;
	Mon, 21 Dec 2026 17:02:48 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=d9Uj2fRpRNuL3iRKTYo+63pTGbRI6P3jFwPzy1H0wHY=; b=
	sDJ3fbZLzICeEgmIVFg9kRziyNbnXwoI0aabjU8A0WABA5mc7Ag2WlPQKpDS58PW
	nyeqOUomi7zBnGkarl4UdUmPdc539iH100vYrtWT66VzW85RjqelTYy83FVEKDuu
	A6LO4Mah/lUAaJbtNz1hLd7b0ldZea3l02iP4k4BQ0IEXgYly39pwQI1+0TTCTRa
	b2q0gh0k1F/6ins1kAQY8BfHKhSE5Wc6fbwJAsDZ+pWajPJztYsGTomItOXU4Haw
	arh7k+hf/Uk7O3oTGdQHcgtd80RA9WcyTRkKXJ9/ko9JQA6n+Hou8RVJKMRQttQp
	eiVvBYBcNE2fbsXrN96t9w==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jq71r2yca-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 17:02:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797901367; bh=d9Uj2fRpRNuL3iRKTYo+63pTGbRI6P3jFwPzy1H0wHY=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=dSohZTehdeTQUL9OzaR2lDcYSrJeGUTq0xX6o+ddqgomAcnoUgRx8pl2/dkRRWOYP
	 c00Jk2T8MR3tgdMA5ZAyAI5/wxCBy7m8/NxcxA1g7UoMEc1MssnGwzwjIchZ5dTahe
	 ILm5rduq0U3sBXdp5soNZoH8VvjMHGABAulQ8dHqmgSATJs/Aj88RFffeKhBphytom
	 H7EgskZWeX6fuJQCgJEoLpxWvxysE4wJrO6gTrkEVO8NeF+3yqNPNUz9FqobvR0PHu
	 myIYHteMlUoxv1rZ0qNzAFCANsDBrSjlrmFeGF05g9AeIRiS8/NqU9lZPG9zu83L6M
	 iYAcPoS0ZC/fA==
Received: from mailhost.synopsys.com (us03-mailhost2.synopsys.com [10.4.17.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 29F7740158;
	Tue, 22 Dec 2026 01:02:45 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay1.synopsys.com [10.4.161.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 53D3BA0070;
	Tue, 22 Dec 2026 01:02:44 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=I65sTFrP;
	dkim-atps=neutral
Received: from DM2PR04CU003.outbound.protection.outlook.com (mail-dm2pr04cu00306.outbound.protection.outlook.com [40.93.13.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 1397840125;
	Tue, 22 Dec 2026 01:02:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RMJ1uhDesPKs4r3UBfT8SXzQ2hk3D977bWR3zZdCK70FZ5fdDUT554a7gRe5vOBnjBLQtyof7VT+FuRwVaWcvJnPC16+oleOhOV31lsCrNk+Up207OZqILW1Upreg8MOl1VZbVO5LBpLcGtikVJIwrm4H3O++Tm0cSyKnA2J4Poovyj4xteC6mUL0NHbw8KtRGBXXssuIVBlYriSKAYCsYIvPeb9p804lvMSh6lCDXMwnoIsBMVJoPM9Phh7vwFm/sYbw9UKrCHYbPt6gj+mFmN8b9SFlmseQO0s18pq7NPlsPT2P0hE2lIEkhu+L4qGKxv06bNRnc9Wne8JL0NeIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d9Uj2fRpRNuL3iRKTYo+63pTGbRI6P3jFwPzy1H0wHY=;
 b=my35rCw3c6nIsQmbuiNrbm15xrqvoka+fnH68KB0i0Ya9fhl865+2iGQ+vXRNwekl7Kx53Z0Wmt1WgFIjlxbLJtJc7gvasLLZKNqozKImrTi4Mmcetlcj5cQK0HYAdP91cjg8xu9F8Cpmg+u0jtCpDQ8XvtVNZdwil5yVvgAELsbI/8gGXJkclO4y1FSh0ce8uHarK/Ee0kIsLMyF+Pe77+zrrUFvcZFy2L8XYGY0tp2yhxb8Nsfw8cwa3OuxQpjRWUrLUz+1VZ1P4zb2nn5HKWx5SAS3FPb6jwPlnGICfpYkyXnA5Ct9XMM/HA3b47NmGShzDkTpZ7eOSM2bmwgWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d9Uj2fRpRNuL3iRKTYo+63pTGbRI6P3jFwPzy1H0wHY=;
 b=I65sTFrPDN626lyJufgdGM+N9MshPoBxAhADhmsJ3qxyY9KFzFfQK2Tnn34ZrB6M5bhy99lGKok7qk1SNumlijdHchWeWjwiTKMVbYAUtw+H7v8nTftdyQsCeRSpKVW3hODOXp3yclLSsWPmgsWojdoXr6Y7iiomvc4HOaEGuA8=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by DM4PR12MB7504.namprd12.prod.outlook.com (2603:10b6:8:110::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 01:02:32 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%4]) with mapi id 15.21.0731.009; Tue, 22 Dec 2026
 01:02:32 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Xu Yang <xu.yang_2@oss.nxp.com>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
        "Frank.Li@nxp.com" <Frank.Li@nxp.com>,
        "s.hauer@pengutronix.de" <s.hauer@pengutronix.de>,
        "kernel@pengutronix.de" <kernel@pengutronix.de>,
        "festevam@gmail.com" <festevam@gmail.com>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "imx@lists.linux.dev" <imx@lists.linux.dev>,
        "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "jun.li@nxp.com" <jun.li@nxp.com>,
        "advaitd@mechasystems.com" <advaitd@mechasystems.com>
Subject: Re: [PATCH v4] usb: dwc3: wait for the port to leave RxDetect before
 xHCI reset
Thread-Topic: [PATCH v4] usb: dwc3: wait for the port to leave RxDetect before
 xHCI reset
Thread-Index: AQHdkRvJdkXZDZkvykyBY+heGv8DR7doPgaA
Date: Tue, 22 Dec 2026 01:02:32 +0000
Message-ID: <aynMEDw91A1oxZWa@vbox>
References: <20261221072544.4187664-1-xu.yang_2@oss.nxp.com>
In-Reply-To: <20261221072544.4187664-1-xu.yang_2@oss.nxp.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|DM4PR12MB7504:EE_
x-ms-office365-filtering-correlation-id: 2257f084-3ab3-43f7-5d68-08df5fc74254
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|261021121427099003|261021135927099003|261021123027099003|261021133027099003|261021130227099003|261026130827099003|261026135527099003|261026140227099003|261022105027099003|261102123227099003|261022113327099003|261009223027099003|261026121527099003|261022115727099003|261028144727099003|261022075727099003|38070700021|56012099006|11063799006|4133799003;
x-microsoft-antispam-message-info:
 2S8m0Zd0rvx2vanH0i3ToSpVQwzUkP1pqloy9ypC5MZiZ0ptSGB0jG7E18DhGBzGJEbL63+l5FkPLO1AV4oLRtFNfrJT9Sucra2xs92jIrM9ZmEgRp+oLz4SRZsRCDuOWb4fcff4Mv8T5t78APLpNaV2D0o/zVq+sbAq2HwxaMaAGASlIZqCqi6zg3nOyMbSfyuTeqFmpalI+Xf46sc9VtjbXZacuZmGV42aejQaNEo76bQqsl2lKURBPzccObmDAUayqcmteoy4otQjz7wwjOEU4tlQ9R9N7NqAtNMHkqZlZ9WYi3gCOC1jv4h5pDMdyOQdlcRJpowGPKUIbRdP4fPWBu7pCkMEmPYE0/uduvv9xzyFtX668hDfC+LIEYTVgkG923pA2GZAmwS/VfugYJBb4GJla3IQ7IN6Vl+DyyPE/jm8/SeZaEMTytCXX6eJIdLLPWU7aIvIFm67sJghk/V7uqW2uRSDnpSK0+6d/+VPJg3uYUh2TJfm95sklqXFPl5NjpxJuE4rQQ2qIaKJyIiKAsR/fm57MgGrHQ3EjgcjbWdvic+K+ldA5l4f4pu/OvC6yNum4vbdrIkAYVLiGDaZmitcM2fsskkA8HV8o3VMwDdxMoq/Jqwx4aNwE6ZGX1R1IPPPuuNIcJ7jSrxeq9s4tM+XHTj+fMThMWSzrfjswanATvyQGU+xfr7dyZSB
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021135927099003)(261021123027099003)(261021133027099003)(261021130227099003)(261026130827099003)(261026135527099003)(261026140227099003)(261022105027099003)(261102123227099003)(261022113327099003)(261009223027099003)(261026121527099003)(261022115727099003)(261028144727099003)(261022075727099003)(38070700021)(56012099006)(11063799006)(4133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?R2xMZkZSYVZqNmNLUFBQNFJjSkNObSs3bGdjV20wbkFrVjVad0pqYStQRFZQ?=
 =?utf-8?B?dWdBRjZLdzlwcXUxTmxlcFVoRktwVC9SWG9pdTdCN1RFZjlFL1orMUFKalBH?=
 =?utf-8?B?MHBlNWxvZy91aUxrM3N5aGN0RWVWZ0c4bkRERTA1VFhQYTVzY2dZblFQYUxk?=
 =?utf-8?B?OTVWb28vY21CMUZlZlE5RGVWVDFoUTlQR0xPRFJkSnc4SElRYmVyUVhQbkwx?=
 =?utf-8?B?REx5NTZxV0hEV0ZZd1hHU05FUXFlV2g0cWl0Wms4dlhzOXpuOGRLdkRjWWIv?=
 =?utf-8?B?YlJxRXdQUlltZmtSN2NuN1B2SzZVNXV1NGxMSGhiekR0NjRUNFhiRDJLSWZk?=
 =?utf-8?B?bFlKbUNkSzdackh2cHh6elFnZ2YxUjBMUHgyeXVKR0JDOGJIVHdDMEVrOUt4?=
 =?utf-8?B?MHRWcnViOCtxTnRnUWRVWGZOSGFXWEgxbE5ZWkpSM1pNZ245UjhFdEVCdW1x?=
 =?utf-8?B?R3MrWEZBa0drY1h0Wk5rQ1ZnNit2Qk5NLzFaQWp0K29La0Y2N1piTUdNNzZ4?=
 =?utf-8?B?cUdsSXZUUko0bFBlR3Z1endPeU5PemY2VzJoQU9DS0gwbXBOdUdnU1pzR1ZN?=
 =?utf-8?B?NGFMclIyOG9aeStOcFNraE1tUTBrcjBzenJNTWlKcVZYUXM5a0M2VDA5QW9w?=
 =?utf-8?B?RHpMZ2VDMHRLM05QZ3BNdlJQSEk3Qm9ES3BKcHpTdkd6bDhaSW9ybHdJVE9Z?=
 =?utf-8?B?NkdZNVE1VUhVKys4dDFQY0UwbExETHVVTzZ4N0F3ZG53ZGxheGk4cmVrZEFS?=
 =?utf-8?B?OXVITVNGU2FnYVoxUkc0M1ZsMFdjVGttcVJ3OXp2Q3RKQWFhRkh6VFVQZEdZ?=
 =?utf-8?B?Nyt4VkY0OWxTckxQT0ZBU01mVWZIK2J3VHJyZ1BJeVdJcWlmN3JrUGR4MGFL?=
 =?utf-8?B?TGJwa2FhTVl5bTVzTFBEamxSdkdsZTBPMGM1bTg4TEIzbEpRbmZMdkZQRGwz?=
 =?utf-8?B?ZEkrOVljS1hxaElhSUVIWFhNTm5Nc1EzL0ROSEx4eno0REQ1VHFsZTR6MElP?=
 =?utf-8?B?Z0dxaDVrNFJyY0psNTZtVHdkdHBINDRHejlvNDBIbG5rVFUvNC9xNmpNNm9x?=
 =?utf-8?B?T1dtbi9LMFpOSmtXcHNlcDdSUWlZYVYyakVIKzJVMHFzaUtaTVhOTDZzZUU2?=
 =?utf-8?B?b3R0V2ZvK2xJUEFhcHliQXFaclYwU3ppRWV1Q0gxc2Yzb0liRWlmR3BaUE83?=
 =?utf-8?B?QVBHakVvMG9MSEk0OFVjRmQzUTZSOWtNZndVSHBBZ0tRVVpWL01wOGNrOW9s?=
 =?utf-8?B?RzIxakl2aWlHN0l1S3BEUXNoM0pGZ1puUlhBVHJENzIxUHhtT3lyL3hEZFVk?=
 =?utf-8?B?RkIyYnhtVlVPd3hQWkJBYzVjcWlxN0RXNys5UnUxZzlXSFJJMSt2ek1rVENy?=
 =?utf-8?B?U2RXejRmUWZaUVI5RElLdGd0eUM2WFJVOW1uWURJQy9jZjIxQVo3M3FJSkht?=
 =?utf-8?B?T3NCMnNjOXFVdnBEclBBT2cvdk5QMkI1MVA0UjdWL21tdzUrRWpoYVVUbkRy?=
 =?utf-8?B?b0lpTm5FN285Ly9KWXcxcmw0Q2Nrb0F2d29tdTkxUEdoVDFIdmpsL2NWZENp?=
 =?utf-8?B?OXV1SDhoOVFQUzVQWWtuUGpEcDNFdmx3c1JHNDFmaStUbnN0bnlhcFRLVm1w?=
 =?utf-8?B?SngwczZPMWo1TzFXdmhQUUF6OERoeDNWUmMwVTF3T3M0c0tIZ3dmNDRUM2ZD?=
 =?utf-8?B?elBKMFZKb0FSK1VpR3lpbDBDUjRJdTBZOFg5dEtzWU1HcmNwbllXVU5NZVVw?=
 =?utf-8?B?Wi80Z0dQTU81blFCc3pad3dVM3QvaXdTc0ZLY0JURXo3dDgxU0FDdWdRR0R6?=
 =?utf-8?B?Sm1LNGlpQ2dBaWR5UGx6TlBHVHk2eUkyV01LSStXYUs0NmVJaE42dVJpTXBm?=
 =?utf-8?B?dy9PUGhNSlBhSzkzUThaNXVuTys0SnN6YUU2VEVMTCszUDJUMVBSdURuMWxX?=
 =?utf-8?B?V05YOC9FcXJVSkx2b21lRnIvS0RvTEQ1TEtnRk9rb21peitaTFVWK3lHT0Nq?=
 =?utf-8?B?UU9ZRjhHUmw1Z0kyVG9LRE8xcW4yUVhqSVlnaGlzd3Nhd1h4RHR0VitaSVQ0?=
 =?utf-8?B?dFk2OWtjWUhKbmZkcFZKQmpTemErbWJBemFnUnRnMmtnYjVROFQ2MzhZbVJy?=
 =?utf-8?B?dG14cmZHNEwxZE5BRU9JQjFYQWFFM2FsMU1NNXlBcnZ3akU2cDNydVlTZTQr?=
 =?utf-8?B?OHpLOHFiUGN0RTF5VHFudWd2cUM0S0llc29mYUFYMDJraERINEVia3VrRGtI?=
 =?utf-8?B?SklWcGV1MDViOUpEbEhmMXRGbi9JV3RrZHo5d1NxRDdUekxtMWxKRzlXUnBt?=
 =?utf-8?B?Y3U3YmlMMjl1WFlZdkh0a0tGYzd4ZGptc2tXbXFEclh6WmxpZjc2dz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <A2D50D1E32ED6048BC78AA3A382BB9E3@namprd12.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked:
	ntr+wfUCGhS1npqGeUZMa1fG6Gd6DhSMZVMJv9aACXjODVLmdgH0EeOMTu431V9/A/NYudxGIhR6r0ei2feC8Hc+xmPK4mQ63lOx/ZQMUz7gH9TPprPOE/VT7LYn6PQ1tSG1OBEdfHLCp2gDTi2ZJjHsRZDf6th9fUMd/G9EVm7TnzzlPrKcKD2y69tt6r7EOmTgYEm3SY6jGBpm5wq15RGC3ot9dshFIxDoyGz7LavRV1gQykVL8vXcCV+iKnlOrb0QyoWbNu1Vzdc/gCKnr2akjfaUmfRw1w3uP1trc2GCc0V6Zyf5Gru2ne1e7O5BBNtMyjq55+sryZ/bU4PSlw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	TeDpzoqVJcqXksuvCC39StbuZQ4Y4O7A5/QjE3Dj9sMApyod9DwH+cDldgbvtxtWC9gDp8bsE3ILTXFSoR2YQageiFQty3MI83l8NZOOq6echyu3gQZOB3mkBLUvihBRB68nfMb5kOLzUib3OsiYpk4uFSnpffyf9De4wTCYmrMFDT6juDKM6K7F2YenQwLdMkPIm5rsnoFwV4kYYXSpqQM9Zriu7xgkBmksVeFIMZusii1qbUCL7FdkKZAeE53QpFKoOA8pyTd45myNRmaZvDB2Oz4Pa7CxbnH2YYG6J/qMyIyoo0MQ9AjNEUiA3O9FYK60kPcaxyZDOQ8FSKCLxldnrzWQ0Y7ifglDxnN43dYmi8xhcCsG9K/yBRTwmBD7tZnGfzlawIBUKUC6kXwLfzvKMBG9WsVAK5M3Q0Bka159SXohMRPhvrtbvxM9kBbpXQonGo42NGaZ1GK3z17PbCw8tNRq6AZZb0J6yFbrZACio1EJnJN0Fet+LMen871wjzguxA2XKa4Wv5DuBmn14ggUHxqKyRje6HkvhqLSV9tok+ffxApf1/Y3ZU0OrW+ryWo+CUHP/yHKI7uEwa5QXLrnqSgUFAetpt5HkrQNT7fURYSGJ8CZI8nIt9iSmuOiAjY7H691+VK3n8LD15cmmA==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2257f084-3ab3-43f7-5d68-08df5fc74254
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 01:02:32.5735
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +k1Y6p1BuThEo07/RxlGDt1sY6xnPMwKdtWymAxL73OQk1yGp8XEA/YZaqiny7RhCpNRDkLVISdRMDlSkiYm1Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7504
X-Authority-Analysis: v=2.4 cv=cYBHPXDM c=1 sm=1 tr=0 ts=6b29cc37 cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=hEdfcAjkDTFuX0a5:21 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=qPHU084jO2kA:10 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22
 a=xKlp24NoqlmsZ8y70KjX:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=8AirrxEcAAAA:8
 a=1sDxc9piAAAA:8 a=jIQo8A4GAAAA:8 a=r5oQUqDYsSNti0HuevMA:9 a=QEXdDO2ut3YA:10
 a=ST-jHhOKWsTCqRlWije3:22 a=SbZ2-jNbB10f3ECG57Fo:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwMyBTYWx0ZWRfX1lAK0NY++W99
 Lc4HEClPYCbCBRqKfhlmqw5fd27S+KLUkGw8Rul33uw8atqnCL6be+GOvpXaaUI0IuR4eY7fSY1
 k+qxACiuRyHVS6tMD4NWDdzW80sl3a1cfzOV3HTvX2WYazeTzaNgxJU495TNPS3aBWNkUsDrf8T
 NnGek+rKEYQscVY785mEWoIVWBkPx02xO4vDNmQ7jI+PevfpZyBzyBvFoRGqLHSE/9JxMb/5NCW
 wlcu2X62YPC0iZB8W+/+kLdiGcbkix5W397IJmHeAuQ9fgWexaDTkRknGj9j6P5Q7DzY8BaBnjt
 BGCse4tkyC3htyKx/E5keyZedzpLHIkov2/aBRBQ+T74+Ub7uUfgF+n9wONEJwtk05L2eThqOL5
 b3FjNMWPh0+qw+d4ZPq0EZAp2VxSzqPThrnQnqj64QQErO6Y5T/GmA9F4OtnzsnMRrqNGDYZbes
 zeBR+v8Tltkvag4XlEA==
X-Proofpoint-GUID: z27eHEo52Xlo2zOBEzIakunSVtpdXZlv
X-Proofpoint-ORIG-GUID: z27eHEo52Xlo2zOBEzIakunSVtpdXZlv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwMyBTYWx0ZWRfX0ry0pctmejK2
 GGp9mQAyNeSR35bxfRZBCp5DI8TWGx7p/ThKr91PnUkRiqBze8DIQST2Sa9VoiCOoQoVsuFgYf/
 XcE1Jz41BrVd7tY2/cdTQM6ysVdjxkw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 impostorscore=0 lowpriorityscore=0
 adultscore=0 suspectscore=0 bulkscore=0 clxscore=1015 phishscore=0
 spamscore=0 malwarescore=0 priorityscore=1501 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612220003

T24gTW9uLCBEZWMgMjEsIDIwMjYsIFh1IFlhbmcgd3JvdGU6DQo+IEZyb206IFh1IFlhbmcgPHh1
LnlhbmdfMkBueHAuY29tPg0KPiANCj4gV2hlbiB0aGUgaG9zdCBjb250cm9sbGVyIGxvc2VzIHBv
d2VyIGR1cmluZyBzeXN0ZW0gc3VzcGVuZCwgdGhlIHBvcnQNCj4gc3RhdGUgaXMgbm90IHJldGFp
bmVkLiBBZnRlciBwb3dlciBpcyByZXN0b3JlZCwgdGhlIHBvcnQgc3RhcnRzIGluIHRoZQ0KPiBE
aXNjb25uZWN0ZWQgKFJ4RGV0ZWN0KSBzdGF0ZSBpbnN0ZWFkIG9mIGl0cyBwcmV2aW91cyBFbmFi
bGVkIChVMykNCj4gc3RhdGUuDQo+IA0KPiBBZnRlciB0aGUgY29udHJvbGxlciBpcyBzd2l0Y2hl
ZCBiYWNrIHRvIGhvc3QgbW9kZSwgdGVzdGluZyBvbiBhbiBpLk1YOC85DQo+IFNvQyBzaG93cyB0
aGF0IGl0IHRha2VzIGFib3V0IDIgbXMgZm9yIHRoZSBwb3J0IHRvIGxlYXZlIFJ4RGV0ZWN0IGFu
ZA0KPiBlbnRlciBQb2xsaW5nLiBJZiB4SENJIGlzIHJlc2V0IHdoaWxlIHRoZSBwb3J0IGlzIHN0
aWxsIGluIFJ4RGV0ZWN0LCB0aGUNCj4gcG9ydCBkb2VzIG5vdCBpc3N1ZSBhIFdhcm0gUmVzZXQu
DQo+IA0KPiBUaGlzIHByZXZlbnRzIHRoZSBsaW5rIGZyb20gcmVjb3ZlcmluZyBiZWNhdXNlIHRo
ZSBVU0IzIGRldmljZSBtYXkNCj4gc3RpbGwgYmUgaW4gVTMuIE9uY2UgdGhlIHBvcnQgZW50ZXJz
IFBvbGxpbmcsIGl0IHNlbmRzIExGUFMuUG9sbGluZywgYnV0DQo+IHRoZSBkZXZpY2UgZG9lcyBu
b3QgcmVzcG9uZCBhcyBleHBlY3RlZC4gQWZ0ZXIgdGhyZWUgUG9sbGluZyBhdHRlbXB0cywNCj4g
ZWFjaCB0YWtpbmcgYWJvdXQgMzYwIG1zICh0UG9sbGluZ0xGUFNUaW1lb3V0KSwgdGhlIGNvbnRy
b2xsZXIgcmVwb3J0cw0KPiB0aGUgZGV2aWNlIGFzIGRpc2Nvbm5lY3RlZC4NCj4gDQo+IElmIHhI
Q0kgaXMgcmVzZXQgYWZ0ZXIgdGhlIHBvcnQgaGFzIGVudGVyZWQgUG9sbGluZywgdGhlIHBvcnQg
aXNzdWVzIGENCj4gV2FybSBSZXNldCBhbmQgdGhlIGxpbmsgcmVjb3ZlcnMgcXVpY2tseSBhZnRl
ciB0aGUgZGV2aWNlIHJlc3BvbmRzLg0KPiANCj4gTm90ZSB0aGF0IHRoZSBsaW5rIGtlZXAgYXQg
VTMgaW4gc3lzdGVtIHN1c3BlbmQgc3RhdGUgYmVjYXVzZSB0aGUgYW5hbG9nDQo+IGNpcmN1aXQg
b2YgUEhZIHN0aWxsIHJlbWFpbnMgcG93ZXJlZCBvbiBpLk1YOC85IFNvQ3MsIHdoaWxlIHRoZSBk
aWdpdGFsDQo+IHBhcnQgb2YgY29udHJvbGxlciBhbmQgUEhZIGFyZSBwb3dlcmVkIGRvd24uIEFs
c28gYmV0d2VlbiB0aGUgY29udHJvbGxlcg0KPiBhbmQgUEhZLCB0aGVyZSBpcyBhbiBpc29sYXRp
b24gbW9kdWxlIHdoaWNoIHByZXNlcnZlIGNlcnRhaW4gc2lnbmFsIHN0YXRlcw0KPiBiZWZvcmUg
dGhleSBhcmUgcG93ZXJlZCBkb3duLg0KPiANCj4gQWRkIGEgMiBtcyBkZWxheSBpbiBkd2MzX3Jl
c3VtZV9jb21tb24oKSByaWdodCBhZnRlciBQUlRDQVBESVIgaXMgcmVzdG9yZWQNCj4gdG8gaG9z
dCwgc2luY2UgdGhhdCdzIHdoZXJlIHRoZSBpc3N1ZSBzdGFydC4gVGhpcyBhbGxvd3MgdGhlIHBv
cnQgdG8gbGVhdmUNCj4gUnhEZXRlY3Qgc28gdGhhdCBhIFdhcm0gUmVzZXQgY2FuIGJlIGlzc3Vl
ZCwgYXZvaWRpbmcgYW4gdW5uZWNlc3NhcnkgZGV2aWNlDQo+IGRpc2Nvbm5lY3QgZHVyaW5nIHN5
c3RlbSByZXN1bWUuDQo+IA0KPiBDbG9zZXM6IGh0dHBzOi8vdXJsZGVmZW5zZS5jb20vdjMvX19o
dHRwczovL2xvcmUua2VybmVsLm9yZy9saW51eC11c2IvQ0FBUHMySFJEMHRkeVQ4c3oycGhGVVFo
a1NQUV9ueDcqR1NBPU9pbUFxVjRreGN5b2VnQG1haWwuZ21haWwuY29tL19fO0t3ISFBNEYyUjlH
X3BnIWRuMkRKY2NzdVN4ZEJRUTNSeF9jdTVpeTdwTUZ3b3d1ZzFISXFodUlIMkVqX2tPclJ3U21m
bTB6NnpCREY1TGpFLTlVVnJ0WlE2MFByWS1LTVVoZUZHMlIkIA0KPiBUZXN0ZWQtYnk6IEFkdmFp
dCBEaGFtb3Jpa2FyIDxhZHZhaXRkQG1lY2hhc3lzdGVtcy5jb20+DQo+IFNpZ25lZC1vZmYtYnk6
IFh1IFlhbmcgPHh1LnlhbmdfMkBueHAuY29tPg0KPiANCj4gLS0tDQo+IENoYW5nZSBpbiB2NDoN
Cj4gIC0gTW92ZSBmc2xlZXAoKSBpbnRvIGR3YzNfcmVzdW1lX2NvbW1vbigpDQo+ICAtIEltcHJv
dmUgY29tbWl0IG1lc3NhZ2UNCj4gIC0gS2VlcCBBZHZhaXQncyB0ZXN0IGFzIG5vIGJpZyBjaGFu
Z2UNCj4gQ2hhbmdlcyBpbiB2MzoNCj4gIC0gQ2hlY2sgZHdjLT54aGNpX3Bvd2VyX2xvc3QgYXMg
c3VnZ2VzdGVkIGJ5IFNhc2hpa28gQUksIGl0J3MgbW9yZQ0KPiAgICBtZWFuaW5nZnVsIHRoYW4g
cHJldmlvdXMgY2hlY2sgY29uZGl0aW9uLg0KPiAgLSBEcm9wIHRoZSBhZGRpdGlvbiBvZiB0aGUg
bmVlZHNfZnVsbF9yZWluaXQgZmxhZyBpbiBkd2MzLWlteDhtcC5jDQo+ICAtIFVzZSBmc2xlZXAo
KSBhcyBzdWdnZXN0ZWQgYnkgRnJhbmsuDQo+ICAtIEFkZCBBZHZhaXQncyB0YWcNCj4gQ2hhbmdl
cyBpbiB2MjoNCj4gIC0gUmViYXNlIHRvIGxhdGVzdCB1c2ItdGVzdGluZyBicmFuY2gNCj4gIC0g
QWRkIGl0IHRvIG5ld2x5IGFkZGVkIGR3YzNfeGhjaV9yZXN1bWVfcXVpcmsoKQ0KPiAtLS0NCj4g
IGRyaXZlcnMvdXNiL2R3YzMvY29yZS5jIHwgOCArKysrKysrKw0KPiAgMSBmaWxlIGNoYW5nZWQs
IDggaW5zZXJ0aW9ucygrKQ0KPiANCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvdXNiL2R3YzMvY29y
ZS5jIGIvZHJpdmVycy91c2IvZHdjMy9jb3JlLmMNCj4gaW5kZXggNDZkNzkzZDIwNTc2Li42Yjhj
M2QzNWJiYzkgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvdXNiL2R3YzMvY29yZS5jDQo+ICsrKyBi
L2RyaXZlcnMvdXNiL2R3YzMvY29yZS5jDQo+IEBAIC0yNzEzLDYgKzI3MTMsMTQgQEAgc3RhdGlj
IGludCBkd2MzX3Jlc3VtZV9jb21tb24oc3RydWN0IGR3YzMgKmR3YywgcG1fbWVzc2FnZV90IG1z
ZykNCj4gIAkJCWlmIChyZXQpDQo+ICAJCQkJcmV0dXJuIHJldDsNCj4gIAkJCWR3YzNfc2V0X3By
dGNhcChkd2MsIERXQzNfR0NUTF9QUlRDQVBfSE9TVCwgdHJ1ZSk7DQo+ICsNCj4gKwkJCS8qDQo+
ICsJCQkgKiBHaXZlIHRoZSB1c2IzIHBvcnQgc29tZSB0aW1lIHRvIGxlYXZlIFJ4RGV0ZWN0IGJl
Zm9yZQ0KPiArCQkJICogdGhlIHhoY2kgZHJpdmVyIGlzc3VlcyBIQ1JTVCBzbyBhIGNvbm5lY3Rl
ZCBkZXZpY2UgaW4NCj4gKwkJCSAqIFUzIGNhbiByZWNlaXZlIGEgd2FybSByZXNldC4NCj4gKwkJ
CSAqLw0KPiArCQkJaWYgKGR3Yy0+bnVtX3VzYjNfcG9ydHMpDQo+ICsJCQkJZnNsZWVwKDIwMDAp
Ow0KPiAgCQkJYnJlYWs7DQo+ICAJCX0NCj4gIAkJLyogUmVzdG9yZSBHVVNCMlBIWUNGRyBiaXRz
IHRoYXQgd2VyZSBtb2RpZmllZCBpbiBzdXNwZW5kICovDQo+IC0tIA0KPiAyLjM0LjENCj4gDQoN
CkFja2VkLWJ5OiBUaGluaCBOZ3V5ZW4gPFRoaW5oLk5ndXllbkBzeW5vcHN5cy5jb20+DQoNClRo
YW5rcywNClRoaW5o
