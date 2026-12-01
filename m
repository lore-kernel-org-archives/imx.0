Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=40.107.162.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796162580;
	b=dkyvL89QxiDmo1h7C5vOKRfbkEkzWltjOYam4/BbJPLFlb7CoVqstPxfvY4lwxE7QQEM
	 s9OS7xNZENe5U8DBqPzCq1wEzDNB/RZk5k6LA00Z5I7p5Vm2oy5hXGGsMBwsPn8XVamBG
	 oo5Z7ul3oqTrel6tX+GBoN+RuTyo7Nf5SPnoupU4jMe2xF08iy0rLmGEtuYUGBaDMuLU9
	 7p8yVhHxi6fIgyyxkZvXvQ1M41fgDSetmud9QuB0nxuPwnL7OBmKE5kIhl+Ds0QkmmFDm
	 EwjAxkJHHi9d6NeJPGMwGjkCA5iXtQ9aEXPmwbXyk8i6mRv4ssslKU9m3J3y40XcPhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162580;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=4ZLIaINrVfLQQKCypvaSshYOGm0orN8MKFB1pWx4QDs=;
	b=CcPRlG36bgesjXLhEF00nelKnb+o6CGe/LZMEGYCIHoAvB71aUs9kckxsxImOeLPMFe7
	 qhCq0xctM+5UzSEf0D3xbRzZx3RdkM/6JAvGb6akxauP4Rd+x5eKH2B9uwOqbLKz3xlSz
	 g/gqOqhhOt7aQM9rTmgpBtq5o4XvJoToXOKWf/ahCFtecu4Pe09dB8sHuYBv0aYIYygiu
	 rFDhMBXcWduF59HUKaNxfdWWurqaFsPdrxzLGCXgJ1Pr2n+Bxda5MAbZVQJzU0/A8hRh1
	 O2FdvtMmDzpbX8AROGxUvys4AGGcHhCIQgW6OxAMsVbnJruW+COoWnkJ0L9ZU40SVEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Coj0Rbcp;
	arc=fail smtp.remote-ip=40.107.162.31
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013031.outbound.protection.outlook.com [40.107.162.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1BB8606A31A
	for <imx@lists.linux.dev>; Tue,  1 Dec 2026 22:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1BB8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Coj0Rbcp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Zcec+hFVt0Qgrs+1NHItCxYkXKnB++VXdiSzf3Wvi00zfcNR6/yMvvpQbbi56I8IPKcUIndwzLph4c6ujcyzCrID8juyg8mh9EncNwYaKLXh1C+kfqGcp1RQg/pf1Lccg+4vRI1ih5xEFAsQeu0McqXoylhf3ENbA9GCRjBFwLo/7WdFJofSSjqkMmOdRQfLT7fxwAdT+eiI4hlw0VU2MMzMuyIeCcCqxWzXW4bbXsBWwP7DZSrNE+RfH6NLSUM1m2SPfu4bsQDchwkoMRHFzn/GCUkkP6TTauiVBTv//Yn+i2ACCcRsDQ7XMj3kW+dI1/fl0cx5pdW6P9+BPWPSlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4ZLIaINrVfLQQKCypvaSshYOGm0orN8MKFB1pWx4QDs=;
 b=MxplNd3mGW5a/EJnr8YjDW9CE3N44uNNH/yds8a7qPeCaxNqc2AlwYkJEvDv/mpv7RPokaP56bugcIMvJjxw3itXMJXoyNFH2yZv72JljyzjgZdgezfm1FYaaPbniH4VLHuFo/IGKlQfvCijoDMED1fLGiPbcQlfiINingasNlZtTjtWJWBcNsMeoRRrogrd7PDbNRI1l15DCuZCJPiKzVWoi9W99LxUzigS1902Bb63b1MwbU0/RBS42VjtyLUjRDFmSe5TP1zqdXH04ZOHU3VtLkoZwDCmTvOgy2hu+gmWIRGqp5HuwZCsy446kFOE0rY0q2apEJbQwakjW2CGeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4ZLIaINrVfLQQKCypvaSshYOGm0orN8MKFB1pWx4QDs=;
 b=Coj0RbcpgmuXZpSQm5euTRsU73hz+ewyRUU6bKbxyau38goEe61ITDl0OoU1Ov0fndslFNC0FEKAmmZbEbFi3QvU79o6ThKcKcyofTsdm7dI36dVSckPrAa6m9MTBItvzWX9rQS6dAxwtk+CEW290n8HQ4EUMspGq6TQt4rO5Tx0/7s1CEIGGOjcmpAsW/Gl31bl0K0KXpYo1mmdYBxYlaTWmBiAABelZaCmh6GG5sSLLeYSl7Ts0ekkEjzta0AApS6Vi4X+PF/IqrIPzmS0Tqc6aFfDgzLTbObQqDAzRWaiYr6q48MgCnEP9LyQnw/O1u4UB+bOzLtggg5Vvd1cbg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV2PR04MB11141.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 1 Dec
 2026 22:02:54 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 22:02:53 +0000
From: Frank.Li@oss.nxp.com
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Shawn Guo <shawnguo@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Ye Li <ye.li@nxp.com>,
	Peng Fan <peng.fan@nxp.com>,
	Jacky Bai <ping.bai@nxp.com>,
	Joy Zou <joy.zou@oss.nxp.com>
Cc: Frank Li <Frank.Li@nxp.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 0/3] arm64: dts: freescale: add i.MX937 FRDM board support
Date: Tue,  1 Dec 2026 17:02:47 -0500
Message-ID: <179616255915.3222451.5006674592718115923.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261120-b4-imx937-frdm-v2-0-5e27ceec02df@oss.nxp.com>
References: <20261120-b4-imx937-frdm-v2-0-5e27ceec02df@oss.nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CPCP307CA0006.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::8)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV2PR04MB11141:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8049ec04-33ad-43d6-bc64-447c3bd378af
request-id: 0bc7bb61-a3ef-4c95-1961-08df4ff6d960
X-MS-Office365-Filtering-Correlation-Id: 0bc7bb61-a3ef-4c95-1961-08df4ff6d960
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|1800799024|376014|7416014|366016|261022075727099003|261021123027099003|921020|11063799006|56012099006|10067099003|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	AjJ0TJx+voVsmqv9fFIsTX2xyUkxJMxiEHcTueXPGpGmgr+TctYceVf0Z8Jnkry2A0U4an11cb1C+YPRee1Fp0ygYBr57UkYqj95SXIBAjkMzyDOLpoLdlRsL7cjRjrzU7Wlgbt9U37wja+CP1FQpLlxTQsCcXVmX1bHaMPyuenEu02Z9T9vzm+h1l3YYc9ttsRW25gHCfi3cqnzW1yXzy83VqNvjxldgiEUeXJf2jqFaRGg3fU/806ZxKD3hM3Tat0vhYujfM0WNid5l2gUU4B6PCfqi9HQrWQgiae77LK9vg9lg3S+dAN7hQKQb/vt9InifyFHzjaxA0PJ+ZjyyVuQGmkHWt876XPeJUSKEDwzBhkYMp145AmXTS+jJqb7GpL3F2kq9vFrmP9GwDAB66tx+SR7er/QmLm/QdO8EOU5TuAHiisiWOSl48SUVdxp0bicPBuH+NEQThGEgSsYPnlYstysItL3NTecneOLlyqioDLpYUrasjI3FVYmpv9o0E7PULmRD4DBAY34MLChx12TcD1ac7bvcbk0REJ9sHJO6xPkHiRUwSWH9VBxLJiF0oOMDKY9r40nJprVCjX33Rbn9NnJJmz+uBnVEDKQTkDeEJv7giCwjj0oD+Y5Ui6jIbPT4TqVBTGXWFMwpX0FM0U3MouoMA/FY8xB4jpSzYfltuw2tWh3dxOvk2KM6wYkqCFDKMhiIiEjanqZRPNr5A==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(1800799024)(376014)(7416014)(366016)(261022075727099003)(261021123027099003)(921020)(11063799006)(56012099006)(10067099003)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YlYwaFY3bmc4bTN3eXdjRy9PQkNzc3JDN0d1K0FSSk5QbDZ2a1hTNU82YXdu?=
 =?utf-8?B?cHE3TlZqWHd5c0t0N0hHNkh4emIvajNHVWpyZTdEQnBSZ2RlaXdEQTZpcVJs?=
 =?utf-8?B?WVRTd01rM0lUVkRiYmlad1lqNW1uTitnUFVwcUpZYjBJMjBGNGI3dEdwcW11?=
 =?utf-8?B?ZmZrUGVXSG1oZDhHUjlNVzFPYWhub2dBNk1UN1Jyc2dVOHpLUG12ZytnbVJB?=
 =?utf-8?B?TmRNV3F5ZlBtV2xQZHpXaEl2Zy9UU0tBcURPb1BsVmFaYXA4Mk5ZWnp6Nzhr?=
 =?utf-8?B?Tk1HVXg5ZnBqakxUT0IwRVlWRHdRd25lazJsMVpwVEFIbkxkbVhRVVN2ZUt2?=
 =?utf-8?B?WkkvRFNuWHQvYkZNZkJqUmhQK1VDYjZGTlJQakpyUVJ5K2w3N1FHdUNjcHIv?=
 =?utf-8?B?VUxqRk5qRFlBdTJWbW1HOWFRaHEyaWd2N1VmakpEck5GeGpGSXV2L0lsaEt5?=
 =?utf-8?B?OWdYQ1MrRFdYTTd6bm5VTGFuTXZVQ1gyR2Y1UFJtM0JKbFpuN204NnhHV1FU?=
 =?utf-8?B?WHg3em50QzJDTWMyRWhxYWs0b1N1U3BIbll1QjlOZWpUcDJWWU5lZjFiNkhD?=
 =?utf-8?B?VzlEMHJnaWgwNGVqYkVjcytodkxBWFdmSmFkdGRtT09XckNqSzRWQ2FuMEpR?=
 =?utf-8?B?RFUybXBHQWVLRVhJSU80RXo2SUp4TFdFbTJtN1pZS2pwd0J2TzVGakUyblpF?=
 =?utf-8?B?eFd2dko1RnBPYVFkaTB2KzNkWHBDazZIWVdrTXE5REZVSkNGczllbGdwekxY?=
 =?utf-8?B?NHhscG54V2RaeStrcjBuL3hOS0tjMFBpYmhtYkMraHZZR1JWaXNWS25sMEEr?=
 =?utf-8?B?Z2oxR0lQUk01UURNdHBDa3lhNVEzL1BMNGxUY1ZlRXA5MWUxaFpnZjBXR01B?=
 =?utf-8?B?SEhza2tJbUZyTkovUGdKQjIwbHVNYzIxNit4WFpPV2VPaVgwaitOV29ia095?=
 =?utf-8?B?Snpza0JUSElFM0FZWXhqSDArb1dPTnUxUnlrSVlOODRJQjBRQTdHSjZnVGhJ?=
 =?utf-8?B?ZXJYQUxUZHkwZjJ4N0tpdTJiSG1WTWhvV3cxR1UzUEJXb3ZLYmsxSEhtTUx4?=
 =?utf-8?B?cktyb2oyUmRyck1NbHZqTWhLOWNxZ1V1U1U5dWFkRm1iaFpvMW9mZTFuY1cz?=
 =?utf-8?B?Y1hqTkhDT01tZFc3Q3FNems3UmFEN0V2dk1US09aalZVbkUzL0w4WllxQ0d1?=
 =?utf-8?B?N2hBUUdmOXA2cEp6UG9WSGVpVjFPMXRZQXpacjV4WWxFeTl5MVF2YUJoMjhZ?=
 =?utf-8?B?M1RsSFEzN2JtdjU3eW5ENm5XWFpPdjlMdExrL3hWdWNkZFBxenNQYlQvNUIv?=
 =?utf-8?B?VThkVm1DQmIxN1Q1bU9HenJSR1l0S3M0YUQzNGVRckRhYk1PSVA2UTRqNXlK?=
 =?utf-8?B?czdzRStmb0ljMWVlSW54SnB1djlJdmZRQXZhd2JJbEExL1hSVHF3UG9saFd2?=
 =?utf-8?B?eDJ5aWdzTnB4c3JhYWR6STk5R0h0RW5hMnUrMlBGWWV3c1k5Z2doMkZla0xP?=
 =?utf-8?B?SE5iTFF6clZBZHhxZDNGRGNYRnZyYUpqbFhla21IbjJTU056TlFPeDRlVWRG?=
 =?utf-8?B?dC9qNUNEbDVja1N2VlVMMGV3UGN4WTVaaXdJVnRhV255NC9RekQ1UHg3QzVx?=
 =?utf-8?B?djdQYnNjN1k1ajFhRFpubitCTmNXeUdxN1ptalppd2trNWJuLzRsNFIzY1p6?=
 =?utf-8?B?TnZJZGdLUVBmbFhkaVhSVHNIRHlIS09pWkRXZnQyNmFuUWhTelRSU2tHaXB3?=
 =?utf-8?B?WTVYVTZWU1FFcWt0UnB4dUhOZ3QwZ09xK0tnWDBESTl2c2N5bGVVTnpYSCtP?=
 =?utf-8?B?a3BVOEd6NURVYVcrQzMxYmJ2cjJ3RTVVdkRVZDZzSXRNU2ZBb2Q3T0F0ajVp?=
 =?utf-8?B?N3B6d2pIMXRLQVhuNXBXanlZWHY1MWlqVEY0ekwxOFJmVEM5VHN3VFIxMFdW?=
 =?utf-8?B?WlNVVnYvYlVJWGJpb1ROaEFnTEk3bHgwSkhYeXdtWncwaEZqMGtnNzdXOWdt?=
 =?utf-8?B?K1dCeU0vSE9NQ1BvQ0xjRFlZbmpNSVNNQVpHS2lHQ3VyczVja29JZXczZzVP?=
 =?utf-8?B?NkFxa0tXdzNDWjFpdHhGNjcvTUFXVUhWUkJERGFPQ0c4dXJ1ckZTY3dPWFkv?=
 =?utf-8?B?SXU5SVlsZ1RZNGpmNmVoeDNLUjJ1QXVwb3c0VnRMNXNGUUZNZWQzdkYrU0U1?=
 =?utf-8?B?ck9mK2lXamJINWd4ZzFWQVJrSHhFVEtVbHZqZjkraTFyU2c3VVdSNXlmOUw5?=
 =?utf-8?B?S0JtaC91Ty9qeG1aZTlvUWJxQlVUUTBFeXZYUGFGRGwzTmFzei94ZHM4KzI3?=
 =?utf-8?B?NTFvcktmcmM1MlhpY2NrWjZYdjhQOStvZStXRVN5akZBVFVGMXM5K2RwK3dC?=
 =?utf-8?Q?Haho2SReKqDNhB21B/JMdjnL66LNkyMSn+N4K?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0bc7bb61-a3ef-4c95-1961-08df4ff6d960
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 22:02:53.8453
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Trn4/NmBd8adoiJM+8b0HZR/Otr0gXgNrI5cBtHa3O7aWF5/3GORwOwCis06SPpKmQWaLRWfXN5JZSlrajKhtgZtn3XCni19r2MZhmwK06iaVvOaSCMauJtTYl6T5y4S
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB11141

