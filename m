Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797561494;
	b=tUbAo8okjxegF436GZmHVtZaMu/F0J51MO9cRzIO60eTdJL0GmNTPDTzpU0nxoqagab4
	 nSgGOAv9d3UmwFZFv0dw+OxRrlI7h+hmocU/4ZCLkL32S2rqlkl3kyV33hIFHKPq8YwPW
	 wcfyHQJIhicu8/hRMAOvQ37AXrwSRYnfgDT6W3rIzgtrRK7rcICI44OAX3ss4+gCSLdPa
	 WBDdkgRHQo/mX5OHxtvSQffyEtej9yTGmEPa/5w7QNwxBmZqDndOPoJR7Ej5u2KH/HNTz
	 guz1nbVFHQ0jfI4hRRrYVrxCthjSuUgwelkI607urnb5on/SL0fHX24gsLm+LkTRcnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561494;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yHbToQ8TuyJWWrhZURdGiPlCWbMgRCGChSjaRDuDdEI=;
	b=LW5ZYMBqtIKYnmokYaeGoWuuR6mDQj8TRR2RM4NPN0znwN4kmJqoE/zaSPNrGjwePCVs
	 lV7MEAktMsodU1U2lVTxril4fmx/Cq8wpwZIsyZ0Un1T7YGp/0FHs5UZsH3uF5E8IOtko
	 5hpr0qw4FqGEh0cWq+y4qVLB1hbNGq6QukZWLmTKKK1I5Ehl+vU4fcGpl9DXg4bpd4n6+
	 /1U75HXpwyAzPP0rgidoI5PoZmwLaiBAxxobrhNUF5p8vHpp1UJT0hTS439lDG8CNvLgl
	 K3hOlvpZ87V9J6AcOzazgWiGH/nBgb8YrhIxQzTmWxR63vCABUErXKzRYvhowABdbSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=JJJxRyWr;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=SXbCw4UU;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=XKdso2y0;
	arc=fail smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBE44606A32D
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 02:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBE44606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=JJJxRyWr;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=SXbCw4UU;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=XKdso2y0
Received: from pps.filterd (m0098572.ppops.net [127.0.0.1])
	by mx0b-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNstuN2872155;
	Thu, 17 Dec 2026 18:38:07 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=yHbToQ8TuyJWWrhZURdGiPlCWbMgRCGChSjaRDuDdEI=; b=
	JJJxRyWrVEFqMlMCbrogAuoLnwhXcH3l27XFvvShMs9UrgCWdEhHc9+EcQOpbUv8
	awLIrXbi6Yrco7CS35KeZH5HxyLjsvuIObu87vttUONka9cZPmmcWb4xApHdDuF1
	bcPEpEtv14B39jmodQNQGpoZSx5MXe2Rv7P4K4fNKVyT6Aep3DYoSinJTq5y4MiT
	bkw2Fg3kVPw6okdMWUvF+2ZzaPrHEUP59xVuTOcPfut9Yzj2D93uGWF7LmYe8gxF
	0eyaCZS0/VVJdbZefhd0vqXUHvpTtY3GGZFWs+AL3byW5D1IIYdf5NSux+R/FtvY
	bskDEHZ4AJfUDXN+NIrDIQ==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0b-00230701.pphosted.com (PPS) with ESMTPS id 4jmp2m9xep-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 18:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797561486; bh=yHbToQ8TuyJWWrhZURdGiPlCWbMgRCGChSjaRDuDdEI=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=SXbCw4UU6OeRsvh3ILhniF2JCrhgHcYizNoQHDQ6YC4bi0JO1R5MyX2bM3lyFnKAS
	 cAuw56U8ZLsTw3lgMygqsozuo+Pg6wNezN7tFMX3xdJOCxd6BvINVhRCaZh0TigC+6
	 jvj68KD/3mbvXIkZfUzCz8yP9LaS1Z5TCNwQ9kZfkihtlcfUIyhzR/m3nYdKbGarts
	 kaxI7ZzVujd7Ufcl9luODQBrhATPek9dYWJGcnGs0qDIkMmPKTbxkkt+r5i3yuItYi
	 2x6bHcY/kzGC1/Kyur1lD6uz7GAqfSUA6rSAYKJUqhoL6Re1AUVZnECQzmlSUuftJi
	 qSAQLazb0lkSg==
