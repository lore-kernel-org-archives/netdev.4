Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804458;
	b=ZLz2+IuoCUaS3HuIU2dG6UPeMwcuE05v5ozJ2+PGC2pLZsdcRNm1AeDQtxcTShjMi5qa
	 oeHss4oqooeq4sKq/uyIdGGSR6FAsVfew7+IjHcatOs1gYr7iPcpPO3A07YJ/bP44iRO3
	 wc5PIXm2GaDA4t0LfKa3vlKotyxaJ5bLzB5eVz5sd+bZkb5fcwpdRagsBNHrpERichBcU
	 Vq5XTV2Rile9S6dq+hu+GFAIo1jJ12tXQFt2C2lEkl47u7jTGrZnfgNVSbvRAHZ0if2BW
	 8n0rZpFbmUFI3Btcb/JvSWV3AU/tUsfzNWeKPQIqRaHSQtMOmdHFBvuu7H2QerK4Bcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804458;
	h=DMARC-Filter:DKIM-Signature:Received:X-Originating-IP:Date:
	 X-CM-HeaderCharset:From:To:Subject:X-Priority:X-Mailer:
	 Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
	 X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:X-Coremail-Antispam;
	bh=p62SeddFIfbWbcq4fiHcZtidlrJdc9ubg8AijhHpg+M=;
	b=Jv8y+GRVB4Qy1ZZ609OfFVFRWR1/sUgw/FQkPR+iAIS2Ob/NaQNNLZ+vaP4JgbhbnBMD
	 zh2SnzSVHWbf/ddQwY15k1kB82qLyGBVef8dGECT+DydsrgaVu67AFTfVh2DjdXBYISde
	 9ygLH5DlJYPNr4dukZ+D0S5Xdhk87Xdbib0cKJojwEgO5Wn+/ee7NylK11hzYJdLrt7+y
	 6wjh8sGVOM2M9UJyCMxJ6OTBg889dI2kSaQojvngMQqRnhSSbF4l/2ke3RuzEpSbsxbQS
	 e3JUwWi77zVAxHRtrUAy9Ivjz43D+TCdaqra+vZlJY6VZE3U+s1l5Rr4EL2ETc91P9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mail.tsinghua.edu.cn;
	dkim=fail reason="signature verification failed" header.d=mail.tsinghua.edu.cn header.i=@mail.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=YtY4wy44;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF7AB606A336
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 08:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF7AB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=mail.tsinghua.edu.cn header.i=@mail.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=YtY4wy44
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.tsinghua.edu.cn; s=dkim; h=Received:Date:From:To:Subject:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID;
	bh=L+GCaGJi3AJis2BwTqUOIWLSGK84EaP/BS2OVYQg3eY=; b=YtY4wy44ypSKG
	u2aBTKqyzCB2rcR9DUD1+yUgWSPNkK9PMJDjMsGL+h7xk8mx4Zhb2OF40xN1E/NI
	3ykpl7mptLli+Psz0JScAzT7TlliKgySxsfsOzbag80vn+94yZCpgW0006nsGO4+
	5Cc4JXuUrK0kk70hOF9hoTxV8VGEtQ=
Received: from ziqiangwang$mail.tsinghua.edu.cn ( [103.233.162.254] ) by
 ajax-webmail-web4 (Coremail) ; Wed, 9 Dec 2026 16:20:51 +0800 (GMT+08:00)
Date: Wed, 9 Dec 2026 16:20:51 +0800 (GMT+08:00)
X-CM-HeaderCharset: UTF-8
From: =?UTF-8?B?546L6Ieq5by6?= <ziqiangwang@mail.tsinghua.edu.cn>
To: netdev@vger.kernel.org
Subject: [RFC] Optional TCP control-header NOP padding against encrypted
 Wi-Fi frame-size side channels
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2024.2-cmXT5 build
 20261010(691d8f62) Copyright (c) 2002-2026 www.mailtech.cn
 mispb-4df55a87-4b50-4a66-85a0-70f79cb6c8b5-tsinghua.edu.cn
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <120e2c57.45cc0.1a259e41e00.Coremail.ziqiangwang@mail.tsinghua.edu.cn>
X-Coremail-Locale: en_US
X-CM-TRANSID:ywQGZQBHBwVjDxlrVg2aAg--.64577W
X-CM-SenderInfo: 52ltxtpqjzt03j6w2x5qjk3toohg3hdfq/1tbiAgAQA2sYhdHMhQA
	Cs9