From: Frank Li <Frank.Li@nxp.com>


On Fri, 20 Nov 2026 19:09:47 +0800, Joy Zou wrote:
> The i.MX937 is similar to i.MX952 in terms of hardware design, so it
> reuses the i.MX952 device tree as its base to avoid duplicated dts nodes.
> 
> This series adds the DT binding compatible string for the NXP i.MX937
> FRDM board and the device tree support for the board.
> 
> Compared to the i.MX952, the i.MX937 drops the local dimming and ISP
> blocks and runs its Cortex-A55 cores at a lower maximum frequency. The
> PCAL6416 GPIO expander is at I2C address 0x21 on i.MX937 FRDM, unlike
> 0x20 on i.MX952 FRDM.
> 
> [...]

Applied, thanks!

[1/3] dt-bindings: arm: fsl: add i.MX937 FRDM board
      commit: 06ee26e4ad9395600f64293b5079a4c7c53d88b6
[2/3] arm64: dts: imx952-frdm: model CAN/GPIO selector as gpio-mux
      commit: 69d1f962d7393c09de88f2d2aefe6335b23274bc
[3/3] arm64: dts: freescale: add i.MX937 FRDM board support
      commit: 3492dafd09c444461205628602ceed56cb2b6018

Best regards,
-- 
Frank Li <Frank.Li@nxp.com>