Received: from mailhost.synopsys.com (badc-mailhost3.synopsys.com [10.192.0.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 6C1F040134;
	Fri, 18 Dec 2026 02:38:04 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay3.synopsys.com [10.4.161.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 7EF4DA0086;
	Fri, 18 Dec 2026 02:38:03 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=XKdso2y0;
	dkim-atps=neutral
Received: from CO1PR07CU001.outbound.protection.outlook.com (mail-co1pr07cu00102.outbound.protection.outlook.com [40.93.10.90])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 77B554015C;
	Fri, 18 Dec 2026 02:38:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=if5Gzaymw3sTWRK/8wXQY/+nHF2k5/X7foGQhDOnIykBpAFGGSAVpd4lUlMY+v0g9ebbt8yhEtUW6pydavQ7qMlK6IItwHSFSckAUnENKLvMLK7nAijWlz/vFHqO4DI1g8itaU38WUz3uBa5wQLbmTzYKhljmd3g2dOmHklIQp/WWHbLlcySR23nooNG5fWbLBPKE6CA5uhmCfhEfCp7Cza79SaiQ0xktw6vXifUsnJIPXZo4gsP760C2loCjAA2qknfN+GsgpBEVj4Gu0eylSDFb9v/bNvUdOXWhmIna4UxPa7pxMxq53jjxhuEU8vFxErkDzsBEPH3OP2Ooz7lrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yHbToQ8TuyJWWrhZURdGiPlCWbMgRCGChSjaRDuDdEI=;
 b=V6y0qmKrSz8OoMCsFEW9vkgxOpkDw8Xqajz9yI0zblCkwF9mtQcedpS2Seyse3MN1gA+iLysm5j38J4/U5a9K7zSHIwfRJe1Y0h4vJ7E0t/mSWoOUeblD+LPmHMMBVw5Q0473lbf0v9VnXbegROm1EpDa6hf6kqTWFNJunDBmwfyNHl+oGETErdhyHUIBZoDQlPm6ps6nwSAYJW84s6oLcUe68L1pvdUbxQi4Rp3OApqXdnGC0wdcOr6qFexeulTXPUTEbYgmoSZZHui3+ecQKpWsY5GJADZZrZ3lYyU2QzphLPOop+4mhfkm3IcO6aIQR21d3JbT1SDuL+f0KiUPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yHbToQ8TuyJWWrhZURdGiPlCWbMgRCGChSjaRDuDdEI=;
 b=XKdso2y063R83iilFZ4Z8iRI6vMIM91E6KzSpZh4KMwq+JnhKIHBCFZMYOt532FbRSSyoLitzY0mOJdHnfFvlOVOanXdiYuVBH/wx7C+LTDDIyBegqn5y8LclabXGo9iYJL/gk/aGHjqWKQkmCkr5+AnyNu5typk336zjzFp1B8=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by MW3PR12MB4427.namprd12.prod.outlook.com (2603:10b6:303:52::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 02:37:58 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%4]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 02:37:57 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Peter Chen <peter.chen@oss.qualcomm.com>
CC: Xu Yang <xu.yang_2@oss.nxp.com>, Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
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
Subject: Re: [PATCH v3] usb: dwc3: wait for the port to leave RxDetect before
 xHCI reset
Thread-Topic: [PATCH v3] usb: dwc3: wait for the port to leave RxDetect before
 xHCI reset
Thread-Index: AQHdjUMa/h0FNb0UEUCiDM8BzI5X0LdgzksAgABH4oCAAPlXAIAAB4kA
Date: Fri, 18 Dec 2026 02:37:57 +0000
Message-ID: <aySaHgoSU8lkr-cz@vbox>
References: <20261216095703.1215657-1-xu.yang_2@oss.nxp.com>
 <ayOIvMlXvHi7H371@hu-petche-lv.qualcomm.com>
 <5ttyqb7m7d4d6k5dlqodyyfyyfc5wf2xxa6obz3656ctjqajgp@kmojzuiojitr>
 <aySWMp653s5Pm9Kh@hu-petche-lv.qualcomm.com>
In-Reply-To: <aySWMp653s5Pm9Kh@hu-petche-lv.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|MW3PR12MB4427:EE_
x-ms-office365-filtering-correlation-id: 21fafe14-b612-42f4-dd3f-08df5cafed30
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|7416014|1800799024|18002099003|22082099003|38070700021|261022075727099003|10067099003|261102123227099003|261026140227099003|261021123027099003|261022105027099003|261026121527099003|261021121427099003|261028144727099003|6133799003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 ff77pWh6+10laL+MQvn3oq9ipDW22lv32qjsRaiZENtVYKDQscxynxbj/vcJdOTsFsLkLGMNOG1IflpmQoH77o/tEOFywhrXr5oj64IdKxLEj+ZzCePlfbry2xCORSRGMjBWMhO3pFdIgB3HZoO0HahDO9LSLCzD1yb5M8ScAQoHC7hiua7fSV9oecvJ7Hf/fhH8JLTYLl9FMEKbOUK+pvgXV+pTyj/z59dGM3OcGYmcxpddvYRiWJJw0kYRrcCyr8D2phb0BlF4ZXZ/gIlAm2Yti9I67Eib1AqlQUban6s2YC0LGxr9hrLZjWTm+iCWjklUoTAZjdue4DIgRJZgVPSAib4hDrNacMQp99QIzUgL1dJvMjCR8IYF2g24S1klCbMJFGbqdskUqP4+pNAGDqj0T8h606UAhlng3iDyh5W3AKe8CCg2/EW+Bg334NADfrcu/HzLKt43HxW6inLAp5X4ynToAc6ENglgiw+OmBuqtZarSunclyqtpK3zcrJ8DDCy4WsHwotdkLJkHu27hbQAFjPmZQmJuquQm7Ugjj7/VLaAggWtj/HoUxrvNlJoyR1jlIr3pQKroctto5yPlL33Vd6cgUr4oRYMnfQ5Hh7PfyHiatRzdwqFy6R3YWMRy5N4gCcvo3zSfjOllnBwo6pIzihOs11re0cRvFEfj3v4yM/IbaCbeZK4qumBKJktDDcJO/sV/dUpvUBNXrh2ZhcfMKhUwh/yh/SqHIzQCcE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(18002099003)(22082099003)(38070700021)(261022075727099003)(10067099003)(261102123227099003)(261026140227099003)(261021123027099003)(261022105027099003)(261026121527099003)(261021121427099003)(261028144727099003)(6133799003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?TTVUdGVIRUd1b3g0cC9XUnlQbE5LL3diMFJDbG9tZ3BzbjJGNkMvVDJjblNB?=
 =?utf-8?B?bmYrR3dEeVRvbmlIQTVkdUxuakQ4THhOVXRod01MWlJyS0hHZ0ZHNWtkNnNu?=
 =?utf-8?B?ZlJJVjB5eE96aFJsQlUzMFpSMVZGdFBpVkpZWnU5OVNBSVZDRHhjTkl6dHh1?=
 =?utf-8?B?cjhURmFXNUhDSGFzZjFQdEJyc3IzVVhObTExZTZwU2ZJb2dabHZPVHJaelBQ?=
 =?utf-8?B?TjBZNmlpeG41SDZJY05vL0RwNHZpNUhyT0s1SVVQZFlYdTJOSHV5SVlHM2Rs?=
 =?utf-8?B?Mlhmd0pHS1VSUnhqQ1k1dU5ENWVCdVhxWGMra05VcmN2aDkzTGxVMDlUeUJ1?=
 =?utf-8?B?ZEhDRFFSZ1dkNkdCclJGNVhUZVc3aTdMeEJpTlYwQUtHRlYxTUk4VElWYVRa?=
 =?utf-8?B?M2ZsdXgyK0thVVpUZ1Q4RS9Udk04MkZUZm8xUVB4a2owSUZZUm84dWdjVkda?=
 =?utf-8?B?eTMwY0ZGcXVac0s4UmphOThoajdMbEJRdjJwSW9iR3F5dk9XaW9HWTRBQnha?=
 =?utf-8?B?QXNRTURJNnExNzVQOS8wWXhHWVVpS1JLYkU4cjN6ZjhzRHdnTjVSV0dUM1pw?=
 =?utf-8?B?c1Z0azdLcFFKZDRKOVVrTk5GZld3L1oxNmFXOHpBZkJjRy8yZmRBMGhRY3dO?=
 =?utf-8?B?Ym56ZGxGSVR1blNWYXF2ZzFRbGZwcEdlNW0wYjNBQzg3bHhWYWpGaU16NmxM?=
 =?utf-8?B?UVJxcmhwZ0pEK3dTU3FBekhYNCtBZ3JLM1JJT2M5WWp5eXdVUGJUZDdyTEpx?=
 =?utf-8?B?NVlidUVsc0lycFVTWnRYRyttbEpmYXdqb0ZhMnRidzRmVHA1MVNZZjVPU2Vy?=
 =?utf-8?B?NUxySVN1aDJuNDZkaEY1MURmbVZPN0FTL2lnbXFoSXk0dndWSkdFNXE3QmNn?=
 =?utf-8?B?TFhDYkJ4TjhLNFJVQ0tFL25odDd2T0ZDNWxBb3FCOU5ldyt5MTc3N0ZxQjhL?=
 =?utf-8?B?UE1Xb2dKNGlBZHJvcmcrc2paZUV0dVhLZTREeGRmYjdsY2J5VU5rWmtrRENV?=
 =?utf-8?B?SWZJdUpkdUJyMklicm9zb3ZBVG1SaDJ5SVBuYXRVanFkL3VackliZDAwTXdp?=
 =?utf-8?B?VUtSZDdlb1ZXZVRCdUVTRFRJTnZEelprcTJ1Z1IwbzB4aWxSeGZNUU5HMDV3?=
 =?utf-8?B?bnR0MjlVNkdoVTVtZm8vWldMUzUvamZRaE5mSWdjdmtGVnl4VDF5S0RkVXpI?=
 =?utf-8?B?bGxYbGJ1VjJKL29iUlBvVDAvM1FkZVE3bzcvdmRIYUVPZlJRYmkvZjdvbDhY?=
 =?utf-8?B?Y1JvbU5ndHlXZkNvdUlNN2VEMkh4c24rK0NZN3FXTnVneW56Z3IwVWpRTXhT?=
 =?utf-8?B?cmdJblVGWDBYbzQxaEZZQlJZYkN6bVlZaDhRT00wRkpuUnlaNE5uQTdyYXIz?=
 =?utf-8?B?UmIxU2pTNUR0dnYvenRlR2tqODJRN1ZBamtueWVGVWhHV2Z6SFpXdDJuSGFX?=
 =?utf-8?B?L2FlblNZM2lEYnRLbEVNbENab2YwT3JRUEFxNWpianFaTmxNVFFnekN1bHZm?=
 =?utf-8?B?b252QjlQRVZRdHh4NHcxWDhaWlU1SXRFOEpsLzJ1MTVWWWhtOXJIWHZKZWJh?=
 =?utf-8?B?RjlWdHd6eE5zek9zaURxcEI4dUFLK0JLL3BlNVNVOHg5TGVqbWMrUzhia0tL?=
 =?utf-8?B?RTBrMzVnQm42Y1EveGYyQ2dIdG1MbnNTT3ZvTkMvWWlwaERrTzYzNzJsb3lH?=
 =?utf-8?B?SDljT0x3RnlmMHVlam5KeWQ5eHRmbkdCRjhUaDRjaFBYUVJKbWJWNHFidThE?=
 =?utf-8?B?TkV4RmRqaktzaWxZaHhxZ2wxWC9RZ0IrV2lEMkRJY0QwMlNGTkFjc1pHdjNr?=
 =?utf-8?B?OVNmeUV2UVgwNjR6d2FJek9oK2VoSmVJS3JVRHFOb2JybFFFN2FKM2tzWFFP?=
 =?utf-8?B?byt3REpSb3hyYlhmVkc1SUQwQXJDZEx2bTVqY1FmOHAxNlo3ejRPN20yNGUx?=
 =?utf-8?B?NzJRRmJOeTlJS1ZicGQ5Q0lrSGpNem1YUzFUQzZYZWZSZzZ2VmV5NUZiOVNG?=
 =?utf-8?B?N0F6QkZ2b2pXeG5QQm1ETW1xMEQwbnNOdnFGUndLUmdKSUM0NnFCOU1WUEh2?=
 =?utf-8?B?Z2EydkZEaXcxb29KYXpTOFJQU2srYnZHQU4xUnlhM0M3R3FiT3NvdTZwZjlV?=
 =?utf-8?B?UXIxdDg4WWpmQWg5Ykk1WDhUQ0tIdnp3cGRzcFlkMXdUazlpOWhtWWtaTnNF?=
 =?utf-8?B?cW9NWGtPRVFvcjNDeUJranhTeGttR3VzcWl1bzVVYVNDbU9mTFQrc25PdE5M?=
 =?utf-8?B?cThKanJKc1FSN2U0TEQ1bkp0Wlk0aStQWjhVSFhldEFEcjFvNmk2b0pENFFB?=
 =?utf-8?B?dmxXQkJJU1krMUNZUjJLQ1p1cWk5WDhmN2FnTEJ0bUVUWStLNnQ5dz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <FB6D1602E9A829409D733EB62012932D@namprd12.prod.outlook.com>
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
	T3fdXO7t+rjM28b5XBrzPjFcfwLJo2fIOu9Nzlbhxw325WaNKHv3CC06zjCadiN1TApnm5n1qwoMpZQE+k2zT+4QVgHjjbqz9hIn/EZprzTlsq+lXw4itC0E3o/ptwF/Fsnfk4urYkXO+V9dSwQvDVjT+j9i6azEoRFSWFqiAYzBT7Ho/9qR0g5ZmZSZPkGUnlDVugtNH4s9jJwJWzf0DhwUpwVKfu3Zh4t21lYCxS9zqDjVjJINd0QD5kLW1xtRG09m2m8cEq1rMk5Q/3QTh2YuhZLA0KDLUU8wTtYCGf5G0znwxEysMmpTOOPbbghty4ff0zO+qiK54awVNoxX/A==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	x7qTDZEmE9IUrCge4GjtibB7GGLb8fM4ccFWVwT2/zhCyLJTvN1AtlyQQr+R6A34gB5l+ceMDa5361gA6pJOFZrySTytLDH4R2n7EG1bVHTNV3rs90aupIXT2Hyl7fuDNqRQC8I8oGsHefDoYOG8FHs7EiwMy1G0Aq66Vj81+6kpgNQpTnxBehaRIMZMwvZCm/4ZWuN/3NImFvwqzokE4RnOhRIuHlBB68XYH7hwEyzFo6aA2pDqI3O1Bk2M4MMJ0hduta2Ayh+RFhdppDCPpOuJey+nYiJpcIMibQ0pJ1GhZQGfpUp6vUIdT8RgpOz75wuvPrIT4R1NJFKecEGvQssiJpaZg2DcgGbNclJC6FDi7PcFn9TVSeIeYtFlX/joFp8wBVdSyB1ipTll8kTKKJrI4scRozTLM5SxibjJOmYjpQqMsVFXqtD/UrmJN45NkZe+H1x/y41aDvSak/EM3t3oMsrrXQVXNY6Uz+lnWZK5DdRfNx7yga4ezRGpRhfRrpKlc3SwtsuSSag8LPwkYtnX/hTXlCwTW6YTPO5SJSbYisQpvHwo1HKSh4tCNZsmpVrK3JSvUnzY+41x/WUogYX1Aka11zhJTqPl4AIN09/c4a+/wVywEJYuEDFQty6sQWeqsnDII4tpQQWFdykyBg==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 21fafe14-b612-42f4-dd3f-08df5cafed30
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 02:37:57.8102
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 95n4gtL7bap3D60ygni2WOw283bJV0GCk+bB4C/gw8cg2jtPXMyAyzA/JEWc2sGVfy8Q6BkYzd8lnrnHoOdfDQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4427
X-Proofpoint-ORIG-GUID: VFPq4gUFXQlC-hoeR81i-Pry5vKmV37t
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMCBTYWx0ZWRfX53MND4DQMpwo
 WAImHHIT/xzmbt5t2Zj8DL9+a4fpX2AHTZ0eHVJArysJcdT4DK0uI7F/OhPX+zmJSR+Ed296nzu
 JvNxiVqiVQ7zftxjkWLp0InYMHXOBKCjdAdxuxqCoaAdWGhZ9Qa4hFA7WvqfVSaGixufcBKZowW
 ek92fk4vGiISF19lavrqEHAqE67fMnTS9L2Z7bX3pTJNngys0IyMEVJsioc960GdMEi/enuj30q
 ntyD0jhy2bV+sQnXCnc8b+2KoQKdzBkPcXNXB9JpHmaU95a45uolaV04DcyL/q3CMoSyxP/+Q8Q
 MR+Y2NkySQCOwps/4P+KieITRhTAvUorioWTokmpqtG37AuHWDx6nIoKjjBNzzuPmLJ0AUxpLVv
 TgEP8CROLcQKx6rkTV6FAFDbs8lqQ1xsh7HAyjWNzkwkXLbqCE8FRcVEQFnKXl1tUzNaQ9lT8Hb
 VbgDNqUUKjnPm+bNBQw==
X-Proofpoint-GUID: VFPq4gUFXQlC-hoeR81i-Pry5vKmV37t
X-Authority-Analysis: v=2.4 cv=dPIzC+Zb c=1 sm=1 tr=0 ts=6b249c8f cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=hEdfcAjkDTFuX0a5:21 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=qPHU084jO2kA:10 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22
 a=jSPayVjLy6xbsuKauFBc:22 a=8AirrxEcAAAA:8 a=nFS8pSo-BjKrOsEXvssA:9
 a=QEXdDO2ut3YA:10 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMCBTYWx0ZWRfXxC1Sl4+lmJ1W
 m14Zh6wQbSK6Hv4RZjFe0nUwrSHC9JhBITjTnp5Vpn8cMCOElNkmQBBucWNX+wURxuEwrDTzmyW
 //7CL0Su3yoVwVp8fKd7Mq46XlrgWLY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 priorityscore=1501 lowpriorityscore=0
 malwarescore=0 suspectscore=0 adultscore=0 spamscore=0 clxscore=1011
 phishscore=0 bulkscore=0 impostorscore=0 classifier=typeunknown authscore=0
 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612180010

T24gVGh1LCBEZWMgMTcsIDIwMjYsIFBldGVyIENoZW4gd3JvdGU6DQo+IE9uIDI2LTEyLTE3IDE5
OjE4OjMzLCBYdSBZYW5nIHdyb3RlOg0KPiA+IEhpIFBldGVyLA0KPiA+IA0KPiA+IE9uIFdlZCwg
RGVjIDE2LCAyMDI2IGF0IDExOjAxOjE2UE0gLTA4MDAsIFBldGVyIENoZW4gd3JvdGU6DQo+ID4g
PiBPbiAyNi0xMi0xNiAxNzo1NzowMywgWHUgWWFuZyB3cm90ZToNCj4gPiA+ID4gRnJvbTogWHUg
WWFuZyA8eHUueWFuZ18yQG54cC5jb20+DQo+ID4gPiA+IA0KPiA+ID4gPiBXaGVuIHRoZSBob3N0
IGNvbnRyb2xsZXIgbG9zZXMgcG93ZXIgZHVyaW5nIHN5c3RlbSBzdXNwZW5kLCB0aGUgcG9ydA0K
PiA+ID4gPiBzdGF0ZSBpcyBub3QgcmV0YWluZWQuIEFmdGVyIHBvd2VyIGlzIHJlc3RvcmVkLCB0
aGUgcG9ydCBzdGFydHMgaW4gdGhlDQo+ID4gPiA+IERpc2Nvbm5lY3RlZCAoUnhEZXRlY3QpIHN0
YXRlIGluc3RlYWQgb2YgaXRzIHByZXZpb3VzIEVuYWJsZWQgKFUzKQ0KPiA+ID4gPiBzdGF0ZS4N
Cj4gPiA+ID4gDQo+ID4gPiA+IEFmdGVyIHRoZSBjb250cm9sbGVyIGlzIHN3aXRjaGVkIGJhY2sg
dG8gaG9zdCBtb2RlLCB0ZXN0aW5nIG9uIGFuIGkuTVg4LzkNCj4gPiA+ID4gU29DIHNob3dzIHRo
YXQgaXQgdGFrZXMgYWJvdXQgMiBtcyBmb3IgdGhlIHBvcnQgdG8gbGVhdmUgUnhEZXRlY3QgYW5k
DQo+ID4gPiA+IGVudGVyIFBvbGxpbmcuDQo+ID4gPiANCj4gPiA+IEl0IG1heSBkZXBlbmRzIG9u
IGNvbnRyb2xsZXIncyBzdGF0dXMuIEkgdGhpbmsgdGhlIHN0YXRlIG1hY2hpbmUgaXMgYXQNCj4g
PiA+IFBvbGxpbmcgYWZ0ZXIgaXQgaGFzIHJ1biAoUlVOX1NUT1AgPSAxKSBhbmQgdGhlcmUgaXMg
YSBVU0IzIGRldmljZSBvbg0KPiA+ID4gdGhlIHBvcnQuDQo+ID4gDQo+ID4gQWZ0ZXIgcmVzdG9y
aW5nIFBSVENBUERJUiB0byBob3N0IG1vZGUsIEkgb2JzZXJ2ZWQgdGhhdCB0aGUgcG9ydCByZW1h
aW5lZA0KPiA+IGluIHRoZSBEaXNjb25uZWN0ZWQgKFJ4RGV0ZWN0KSBzdGF0ZSBpbnN0ZWFkIG9m
IHRyYW5zaXRpb25pbmcgdG8gUG9sbGluZw0KPiA+IHdpdGhpbiAyIG1zLCBldmVuIHRob3VnaCBI
Q1JTVCBhbmQgUlVOX1NUT1AgaGFkIGJlZW4gc2V0IHRvIDEuDQo+IA0KPiBJdCBpcyBzdHJhbmdl
IHRoYXQgdGhlIHhIQ0kgcmVnaXN0ZXIgYml0cyBIQ1JTVCAmIFJVTl9TVE9QIGFyZSAxIHdpdGhv
dXQNCj4gc29mdHdhcmUgaW50ZXJ2ZW50aW9uLCBlc3BlY2lhbGx5IGl0IGlzIGZyb20gcG93ZXIg
bG9zcy4gSSBkdW1wZWQgdGhlDQo+IHJlbGF0ZWQgcmVnaXN0ZXJzIGF0IHFjb20gcGxhdGZvcm0g
Zm9yIHBvd2VyIGxvc3Mgc2l0dWF0aW9uOg0KPiANCj4gW2JlZm9yZSBmc2xlZXBdIFVTQkNNRD0w
eDAwMDAwMDA0IEhDUlNUPTAgUlVOX1NUT1A9MCBVU0JTVFM9MHgwMDAwMDAxMSBIQ0g9MSBDTlI9
MA0KDQpUaGUgeGhjaV9yZXN1bWUoKSBzZXRzIHRoZW0uIFRoZSBwcm9ibGVtIGlzIHRoYXQgaXQg
ZG9lcyBzbyB3aGlsZSB0aGUNCnBvcnQgaXMgc3RpbGwgaW4gUnhEZXRlY3QuDQoNCj4gDQo+ID4g
DQo+ID4gSSBjb25maXJtZWQgd2l0aCBTeW5vcHN5cyBzdXBwb3J0IHRoYXQgdGhpcyBhcHByb3hp
bWF0ZWx5IDIgbXMgZGVsYXkgaXMNCj4gPiBjYXVzZWQgYnkgbmVnb3RpYXRpb24gYmV0d2VlbiB0
aGUgVVNCIGNvbnRyb2xsZXIgYW5kIFBIWSwgcG90ZW50aWFsbHkNCj4gPiBpbnZvbHZpbmcgcG93
ZXIgYW5kIGNsb2NrIGluaXRpYWxpemF0aW9uLg0KPiA+IA0KPiA+IElmIEhDUlNUIGFuZCBSVU5f
U1RPUCBhcmUgc2V0IHRvIDEgZHVyaW5nIHRoaXMgcGVyaW9kLCB0aGUgVVNCMyBkZXZpY2UNCj4g
PiB3aWxsIG5vdCBleGl0IHRoZSBzdXNwZW5kZWQgc3RhdGUgYmVjYXVzZSBpdCBleHBlY3RzIGVp
dGhlciBhIEdvVG9VMCBvcg0KPiA+IGEgV2FybSBSZXNldC4NCj4gDQo+IEkgc3VzcGVjdCBpbXg4
L2lteDkncyBjb250cm9sbGVyIGFuZCBwaHkncyBwb3dlciBhcmUgbm90IHJlYWxseSBsb3N0LA0K
PiBvdGhlcndpc2UgdGhlIGxpbmsgc2hvdWxkIGJlIGF0IGRpc2Nvbm5lY3Rpb24gc3RhdGUgZHVy
aW5nIHN5c3RlbSBzdXNwZW5kLg0KDQpUaGUgZGV2aWNlIHN0YXlzIHBvd2VyZWQgYnkgdmJ1cyBh
bmQgcmVtYWlucyBpbiBVMyBlaXRoZXIgd2F5LiBJZiBIQ1JTVA0KbGFuZHMgd2hpbGUgdGhlIGhv
c3QgcG9ydCBpcyBzdGlsbCBpbiBSeERldGVjdCwgbm8gV2FybSBSZXNldCBpcyBpc3N1ZWQsDQpz
byB0aGUgZGV2aWNlIHN0YXlzIHN0dWNrLg0KDQo+IA0KPiA+ID4gDQo+ID4gPiBJdCBtYWtlcyBh
bGwgdmVuZG9yJ3MgZHdjMyBjb250cm9sbGVycyB3YWl0IDJtcyBhZnRlciBwb3dlciBsb3NzLCBh
bmQgdGhlIHhoY2lfcmVzdW1lKCkNCj4gPiA+IHdpbGwgZG8gZnVsbCByZXNldCBsYXRlciwgdGhl
IHJlYXNvbiBmb3Igd2FpdGluZyBwb3J0IHN0YXR1cyB0byBsZWF2ZSBmcm9tDQo+ID4gPiBSeERl
dGVjdCBtYXkgbm90IGNvbnZpbmNlIG1lLiBUaGluaCwgd2hhdCdzIHlvdXIgb3Bpbmlvbj8NCj4g
PiANCj4gPiBZZXMsIGl0IHdpbGwgYXBwbHkgdG8gYWxsLiBUaGUgaXNzdWUgaXMgdGltaW5nLWRl
cGVuZGVudCBhbmQgbm90IGFsd2F5cyByZXByb2R1Y2libGUNCj4gPiBkdWUgdG8gdGhlIHJlbGF0
aXZlbHkgc2hvcnQgfjIgbXMgd2luZG93LiBJdCBpcyBlYXNpbHkgcmVwcm9kdWNpYmxlIG9uIGku
TVg4TVAsIGJ1dA0KPiA+IG9uIGkuTVg5NSwgSSBjYW4gb25seSByZXByb2R1Y2UgaXQgYnkgZGVs
aWJlcmF0ZWx5IGFkanVzdGluZyB0aGUgdGltaW5nLg0KPiA+IA0KPiA+IEJhc2VkIG9uIG15IGRp
c2N1c3Npb24gd2l0aCBTeW5vcHN5cyBzdXBwb3J0LCBpdCBzZWVtcyB0aGF0IHRoZSBzYW1lIGJl
aGF2aW9yIGFwcGxpZXMNCj4gPiB0byBvdGhlciBEV0MzIGNvbnRyb2xsZXJzLiBIb3dldmVyLCBJ
J20gZmluZSB3aXRoIGxpbWl0aW5nIHRoZSBjaGFuZ2UgdG8gaS5NWCBTb0NzIGlmDQo+ID4gbmVl
ZGVkLg0KPiA+IA0KDQpJIGRvbid0IHRoaW5rIHRoZSB3aW5kb3cgaXMgcGxhdGZvcm0gc3BlY2lm
aWMuIEFmdGVyIGEgcmVzZXQsIHRoZQ0KY29udHJvbGxlciBvbmx5IHN0YXJ0cyBSeCBkZXRlY3Rp
b24gb25jZSB0aGUgcGh5IGNsb2NrIGlzIHN0YWJsZS4gVGhhdA0KdGltZSBkZXBlbmRzIG9uIHRo
ZSBwaHksIHNvIG90aGVyIHBsYXRmb3JtcyBtYXkganVzdCBub3QgaGl0IGl0Lg0KDQo+IA0KPiBM
aWtlIGFib3ZlLCBJIHN0aWxsIHN1c3BlY3QgaXQgaXMgaS5teCBVU0Igc3BlY2lmaWMgcG93ZXIg
c3RhdGUgcmVxdWlyZXMNCj4gdGhpcyB0aW1pbmcsIGJlc2lkZXMsIGlmIHRoZXJlIGlzIG5vIGRl
dmljZSBvbiB0aGUgcG9ydCwgeW91IG1heSBub3QgbmVlZA0KPiB0aGlzIGRlbGF5Lg0KDQpXZSBj
YW4ndCBrbm93IHdoZXRoZXIgYSBkZXZpY2UgaXMgYXR0YWNoZWQgdW50aWwgUnggZGV0ZWN0aW9u
IGhhcyBydW4uDQoNCkknbSBmaW5lIHdpdGgga2VlcGluZyB0aGlzIGdlbmVyaWMuIEJ1dCB3ZSBz
aG91bGQgbW92ZSB0aGUgZGVsYXkgdG8NCmR3YzNfcmVzdW1lX2NvbW1vbigpIHJpZ2h0IGFmdGVy
IFBSVENBUERJUiBpcyByZXN0b3JlZCB0byBob3N0LCBzaW5jZQ0KdGhhdCdzIHdoZXJlIHRoZSB3
aW5kb3cgc3RhcnRzLiBBbHNvIHNraXAgaXQgaWYgdGhlcmUncyBubyB1c2IzIHBvcnQuDQoNClRo
YW5rcywNClRoaW5o
