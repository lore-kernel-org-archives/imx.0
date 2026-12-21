Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.101.83.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797823451;
	b=l89kQJvhzC9lKSvz/SL+HT6VKQsikvRe9brBaOSJYnjjJ+DOa6uQY4RqqeWl2BpCs/YG
	 8vmVZJiHEvthniC/mPaVuSiGg2Ss3YsgFkSRL5cZUxhx4IKcuezNh1CHsIbG8oSIG3oEw
	 7zUNUx9V1Poo4zIWX2rXvlXUeHXDA9iKERfHLMM3ntBjWqMD4zlaOGS8isAEwxRjQ4jtX
	 EBcN3KUG1oMDBL5smzYBweQwX5z2y8WlIrLTlxFH8AVrlFXafsqZfuynnTxVcn+3w4jfj
	 GZgrP3kjwhXbotKQY5XGHTjyFYFw5Ny4z8lp1HuZGQ8uwfidxGzQIsq4AcKC+t7qObQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823451;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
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
	bh=sPEQ8I47FQsDn9ud+IEFUWrxeN6CxKyOlQFti+UXcM0=;
	b=MBP0pFbURkX+70UfeZ8PeZCQ7CpUD+XwnhTu9cF8qmh64U2260wbKBCm2NTcafnRp8SC
	 nLrPPCBQOeTQQP0H9y1CFHFERZbeIKCR92kSKcB8Q7rh75mfdhnV814RIj2vdICRzvc92
	 EwvzCBEktm08K1Gs8MQHHmOA8VGQ545/PMYCZyrU/Yu6ZkN0mQrz+BtzNfm/h9XPUOCiE
	 mHJzeG8Uc7DeMxmruOXtdZYRMWzTY3EVn7zXa6oCyPZU14i+MAgKozurhJNOqyr9oZUs0
	 QVdeIWLE0Jz65iE3PnggNUsZWaT/AGzai5fHP3c5ujHcBwQqKLrzPlPbCgwZ2UxsnRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AADRCLNk;
	arc=fail smtp.remote-ip=52.101.83.15
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013015.outbound.protection.outlook.com [52.101.83.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F2B606A334
	for <imx@lists.linux.dev>; Mon, 21 Dec 2026 03:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3F2B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AADRCLNk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oMl8rMH8kSx6YfkTiGuZfUzf7vNbpWRgAfBhuKmMnuLZMKWz6pweU90LpEJCMkqJyclKaGvYsnx69/yKj/n8Q7vm0UMpX2MDausjI56P3TpAKMsihJM9aV8VhvGsUBxqqBRft0aI8fBPGxwk4KE3k4DzDJ/QSdyWjUBL9CJEd6FSMVRAsbjhQ+oWpaU+v78AKmSRe9qPklmYO4ewf2bHzEsc/QhrqKZwPa2cHYjq7tQrEaSu9MlgdtMq6ipMYOqGjNG54EIQ5UHwudP9HFBwQl8q6wqmT2LRl6UuDQd45pCc7pDuTA7s+vuhg3/rMqysz4IoPopqcSMvTFkhruPh2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sPEQ8I47FQsDn9ud+IEFUWrxeN6CxKyOlQFti+UXcM0=;
 b=nEmB3uEH0m816k0MiIk27ucv9N4xnA1PqhuFIi0Gp1Y86QD2jWsyrYIeo2+Een7T+Q+7V1+S/I/GvZr9wFIKk3APDQYnatybb53aE30hdcBTySzTKcOmJU5O3AKmZVz4Ccz2mSSReDKFvv1vvmJiwuwIYBk+u6LftCgvrwDErQgBSUDHUth5cOyvUemBI9b/D4u5J3G5CVPF58WQjQgwFhnPxae1CplbrR01osO5o0rSMzoMclXk8jQGYSr5b3GKKjSOYHMaZbUNKgdw/aQyzJ4OeCirnYk2PpoQ3HmvABX+06xATNjgd2vaAvDf/To30bGlyMnAM1nKrcdWyzbjgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sPEQ8I47FQsDn9ud+IEFUWrxeN6CxKyOlQFti+UXcM0=;
 b=AADRCLNkrdncV4CjFROE+UFzUewP8YH6G31gOFrn24sUZZZGz6xGqTHw5HCSPqVHRwStRvnHjJUY6u22a5/doxP3NYTKvgvRp+VPNntQkrj5y8TaoP/byEzSPlMZcPOW3OOMJ6Ts5NguKv/Tmjc5CFm6fxKmKZfH7KjTH9qsoDYL7DptFH2HTS//RqV+7E3fwYcQ2uZVKrpmHGUQ/3De77E+h7vx2fEgMQv8dCmdnDdrEnTbB8udODbNyCYqTC3IxKe4IwWR7HQ9hrY1Y6mjCaOcl8+1x99oseh5/a2V8S4fmFNKZ5iO2vMjXiwFCk8U4ZlhE701CbNF+BEd+5oXFw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by DU4PR04MB10458.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 03:24:06 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0709.015; Mon, 21 Dec 2026
 03:24:06 +0000
Date: Mon, 21 Dec 2026 11:20:45 +0800
From: Xu Yang <xu.yang_2@oss.nxp.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: Peter Chen <peter.chen@oss.qualcomm.com>, 
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>, "Frank.Li@nxp.com" <Frank.Li@nxp.com>, 
	"s.hauer@pengutronix.de" <s.hauer@pengutronix.de>, "kernel@pengutronix.de" <kernel@pengutronix.de>, 
	"festevam@gmail.com" <festevam@gmail.com>, "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, 
	"imx@lists.linux.dev" <imx@lists.linux.dev>, 
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"jun.li@nxp.com" <jun.li@nxp.com>, "advaitd@mechasystems.com" <advaitd@mechasystems.com>
Subject: Re: [PATCH v3] usb: dwc3: wait for the port to leave RxDetect before
 xHCI reset
Message-ID: <nn6jn6vpsrijgi5zymbanbdjfmsnj7npsbwsmb235bj6rcuq6v@7eswvxwussba>
References: <20261216095703.1215657-1-xu.yang_2@oss.nxp.com>
 <ayOIvMlXvHi7H371@hu-petche-lv.qualcomm.com>
 <5ttyqb7m7d4d6k5dlqodyyfyyfc5wf2xxa6obz3656ctjqajgp@kmojzuiojitr>
 <aySWMp653s5Pm9Kh@hu-petche-lv.qualcomm.com>
 <aySaHgoSU8lkr-cz@vbox>
 <ayS4hLRyk2pFNQ-s@hu-petche-lv.qualcomm.com>
 <hror6dprmssoxjiqwzri377cxxl4t2ghkvqwyzjzd4ee6wxjen@be2xaztlcvgm>
 <ayW3viC4hHZVKLi4@vbox>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayW3viC4hHZVKLi4@vbox>
X-ClientProxiedBy: SI1PR02CA0050.apcprd02.prod.outlook.com
 (2603:1096:4:1f5::12) To PAXPR04MB9422.eurprd04.prod.outlook.com
 (2603:10a6:102:2b4::21)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|DU4PR04MB10458:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1a2de25c-a426-47bd-acf0-54142637659a
request-id: e9e5d168-c400-4f0d-4a04-08df5f11de9a
X-MS-Office365-Filtering-Correlation-Id: e9e5d168-c400-4f0d-4a04-08df5f11de9a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|7416014|376014|23010399003|366016|4143699003|11063799006|56012099006|22082099003|18002099003|6133799003|10067099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	S0RXeM6csAkI3IbryQj9ozB7JwcZrpPanM2XKVfuzA2wSLpNTixvvH9w5SpgzOHmZYvba0+GzPJCEHsubCFJM4zcMEKkUbuHLX07zl7Iu0MS+NKvBTLI5S/W1uu28KZWinpxxBsVe92wdsJ7QnO9YW2tGDJMhbeuBkHCH2896fXElJT+eUCZ3HL+zC3auVgfvWJOh8UFlr27eL82dYY/VYrvNKTJ7BFfl6rRaXM0tgdAZ9vdRfiizqSWSSrtCSe/1VNxzEUcc22tGIozhAmICqLTK7vRkRQM32SJA2w1snp05joiogJvAITAW6ikJf0MZG+IRYyQBn+svAtbmqFv09tZOorxtGI7zAjKdWPXtMaL9rfYJu+bUrLj3pnJw5Xbf2lTNafHZKoAEpXGhyvJEz07dd8SxCaUGM68EkhRhNqRauDHOTSbhSRpbkVnmvB32kT1vE1J2OnsKR/+VTH/WNVFUEme2o/CTnmZBJNjujs/bF9g0mscqwfEoUigAPhnrKqPTxkMAIiDEvihJ4RGuOTJ0D+1hhoe2zLib2uw0IYD7AI0vRKf0FJRp4UylAlo+juP6uetykl8Q7ySGucdatZBlkkjD3FlV5gnYhS6rdtZvLCykeWW0k/Ktaz0PxPUqoZ/54cNbJMNlRuZhbTFzrLsLD0bBtUY5/AzmJ6niSI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(7416014)(376014)(23010399003)(366016)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003)(6133799003)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?GHKCdIpC4usDubRC2GryCspFoHWJRqM68IWZpYy3K4/bMGRTFNRxUzwETKL8?=
 =?us-ascii?Q?8VGXs5MKxgrdfykG2Y5Ldh+YgYewsf4Dd41wfN+RKqV5Mt465NAWYT4gxZw2?=
 =?us-ascii?Q?NF1SSWpsuiYUDYAcj3FEemUKp0A+/Ll3UlkIFuLLVrE1hp5mR7Ds5jEmEbSS?=
 =?us-ascii?Q?uq7R0X3+Teubn6L0NROCd3ONFYE1Kewl6/hdv7vuQih7c+HtkXzFMrPVIYrP?=
 =?us-ascii?Q?+01JDaP1FyPoc4nXsHx2U23em+NXkE2T2SG/hCgSfEMGiFpG6FmaSlST08B4?=
 =?us-ascii?Q?QqSz/6834u9YGH/TYV6wKt7pfxF6fsk8i0f963On4atYw1Iasp4iD70kCQDc?=
 =?us-ascii?Q?bFtGO9Sg/iKkFZnjOJLv6wt9rLjhKsbyLPZ2YcTmwJU6OKoVUYjFEJ+XlW1f?=
 =?us-ascii?Q?6eSNwFd/Cal7Llw/CJVDdUXlFvnIzWsWzjqJz69N9Y98Q26TF4PtdqMWTdRL?=
 =?us-ascii?Q?SaxHhhigZDfKGqczPY1/ph/FTyXqx2097h6QvALBOFUQA5ySu7pJgX6BM0OR?=
 =?us-ascii?Q?NfelZPmQh912wDFgJqHteXbMclGxSYM0ZIF4Sli5G+ALL1PW79P11fXqjxQ4?=
 =?us-ascii?Q?zGUPNweWPnN4SMZtRAB5R2i+hml8Mort4o57FBOZkcxn0k+HNhsUZcWomOmm?=
 =?us-ascii?Q?8NreMO0iGu6Jk6bTcJYnfYqbPSoKb4iS1qAdFWwHWY3mNir9pjI1wGPaYgAC?=
 =?us-ascii?Q?hPkeyXG0lZF8y0f7jI0jzD7oUOiaQ//zlm1hBNMxdzIjTBwkcpGGnjtOPRyi?=
 =?us-ascii?Q?1O3bO5rKIQfZ5c9daw4FeXZ75T4IJg4E0tSgk9tMjMIcIZ+/B8zX+Fea6ye9?=
 =?us-ascii?Q?hzhs9EA1SbPrxE97n07PY+vpQ0MOQQ7DgmIys18hlMyfK78NEEtEzxrWmJ5t?=
 =?us-ascii?Q?kOdy0sgAPnkSwXroB/DWhLXouExSDMWBmMyn155L0jcVg0kvCPepGZgrrR0j?=
 =?us-ascii?Q?5/cR4ksFIuwLm69tgfJP0nMJ/CCgXQa1O3+VmTbvrPW/wZxj13XN0EmhiuXr?=
 =?us-ascii?Q?2Ck9a+DOgfKgutl1DXvC9yhR8/UBQClLSyBtKfngNjJPhqMTfqdYXaqPqoGU?=
 =?us-ascii?Q?YIS3sFK3Ei3zAz3RVNUZzHAyLDNy4QhPMZ1G8iPOAwlMSLlNVlrDp5YiMSiL?=
 =?us-ascii?Q?hmRlIHHN2YcReQ2fVvVNLpjfIJ+wxdaJFVkZAHEQqeHoXf0J5kTgWMgooTwc?=
 =?us-ascii?Q?aEaQpeO8X8r2b009QwYrN1TyzPIZBRqjezXdk3stL7/RLgzgTYgfXGdcl3o4?=
 =?us-ascii?Q?KX/ttCD/s4xlRoM3e+JsEgFcGdeQ3OUWjHjf8ns8nXkwF8bCvyl1ftzsCB21?=
 =?us-ascii?Q?yysWoz0UXMOqUFpRy+9fbqunc6ZFrLcHtSHlUM95lLZ/9k2iRsCV7555gpCn?=
 =?us-ascii?Q?1Gd2NcWo/kftkEQvdlEG1lcffOj58sy5l3JDhWri0rNdHLuInn0kKChfFZBx?=
 =?us-ascii?Q?A5TYMiDvZhBdC3E5/Dh77ViwiRZ0kSjDDpe/yiUzAwyBts+GaNIhPcnNBvwW?=
 =?us-ascii?Q?7av/EcXG2nKUrFaN1FQ4qNjVvausTI4LDWaNZkgti+7OL2lDarWej9O/yVTG?=
 =?us-ascii?Q?C+TLl2FPGNUOMJ3IvOfDAbrNOICSzZACcRS1lT6Wp9bXSPuRwhDH0aYzFiLr?=
 =?us-ascii?Q?POnZAUb/3jIfRMIQ0+WYTWE1mMoAt68y77eFLrX4VOFcWim44MBwY/DRF1M1?=
 =?us-ascii?Q?vgfHa5UudKK9K0yMWdelStXsYUqY0c2IA57JjLYsZX7EOAoyVFF9vASxXBjO?=
 =?us-ascii?Q?1fYlqdTG0aOWkqyJS5Q8IP3lOANIM6upCE6U75D0yipeQTbdzZ90?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e9e5d168-c400-4f0d-4a04-08df5f11de9a
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 03:24:06.4816
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sSgynCXgmnJvY94FGgkWwy5HEl7SmJatWBH7bPqxQ7FQeWvMKCwupi4uBSFuVokF7GKoaKytAxlgdJLeeThC0g2oUKXsYCDiaQdSLVcKCd9nPoG2aQeVdq40RgzivGv7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB10458

