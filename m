Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797635214;
	b=v17b86NasRir/tL5dCYLkJ2o6DD6KgEjX3DxOG1YGSbAg9xWnYkFqd/3nhj18Hls/woJ
	 tmrjKvlHYoltPWKKeBWs5gyJ4P3CS3yc9eMFPqXMkPhLzcDQl2sL01vOjGKllpk2S6L9B
	 c00b62QpdM5qET6QaeUrsG5tH+jZkiBno6CdWH7vNgunQ+yQcRLjwEblxvrI/nEzq7WXN
	 1Xys+S9cOXhOsGRinRm2rywfehVH7UAXr78yNuCRBLaxYYcnM8pJIvZjHJO1l2KLQGVBU
	 caDmqMWwtrV/S7CeMM4qZ/icfAGvzOWUaY4ELlDNHJaF+YS+mqhaYJJGdma4zp1CL8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635214;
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
	bh=T/cjBAQRcKeyI5dK4mMtk9vmj2PUthyYXV6eZvzVVmU=;
	b=IEcRHmqmtBdsDSGJHC+zS5Zp+8IRb0UmvdPXvEER3un9DJiLPWsg+NVhvxtCPObdb0Mx
	 yIramo8uHywdWCHPGN2xkKYuFiEiIMzUR5zSP6l5v4m83Dcw8n7jKtUKfoRMW8qEJFm/Z
	 q3RJTWH8i6S8q0Csjn3NhAkJYcnqHN+mVG3uq6/6yDr3rvI509u2J/RgR3VEBjx9LsWqx
	 x/uHIlua9BQQalGwqI96MrAKkIpmkwbOO/tDw7xkcLo9599ULvnYxfkQ/fQ1zUpGEcxtI
	 72XVHquk6F5mAI/aV6bQ8TW+EdiXIapLllV2HU4PIKm2iY4keykXesIuAt0UT+uGfFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b="duHvsPK/";
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=AEsPOE3+;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=V1DVGNVv;
	arc=fail smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB62606A339
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 23:06:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB62606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=duHvsPK/;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=AEsPOE3+;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=V1DVGNVv
Received: from pps.filterd (m0098572.ppops.net [127.0.0.1])
	by mx0b-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIKAxrx1046637;
	Fri, 18 Dec 2026 15:06:42 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=T/cjBAQRcKeyI5dK4mMtk9vmj2PUthyYXV6eZvzVVmU=; b=
	duHvsPK/GJm3+WnvLP9WbczdjMXrWUWQucUVLaOxahOy6IUASmhg1v/UdrL391bN
	qIT4cQfOW/PjCLYdwG2ZBzrPtTi0iK+5MUxEe69CY8yCr2E10Jfu3yQQqERVkIhh
	Z3+4ltu6L9qHx7g6xAKzLXx/BYrHSh1D6OY+s89Ca33I27bGGQxvJr4x2rV0REYk
	yiybzqhu/jZc1UwVxWqBTZGd2dqzRbB3LtzcGAo/JbPIEGtqcBHtV6oHmTCpQ9db
	ryJlXbVzPKVhgWsasoS97+SVUt0qbtdCJOO1ipgLn+yMbY9jJydKPX/gRIYRejdl
	Zm9Pk/S+goVWxFHLhNHsFg==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0b-00230701.pphosted.com (PPS) with ESMTPS id 4jmp2mfqf1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 15:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797635201; bh=T/cjBAQRcKeyI5dK4mMtk9vmj2PUthyYXV6eZvzVVmU=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=AEsPOE3+d94r0P+ASgBQwnVChAtbY0BY2KmD7if/RMshZKGhNSEIlkLrfqFDJMx0S
	 8xs+JQhr2Q9tAuj7vYHImoowj6GdW8CgixiGaTrrAhj63VMY4xdO+CEY/UNQwNqT80
	 QVlIMhNXMn72N70OfuMAPDEZzB12KBdBcb7us8SZCHUpy0Tsy7eDCNT/XTr4GM3nBd
	 UUqWu6mbAHdfYkKiBRU4CVr+UOt7qEVbtdl7qHZ29MY2I99mJjkzk3iIEVh8U0DfPk
	 tHowmg3QOp1DJVyLR7DHUhNVh/qRe7uTRllbkMaa7ximEfK1IdOt0cu88eXcWOxOr0
	 cobxYaUDtos7A==
