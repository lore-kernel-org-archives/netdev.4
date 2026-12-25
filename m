Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798176819;
	b=23PtB8CUT2CpTeZtzFPnJyiWbQ5I9qBvDV6ZxGqDC6rfBly0TK9I1iRi+cAThNUlHZd5
	 xLxa49AwfEPqsRjTpFxBPmXvnJncjGqiMRIwgfVtmGjHie5HwU+vFQE1at8iXjqCLKeU7
	 tx2CeBfH6vBU9xEc2SSR+piWpFVxjkeoxGFQllzux2iirtlpOWUATpxQ4PdJR5ch9b5V+
	 uGfDNQQvBpcLv+SZpfyUYoqfok59n6bCqwmE2NTTr9sODA9RJLV/JjaBQgYK8AOXFdB20
	 1Cb/uODhRMNiyeFX8AwYtQ14n3JCg8dtdqNCBVL+f/eRqbZm9cAbDodmo7/ebGeQfpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176819;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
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
	bh=FOogT7purMUxVJhK0O/l+hPS8u7xA7i9AHJQUITt6S0=;
	b=g+jiH814hfS2cKXslWk0Rw+0i0Z4galFprllT9sZrTs2NjJQptcJUXiSo9YIfdW/Auj5
	 Kz0iCgL0UpZRfF/jGFl/Cy6HfYDfwy3WXYL5U6Degr3SJ9SPkoUb+GXC/ecM4uiIDtaEv
	 R1I3w7TY7UVxncRDLCGele/rCV/5WXxaz8rdins6Fw5y+vynXI9Q97rWAEsiJfN7e+7bK
	 xrSB/JRSpRSFB9EX/WndIKO6LNn8Q+wShT5/43mP4ZIP6AD61ITHDgnm383vcTVgPVmWY
	 t2Py8s9URMozr3oPTad6nJVXflSnAtK9TyHBL4vfcvfBEvaBz6LbjMjnwPRTSsPL4ZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=citrix.com;
	spf=pass smtp.mailfrom=citrix.com;
	dkim=pass header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=0AiIPeFI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.55
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012055.outbound.protection.outlook.com [52.101.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5241606A31F
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 05:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5241606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=citrix.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=citrix.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=0AiIPeFI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fT2nYovm+e0NJpjyouZq1vMoWxSO+QUS3DrHFCC5nfj7gbQOBqBs0Y06xlqr7VoQnSEdl/Gns1KrxEnOrux2vA9tMPvrpAka1g0PQD8+3MYY6e+cirJbUQ8MzpNNLLZWD/8+CEKQrp2rgBoW30MiSK5kb9N+gtttc3Fx0kPMfc81SAAkTQlx0gOszGyedI+TEyTVEDrSviD20oKGosOIAbaKZwMTnEOzTznNzgzNsbMTGdSAzGgd+iS2UuFnqOOtmKcrlCLIrDk8R9+Wu/TmRBJnt+9fzMILhVWUk4hC+dcEa6/jXI7jk9wYx9gxgyLoAqmxJbfRsJE2397RqgvJAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FOogT7purMUxVJhK0O/l+hPS8u7xA7i9AHJQUITt6S0=;
 b=ws3HLHvSuEVvJ/MxzmqvNMmkNr/85wbP3Ytq+4Dc5jC587cNhv9SabA9rIEq9ergkbyNVcuOLshuy3RLZtP/XDOus9zwtL0fVNrqHH2F9aC9NhEdvyyWJ3VpDjT4Q/++NCCgYe/POncJg5BeqYYwV3qR3PJ3fQuNMQlnIEIDoDViemXCniXY+Cr0ecuJvAxOOv81P/C3/tkMY4bJZv2JCQJir/LZaFIseuMMA+GtvBmhQOtYoROrj+d6rCtL+2k5iAklwvKDSFlAE6wsviQM18mMro+IrlyylIoPGiYVaG3/RCpVTxQsz+LQ94OCSk/b8eEvUn1bpqOVTx2UaAv2Eg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FOogT7purMUxVJhK0O/l+hPS8u7xA7i9AHJQUITt6S0=;
 b=0AiIPeFIvZje9UL0IhchgiPiIjWQFaa7D9Y4qovdn/ZM/joRfUsQDnLN0ExxyIBHkIAa8tmR2N/CTrE5Y+Ac56NzipsJMRK2x4dHLPzb26RZeYn6OL/9W0PUZw5db31mv4KvGDEtaksPdoT3tWy+KeUYoZtnnUXElfjoOLLF2sY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6) by SAWPR03MB989645.namprd03.prod.outlook.com
 (2603:10b6:806:561::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Fri, 25 Dec
 2026 05:33:36 +0000
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902]) by LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902%6]) with mapi id 15.21.0731.011; Fri, 25 Dec 2026
 05:33:36 +0000
