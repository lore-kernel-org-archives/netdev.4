Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796620544;
	b=Fi4zA2dRZvbX9X3UmfGNixL3aCqW0leQXBce1nAw9A2qLuVt8xLQZhXAn7eyzmUvmK49
	 re+SPV7LW5qk6t5ObAuB0PcZfSukuBvaCSKmymwab+EVgeG+qeUY4Ev6W8RylTNmCjLuq
	 nirNs6zEq0e+w728hqq0AFthlvKwLqi25rGwvB4pXWHdW8gbDyLdD4f6yFv/GXkRj++Bl
	 wJoGBXGSFXdvvXXYJcsbLjavIfnpJ+qYztQXzeQ85KxR/A/BMI8D9BfE01dFgzgNyTbQp
	 zz/VrRpCBZBo6cpL8mRnHysqmF62HlB/s639yumF/svyfLGa3ffIDkMfaYmQwYhfbew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620544;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=GGE969hBMWwIk5wFktqz0KKEbUcuP0wXTCmwudEQ2Ps=;
	b=C4klIKAzMqf9ZeC9utJpxBEuhaGPogPyo1yyF8t+0mHSC1hK08YtABG9plOHL4fZFKst
	 I9GtGPLELKeoA05AWf+wP3hYMmMyb6PrQFiwJLWnahgj+lJ7fJ2gqB7e/oIaWBYwgJo2n
	 hFtlOCQNEUcltUMUIf31sm/WX0ZiwOIE5pcC7uz47D8N9TBW37XSckwfxx2Qa+M6hefGZ
	 wftcIn8c4l6lVJh4PnlNDaD7pCByqqFs5+fs9PhsitsNe3RA9f3hqEi9qk7tpzLlxzGDW
	 wB45Gh0XbY4uDpiW7nxQ4kmSU8/QNW7hSrM6oCtL3+HCXf6g0rjsoFu1Q06p+0VmfzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=LX7kqqiA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.47
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011047.outbound.protection.outlook.com [52.101.70.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 204DA606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 05:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 204DA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=LX7kqqiA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M2jnSHnuwghWLO9a/WwUd56iliZgoZ6Q/GvwXm2gGtkP1ftjKOkYOJ9Dk9K3M/SR15XF7oPMVYjhHoxUJCz6W1dsGqBjJKbz3tU17bG559taMabq3Qu0h9vB4GmdTj6qDPE1szX3v520MzOU4FCoPoAe/H4EtpHxwGLc+9CJFY0TBo+0nxn3fz+KVztnr3SL2JzpHpb76Rw6t4619dFwjiAQTeT7RDAF4yILgbQXPIvhohKFvxnGYyJeVaGGB8h1eJH8U8P0tDdWMnFvIUWO2SRZ9C9/f5Q2oEIQK1zBm7rLmRrwgVWar2/m9QX10WX8rdly3z9qF4LRzEarTscAMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GGE969hBMWwIk5wFktqz0KKEbUcuP0wXTCmwudEQ2Ps=;
 b=Dhm5RadfI2eO3rZhcViLBshboQDazX7g/4Fd/3Hxpo3qLcATnVNjCGBPpY+brmdDOEcSnNhLxn/9242yqZkSVdJ0MZ0qDXZGZ1Vvm1sz+Vubhdrg8HuZB7cww0Zqb/swuIkJoBtjRho3eVYixJfL3KOZwrdqH8lOJPmH9a69h18YlPjKmtDue29T9KtUuCzeIQDM2xIV89BjOJAnj83IIY09Lys1vDS+7UB5DlVD7FCuKkM20BhknXU4sDDcADoEq7cWC2d8OMrXY3oD2VYcRNRZJfJIQLG0a+xfYEf7HwsX4M8e6uCYXpZoR1BFqomfko9drowSLCGaoOF/ACZdrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GGE969hBMWwIk5wFktqz0KKEbUcuP0wXTCmwudEQ2Ps=;
 b=LX7kqqiAsyb1xIpej7HtGVV3MXRDOt6dfeHzloC3etbC+wVT5Eo8BpYpPQEeOoN45d4hxwXlzVUcTkgumfyFyyc1gPUUV7RGNFZgKzI8piHRFocyXkUaVc70ETy1AS2FftKioGNgGrDinUkCC9fsSIGJfqbHfX6V2MxDGIeZ5IhfKXE1UyZz4531TOLp2wAPpzmASLe1zpz6zmvfm8KM4ZM44rEvsU79N98pD3FCQo4rFzJDZyVjvo6m1DXI+W7zNNG6b1zdCVrb0adMHzn8UvMxXQb2FNTKVi4TnuF/TsShoo9mfrlTCJi0oNhZNaGSdNHfF223f4UyMjbCUA8Rwg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:17e::23)
 by AMBP189MB3245.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec 2026
 05:15:40 +0000
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5]) by AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 05:15:40 +0000
From: Tung Nguyen <tung.quang.nguyen@est.tech>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	edumazet@kernel.org,
	pabeni@redhat.com,
	jmaloy@redhat.com,
	horms@kernel.org,
	tipc-discussion@lists.sourceforge.net,
	willemb@google.com,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Andrew Stellman <astellman@stellman-greene.com>
