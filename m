Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.191
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941449;
	b=LF7EoWThQPMO9TxfThSBdZIdbGPrQqbsb4ZrCyN5R2MusEQrxD38I7xMFnt1vENIvTPu
	 wSTnvFD9Zk7NootQGmznWnu0saEAAooXyH1T8twxgGkg0BQVr3beQV0nIFnsF3i4wHFOW
	 0ad2GYOrRyYzpC3ju/OQDQ7aA9ZatJOuecUNksWDvJuHOeW8iwmKIFpNlhU8ZCJWJVYpU
	 8tX7JXz7rQM9LJlRz6MW4aAz+VDNBEySGih2sQzFGJ+eqhtbDpnpzWNVNCxaHqrYlY3Mf
	 e8fLDrO+GANidPZoU5KuuQvwbQ6MNKTHaenQvgKrQP4l4+68eacv9FitNeA+R8r/xTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941449;
	h=DMARC-Filter:DKIM-Signature:X-QQ-XMRINFO:X-QQ-XMAILINFO:From:To:Cc:
	 Subject:Mime-Version:Content-Type:Content-Transfer-Encoding:Date:
	 X-Priority:Message-ID:X-QQ-MIME:X-Mailer:X-QQ-Mailer:References:
	 In-Reply-To:X-QQ-mid;
	bh=73agraYOdQYShE4+NsO0zFlv2itn6CYNc4CH2IK7Ie4=;
	b=evr0rHOKnEGIjmbxWCAStcha/DQN59ryFnJEut/qvImdjPJbnTkhZoNuhet8h/V+L3d5
	 I0DtJBHOoubS4gV/zzPIJBuAz5n/8yFaa6YWDWhWkoi9UolEhsUFTLmUTy9E/kZO2UM5w
	 EdmU8gvf1JtH5sbMdyJGdb26Or67B0mvDmrtrhQHmTY9mUpqBz/XTTK3yZ16VoJLeVUrA
	 1zA+KDZELQ2NARXTKS9KDf9n8dSab6dbbq0K4WCgQ4texsX9/8j4OMvvH3tp6VZ5RCK0B
	 TF2CCCX4dJ/KTVgVVBquVMGPkq0H8shq/SFfp4ZMoo8FHzEmnjKsXgCebrfwJLAwJlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=EREKPfp4;
	arc=none smtp.remote-ip=203.205.221.191
Received: from out203-205-221-191.mail.qq.com (out203-205-221-191.mail.qq.com [203.205.221.191])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E252606A333
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 12:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E252606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=EREKPfp4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797941445;
	bh=73agraYOdQYShE4+NsO0zFlv2itn6CYNc4CH2IK7Ie4=;
	h=From:To:Cc:Subject:Date:References:In-Reply-To;
	b=EREKPfp4jtVSLJdJW2A3mpAOJV/1PKflJ5aJXH4HlWdRz6/yyHoy2S+61fWngQSVZ
	 9KFvKBTetp9VkD1L9ogXh3u0qKIz0rNs58DM9qdZMbRgbZHc3eLw4jkG4V94i2tUCI
	 OogfMUM1IbI2YGo5tII30agPDc33f6gxj/meRpWM=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-XMAILINFO: M/7aYRxQgGxsX73DKSq58MjnjuiajFZqeDujwkAsa74vTz2S2XVbzvanq3UBLR
	 Hl9wE0RXM6MTYCyVSWCVQ3ZznQmQnwghpZetA2ZQWsbzqEMxYoJ8a1hx5SN/Q79QSbLplVlJX4ERS
	 Jsviz19nQfEvfdUQBLh9VuM4Ph3R6JIz14+Y4bmw1I3fgOlriOmeG4NQXV8BGiKcbvmHpo2BZIVqj
	 ALTW+pvF0gjo03rFhkUwPXz5hiVBOpv5Px8Y8SGCBhBND6mJN1JSEFLvogRy+uhqKZ6zAJpsAkS6u
	 06lVlWfy1Xe0Y3mWhO58qwKhVTSbJGNsLjJ4MGrBOHLcKaatpW0UUV/Nq5bE6XLiiCumLhBQlPiPg
	 fAQZA9H0++5Qb9Ox4A06e6mGbXYNuUQVLLXDWku+iedLF6gA8BDFJyqb7ExZqWSL801knfP9E1nMP
	 13XT/TBpe658gaG+bUJJDV2uVJXCXpoHwgGpczNlripsidVt117pbId4pn3Twz8llTZbYwes1uEDX
	 l3xVmwugekn0EYNL5xVX2YOKfBhJNBS+ukcBzCiBcIXgXE5EiPyNj5LvniGkr5cgXYioeGGhnze/0
	 Z1s35kodQQV28x+/aAH3rPuPGS58sBOMROa0uiTtgzE8oml5OPBrQm88pCDgiQSWqoccF1V0qNog0
	 n89pnHEIcb782H5X/ZA28o4vULkg53MStc2x/yd/himkSR/GLtow5VBBC9NaxFPJp5DWsS9bG4+TB
	 tOL2ze3p0YeNb1Pjp+aP0Tdvv6Uv1bMvYNbbPza2QgFFyES8O/WkeHlarlzN41b/4r8fCnbfTnh16
	 ldTWf78C3za2MkhJO70Gnb3zEEXzxT5e7FYq1fs2sH+qneJi+akBOs4eSlz+uu7ntdl1lV2UVc15J
	 ChLeNrByosy2h3P/NJF6Lkw/vANSA8dKUx4IdUNeoXgj+Sc+HoSeEiyso8fCh0riPWQ7dm8nSeNTM
	 6hspSkIKT2uIpSB641s2x1yiU//0sUV/Gp68G4YZv9b8zzgbkz4cV77e8rp30hJh9nqdO/UETxlx9
	 P/MVuiX5/Yr3QRy5m/FQ7i8zXRpMFSl2g3qQKh7uXH+n1dNHpJiZ43SP4M5KrF16iMMFe