Hi Thinh,

On Fri, Dec 18, 2026 at 11:06:28PM +0000, Thinh Nguyen wrote:
> On Fri, Dec 18, 2026, Xu Yang wrote:
> > On Thu, Dec 17, 2026 at 08:37:24PM -0800, Peter Chen wrote:
> > > On 26-12-18 02:37:57, Thinh Nguyen wrote:
> > > > > > 
> > > > > > After restoring PRTCAPDIR to host mode, I observed that the port remained
> > > > > > in the Disconnected (RxDetect) state instead of transitioning to Polling
> > > > > > within 2 ms, even though HCRST and RUN_STOP had been set to 1.
> > > > > 
> > > > > It is strange that the xHCI register bits HCRST & RUN_STOP are 1 without
> > > > > software intervention, especially it is from power loss. I dumped the
> > > > > related registers at qcom platform for power loss situation:
> > > > > 
> > > > > [before fsleep] USBCMD=0x00000004 HCRST=0 RUN_STOP=0 USBSTS=0x00000011 HCH=1 CNR=0
> > > > 
> > > > The xhci_resume() sets them. The problem is that it does so while the
> > > > port is still in RxDetect.
> > > 
> > > Yang, after you add 2ms delay, when you see the PLS changes to polling?
> > > Just after 2ms delay before xhci_resume() or after set RUN_STOP=1 at xhci_resume()?
> > > I had thought before xhci_resume is called, so was I wrong?
> > 
> > The PLS transitions from RxDetect to Polling during fsleep(). Then xhci_resume() starts
> > to run.
> > 
> > > 
> > > > > > If HCRST and RUN_STOP are set to 1 during this period, the USB3 device
> > > > > > will not exit the suspended state because it expects either a GoToU0 or
> > > > > > a Warm Reset.
> > > > > 
> > > > > I suspect imx8/imx9's controller and phy's power are not really lost,
> > > > > otherwise the link should be at disconnection state during system suspend.
> > > > 
> > > > The device stays powered by vbus and remains in U3 either way. If HCRST
> > > > lands while the host port is still in RxDetect, no Warm Reset is issued,
> > > > so the device stays stuck.
> > > > 
> > > 
> > > If both of controller and phy are powered off, who powers rx/tx, how could link
> > > is at U3?
> > 
> > On i.MX8/9 SoCs, the PHY analog circuitry remains powered during system suspend,
> > while the controller and PHY digital circuitry are powered down. An isolation
> > module between the controller and PHY preserves certain signal states before they
> > are powered down.
> 
> Can we capture this info in the commit message?