Subject: [PATCH net v3 1/2] tipc: reject implicit connection using service-range sent from connection-oriented socket
Date: Mon,  7 Dec 2026 12:14:05 +0700
Message-ID: <20261207051503.97059-2-tung.quang.nguyen@est.tech>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207051503.97059-1-tung.quang.nguyen@est.tech>
References: <20261207051503.97059-1-tung.quang.nguyen@est.tech>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0017.APCP153.PROD.OUTLOOK.COM (2603:1096::27) To
 AM7P189MB1137.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:17e::23)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM7P189MB1137:EE_|AMBP189MB3245:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0e9536e5-9259-4cc3-b94e-1fd05997c4e9
request-id: 45b3fe3c-3703-4055-9242-08df54212301
X-MS-Office365-Filtering-Correlation-Id: 45b3fe3c-3703-4055-9242-08df54212301
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|10070799003|23010399003|366016|11063799006|18002099003|22082099003|3023799007|10067099003|56012099006|261102123227099003|261022075727099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	IMY7QPcY7wxRzql0lM72UaloA1D8FbRM4VgjbB3UTC+Scieqmm/yCGNu2IeyxWnIwkpSTLnd5w9LrmkfIBmWvJ7BI3ldQIQW4AVQwdVrZm7VvAeDk81Qv63EJ729CFLpW1Z86LuJsDPYgjeRTbnshE1v3ufBvWspI6A+SA4NGaW4h02nhHQq1o9eIo98YGtkIo066g6UrmR9YlnhmtKMLQqtmDzowEBV9bvFZlsbsyRO+EoQOHxN8KRzNLeU0Jk0EwmJgfaQaHtSTV8Nx3rTSxW+JavArNoHDxVCpG0qZgljnZPhjuNtoxoEu4LmjDPEuRS9WoxH2DRinibo1pw3gSt5DEyP0KI8MqfEbPAACdoRpGVwOahoPh1/VhmVnLEILByqLNyyWRwJcvvqRCL0v9OQJqiq0nfNnpErVrmD5IB0qgd89vAegZKynCuhmJ0u22F4JqbQ0nnvEANv64gpI8ZMQ2NityO4fO/BOg2VI18MpgeTrkknQ16ibmt+8BlBUiVU8bXo7+sjQ3lrGbMZxVqBbMzvpqHqrtOdRspgN27cBZ/dXu1IkYEhzi4QEEZ05jVVJD37/7fvblICgTUHd3CgfQ6OicJpXFIZGt6YkfKwPMJkjNsE/4LbpgfkuiR0
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(10070799003)(23010399003)(366016)(11063799006)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?5t5mR1bXDvsKWaGge3xCLTvT0vCXOIZifU+Geke93w3+84FbhCDrPmSVieDC?=
 =?us-ascii?Q?CvDGUtPLgn8lQCitMVoDv9/J9BiRlEa68NxtSK5UduBtDi4vaJYGHnW8wZ6c?=
 =?us-ascii?Q?jcyQtsTfyB+G9HRCvRCCvGL8Bn0eNuVfsDqgVPXmjpIPv7t6oscgE5qUk2Kj?=
 =?us-ascii?Q?hMHqFf7CQcvyKOrb8XjZRA2HEx0/srsVYIq6pdz6EtyqA3pYc5rrH7QGxHDW?=
 =?us-ascii?Q?KWyputuQ+KoGf/sFHVJN2Djn2eUJ0ecDhTLSalnK/wrXkOjNkyHvsC6HsGWy?=
 =?us-ascii?Q?qjVyilO5PMZ/Ofy3wCxKQlRYcMX8abstfs5ay9q9OG4FpwrnyY5V88elwJ15?=
 =?us-ascii?Q?er3ft1sO5s6vksbdhdqkOEFSUJQBQUyjrotohyD/kryhXm5C7irwVX8bNaJV?=
 =?us-ascii?Q?Fmond4RV0ax92uAVNK/ww8HC2Gwl1yDs4I+bSWXf3BA5bTBzSPVsZSiMjfjS?=
 =?us-ascii?Q?3NoT8YRmT1wP18QtTZtQbtXO16G6bf2dX5hah4qcucHHEslg90FZUg5ePIes?=
 =?us-ascii?Q?KEgCw+5uvUyb7R6af5ionBvxy7xdjOiAAYL1erjUP7S92G+ll2If7ve9V5WG?=
 =?us-ascii?Q?ZvpjhMYX+ybE9CCpSd11rzA876Q0whLerRK2R7Eu3KQnZvOJxGsrWBVYLizG?=
 =?us-ascii?Q?kXxUr+TBf7cV+iuD6fh44X3XslL6ebJYTaCqsMR47CS9CNhI6LrFnUCViqsW?=
 =?us-ascii?Q?qRUYA0mJUUcSInf1vD/jorQF6WMzPQJExp5p/wjgcdZ2MAtF2FwyKo069sWt?=
 =?us-ascii?Q?DEEGzuOTEba8piQH6RqRLM+G13Cpruyim8quq6f5TIWdRWACEA6V4LnAaAQn?=
 =?us-ascii?Q?VD06aeBO718IPD+nJL4Ro82A3bHB4H1TddhbUbLzCbyRe8DfvMvxtJpTHy3A?=
 =?us-ascii?Q?4xZZorztbxjW8hqnL/g8PbDYzI17gO+pw0F/m/cYBHvZd3L3ySLbBhG717OE?=
 =?us-ascii?Q?I1aue4c/3uWidph288awXjhCHbsjBbUQ2UBvRSLJ56HwDf8UrdZlsl6Ksjg3?=
 =?us-ascii?Q?oSK0mUEeSt/rqZrQ6SYgRYjb65TtpQfU7aLEBTuAu15jbk91/F+fWUPToanQ?=
 =?us-ascii?Q?aDPVXiFJE3GdRg/seYEtSOYYmjpz9QdViNGec+edNI0PIAZAKKxbI5FtfMI6?=
 =?us-ascii?Q?a374EksJg5U1Utuz+W9jM+coV/3HMphnQ9LoGo9vUJVpBtWsZjHIT61cORoU?=
 =?us-ascii?Q?V7nG2LnLGA67kfGF61JUvL0tOJZsEsYg74PcBga10zpgm5qrXIAz/AipMKrq?=
 =?us-ascii?Q?iU5amOVL6pQv4LyJAOH1LlZdmFQAcCxR0CKgU7+loTbKYYbk9tK7bE4IFtud?=
 =?us-ascii?Q?izCVCh2IlMChNf1zdaWmOpoeIlYy3n4ePIziID4+1d8IBdWZokjlGJhLH3a9?=
 =?us-ascii?Q?oRPQgT3lryo1C/oM3dtnK4gCKu3nY6N5iRhdZ/Vqhadr4MtVTbBxcyz7HVMk?=
 =?us-ascii?Q?H0wi4sfBQ82AeqD3vTnDtWXzQZyOca1dqrrYaYBMwwXDt+iNSFMev0nImm5f?=
 =?us-ascii?Q?wnWRaPaoVwJagacPUKUYHG3ZGq0IRFvY2uZtc154ThLVEyXMm5lYu+604a5l?=
 =?us-ascii?Q?dI9JPL91bTRia4jNmu+4d7CTAdaUBjLubdoQrje6TUsFgjyl4dXsDlKsMqMN?=
 =?us-ascii?Q?O6cOLZlPOlYOmkMbd93MKyfNgFdZG1LGeIGpslzrJg+hIMKzcy5QMID1GqQE?=
 =?us-ascii?Q?Fu7rly5SI/+8XVX8H7Ywui3ECRYI2WgzyLlIYByv04WG/ZF70FJS1C+rWMyx?=
 =?us-ascii?Q?fukgH0KBG/7e8nouqgPSv8VR6RItLJpEEVYFPBpo5StDoy64viuxEfvZQtKI?=