X-Coremail-Antispam: 1Ur529EdanIXcx71UUUUU7IcSsGvfJ3iIAIbVAYjsxI4VWxJw
	CS07vEb4IE77IF4wCS07vE1I0E4x80FVAKz4kxMIAIbVAFxVCaYxvI4VCIwcAKzIAtYxBI
	daVFxhVjvjDU=

RGVhciBMaW51eCBOZXR3b3JraW5nIE1haW50YWluZXJzLAoKCldlIGFyZSB3cml0aW5nIHRvIHNo
YXJlIG91ciBmaW5kaW5ncyBvbiBhbiBvZmYtcGF0aCBUQ1AgaW5qZWN0aW9uIHNpZGUgY2hhbm5l
bCBvdmVyIGVuY3J5cHRlZCBXaS1GaSBuZXR3b3JrcyAocHVibGlzaGVkIGF0IE5EU1MgMjAyNSwg
Ik9mZi1QYXRoIFRDUCBIaWphY2tpbmcgaW4gV2ktRmkgTmV0d29ya3M6IEEgUGFja2V0LVNpemUg
U2lkZSBDaGFubmVsIEF0dGFjayIpIGFuZCB0byBpbnF1aXJlIGFib3V0IHRoZSBmZWFzaWJpbGl0
eSBvZiBhbiBvcHRpb25hbCBUQ1AtbGF5ZXIgaGFyZGVuaW5nIG1pdGlnYXRpb24gaW4gdGhlIExp
bnV4IGtlcm5lbC4KCgoxLiBQcm9ibGVtIFN1bW1hcnkKRXZlbiB1bmRlciBXUEEyL1dQQTMgbGlu
ay1sYXllciBlbmNyeXB0aW9uLCA4MDIuMTEgZGF0YSBmcmFtZSBzaXplcyByZW1haW4gb2JzZXJ2
YWJsZSBhbmQgY29ycmVsYXRlIGRldGVybWluaXN0aWNhbGx5IHdpdGggdXBwZXItbGF5ZXIgcGFj
a2V0IHNpemVzLiBCZWNhdXNlIExpbnV4IFRDUCBlbWl0cyBkaXN0aW5jdCBoZWFkZXIgc2l6ZXMg
Zm9yIElQdjQgUlNUICg1NCBCKSwgcHVyZSBBQ0sgd2l0aCBUaW1lc3RhbXBzICg2NiBCKSwgYW5k
IEQtU0FDSyBBQ0sgd2l0aCBUaW1lc3RhbXBzIGFuZCBTQUNLICg3OCBCKSwgYW4gdW5wcml2aWxl
Z2VkIG9mZi1wYXRoIGF0dGFja2VyIHNoYXJpbmcgdGhlIHNhbWUgV0xBTiBjYW4gZGlzdGluZ3Vp
c2ggdGhlc2UgcmVzcG9uc2VzIGJ5IGVuY3J5cHRlZCBmcmFtZSBsZW5ndGggdG8gaW5mZXIgYWN0
aXZlIFRDUCA0LXR1cGxlcywgc2VxdWVuY2UgbnVtYmVycywgYW5kIGFja25vd2xlZGdtZW50IG51
bWJlcnMuCgoKMi4gUHJvdG90eXBlIEV2YWx1YXRpb24KVG8gZWxpbWluYXRlIHNpemUgZGlzdGlu
Z3Vpc2hhYmlsaXR5IGFtb25nIHB1cmUgVENQIGNvbnRyb2wgc2VnbWVudHMgd2hpbGUgcHJlc2Vy
dmluZyBmdWxsIHdpcmUtbGV2ZWwgY29tcGF0aWJpbGl0eSwgd2UgcHJvdG90eXBlZCBhIExpbnV4
IE5ldGZpbHRlciAoTkZfSU5FVF9MT0NBTF9PVVQpIG1vZHVsZSB0aGF0IHBhZHMgcHVyZSBJUHY0
IFJTVCAoKzI0IEIpIGFuZCBwdXJlIEFDSyAoKzEyIEIpIGhlYWRlcnMgd2l0aCBzdGFuZGFyZCBU
Q1BPUFRfTk9QIG9wdGlvbnMgdG8gYSB1bmlmb3JtIDQ0LWJ5dGUgVENQIGhlYWRlciAoNzgtYnl0
ZSBFdGhlcm5ldCBmcmFtZSwgbGVhdmluZyBkYXRhLWNhcnJ5aW5nIHNlZ21lbnRzIHVuY2hhbmdl
ZCkuCgoKQWNyb3NzIDEyIHBhaXJlZCBydW5zIHBlciB3b3JrbG9hZCB1bmRlciBUQ1AgQ1VCSUMg
KDEwMCBNYnBzLCA2MCBtcyBiYXNlIFJUVDsgbWVkaWFuIGFmdGVyIG9uZS1wYXNzIFR1a2V5IDEu
NXggSVFSIGZpbHRlcmluZyksIHRoZSBtZWFzdXJlZCBvdmVyaGVhZHMgYXJlIG1vZGVzdDoKwqAg
LSBCdWxrIGRvd25sb2FkICgzMCBzKTogMC4wNyUgYmFuZHdpZHRoIG92ZXJoZWFkLCAwLjU4JSBs
YXRlbmN5IGNoYW5nZQrCoCAtIFdlYiBicm93c2luZyAoMSwwMDAgcmVxcyk6IDAuNDElIGJhbmR3
aWR0aCBvdmVyaGVhZCwgMC4yNiUgbGF0ZW5jeSBjaGFuZ2UKwqAgLSBJbnRlcmFjdGl2ZSAoMTI4
LzI1NiBCKTogMy43MSUgYmFuZHdpZHRoIG92ZXJoZWFkLCAwLjAxJSBsYXRlbmN5IGNoYW5nZQoK
CjMuIFF1ZXN0aW9uIGZvciB0aGUgQ29tbXVuaXR5CldvdWxkIHRoZSBuZXR3b3JraW5nIG1haW50
YWluZXJzIGNvbnNpZGVyIGFuIG9wdGlvbmFsLCBkaXNhYmxlZC1ieS1kZWZhdWx0IGhhcmRlbmlu
ZyBzeXNjdGwgKGUuZy4sIG5ldC5pcHY0LnRjcF9wYWRfY29udHJvbF9oZWFkZXJzKSBpbXBsZW1l
bnRlZCBkaXJlY3RseSBpbiB0aGUgVENQIG91dHB1dCBwYXRoIHdvcnRoIGV4cGxvcmluZywgb3Ig
YXJlIHRoZXJlIHByYWN0aWNhbCBzdGFjaywgaGFyZHdhcmUtb2ZmbG9hZCwgb3IgbWlkZGxlYm94
IGNvbnNpZGVyYXRpb25zIHRoYXQgYXJndWUgYWdhaW5zdCB1bmlmb3JtIGNvbnRyb2wtaGVhZGVy
IHBhZGRpbmc/CgoKT3VyIHByb29mLW9mLWNvbmNlcHQgYW5kIHRlY2huaWNhbCBkZXRhaWxzIGFy
ZSBhdmFpbGFibGUgYXQ6Cmh0dHBzOi8vZ2l0aHViLmNvbS9JbnRlcm5ldC1BcmNoaXRlY3R1cmUt
YW5kLVNlY3VyaXR5L1BhY2tldC1TaXplLVNpZGUtQ2hhbm5lbC1BdHRhY2sKCgpUaGFuayB5b3Ug
Zm9yIHlvdXIgdGltZSBhbmQgY29uc2lkZXJhdGlvbi4KCgpCZXN0IHJlZ2FyZHMsClppcWlhbmcg
V2FuZwpQb3N0ZG9jdG9yYWwgUmVzZWFyY2hlciwgRGVwYXJ0bWVudCBvZiBDb21wdXRlciBTY2ll
bmNlIGFuZCBUZWNobm9sb2d5ClRzaW5naHVhIFVuaXZlcnNpdHkKemlxaWFuZ3dhbmdAbWFpbC50
c2luZ2h1YS5lZHUuY24K