Received: from mailhost.synopsys.com (badc-mailhost1.synopsys.com [10.192.0.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 88697401A0;
	Fri, 18 Dec 2026 23:06:39 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay3.synopsys.com [10.4.161.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 5662DA00D2;
	Fri, 18 Dec 2026 23:06:38 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=V1DVGNVv;
	dkim-atps=neutral
Received: from CH4PR07CU001.outbound.protection.outlook.com (mail-ch4pr07cu00102.outbound.protection.outlook.com [40.93.20.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id DC3CE40135;
	Fri, 18 Dec 2026 23:06:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fu0dzSGJB8Fv/4MNsp+rg2/IMJMLb9ssRQ8vRCUh3wK30Q+oRFIDC5aDSA52DqzOIyUDIrvfWHI8RUmNX0Atf+Tu2a4ZHPbHG/W8PKA9h8uVIBSrmlTrOyb47MXEKqEXiM9JYky7wuVOKQLq2JGUJTKzaQp+sgZK5/XN8LeviBR+uBkRlRrHI53YClNrw4QZtWylSCFtSAiP9aWezeFeuKPuleCcfMwFBIjesTiaMWjCmbA8o19iJ+vK28fbpOxxFnuX1cwM4MXn3DMWl6kx7F30U2cH4wX6D+Olqr4sM9iR/g9Zl0W8cnchCDLKEW2CCnMfVcTHUfCZuhYsmU8OOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T/cjBAQRcKeyI5dK4mMtk9vmj2PUthyYXV6eZvzVVmU=;
 b=SlRI+LJ8r0ucn8GgVt7BLAKbnqseoWJahL6SaeQa/AQlFkTiBaeAxPZWNYGWID29z8SLmxyzLmDM0rqvqDSKpvgT6Y8U3wh82j8joH2HEXTy3P+m2yX6z1Yr5LbC9VPPnc+npoxCqacrDRviOZMg/IL4myNDbgLB9L/JqALVhXkNHaT19bAXPzJ0YHJ1rzLw/IquyvRJws1xMCUDv99e17AeEw7ZCrpdyMmW2YGCnMQyMFhloxepkkXQxKNgDsYHChAEgYb120W3TKivEcxFDYCuFkozMejLaVAw6PEXcY/rUDJn0ghRvonkB/RG2Vf9DqTR3UJDDz2G8jRO5mlwvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T/cjBAQRcKeyI5dK4mMtk9vmj2PUthyYXV6eZvzVVmU=;
 b=V1DVGNVv/+MS7BS5PFpdNNyOognFiugK/iicKZW8UDFxqC5P3mzH/HnaU+z1XADAQW+DPA5kOW7tj82LbL6bR34gzH9WRX8K8CvH2/Fzz3tC+F7Lk6tiXVBZsy3zuYoh5f0cay11TR6zUSN8kf+6jjCWKF7etXXhlzTGEeb8fSQ=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by CH0PR12MB8531.namprd12.prod.outlook.com (2603:10b6:610:181::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 23:06:28 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%4]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 23:06:28 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Xu Yang <xu.yang_2@oss.nxp.com>
CC: Peter Chen <peter.chen@oss.qualcomm.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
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
Thread-Index:
 AQHdjUMa/h0FNb0UEUCiDM8BzI5X0LdgzksAgABH4oCAAPlXAIAAB4kAgAAhYACAAA29AIABKCGA
Date: Fri, 18 Dec 2026 23:06:28 +0000
Message-ID: <ayW3viC4hHZVKLi4@vbox>
References: <20261216095703.1215657-1-xu.yang_2@oss.nxp.com>
 <ayOIvMlXvHi7H371@hu-petche-lv.qualcomm.com>
 <5ttyqb7m7d4d6k5dlqodyyfyyfc5wf2xxa6obz3656ctjqajgp@kmojzuiojitr>
 <aySWMp653s5Pm9Kh@hu-petche-lv.qualcomm.com> <aySaHgoSU8lkr-cz@vbox>
 <ayS4hLRyk2pFNQ-s@hu-petche-lv.qualcomm.com>
 <hror6dprmssoxjiqwzri377cxxl4t2ghkvqwyzjzd4ee6wxjen@be2xaztlcvgm>
In-Reply-To: <hror6dprmssoxjiqwzri377cxxl4t2ghkvqwyzjzd4ee6wxjen@be2xaztlcvgm>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|CH0PR12MB8531:EE_
x-ms-office365-filtering-correlation-id: 86db69a4-9f77-40db-8c39-08df5d5b8c32
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|11063799006|4143699003|56012099006|6133799003|38070700021|18002099003|22082099003|261022105027099003|261028144727099003|261026140227099003|261022075727099003|261021121427099003|261026121527099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info:
 33lOBic1DfhY2feKSWkuBSAAprX0JIBEDRCwginUW6x2Gzqk2/TULi0i9nHoNJlUb4H2FH1mP/K9M8zTC1/7hcT1qBk0UzxsCfMBbP96wuSShvW+5MN7yyUDc+pGUKhklgtqOoPbZNexdgr/3fERZc9ghrZnV+DWZtPKcPDOpnU9MVUB+8k/YqEv//En7Zmuo1ZEukQ7gpt0Yp0mkLrIyqA0NG/DI0DfyA+jJL5f6rrXKL18s5PzKcphpINdR1dyIMoz81y+xekxB4MAgeLVG9/3JCFjEC2sQ7osOT/f5+MjfrJJjyZGs7oizypRqGF3hEimB1p7icBzKQst3GNmD3cnpWUhw3o9+3Nyk0kKBAoXFfEDrFeR2s9FuClpJODM9ML5qZAB2LpcXORFOL8G71f3S4rdyQCYEEzO61eGdStcOprcXa2+NMO6VNWcvLscyFjOHXBqNfREP5Tn90FkKo4zKqDPhMPBaO+ESfeTIkDCAiLPE+mIPEtuIXyruaBIn5pnZKPLqQ8UwO914YnqrfR2VO16T+YEmMrCcQrZ5g7L5ctAVpKR2dS12ifJFsNWcvZ2rQ0YKvnWNR0ft20AwBnHoKDkd+S/zeHELCm6e2IvOkaTRC+gcxr4pVR4inWbK6hPRJ4Bts5MJFKzDROIW4HE7B/xTvOf8PhLhuGeJg+turZykElCv7RL7PNUxJIvifuEt0NRdhT9HHMlQFeMOa6ysW+hx3iu9x40xfA2cu4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(11063799006)(4143699003)(56012099006)(6133799003)(38070700021)(18002099003)(22082099003)(261022105027099003)(261028144727099003)(261026140227099003)(261022075727099003)(261021121427099003)(261026121527099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?djhPM0RNSHFKV0FpRnBOUERWQk8yUElta0VnNTdiNmVVSHRlaDdSaEJRVVJX?=
 =?utf-8?B?Q09ub25tVTV3WWd2RjlWVGN1VVAxODFoVHEvSjlXcTRkUGpwRnkzUGdtdmZY?=
 =?utf-8?B?ZWlEYUN6VW5BdHBoN1ZPdlUwQnpvWno2SGx4VFkwNXRVN2pBbFB1RzEwOWN3?=
 =?utf-8?B?ZzJ2bmxEeGRKdFFxUjZkMWF2NWZHYlNnQ1BQemtZY2N0dkpJbHZ3MlhMT3h4?=
 =?utf-8?B?L1JpbHFLN0hjNTBQMDRDMGRJWDZhb0Q3SlgvZmd2c1dzZ1hzMG8wUXIwVzBa?=
 =?utf-8?B?RmtBRWVLQUV2b0pSV0ZmbHd4azZyMlBXTlJBVnV2K3RFOEVXS2FXNzlrcVNR?=
 =?utf-8?B?UlFKUzJEOW1kb3AyZGFDQmkyaTloZFdjejBYaTZDb3kzTmhWZFJWRVpyTnZO?=
 =?utf-8?B?Qm03WGRoSUxwTkdhTkZxL21rQVZWeVN2d1Z5L3krZklhYXhqMStOSldWMnQy?=
 =?utf-8?B?Uk9QaiszKzRocEFpbE9uNXVZLzJQUTJLYlVDYk8rRTIwRXpFU0lPemRBTy9W?=
 =?utf-8?B?SzVIblZzTlVQTVdTWTl3a1JJdDl5UjRadWQxakgzWi9DSEdMcHVrdXYzQnla?=
 =?utf-8?B?ZThFQVRpMTh5RUJrWk1iTGtCU2RIUDdZQTQya3lwU0xLTWJySVl6SjdZb1g1?=
 =?utf-8?B?YmF4Wmw4RlcxWlFZQ3BtaEpxeVVzWlpkVGplajgrMFdta0p2YzFSdGQxNUtK?=
 =?utf-8?B?MG8yVHNHZVZyNVI1SStXTFlRWHlscEJlcndvNldYVjJuNFBBNVh4eS8vbUt1?=
 =?utf-8?B?QXFPYkR5bnpqdHZ5NVBUSnpHSlJtRHozaWFRSDdGNFp3QkIzZXVUc0Y0bXJn?=
 =?utf-8?B?VGRiSktwc2dSR1RJSmtCN0xDdE54UW9sdDg2NlpQVUcrRVd0Tm41eG9YZ2lm?=
 =?utf-8?B?QUhIMFZQcTNBU3FUMTllQmVMTDNsOUJYRUtYM01JMERyQmtvMnMvZHNCUWhC?=
 =?utf-8?B?eGxlZmtQMkVUcWtqUndjKzVNUFJFZVRaSGwrSFR6dDh3eFhqWml2R0lRZnE0?=
 =?utf-8?B?TWdCcGF3R1AzZVF6OVRpaFZNY1V0TDlDTlM0cmtwZW1rSjFMNk55OGR4RGcr?=
 =?utf-8?B?bEZKUmRGRGZoQXN5eGJXcVczcVNiMWg0M2JBbWlnSEdDc0ZTTmNuUGxaM3c0?=
 =?utf-8?B?dkF4ZHJkaXFmY2lYN3JCMlArMFJyTDNEUzhNN2NyMlYvUjZOejJaYzJaN1VF?=
 =?utf-8?B?YnlCODdxbFZmYUR4dmlVc29lUVBkdGtwUTBwNFRnQmsxby9vN3VpYlRQd25t?=
 =?utf-8?B?dXlpM05Mc0JMWENuRzAzSzh2UklsNjROZis4aDdHalRFYldXWDlLeUsweFhq?=
 =?utf-8?B?Z0FuSFRQNjhOZnA5RlhHaFRyVXJndVZmWlA1UVdndXYvTW9mQWdGU0N3L2w5?=
 =?utf-8?B?WnlaTTM2WERPQ1RLZGwxM0I0RGRGMCtMV2JEM3VSZzVpYm5KU3JXL3llVGNY?=
 =?utf-8?B?YWxQT1YxZFVJSFQ0dHhweFpyekZLekVUR1g2M3M1T3BEYXBxRmRCVllWV0kx?=
 =?utf-8?B?UEZRTWZVNGRreUpGSDhYUTFtdGVFd3RLOWpOR1g5akRzeVdaa0YrYitEaVZw?=
 =?utf-8?B?VVhUaDBPcjdySGJwOWVGdWlLNUIyRzRBNHc3U2ZvSExyYUpaSUpIa2hXdE1U?=
 =?utf-8?B?Q3REZGQ4Vm8zU0J6V2NjME41TnVZcnZtbEp5cGE3RmV5YitaOGJjUTBWdmlv?=
 =?utf-8?B?QWhXc3RITmh6Z3lDYmNUOEJBZWxGY3o4SmxORnNVbkJicUYyOCtZNXppTkJt?=
 =?utf-8?B?ak05TkJLQlBvQ1oyb09rem50ZDBQMDZ1Y0x0NlI5OFBaQ3F3eVJEOWlVMkpS?=
 =?utf-8?B?dDNIRGkvM3E5dXNwZkR5TUJPTWtQYkcvbjFCOWlDT21UOHN4S1Nub0pGNE9S?=
 =?utf-8?B?b3hTWFFqSnRTUWMzL3pxb0R4U2FZK0xXYWJuZDBrSStiNTFlSW9TWFE4WlRG?=
 =?utf-8?B?aGdabWRvSVVZS21MZzVQNERocWVjOUc5NHdRbjBwOHN6OHR4cEpsUnRiK3Bi?=
 =?utf-8?B?L2FsVjdlOW8zaitLZjVESmhwTzNKWDNacTQvRnpqTktVMzh3dWVFK1ZqOFBU?=
 =?utf-8?B?TnVUUmpUM3hMM1NkZ3VlZE90a0kzNDFyRVJ3UUY3Tys4VW9kWDMvOWswalpL?=
 =?utf-8?B?Um5nVi8ydFZSZDdDQVBPUEtBTEM3THljSTRWSEl1OFVRTkxFc2pEVTYydVlu?=
 =?utf-8?B?RENObHNCMnhCeTVUOE5OVmlpTEpYOFJyR21xN005UlZCcTdQSkJLSDFuTjhq?=
 =?utf-8?B?U0dTM0ZERDBEOTFiYnZBWWowa0ZKeDh1M3NxdVRrcyswSEZTRVZGK2o5S21B?=
 =?utf-8?B?NXlLck0zTUVzM0JzUExJeVdST3V0ZVF6YVJZT1JNZnVTdjFreENyQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <43730151CFA5874EA8FA9F95D6DE7400@namprd12.prod.outlook.com>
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
	ThAlqBuxiazutUnLT+B00ag+LwQqx4KBYUR56grhT7tzs6RX5adnZKq5oZSEAtC0JNtiKme12/wozfPC9u06J/u6fl8jpj+G4IniyinWmTmwveolqHt0O5G88VkqHw2AXrUGR05HbE1S8m6slhCPYrXt6NxW5DwfIW3jhVBlNJvz2N603mSSMSPk9r+espiAKuyOib+d87mMrGFXP8zrVQaJaj4iBjtvicGmrl+cX9GqDE8miiqKY0lD5iOp/CShM+6ND4FJbStAv6tAEW6yVGO1W8ZkVEYQ4hQnMXai5TI9OUUTbHq/AJanc9L/V+sh8uS5LAYXiZ+WgUqwSG0/LA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	ZWqcodzT3uebJkpwbmu2hxExMAXJ12gIK8/w2X+EW8n3Fi9Prw3ETjsZ6OpC5UwppxRpu9ccMqzjcGEgf0SBLZRRA9yasJE7QNo623o7RHAdS3+zJVT2LJH9Sd1aaNsDweH8WXrSuZxWMsgR1B115XkbwoPw388bWN/lZ5OaL/K6IDPujJ+tVyU2nUVr8lkLy1czxFmH5bUMHdlIHTwPxQ+f0BLYtIIv0EicMBslUmiXvzuTgCekdHRArEUFsa/SSqA7iiOKDcJxVG7g1oiR+KLjJO/X3M56g8jtB0lrNgtcnP82M/IhBF1CGpZJQXoR3BBG4hU3IWADx6fpyJIiGt8fothb/2WtbWA915p3Qcy77GVSlQ971I27lzQWnhlkls7ovyUUpilMVnXoHFHvRo7tUIQ7SYZNVGz1N/PpFRCOsCQFxMbnloBRYU+dVurTDhoC1GOOAtlOut59+wnOAmycsaWwB/YOT0aGcaJjAFjRD/oZkd1GTntAycBAcvDnbxyEiZjm54ZAxcLIhL1ysGWeP8lYDAyKQleWMbWQSPH7byYXcUUwhyZ/fZ4qiU1KvpOFZuTwGx/LOVMa6ZSMNnptzS4D6cDTUsS92npuLzocFQBjQftI6PRaHF+u+AB4J9jQFCPN57soE16xxvLfpg==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 86db69a4-9f77-40db-8c39-08df5d5b8c32
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 23:06:28.4915
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: OHjUP6VGb/U/aV6GcFZNY91X7eqJbUY9jIPgwkrtvHfpiaoii5k/XEx5b9CTDMqf4ig0OQKdMtJKnnCLhgIRRQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR12MB8531
X-Proofpoint-ORIG-GUID: F1QGq6zzFoIK1Wf--soCbK-zzucAr6BZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX1sm9i9925M9b
 yvGg3J/XXg8ECbVt//nGeT4cS3SCc5yIvXGVMatUF8/Ba9MEtLDPyToPbpKZmF9BDH6jQ9K7uFj
 NNwZ6TyYo3tnVv7hOhFbCwaP1iWsGGOulIChLTzCUNVeF3yZ3QV34NeKkcKDvpaTKBnsV+qjFqV
 HQvQlS/KsqEQPdrem9A9G81ZpgL72kGUT0JQiaVXl3JDP/CXFJCNase3zff3EJpfmnKL4xaeJrD
 W34krye3WuJj3WLpXk/yIa4T/i8Zgl9mrniBxRp5TwREm2cO+qcEPO5+WdrFrJfye+THLwPfeee
 fz6lU+srxRqNnzrCoB2zk/iU3PiOaqUSE82KUer/NleOgqY56jlS7ppC3+rNL7EKKKkRQ9eVjPN
 p415EuPdJZL7yTjN8hW7G3aod2hh2/mqjtMJ/KWAJribUBhtS5mzMUmX+fKnV4p/t9Tb4Ij9C4v
 WVJawKv4EAyunCZx7WA==
X-Proofpoint-GUID: F1QGq6zzFoIK1Wf--soCbK-zzucAr6BZ
X-Authority-Analysis: v=2.4 cv=dPIzC+Zb c=1 sm=1 tr=0 ts=6b25bc82 cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=hEdfcAjkDTFuX0a5:21 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=qPHU084jO2kA:10 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22
 a=jSPayVjLy6xbsuKauFBc:22 a=q1InlbscirAq1FaLnkIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX3w4/+d9DCOV9
 qdQo0vuoi0gZ50mNAfPRIjtOT/m6+OGU+A/wbCqnsfLQBuqjE1w7OtzA6qTgjN0BZzKLRJUNUhv
 TeaDKwVLNTSIaFnEfUvdRQ4EJYmntE4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 priorityscore=1501 lowpriorityscore=0
 malwarescore=0 suspectscore=0 adultscore=0 spamscore=0 clxscore=1015
 phishscore=0 bulkscore=0 impostorscore=0 classifier=typeunknown authscore=0
 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612180092

T24gRnJpLCBEZWMgMTgsIDIwMjYsIFh1IFlhbmcgd3JvdGU6DQo+IE9uIFRodSwgRGVjIDE3LCAy
MDI2IGF0IDA4OjM3OjI0UE0gLTA4MDAsIFBldGVyIENoZW4gd3JvdGU6DQo+ID4gT24gMjYtMTIt
MTggMDI6Mzc6NTcsIFRoaW5oIE5ndXllbiB3cm90ZToNCj4gPiA+ID4gPiANCj4gPiA+ID4gPiBB
ZnRlciByZXN0b3JpbmcgUFJUQ0FQRElSIHRvIGhvc3QgbW9kZSwgSSBvYnNlcnZlZCB0aGF0IHRo
ZSBwb3J0IHJlbWFpbmVkDQo+ID4gPiA+ID4gaW4gdGhlIERpc2Nvbm5lY3RlZCAoUnhEZXRlY3Qp
IHN0YXRlIGluc3RlYWQgb2YgdHJhbnNpdGlvbmluZyB0byBQb2xsaW5nDQo+ID4gPiA+ID4gd2l0
aGluIDIgbXMsIGV2ZW4gdGhvdWdoIEhDUlNUIGFuZCBSVU5fU1RPUCBoYWQgYmVlbiBzZXQgdG8g
MS4NCj4gPiA+ID4gDQo+ID4gPiA+IEl0IGlzIHN0cmFuZ2UgdGhhdCB0aGUgeEhDSSByZWdpc3Rl
ciBiaXRzIEhDUlNUICYgUlVOX1NUT1AgYXJlIDEgd2l0aG91dA0KPiA+ID4gPiBzb2Z0d2FyZSBp
bnRlcnZlbnRpb24sIGVzcGVjaWFsbHkgaXQgaXMgZnJvbSBwb3dlciBsb3NzLiBJIGR1bXBlZCB0
aGUNCj4gPiA+ID4gcmVsYXRlZCByZWdpc3RlcnMgYXQgcWNvbSBwbGF0Zm9ybSBmb3IgcG93ZXIg
bG9zcyBzaXR1YXRpb246DQo+ID4gPiA+IA0KPiA+ID4gPiBbYmVmb3JlIGZzbGVlcF0gVVNCQ01E
PTB4MDAwMDAwMDQgSENSU1Q9MCBSVU5fU1RPUD0wIFVTQlNUUz0weDAwMDAwMDExIEhDSD0xIENO
Uj0wDQo+ID4gPiANCj4gPiA+IFRoZSB4aGNpX3Jlc3VtZSgpIHNldHMgdGhlbS4gVGhlIHByb2Js
ZW0gaXMgdGhhdCBpdCBkb2VzIHNvIHdoaWxlIHRoZQ0KPiA+ID4gcG9ydCBpcyBzdGlsbCBpbiBS
eERldGVjdC4NCj4gPiANCj4gPiBZYW5nLCBhZnRlciB5b3UgYWRkIDJtcyBkZWxheSwgd2hlbiB5
b3Ugc2VlIHRoZSBQTFMgY2hhbmdlcyB0byBwb2xsaW5nPw0KPiA+IEp1c3QgYWZ0ZXIgMm1zIGRl
bGF5IGJlZm9yZSB4aGNpX3Jlc3VtZSgpIG9yIGFmdGVyIHNldCBSVU5fU1RPUD0xIGF0IHhoY2lf
cmVzdW1lKCk/DQo+ID4gSSBoYWQgdGhvdWdodCBiZWZvcmUgeGhjaV9yZXN1bWUgaXMgY2FsbGVk
LCBzbyB3YXMgSSB3cm9uZz8NCj4gDQo+IFRoZSBQTFMgdHJhbnNpdGlvbnMgZnJvbSBSeERldGVj
dCB0byBQb2xsaW5nIGR1cmluZyBmc2xlZXAoKS4gVGhlbiB4aGNpX3Jlc3VtZSgpIHN0YXJ0cw0K
PiB0byBydW4uDQo+IA0KPiA+IA0KPiA+ID4gPiA+IElmIEhDUlNUIGFuZCBSVU5fU1RPUCBhcmUg
c2V0IHRvIDEgZHVyaW5nIHRoaXMgcGVyaW9kLCB0aGUgVVNCMyBkZXZpY2UNCj4gPiA+ID4gPiB3
aWxsIG5vdCBleGl0IHRoZSBzdXNwZW5kZWQgc3RhdGUgYmVjYXVzZSBpdCBleHBlY3RzIGVpdGhl
ciBhIEdvVG9VMCBvcg0KPiA+ID4gPiA+IGEgV2FybSBSZXNldC4NCj4gPiA+ID4gDQo+ID4gPiA+
IEkgc3VzcGVjdCBpbXg4L2lteDkncyBjb250cm9sbGVyIGFuZCBwaHkncyBwb3dlciBhcmUgbm90
IHJlYWxseSBsb3N0LA0KPiA+ID4gPiBvdGhlcndpc2UgdGhlIGxpbmsgc2hvdWxkIGJlIGF0IGRp
c2Nvbm5lY3Rpb24gc3RhdGUgZHVyaW5nIHN5c3RlbSBzdXNwZW5kLg0KPiA+ID4gDQo+ID4gPiBU
aGUgZGV2aWNlIHN0YXlzIHBvd2VyZWQgYnkgdmJ1cyBhbmQgcmVtYWlucyBpbiBVMyBlaXRoZXIg
d2F5LiBJZiBIQ1JTVA0KPiA+ID4gbGFuZHMgd2hpbGUgdGhlIGhvc3QgcG9ydCBpcyBzdGlsbCBp
biBSeERldGVjdCwgbm8gV2FybSBSZXNldCBpcyBpc3N1ZWQsDQo+ID4gPiBzbyB0aGUgZGV2aWNl
IHN0YXlzIHN0dWNrLg0KPiA+ID4gDQo+ID4gDQo+ID4gSWYgYm90aCBvZiBjb250cm9sbGVyIGFu
ZCBwaHkgYXJlIHBvd2VyZWQgb2ZmLCB3aG8gcG93ZXJzIHJ4L3R4LCBob3cgY291bGQgbGluaw0K
PiA+IGlzIGF0IFUzPw0KPiANCj4gT24gaS5NWDgvOSBTb0NzLCB0aGUgUEhZIGFuYWxvZyBjaXJj
dWl0cnkgcmVtYWlucyBwb3dlcmVkIGR1cmluZyBzeXN0ZW0gc3VzcGVuZCwNCj4gd2hpbGUgdGhl
IGNvbnRyb2xsZXIgYW5kIFBIWSBkaWdpdGFsIGNpcmN1aXRyeSBhcmUgcG93ZXJlZCBkb3duLiBB
biBpc29sYXRpb24NCj4gbW9kdWxlIGJldHdlZW4gdGhlIGNvbnRyb2xsZXIgYW5kIFBIWSBwcmVz
ZXJ2ZXMgY2VydGFpbiBzaWduYWwgc3RhdGVzIGJlZm9yZSB0aGV5DQo+IGFyZSBwb3dlcmVkIGRv
d24uDQoNCkNhbiB3ZSBjYXB0dXJlIHRoaXMgaW5mbyBpbiB0aGUgY29tbWl0IG1lc3NhZ2U/DQoN
CjxzbmlwPg0KDQo+ID4gPiANCj4gPiA+IFdlIGNhbid0IGtub3cgd2hldGhlciBhIGRldmljZSBp
cyBhdHRhY2hlZCB1bnRpbCBSeCBkZXRlY3Rpb24gaGFzIHJ1bi4NCj4gPiA+IA0KPiA+ID4gSSdt
IGZpbmUgd2l0aCBrZWVwaW5nIHRoaXMgZ2VuZXJpYy4gQnV0IHdlIHNob3VsZCBtb3ZlIHRoZSBk
ZWxheSB0bw0KPiA+ID4gZHdjM19yZXN1bWVfY29tbW9uKCkgcmlnaHQgYWZ0ZXIgUFJUQ0FQRElS
IGlzIHJlc3RvcmVkIHRvIGhvc3QsIHNpbmNlDQo+ID4gPiB0aGF0J3Mgd2hlcmUgdGhlIHdpbmRv
dyBzdGFydHMuIEFsc28gc2tpcCBpdCBpZiB0aGVyZSdzIG5vIHVzYjMgcG9ydC4NCj4gPiANCj4g
PiBJZiB0aGUgZGVsYXkgaXMgZm9yIHdhaXRpbmcgUEhZIHN0YWJsZSwgd2UgbWF5IG5lZWQgaXQg
YWZ0ZXIgUEhZIGlzIGFjdGl2ZSwNCj4gPiBhZnRlciBiZWxvdyBjb2RlIGF0IGR3YzNfcmVzdW1l
X2NvbW1vbigpLg0KPiA+IA0KPiA+IAkJLyogUmVzdG9yZSBHVVNCMlBIWUNGRyBiaXRzIHRoYXQg
d2VyZSBtb2RpZmllZCBpbiBzdXNwZW5kICovDQo+ID4gCQlmb3IgKGkgPSAwOyBpIDwgZHdjLT5u
dW1fdXNiMl9wb3J0czsgaSsrKSB7DQo+ID4gCQkJcmVnID0gZHdjM19yZWFkbChkd2MsIERXQzNf
R1VTQjJQSFlDRkcoaSkpOw0KPiA+IAkJCWlmIChkd2MtPmRpc191Ml9zdXNwaHlfcXVpcmspDQo+
ID4gCQkJCXJlZyAmPSB+RFdDM19HVVNCMlBIWUNGR19TVVNQSFk7DQo+ID4gDQo+ID4gCQkJaWYg
KGR3Yy0+ZGlzX2VuYmxzbHBtX3F1aXJrKQ0KPiA+IAkJCQlyZWcgJj0gfkRXQzNfR1VTQjJQSFlD
RkdfRU5CTFNMUE07DQo+ID4gDQo+ID4gCQkJZHdjM193cml0ZWwoZHdjLCBEV0MzX0dVU0IyUEhZ
Q0ZHKGkpLCByZWcpOw0KPiA+IAkJfQ0KPiA+IA0KPiA+IAkJZm9yIChpID0gMDsgaSA8IGR3Yy0+
bnVtX3VzYjJfcG9ydHM7IGkrKykNCj4gPiAJCQlwaHlfcG1fcnVudGltZV9nZXRfc3luYyhkd2Mt
PnVzYjJfZ2VuZXJpY19waHlbaV0pOw0KPiA+IAkJZm9yIChpID0gMDsgaSA8IGR3Yy0+bnVtX3Vz
YjNfcG9ydHM7IGkrKykNCj4gPiAJCQlwaHlfcG1fcnVudGltZV9nZXRfc3luYyhkd2MtPnVzYjNf
Z2VuZXJpY19waHlbaV0pOw0KPiA+IAkJYnJlYWs7DQo+IA0KPiBJbiBwb3dlciBsb3N0IGNhc2Us
IHRoZSBkd2MzX3Jlc3VtZV9jb21tb24oKSB3b24ndCBnbyB0byBhYm92ZSBjb2RlLg0KPiBBbmQg
ZHdjM19jb3JlX2luaXRfZm9yX3Jlc3VtZSgpIGhhcyBhbHJlYWR5IGNvbXBsZXRlZCBuZWNlc3Nh
cnkgUEhZIHNldHVwIGJlZm9yZQ0KPiByZXN0b3JlIFBSVENBUERJUiB0byBob3N0Lg0KPiANCg0K
QnkgZ2VuZXJpYywgSSBtZWFudCBzb21ldGhpbmcgbGlrZSB0aGlzIGluc3RlYWQgb2YgdGhlIGRl
bGF5IGluDQpkd2MzX3hoY2lfcmVzdW1lX3F1aXJrKCkgKG5vdCB0ZXN0ZWQpOg0KDQpkaWZmIC0t
Z2l0IGEvZHJpdmVycy91c2IvZHdjMy9jb3JlLmMgYi9kcml2ZXJzL3VzYi9kd2MzL2NvcmUuYw0K
aW5kZXggNDZkNzkzZDIwNTc2Li4xOGE5NTI5MTkyYjMgMTAwNjQ0DQotLS0gYS9kcml2ZXJzL3Vz
Yi9kd2MzL2NvcmUuYw0KKysrIGIvZHJpdmVycy91c2IvZHdjMy9jb3JlLmMNCkBAIC0yNzEzLDYg
KzI3MTMsMTUgQEAgc3RhdGljIGludCBkd2MzX3Jlc3VtZV9jb21tb24oc3RydWN0IGR3YzMgKmR3
YywgcG1fbWVzc2FnZV90IG1zZykNCiAJCQlpZiAocmV0KQ0KIAkJCQlyZXR1cm4gcmV0Ow0KIAkJ
CWR3YzNfc2V0X3BydGNhcChkd2MsIERXQzNfR0NUTF9QUlRDQVBfSE9TVCwgdHJ1ZSk7DQorDQor
CQkJLyoNCisJCQkgKiBHaXZlIHRoZSB1c2IzIHBvcnQgc29tZSB0aW1lIHRvIGxlYXZlIFJ4RGV0
ZWN0IGJlZm9yZQ0KKwkJCSAqIHRoZSB4aGNpIGRyaXZlciBpc3N1ZXMgSENSU1Qgc28gYSBjb25u
ZWN0ZWQgZGV2aWNlIGluDQorCQkJICogVTMgY2FuIHJlY2VpdmUgYSB3YXJtIHJlc2V0Lg0KKwkJ
CSAqLw0KKwkJCWlmIChkd2MtPm51bV91c2IzX3BvcnRzKQ0KKwkJCQlmc2xlZXAoMjAwMCk7DQor
DQogCQkJYnJlYWs7DQogCQl9DQogCQkvKiBSZXN0b3JlIEdVU0IyUEhZQ0ZHIGJpdHMgdGhhdCB3
ZXJlIG1vZGlmaWVkIGluIHN1c3BlbmQgKi8NCg0KVGhhbmtzLA0KVGhpbmg=