From: chunjie.zhu@citrix.com
To: uugzozefng@proton.me
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	jgross@suse.com,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	paul@xen.org,
	security@xenproject.org,
	wei.liu@kernel.org,
	xen-devel@lists.xenproject.org,
	Chunjie Zhu <chunjie.zhu@citrix.com>
Subject: Re: [RFC PATCH net] xen-netback: check the control ring producer index
Date: Fri, 25 Dec 2026 13:33:16 +0800
Message-Id: <20261225053316.212161-1-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179710989817.3733247.18008165618947494723@proton.me>
References: <179710989817.3733247.18008165618947494723@proton.me>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: MI2P293CA0014.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:290:45::13) To LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LVXPR03MB989161:EE_|SAWPR03MB989645:EE_
X-MS-Office365-Filtering-Correlation-Id: 11851002-6f82-44ca-04b4-08df62489f29
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|261223233116899003|7416014|1800799024|23010399003|376014|56012099006|11063799006|6133799003|22082099003|18002099003|261102123227099003|261021121427099003|261026140227099003|261022075727099003|261022105027099003|261009223027099003|261028144727099003|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	os25S6VUzPbdBELx5Tf6tc127BvU/l4IPDdMInzO7b4USwM8ww7u8EJCOpkMJNTfbOsVcFoeVMXVFGP+u5Y/0J/llrYpjNmHtDFicOlyRdWaAu+c711FYaCezPUvWGher1YXkyC/u9TDyoRyHPyySqj+eNBkHomXEQOpQmFZUjaQGWne9w9j5nT61trXtyKPkmRHlTFbmp4NmNuxWtV8JFhXi9lqKUBnKfLZEQyPHsmN0ufyZBr44il2CcEN0H0qfnCa3XxBoI5yDbmohiiDvxNQfpnp2lQPBXYgYx5/0LJOdDwH/oEz2GTgCLj73ED2zmbTGQ+k5miEohCwVttx3Hw9OzBjeGa8KFT/YhTsTw+MjpaC8NuWozmZwhq838yq/xXv3WIR0UTzjgjMl4otPE1s73QFGddKOuGOBXu2nEbnIVBHXHfoux+GvKgalGUIKhl2L8F1SdSHPpHBAt0JTj3Tv632MMtUYoexbLWonL3GhvT4p2AfbtREFXx41SHrULYkZ7vRanEzuMf8wcSVoP272V72omViCMGjEbOJQOKunYyudpSpj08MPwK+nTOb7WMDUUn4GM4ev4K5ltLX59H2e08LWK9/fF52U8ZRllQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVXPR03MB989161.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(261223233116899003)(7416014)(1800799024)(23010399003)(376014)(56012099006)(11063799006)(6133799003)(22082099003)(18002099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022075727099003)(261022105027099003)(261009223027099003)(261028144727099003)(10067099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?sx3nqccw4UPs5r21my0AT6C1uXyZb80O3jAk4Yb6eCzZDI6B5ZHahmEHRZ6+?=
 =?us-ascii?Q?RYbTuLfQdaFtGCU2sJAIwV+qfXQKjBlJMaSgFwuID0eQs2MuL+fv70CI2pE3?=
 =?us-ascii?Q?rhILK9J+Y4ZMWU18wRFm2fJiF1353bo/eNcE61OcJZpypngLODWrfe84R5KQ?=
 =?us-ascii?Q?TwuSPJ/2nOzvuuMzeIfe1lbk9dvnatZLlbXKnWZBUD8PUicMgyfRICcjhIAF?=
 =?us-ascii?Q?Sp9+yFrIyeLBtGU/4N+HQLQCjbXHV37pERHo8g+4jc45mTg7nYgvkvPcUbCX?=
 =?us-ascii?Q?AISs5xBSpCZA4+nOoaUNC+eIp5tBs+aP9nBAjLkBgrzcBSA5yvx1DKW4zrX0?=
 =?us-ascii?Q?TWwHAu2lI3VladhmkDB02hX9d+WLDvixx8cSRttqXvWemxevkKZZl+NKKgwd?=
 =?us-ascii?Q?+Fc/8cZbifcO1mRBzz1MpOxSHDGgk/e9qPflUiEadod3h+Pz+waqJIMBEsYg?=
 =?us-ascii?Q?b2yZ33LGNCMVSo/5obbsY3qS531QlpEEazmmCYS3wc0aABGEi29JrhPl7q8s?=
 =?us-ascii?Q?YrGo5IpmfTBfXSZXdIcgrfMv8Rt8nvSGeTW2OKk0rhptGa9hYL1ApxJfVoea?=
 =?us-ascii?Q?10fcij53o9C4wXi2YA8SVN0YaNmx0BEreM82XeGRw8cnmYxU+q+5UQ5eiyEq?=
 =?us-ascii?Q?r31AuLg2ChTEfq2r10jztA44SGFcxfU3fvfCIaandfamxWkSXhvgZUrBQ6GE?=
 =?us-ascii?Q?VHW5YvzSLo0PeY3PhH5MiGBPSuMbKyqebcDsqJbMlI0RYZtN/SeahIL118bL?=
 =?us-ascii?Q?XmwNilbd6eGjzcrEnwIDjs1h2AO4wvDGbi7+ZPu+XGLGlX707zL9RcJNJjoz?=
 =?us-ascii?Q?GX16a+Xs0z75xvZDDEZC0lmoL6cXgSdmwFs2wewiMZYcBTvDOp0Ud0Pg44bc?=
 =?us-ascii?Q?umRoAro1mbv/0RDR1gS2GRXnI91q9uILHRO5F4zMvSxfuQhEM2r35H9l+KjO?=
 =?us-ascii?Q?prdfazfvi04AQklW2w8tEJ1Zi+Bb9cCWhISswUPvQ7tVaYiYIJQQxQUuAQFZ?=
 =?us-ascii?Q?E2w6i7U1sBtndsD4TQjRzWGCj7D98sdPSzc14QrJlTLra5Z83wAUxUQ5FLUn?=
 =?us-ascii?Q?OXzTBPihb7GHOJs4n0OafqyttZgLBqSygU2VlTZEhxiGqEM+MlG8+qoVsp+g?=
 =?us-ascii?Q?UerpSztsDHybaeR+cByIZsFQJsF7s7cQKwRlLzgArjPPvpOgJNeeApeb4jje?=
 =?us-ascii?Q?0ON4XjXAtXeBNMfGsAhBK30qTQ1J4SaKEX/jQIGccdHNvgessnA6hDWzs1OG?=
 =?us-ascii?Q?LZPEkbX8wDDzwdaaqQfzR92hlczzbpT//Sm16p/YXkKVul/GX/ebZvpv/cVt?=
 =?us-ascii?Q?pcUNeJTfjlMZRcN+so0US6o2kA3q+LO2bnnrzus95EkrEsviqJJ3+lV6HJhF?=
 =?us-ascii?Q?VgjDeE3J3DLG09icbEs6Vwq1sPThH9WWdM1gAfEwkRUiAEpHTEyW9dxhYLbl?=
 =?us-ascii?Q?8ZXohoK1PoF73n6woh2OFweF1reO2N9fJ3aikHNpeaKNyb0vR329WDDyXzcC?=
 =?us-ascii?Q?pw38MxKLugpnCKGx7SV305brJJTy8gt0SoJvom/diEM3Zd7vhp2zhnx9BN6i?=
 =?us-ascii?Q?bFBcHcsgNyt2Zlf/91jK8cu5FgdXX7lYbucohVdmDgPcMHjpHLjJrWGA7soc?=
 =?us-ascii?Q?VqjHnpKVv5EAn3yMbeCwFsJWvdC2HE9SEGAyxK5b+i7ztuNqfMHFqfdptOkx?=
 =?us-ascii?Q?F5p4P19oGrnsMLHWJ8De4LWJKeyml16i+LWEhWoqOdYvCiYFFrYqr55b/T1M?=
 =?us-ascii?Q?uBOTMCLDDA=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 11851002-6f82-44ca-04b4-08df62489f29
X-MS-Exchange-CrossTenant-AuthSource: LVXPR03MB989161.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 05:33:36.1454
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mRS6RHWSvy+qhTiorWEt94PCWwfMRdK8YCvabd7d9P/6YZFl3fc0GOF3kIlZ+SXfRBkpPOaB3rfZrjHl86C7qA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWPR03MB989645

From: Chunjie Zhu <chunjie.zhu@citrix.com>=0D

On Sat, 12 Dec 2026 at 21:11:50 +0000, faycalbaklouti wrote:=0D
> Reject such a producer index with RING_REQUEST_PROD_OVERFLOW() and do=0D
> not send the late EOI, so the control event channel of that frontend=0D
> stays masked until it reconnects.=0D
=0D
Thanks for the report and the detailed test results. The producer=0D
index check looks right to me. I have a question about the error=0D
handling.=0D
=0D
Unlike Linux xen-netfront, the Windows xenvif driver uses the control=0D
ring to configure RSS. In the XCP-ng version I looked at [1], the=0D
driver polls for a response and retries the notification roughly=0D
every 100 ms. After about five seconds without a matching response,=0D
it returns STATUS_TRANSACTION_TIMED_OUT.=0D
=0D
The backend logs the invalid index, but the guest administrator may=0D
not have access to that log. Is there an existing way for the frontend=0D
to distinguish this condition from a slow backend and know that it=0D
needs to reconnect?=0D
=0D
> Not tested: a real Windows frontend that uses the control ring after=0D
> the change, and reconnecting a frontend whose control event channel=0D
> was left masked.=0D
=0D
For whoever picks this up, it would be useful to test RSS configuration=0D
with a Windows frontend, both during normal operation and after a VIF=0D
disconnect/reconnect following this error. In particular, we should=0D
check that control requests complete again on the new channel.=0D
=0D
> No Signed-off-by: I post under a pseudonym, and the DCO asks for a known=
=0D
> identity. If the change looks right, could a maintainer take it over and=
=0D
> sign it off under their own name?=0D
=0D
You don't need to publish your legal name to contribute to Linux.=0D
A consistent pseudonym by which you can be identified and contacted=0D
can be a known identity. See commit d4563201f33a ("Documentation:=0D
simplify and clarify DCO contribution example language") [2].=0D
=0D
If you're comfortable certifying the DCO under that name, you can=0D
submit the patch with your own Signed-off-by.=0D
=0D
[1] https://github.com/xcp-ng/win-xenvif/blob/7a4a79fe169db1479ac2ec6c86ec4=
5fc50da3dd2/src/xenvif/controller.c#L271-L313=0D
[2] https://git.kernel.org/linus/d4563201f33a=0D
=0D
Thanks,=0D
Chunjie=0D