From: "=?utf-8?B?ZXZhbmdhby5kZXY=?=" <evangao.dev@foxmail.com>
To: "=?utf-8?B?RGFuaWVsIFphaGth?=" <daniel.zahka@gmail.com>, "=?utf-8?B?V2lsbGVtIGRlIEJydWlqbg==?=" <willemdebruijn.kernel@gmail.com>, "=?utf-8?B?SmFrdWIgS2ljaW5za2k=?=" <kuba@kernel.org>, "=?utf-8?B?bmV0ZGV2?=" <netdev@vger.kernel.org>
Cc: "=?utf-8?B?QmhhcmdhdmEgTWFycmVkZHk=?=" <bhargava.marreddy@broadcom.com>, "=?utf-8?B?S2lyYW4gS2VsbGE=?=" <kiran.kella@broadcom.com>, "=?utf-8?B?QWtoaWxlc2ggU2FtaW5lbmk=?=" <akhilesh.samineni@broadcom.com>, "=?utf-8?B?RXJpYyBEdW1hemV0?=" <edumazet@kernel.org>, "=?utf-8?B?UGFvbG8gQWJlbmk=?=" <pabeni@redhat.com>, "=?utf-8?B?RGF2aWQgUy4gTWlsbGVy?=" <davem@davemloft.net>, "=?utf-8?B?V2VpIFdhbmc=?=" <weiwan@google.com>, "=?utf-8?B?U2ltb24gSG9ybWFu?=" <horms@kernel.org>
Subject: Re: [PATCH net] psp: restore psd->generation when key_rotate() fails
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64
Date: Tue, 22 Dec 2026 20:10:42 +0800
X-Priority: 3
Message-ID: <tencent_DF46F7405DC07220B277EE6E77DB34948B07@qq.com>
X-QQ-MIME: TCMime 1.0 by Tencent
X-Mailer: QQMail 2.x
X-QQ-Mailer: QQMail 2.x
References: <20261222-b4-wave1a-psp-v1-1-d4cc416fc89b@foxmail.com>
 <DNR8RS40N8UM.2I3NBC5VRHPGS@gmail.com>
	<DNR8X76CIGUZ.2WSDS1O0HTSZS@gmail.com>
In-Reply-To: <DNR8X76CIGUZ.2WSDS1O0HTSZS@gmail.com>
X-QQ-mid: xmsezc57-0t1797941442t16iwim0k

PiBTb3JyeSwgSSBmb3Jnb3QgdG8gdHlwZTogdGhpcyBjb3VsZCBwcm9iYWJseSBqdXN0IGdv
IHRvIG5ldC1uZXh0IGdpdmVuCj4gdGhhdCBpdCBpc24ndCBhY3R1YWxseSByZWFjaGFibGUg
d2l0aCBhbnkgaW4tdHJlZSBkcml2ZXIuCgpUaGFua3MgZm9yIHRoZSByZXZpZXchIEknbGwg
cmVwb3N0IGl0IGZvciBuZXQtbmV4dCBhZnRlciAyNCBob3Vycy4=