X-MS-Exchange-AntiSpam-MessageData-1: vwFEX5HyBEyATHen1war92ZAjH8UwetvM0g=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 45b3fe3c-3703-4055-9242-08df54212301
X-MS-Exchange-CrossTenant-AuthSource: AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 05:15:40.8528
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xGNOottyLa3WItssi7MLu5GStEA/SpqEoPNZdtNKm5/6gv0pe59RJaw/p4bMUqz5Jcyf26GugjPS2y5OxNT1xsnh6coAozBDSWmNyvqDrrM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBP189MB3245

For connection-oriented messaging, the address types that can be used are
service addresses or socket addresses on the client side, and service addresses
or service ranges on the server side.

However, the current implementation allows a client to send an implicit
connection message using a service range. This violates the TIPC protocol
specification.

The issue can be reproduced as follows:
1. Run a connection-oriented server that binds to a service range.
2. Run a connection-oriented client that sends (via sendto()) an implicit
   connection message using a service range to the server.
3. Read from the server socket. The server still receives the connection
   message, which is unexpected behavior.

Fix this by returning -EINVAL when a client uses a service range to establish
a connection.

Fixes: b97bf3fd8f6a ("[TIPC] Initial merge")
Reported-by: Andrew Stellman <astellman@stellman-greene.com>
Closes: https://lore.kernel.org/netdev/20261129144901.90934-1-bugs@stellman-greene.com/
Signed-off-by: Tung Nguyen <tung.quang.nguyen@est.tech>
---
v3:
- Correct the patch title (SYN -> implicit connection).
- Correct step 2 in reproduction steps in changelog (remove "client that binds
  to service range").

Note: Fixes tag is correct and is not changed as sashiko's feedback.

v2: https://lore.kernel.org/netdev/20261204003240.63452-2-tung.quang.nguyen@est.tech/
v1: https://lore.kernel.org/netdev/20261202094607.219027-1-tung.quang.nguyen@est.tech/

 net/tipc/socket.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/tipc/socket.c b/net/tipc/socket.c
index c607563bb35a..4ed895b75bf3 100644
--- a/net/tipc/socket.c
+++ b/net/tipc/socket.c
@@ -1458,6 +1458,8 @@ static int __tipc_sendmsg(struct socket *sock, struct msghdr *m, size_t dlen)
 			return -EISCONN;
 		if (tsk->published)
 			return -EOPNOTSUPP;
+		if (atype == TIPC_SERVICE_RANGE)
+			return -EINVAL;
 		if (atype == TIPC_SERVICE_ADDR)
 			tsk->conn_addrtype = atype;
 		msg_set_syn(hdr, 1);
-- 
2.53.0