OK, sure.

> 
> <snip>
> 
> > > > 
> > > > We can't know whether a device is attached until Rx detection has run.
> > > > 
> > > > I'm fine with keeping this generic. But we should move the delay to
> > > > dwc3_resume_common() right after PRTCAPDIR is restored to host, since
> > > > that's where the window starts. Also skip it if there's no usb3 port.
> > > 
> > > If the delay is for waiting PHY stable, we may need it after PHY is active,
> > > after below code at dwc3_resume_common().
> > > 
> > > 		/* Restore GUSB2PHYCFG bits that were modified in suspend */
> > > 		for (i = 0; i < dwc->num_usb2_ports; i++) {
> > > 			reg = dwc3_readl(dwc, DWC3_GUSB2PHYCFG(i));
> > > 			if (dwc->dis_u2_susphy_quirk)
> > > 				reg &= ~DWC3_GUSB2PHYCFG_SUSPHY;
> > > 
> > > 			if (dwc->dis_enblslpm_quirk)
> > > 				reg &= ~DWC3_GUSB2PHYCFG_ENBLSLPM;
> > > 
> > > 			dwc3_writel(dwc, DWC3_GUSB2PHYCFG(i), reg);
> > > 		}
> > > 
> > > 		for (i = 0; i < dwc->num_usb2_ports; i++)
> > > 			phy_pm_runtime_get_sync(dwc->usb2_generic_phy[i]);
> > > 		for (i = 0; i < dwc->num_usb3_ports; i++)
> > > 			phy_pm_runtime_get_sync(dwc->usb3_generic_phy[i]);
> > > 		break;
> > 
> > In power lost case, the dwc3_resume_common() won't go to above code.
> > And dwc3_core_init_for_resume() has already completed necessary PHY setup before
> > restore PRTCAPDIR to host.
> > 
> 
> By generic, I meant something like this instead of the delay in
> dwc3_xhci_resume_quirk() (not tested):

OK, I will rework a v4 later.

> 
> diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
> index 46d793d20576..18a9529192b3 100644
> --- a/drivers/usb/dwc3/core.c
> +++ b/drivers/usb/dwc3/core.c
> @@ -2713,6 +2713,15 @@ static int dwc3_resume_common(struct dwc3 *dwc, pm_message_t msg)
>  			if (ret)
>  				return ret;
>  			dwc3_set_prtcap(dwc, DWC3_GCTL_PRTCAP_HOST, true);
> +
> +			/*
> +			 * Give the usb3 port some time to leave RxDetect before
> +			 * the xhci driver issues HCRST so a connected device in
> +			 * U3 can receive a warm reset.
> +			 */
> +			if (dwc->num_usb3_ports)
> +				fsleep(2000);
> +
>  			break;
>  		}
>  		/* Restore GUSB2PHYCFG bits that were modified in suspend */

Thanks,
Xu Yang
