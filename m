Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796266232;
	b=5YEvGrYSnf2xeH9Oecf5A1TvW5c4dTB7J1ReDd+VKLWn9D2h7BDmMPAAuVpXdKuZAXzS
	 BVsCoIOMzNWReuBFfy87iG6f6CV/dNOBeZC4FvSwRhfJ+0RVmDSxFia6QYhGs+LT+lRTI
	 86FyUObJMKVlSYCXxBnd+HzG8Wv75UB+oLdPL92p5ARWrbgsXA4U4tqiNKqav55e4NOo9
	 b4CYQp4UPJMh0gtdFTw3mFY7SonxyGfZKseZVSzT69MIO4OVk+1LT10WFNkw7f/8sEJt/
	 uZq/7bwrGWNa8t77ZPQkdm2zkuLb9ekED7WByCEAnZUUX01sckTuSifrKfFTbTi8YYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796266232;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=9OM+2ybfwdFLsFS48i9DgU/7RY6ljbB8c+a5HIVa/BA=;
	b=MqxtdycSKeQb8OrnWONkLI3PBT9z31jAM/xJspImAwuhqliFpKolMDZ+iZX7gH8oS8nc
	 5ZKPEG48HvChHNkvtrRjlnJwCugM5M4necS/sNUOVTuaKFwnGfyk+So2nDzVum685Bjgw
	 TAXLuc6hMZuA1UC+oER6EOhrCeT6vqh9Wr1SoaoJnkAJaDo4Xk0ANDNv+0Z3jt/kpN3bd
	 7tuYYwjP0ZwpdgyyfllP/QiazI52YcHoOprw5nZaSZZdJtg6e0BcotuZInXWhxks8sMA9
	 uoxrLSTGubtMDUfzKWaPKKXzYzOjTAZFUuq65qTjFs5g1E/6UmDgAmis9zMe/+EYc/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=LdGN9RD7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.69
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011069.outbound.protection.outlook.com [40.107.130.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13EF4606A322
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 02:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13EF4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=LdGN9RD7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y7IQ9Lt/DFiTfFtpfcGYBzRfEcjmEVP93kiBB+AHE0pq1j9t5Up41yZTpaGybVbHZ9W0IP3WnrVrJ13F672zocIKEXi1IWRSvgbm1U1JNaQOnrGtm+ICQ5FABtCrZgqkIy5mIbQnN9Z8Ug8aWe1VHsYTQ9KVF6JPqPRhpDy1oV8yj0Msbli0P85KBaapbNC1dczeWJvSGyCpHgryC9MgW2Ib7GfCoLGBJIPhbNI4So+R0V/sT01s4wGqqRNZMlimnRlmJoAPF6Vh9a9mUMynn07owxzn3n8WpRCBbMq2ePZAu3+3PNKY1gkJ2+UZoAl2umTybaKJTqELdY8IoDVKLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9OM+2ybfwdFLsFS48i9DgU/7RY6ljbB8c+a5HIVa/BA=;
 b=VtDldxvsjLZWIgRh8mbpX+XXLTjPvQI+yAueXQ/5iCy4/8bAy1CcUMOleH8HTVz1JyzTmeD1KoTjeTVODVRgPI1ShRKvorA7cnv56v9Zxx4pydcjMHnpgbcbjGsP8zQ0f4nQd3qAQO/BIs7sU1//HuIjNCG+vhewAL9NfESFyLujVd7PpnAr/wqJcz7reaWOpAYa+EV475ZFx51t3e7ITQnpDyS1MMMq2JOwVlFe0l1YPZObbzEYhlo82QZ/mOl1Q6moOFSfztCrMfv5P5Y1u96kBiWb/SZdiFC7w6E6h7s5Kiz9AS3g3vwtxmeluqTKJs4D68oFj8NKoQy/4ZneEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9OM+2ybfwdFLsFS48i9DgU/7RY6ljbB8c+a5HIVa/BA=;
 b=LdGN9RD7Y1qdqezuQQStcNvuDgYlvkN59ehqomVZfSbIUeukaElfSjaJ/CxvPQFI7f/qokLnPD4jHcq5kYeETZWGl8Gj3Q5m2JIdl1ISQLOPonF+l53IuHXyAlZQjrQUpN6bTOkICVr+fTajBKxBM84H06GtTLDi9yMf4asxcJDhtprZ26wjVRGYrQIAB+rQL6AOIs2rHiO/YchvxZVDJXRKk5Swaey/fiO9rLjEc/IFdX4xv6xA+fkZiGsRPSZfsicR9jWsigrq/sb79UYV6xpuIQkUn110SxkhY+DiIy8W2JI5o8aCA0xq/9XB/53IQ49Jsg3BlhaXWyI44tlQZA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by PAXPR04MB9706.eurprd04.prod.outlook.com (2603:10a6:102:24c::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 02:50:27 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 02:50:27 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Date: Thu, 03 Dec 2026 10:55:37 +0800
Subject: [PATCH] firmware: imx: sm-misc: Add missing slab.h
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-sm-misc-imx-v1-1-e9d31dacff0c@nxp.com>
X-B4-Tracking: v=1; b=H4sIACjaEGsC/yXMQQrCMBBA0auEWXcgGUXEqxQXaTrqCEklYyUQc
 vemdvkW/1dQzsIKN1Mh809UltThBgPh5dOTUeZuIEsXR/aEGjGKBpRYkM5MNszeXycLvfhkfkj
 538b7YV2nN4fvvoDWNg7sRNpvAAAA
X-Change-ID: 20261203-sm-misc-imx-24e20cdaa8b0
To: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>
Cc: imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.16-dev-7bc12
X-ClientProxiedBy: SI2PR02CA0018.apcprd02.prod.outlook.com
 (2603:1096:4:194::18) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|PAXPR04MB9706:EE_
X-MS-Office365-Filtering-Correlation-Id: 1f2de0a6-8ad3-42a4-3368-08df50e82f67
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|19092799006|10067099003|11063799006|56012099006|261009223027099003|261021121427099003|261102123227099003|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	MQVwkErhH5OJ2gpcnQi/zLv3aCuc1C6mW491cmuMCkX3vgkxqowRwKjaEvt9VUc9XEolOTFVCD0pd/k4xOPMgNMjL09/iFi7uka7jTEpoyyjhUBAIibYxNEVQ9XcTAl6xhVtCDJvWWRlumwbUCVdj2MuI7Z6KA43/+FMZ/1/zuAjOrI+9pfHq3rAiqK1vF9RB2rwD+MRtu8/O5Oqtqqt17KZzoakNFORXoM2ZjOUnbO5hyPSRBbPm7IpjSR04q5HFBxrNMydd+ld48FUwRPcRPjmS+gIj8qwnp1KvnVvg+W5p9ewKkEOt9l5x8a4mP1XYXZLvYGXYmjNRec6xE9VjM4YRWs6g8+mRfVn1bhneDCDLbvcbFc/haSrptrNpuH+Lg7leMglTFDDhJYMAvyRMqAL+lyFz2a6jyl6yPCazL8rf4rAkojashhTmKA13qmcdxj6HAoM1gjUpHdK5cL8U7MVVfRQFwArUGXUPRhTauH4DZE5uZKOCiKySCPLTRoWOQdOwOKsJT5QBgqyivisaebMGELDCqrYYg859ohnLMQYNEZsQpxprMbjKJLQzhgrWTmnIDELQYQt12PKNGrvcfAOWiLIKAylbi+cfvg7ITNxvuuO9VZ1zWC+Xdn0VtZYiFnes6cdTHYovzmyBRlMT77gg8fxFNVJpfNpaQJpDnk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM8PR04MB7874.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(19092799006)(10067099003)(11063799006)(56012099006)(261009223027099003)(261021121427099003)(261102123227099003)(18002099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TTFOOUtyM09OSFEzUVFLWG5GWWJRU1ZqakU1U25ocDF3ZUNvOVR0THlIKy9O?=
 =?utf-8?B?UFl6OFY3eCtZcnhnc3djcjdQREswZFo4R0NDQzNRbUxhc01CbWFtSXZYL0Ji?=
 =?utf-8?B?QWdmQjNld1hmZ3VFcDhKSm5tejQ5dUhDOTJxQ09vY040alVTeFlRRDFXOFR3?=
 =?utf-8?B?dWRKQkw3THFFanhibEh0MmMzbjNHYXlSV09JRFpMcWw0U1d4czBxT1Nvd1BW?=
 =?utf-8?B?V09GZkgxWXRCeG9NRm1OR3N5NGZ3NlRsdnJ4MEliN0E2dTVDdGhDSm5iQVIw?=
 =?utf-8?B?T3dEQ2NVaFFIdnA5QmE2bXlRajhLL0FadWVQNWhkSVdNeWRQSTlLYWRxYzhN?=
 =?utf-8?B?bHFoM0t3N0phUmxnanZCMjZaOWRUMzcyak9hUHRuSnJUWUZuMy9QZ1krUU9l?=
 =?utf-8?B?WmNzeDVtYS8xZmpsUlJZRW9QTHgydER5eHo1eFZnNjZjY2VjN004MTJYUWNE?=
 =?utf-8?B?bkZpR1paV0p0VFlIb3l2cSt1dUo3a21DQXlucGtubkk5ZVhUTXh3d1FjcnhI?=
 =?utf-8?B?bHhPcGIxN3JHUUozZmhBbFBOblhBWURUZ3AreHZrcjg1U2EwZEhFVkxRMzFp?=
 =?utf-8?B?TjRWTWczYkJ2c1pYVmsvMGo4R0FUaENCQXFhTUVjS3BDVVkxdkFaenlWUUtM?=
 =?utf-8?B?T3hvNU5kV0FrUkFzOFVWMnhYTmJsckZjRSt4bDhZRGNSYjZ1T3dIQVQ0OThn?=
 =?utf-8?B?WlJJc1JxV1VxTHd5dmduRnNRQ0g1dmY0TERhbFZmZWgzM01xQ2s3eTNvQXF2?=
 =?utf-8?B?REVUNXJEUGMzai93KzFsRXREelA1ZkJLZjdKTUlSQStjK1ZIY3oxNVZQQjhv?=
 =?utf-8?B?d2lGeXAvaVpDMW1ZUVZBa3p1a1JkWHN3N3NOcmt6UkRnRXo1MzYvUm9Uay83?=
 =?utf-8?B?OFdRNEExbzlTci90eEtsc21LZ1Y5cldZckh3RTZCN0trKzFlTWVTZUh3ZnRF?=
 =?utf-8?B?RXBxZnVuSVVvWkxqeExINkdJd0orMDVFQWxyMVNIZmlSN0FWRUxMMXYzN0Nh?=
 =?utf-8?B?R3FISEtVaU5hK1pGTXN1RVFmVkI4eWVsV2l6VS80Y01CemJjZEFtZ0d0QVZ5?=
 =?utf-8?B?cE9XeUVWN0xKSTZoQ2R4MG1CZXhxYUhWbGN4T1d1dDVOc2RQWktzenBDOVpa?=
 =?utf-8?B?ZE1lTTJpemRwazcyQ3U0dERlNTlHYlVVVU5xMFlscVAwdzZUcjZSL2JYTncy?=
 =?utf-8?B?c3ZIMDRNclA5L2FhZyt3REd0aitTMjVidElVdFZrazAzUnRDR09pdzZsYmhq?=
 =?utf-8?B?aWJQRVVrUnFlSDcrcTZ6YWR3dmZEV0h2MmJGdFRWT1RpYnFNdFNOc1NaQW0z?=
 =?utf-8?B?cFZDQ24xME9xb0xvZkdiOGQ3bG1QUDBBNWUwYkNiQ1lyQzIzTDFUYWJSelMv?=
 =?utf-8?B?NXcrWENlRWZYODVFNzNmckppZWdFRG1IRlRtMU8zdXF1VVdBL2hqajBxOWdG?=
 =?utf-8?B?eW1sVjdzdUdXT2x1ZThmMzROK090M3ZUR3dhSEQ4YVlLbStNdWtuQWV0NjZj?=
 =?utf-8?B?bUE0Mld2VDR5bGRvOFdBVWNBcEx2bTZjOVBUZ3RKa2ExdU51UkxIM0JtSGJj?=
 =?utf-8?B?UlBRcDRiZTBpNXBQdlBrSWZRZUNjaXdTMGdsSGRnZXEvVDRuWmYxT0FzRWE5?=
 =?utf-8?B?K05mdmZXMjM3Z2Z1L0ZIZVZjWjdNMERYdDRQZzkxNVFwWFdJSEUyQ0h1WlYv?=
 =?utf-8?B?Z1F2Ym4yRTV2cmZtZ1p3L2lIdTNSTTF5N08zNE8wUjJ4ZG1HdHVnTlNSOFhz?=
 =?utf-8?B?ZmVpL05Hc0Z4TVJsQktYQmtUOTVhZjNPWWVWSnZzUm83L2lMcjlSQ2c2SDhF?=
 =?utf-8?B?bVBUeGFlRU90amt0S0RBcjhmbTd5bjlmcUs1bVZZRUQ5dUhqRDZTRVBPcXhV?=
 =?utf-8?B?VUpXVmgvaW96RFJKeEttdmpCVnBoQ2dFdm54RTRheWNFcFBkY1pxbjBEMGV6?=
 =?utf-8?B?RXdqWFZFWW1mYU1HZkVvZVBxNVhxLy9kVUZqa2lvVXB6QlV4ODhvRUNQM21G?=
 =?utf-8?B?ejhqdWwyS0REeWN2LzZVUWpDMjBKTmxuRG9mTG5BQzVMek4yRlFOeXAwU0kz?=
 =?utf-8?B?M0pOOGZ1WXhUQ25saXdUOHdML3k2VmhVRkdkL0VrUHErOC95N28reDR6NjZ6?=
 =?utf-8?B?cEpvOG1mSExvVnl1Q1h6VTIzK21xall3N0hlcjMwTm5POUt2a3paR2NrNXRB?=
 =?utf-8?B?MUU1RzRUbDdRa2hhQUdBMmo0MWhUa0M1cTZnN1BQaUtFMTFPQy9BbE9RRFli?=
 =?utf-8?B?ZWxGNTIybDNnaUJtRTNJS3lGUGZhSXBuK2k0WXVhV3A1anJUZW5jbmJnOFRy?=
 =?utf-8?B?MG9vNjRiTUNoUGcyUFJ3MER4ZktNbTBXaDYrY2JsM0hJSS9LTEJXdzlCOFNG?=
 =?utf-8?Q?w/tz3cKCAkJI+Jby2HEvJNrxyZdLQSMgUeOog?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f2de0a6-8ad3-42a4-3368-08df50e82f67
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 02:50:27.1905
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ybVac01br/rEF03LQWxeGqAMpYi7jlA5Q8f46wgE8dEa0H8YeDn+clF0gbVyqDOuoDeHRbvsctkc4Fe7ziUlK709nCJ/NxaNwMudqIV21ct6r5zzw8XiXCH2EQeRmsyi
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB9706

From: Peng Fan <peng.fan@nxp.com>

Include slab.h since kmalloc is used in this driver per the Include What
You Use (IWYU) principle.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 drivers/firmware/imx/sm-misc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/firmware/imx/sm-misc.c b/drivers/firmware/imx/sm-misc.c
index 178a3f7485b1..aafbe7ec4eb4 100644
--- a/drivers/firmware/imx/sm-misc.c
+++ b/drivers/firmware/imx/sm-misc.c
@@ -13,6 +13,7 @@
 #include <linux/scmi_imx_protocol.h>
 #include <linux/seq_file.h>
 #include <linux/sizes.h>
+#include <linux/slab.h>
 
 static const struct scmi_imx_misc_proto_ops *imx_misc_ctrl_ops;
 static struct scmi_protocol_handle *ph;

---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261203-sm-misc-imx-24e20cdaa8b0

Best regards,
--  
Peng Fan <peng.fan@nxp.com>

