Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796636958;
	b=jPp5koA76CZwpy46JJV1mXim7scsAl6O3mDsSBO6d3/xYYjD1DDHLrpNoTs+EN5FKaNe
	 F6+XhI51oncs056DEiZ7AwF0/2XDLPSGXjtcRNt/n5aF6NEcJ649QJp2EJnPX6+QYUk/5
	 N/FikwYMS/gWdWQ+XPClKTWlEhsZGICAVoa6233Tt/rwo98gYVuiT25TMDTyDVay+P9IG
	 tSyz6SoXBDYvq5ADOCcWBXIGikPxCQo+QvNPW+SFLmpvXMck7jOsAOsF+0e5YgC9v53M4
	 5ryxe7CqWDDKzXMMsrm4n45x3J1EsJQ3+aV8uXNb3WD6qRoX3yqQoKfzR8KuuOrbgqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636958;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SharedMailbox-RoutingAgent-Processed:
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
	bh=nZTF6NrWwo0UFV2kKeCsmS2mEXLnw943vr/1Xx3pYg0=;
	b=HcHejTYBsevKeHLQhn5x54wSXp2dAYOLnErFY4n/TxDnvREYI/ixpTryFkQnhN7gtQ2j
	 G8E/CAXGiTksxppMDMa39tO25+Nbm1j5Qq9k8okiZDkNgp/UH763BR92MvHxvlPnTJYle
	 f9QwZZyZEOMuYRTZNgJ2ailugcJCa23qvD0YVCHA2ZYwU2jy4hxyvsdYv8itUBDvdVBWH
	 odAAafI/UKy2xjc2Bxtz39Pi4zwVnJCM1bXEgPPkxTATAj5788KL+NdWWkokSsO6MKcC4
	 hTJi8UkgsuV7Snf60XDOy/gJv9nqium3GjrfyRjeWfmWjf5zoUBhGRPLm4gihdIxxnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qvxsugpq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.42
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011042.outbound.protection.outlook.com [40.107.130.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94287606A683
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 09:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94287606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qvxsugpq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cLeNxSCGRVydg79uai9ij3pOWcu0PSayaA6CS8YSxUjJn6HHHslXruDsUlvEXrPYX9QNPxa4q0mqvJ6cSlIYZqtELD1zYJ8IBv2c2GRWUp9SA3zgzngmOeLzEr0BpcMmDuqcpcFm+LfeC0e+9IPmgrRm455eFigglcI0f2Vnjxb/pbG/GaKn91qaeYfg4+H4u5mOKfTGXxe8AdCoP0uhpVVs0KRAQfOXM7RE7xecdyXNvNlDPQQD9IGXiR1quFpp2CcifYpbo6iK+sXpbkjMFpJYZpL6OVP/oAJRrJ1xecti8mKcfxpo2HwbL+J5WAEQHBYAFB9jh/kSyNEgEkHa9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nZTF6NrWwo0UFV2kKeCsmS2mEXLnw943vr/1Xx3pYg0=;
 b=MwLQH0jvYQVLfTx+98tP0UsETbjuBnsQAuCSRWE2JttPi7/kTH4Fd2oOl46dYpMp5v8L+rrznHYkfHoXfR1Jrb1jcDCveYqbp9BQSPOE+X8AdlW6HBKbPHOgPE6hJD6SZGFlsk9gzabdSnU7rsBWYSz4jt2/lugCjeKbNmPWP0OFT0pYc3A8FvVssB0TmN2CHQ2kawb/tgvOgqhpvbTBYsglyVhQiTMAkZ1qyreqBXbFKRQLd1UT1qPH3XcvRhmQPMDodNK5CvLsy3F4f0/oGZkGkI5Vlxrd0Fefjv7QawnEct9zng+EKAAh09/diXaYdXPwYCC08p9FOC+y49Lr0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nZTF6NrWwo0UFV2kKeCsmS2mEXLnw943vr/1Xx3pYg0=;
 b=qvxsugpqf/y70CA22Qu5oWfc0YMJ/54mjw7o0UZyRhaYd80+PVvWXMCgJ19xQvk0CS6oVvzgmW69vKmG9VyPQQjODKVIiK8DRcplf/dUfUanh1LTVt+srXNBVk+sfXbSk9YcmTOm+eWhOS5di25P+SyHwYktwCRAkmsf3Zdob/hvb0R7xx8TmJDHuTcTYdof2evUDefea3e3ufCvQbAynIgsj02G0BR+gceMnQ1z/Zapcfd1D2Ph+Oq4K5M1UyYq2bMXg4WhHZ0tsmDXKudj92Wa8TqOQ5sZQlnsVeK9NaME0I5+AesOwZTdjBQVXDfMU04yfl7uya4cq5Odu1UyEw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GVXPR04MB12316.eurprd04.prod.outlook.com (2603:10a6:150:2c6::8)
 by AS4PR04MB9362.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 09:49:12 +0000
Received: from GVXPR04MB12316.eurprd04.prod.outlook.com
 ([fe80::fc6e:ca22:f065:def4]) by GVXPR04MB12316.eurprd04.prod.outlook.com
 ([fe80::fc6e:ca22:f065:def4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 09:49:12 +0000
Message-ID: <428dc1af-8def-46cf-8d4e-2aa33f794f45@oss.nxp.com>
Date: Mon, 7 Dec 2026 11:53:01 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/4] arm64: dts: imx95: Add fsl,max-link-speed to PCIe
 EP nodes
To: Stefan Ghetu <stefan.ghetu@nxp.com>, Richard Zhu <hongxing.zhu@nxp.com>,
 Lucas Stach <l.stach@pengutronix.de>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas
 <bhelgaas@google.com>, Frank Li <Frank.Li@nxp.com>
Cc: Rob Herring <robh@kernel.org>, Shawn Guo <shawnguo@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, linux-pci@vger.kernel.org,
 devicetree@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, LnxRevLi@nxp.com,
 stable@vger.kernel.org
References: <20261207094559.2858121-1-stefan.ghetu@nxp.com>
 <20261207094559.2858121-3-stefan.ghetu@nxp.com>
Content-Language: en-US
From: Daniel Baluta <daniel.baluta@oss.nxp.com>
In-Reply-To: <20261207094559.2858121-3-stefan.ghetu@nxp.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0028.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:14::15) To GVXPR04MB12316.eurprd04.prod.outlook.com
 (2603:10a6:150:2c6::8)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: GVXPR04MB12316:EE_|AS4PR04MB9362:EE_
X-MS-PublicTrafficType: Email
client-request-id: 38c35af2-6170-40b2-8091-b1c31f5d4b83
request-id: 6010e443-8fd8-4b45-860d-08df544758d7
X-MS-Office365-Filtering-Correlation-Id: 6010e443-8fd8-4b45-860d-08df544758d7
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|366016|23010399003|7416014|376014|22082099003|18002099003|56012099006|261026121527099003|261022113327099003|261022075727099003|261021121427099003|261102123227099003|10067099003|261009223027099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	/UyoHQ21mL89WQIxBA14XX6DVIDomHDB3U7A4+HiDVee3rcR2gqIk4UnEs0FUX7t4a+v+r116ibaGGXNtcNoxXKFNldhYNDS+i85YUf+ECv6yp/faechcoPQfSRNmQBl7x8i1noVPtNbmgRUmSPWAYkigvqd1TJnoX2znBVdvKhxIwscHL2TNrJP90Wii1aLgt6Xft3ghPbOde89gQP2+kJKkbh1VsHN3pnA6i7z1cfVulwsIkeEsmneYvWDuTgNqynxLWxsnL+QSZH8k+2pQRBvtBxFETao1YWNudVYsxHr1vAFa6WySkVKZP7UIdWOstk5+YPXTD2np/7M9hUGHF0UrOZeKmua/Aa+7Ejro0Q4w4iIcqZum1nvUTOWyleJjTey3qxjeceZrILS+DMDgY1syZPnEyBnFAjWt2roeo25eYG30HpFGYpCzy/Fv0pwHWNMoaqyJ35PQ/0DOZtPUmUgPh4e2WSz6ZSMFSiJJB2Q2pGB7OS4Ntyzaoc2zqUuoyNM7YZ5dqjgUwEKXSp2SZHM4AUJLVChIe79f80O4dPsAGPhGC63J9e8b9FlCM+unPTrpwCNS7a8LWCfylIFAwqhZ3B6wglZt9I6GUiPYsRnohcYhEf6O4dyP0877hSCRQAfWIXARjwve+TG1Y5twsC4nNYlcu2FryMEOQBYeCA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(366016)(23010399003)(7416014)(376014)(22082099003)(18002099003)(56012099006)(261026121527099003)(261022113327099003)(261022075727099003)(261021121427099003)(261102123227099003)(10067099003)(261009223027099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TEhZZnNJTmtua1F2WWM4NXlVOXcxeEI2SnJ6dG1CbnJCaVR3SEp6aGxqZlVy?=
 =?utf-8?B?L0E0czFtV3Q5YXZLVXFjTWpsbWR1WWNmaE5LSmFoWDQ0MlNQWjF0VUYxa0Iv?=
 =?utf-8?B?Yjk2L0FPcnVqR3hweWwxWFJ2TnM3NFcydHh2K05qVXBJZSttZ0ozb2ZrZjE2?=
 =?utf-8?B?ckRITXZweENnY3FDV3Q2bi9rV1Z6dlRBRVYrWjd1TlRMOGRxMzdjQnRjSklC?=
 =?utf-8?B?RGxxeGxQUzNuWXB1SDQ5QVZlN1dVVkF3VTRtTjBlL2wxUTliYTVmSTl6ZHd5?=
 =?utf-8?B?dURhNHpWeUVDblBid3hkN3RQa1RETTFqNXpvWWUrb0gzeGJ0My9tOEpjdXR6?=
 =?utf-8?B?aS9FUXpiQVVUeUV6REovbjh2VURYeW55M3hiNVI1UU9Sc1VSVG1Jb2FjTzNm?=
 =?utf-8?B?b1ZtdForNzVxZW1uVktnZHZBSnAvN2tWZDZDMk5hYk1uaGJuOHpKaGZCZGJp?=
 =?utf-8?B?RGZ4SW5Fa1JxczlLVmlxNkJ5ZjlyNk5UdEdiUVVyUElrbUphd3EwSEZTWC81?=
 =?utf-8?B?VmZYTnd1czNnRk1PVSt5eDlZbE5jZDEvSk1rdU5WZUV5QkIvN2wwZWxlN0hM?=
 =?utf-8?B?d1AxV2RreDdVeTl2bHlqMDFiaURsa0tsNnZyZFZOQnRoVkxjb2J5cXJ0cGhH?=
 =?utf-8?B?TUJ6UWsvWUlxWkNTV3pDbkpmQWNxNDRLNUEzUlRsZ3IyRm0wTkV6TElPQ1pY?=
 =?utf-8?B?bzVGUHNKM1EwTTAxZkZOaVhSczhJeXNVQ0hUTUtTOFVrOFRhbEpPMFdoWE10?=
 =?utf-8?B?ZHMxSnNGbDFQNGJtNkltbk15VXpOZlFjN2FlVUplaFNNcU14VkRtbmJBVktT?=
 =?utf-8?B?ek9YejI5SEtyeGxtWGxxcHBhQUJtLzVGTVNEcGpJTVk3K1BrLzVhUFFSTlJQ?=
 =?utf-8?B?VlNTUEE3MXNyaHNndGduQUhHL3p3U2lCQkJxa0dnQVNZbmZMM0FQNDRJeXJq?=
 =?utf-8?B?a3NvaUg1SVFkZnhhOWpmUXh5N3JpdkRRdlRBMVlRcnFaQ1dtQys5bmJBUmEw?=
 =?utf-8?B?VWhmbWoxMjBnWkRBVGw0c0V4TXpaVEdIOW5tc3JPdUhZQ1lVSHVDSmZhUWJn?=
 =?utf-8?B?emV1TFYyN3RZS05WeEVtM3ZjbER6aFVhYy81eVhUVFZxU3Back5JdGxyTnZj?=
 =?utf-8?B?Qzl0cG42dEVuY05MMjlaYkZwVFl3dUlUcmZJNXQ4QWlqRDAwS2gxWlB6WG10?=
 =?utf-8?B?aXBoemVrZFRGeGp0L2V4YnF1ell4S1c5U3F4YWFNcS8xb3lmTit4MmxGV0pQ?=
 =?utf-8?B?VytIb3FDYzRkODNQTzd2MGRZRXg5eXcxL095Q2NWVzAvc1V5ZExBWnF5QXVY?=
 =?utf-8?B?T1ZyUktqdWlUdUdyOHpyd2JtWko4cTdzdU9EMDFvRXFuS2Nmdm82Q3RDcVFr?=
 =?utf-8?B?azV2Q29JRW5YYUFnMkw4VDQyVXZFQUZYZndKOHVDelYwZHlVWTIyTFRuam44?=
 =?utf-8?B?b2VVaytEcktFMzhEVkRoMlUvaHRMRG9ITXNqbGtuRkdZbmJDOVU3YU5PcTZ3?=
 =?utf-8?B?em5uYi9wS2NhZ1NjdXkreEdBS3BTblk4dDdEai93QkZ1dEUvN3BBbW5WS1VJ?=
 =?utf-8?B?VXpJenRieTkyY0dGOCtyR3NtSHdROVlEOFlvTUdVMkFKSzBHdEhiNXc1a1N2?=
 =?utf-8?B?RU5tZXVKS241cG1NdXU0Y2Q0ei82MkYxMDlqaXFwMnRxcVhmMjY5RnBQMEdG?=
 =?utf-8?B?RlpaOXRjQnZJbFFhc1pmQ0ZiS0s0ZTRuRTUwVkZjS3BPOXhmZlZBcXhMMUFl?=
 =?utf-8?B?K0tvZE9LdG42S25sUmZnb3loYVdwdWFiMnFiWkV6b1RRbmFhMUhIcWxZS0Ja?=
 =?utf-8?B?eFJkUE45NG9VR0RTYjdML3dxb0prRHJvLzMweW1vQmZWV01VcDJGK3A3ei9r?=
 =?utf-8?B?cEtiNzNnekpUZjVRWnpUUVdUUkpFU2hSVjhyd1EyWDVzeFpIQ0hBMVFXUmxw?=
 =?utf-8?B?SitnOVlDbE9sOEcwdytZN1ZidXE5ZWdHTkFQV1pEK0RRZytLU2tpSWU2OUN4?=
 =?utf-8?B?cXJTekxXN2ZiVGswc2ZQbVlUREoyaGc5V3Rwc1VXbEI0VThsTG02dU96UGdi?=
 =?utf-8?B?TEhiSkFiNWVUdlQxSDNIaTA4OC9KY2dkZ05YUHQ5YXJZMjlBdlh6RnZVV3Zi?=
 =?utf-8?B?VVNSZFl1TU03VU04N1I0WTVtTHlwcU9PZ1hpNzVqVmVuSnlTZUlBWTVDbGhu?=
 =?utf-8?B?djJsK2FJeTkzbHhlcnVLUXcxRGZoUW50T2ZFMVJQeS9QYmRzNVozN3pWQW84?=
 =?utf-8?B?T3M4dm1xZGlyUllQQUNqbjVxVkhKNUhlK2hwUTBnK21MK21yU3hJS1hpQVZx?=
 =?utf-8?B?ZG55M2huS0ZwdWtZKzdHSnRFbS9BMmZWK3FGTWZHb09xR0QxZEp2UT09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6010e443-8fd8-4b45-860d-08df544758d7
X-MS-Exchange-CrossTenant-AuthSource: GVXPR04MB12316.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:49:12.2435
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4uAXkknskWWAgBGZu8glnrH7ZIGWOa9LKHhB1zoXOYWAdAD7R6Y2RG/mMu4Sr+4uTTZrXvWVI/zdiwooVWxYqA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR04MB9362

On 12/7/26 11:45, Stefan Ghetu wrote:
> From: Richard Zhu <hongxing.zhu@nxp.com>
> 
> The pci-imx6 driver initializes pci->max_link_speed to 1 and only
> overrides it from the fsl,max-link-speed property. The i.MX95 PCIe EP
> nodes do not set this property.
> 
> During endpoint initialization, dw_pcie_ep_init_registers() calls
> dw_pcie_setup() through dw_pcie_ep_init_non_sticky_registers(), and
> dw_pcie_link_set_max_speed() then programs PCI_EXP_LNKCTL2_TLS and
> PCI_EXP_LNKCAP_SLS to 2.5 GT/s. As a result, the endpoint is limited
> to Gen1.
> 
> The RC nodes of the same controllers already set
> fsl,max-link-speed = <3>. Add the same setting to the pcie0_ep and
> pcie1_ep nodes.
> 
> Fixes: 3b1d5deb29ffd ("arm64: dts: imx95: add pcie[0,1] and pcie-ep[0,1] support")
> Signed-off-by: Richard Zhu <hongxing.zhu@nxp.com>
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
>
Do we still need this patch after newly introduced patch 1/4?
