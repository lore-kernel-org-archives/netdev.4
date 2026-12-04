Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796348665;
	b=pi5rIlD84HfkD1iM8OV77pO0AgbeGK5VJcfqtqKYT45JymDo3mOiuMORkUh58ketpRID
	 ZsMejVgOdPdpE8l0xbxE5WoJxPJN089OW6cMvM43EWU3qH24Wk1roE1F/qopCTQU9vtPH
	 reTXMT+lFrW2BWJnVpeyzIDFzHOGX/eqrE8Re7+gDvc/z2nMX6DXx81FpzI8CJVqzfGiI
	 v7i+uD4DdFJCJi5BRj9Flf5dpfVQFrYatEFFu5BzqwNz1IkB8dhJYj3d5RspFhXM5KARz
	 NZOTTnOxg74sUmnW8R4QTIbb2eDQRkwFipju+xJKNCPbVYvu9a3CXHtMcfo1SbMFYig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796348665;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:X-Priority:
	 X-Mailer:In-Reply-To:References:X-NTES-SC:Content-Transfer-Encoding:
	 Content-Type:MIME-Version:Message-ID:X-Coremail-Locale:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=uiwpBQxz19Ts7Bu3X+x0dTM2OOg4FU5ZQSrEKBMxec4=;
	b=BImkrH/0o7+vtYCXaI0P2Iy3gCNCXmqpePNi7E1XvEaUXy3Zsky+mD1Nwj2MHetYcy27
	 r9A/d0HubG8N9VcuG0qYygJ1iv2FlSOezbP8nLYLEe7le3JfFwTMtnFuv5xLEW107aISB
	 pPODanw315oDmXvufzjhs+cKwzezBauy/Hw242dcZGEinQmC6JI2M0xmMzoUSjWoX4+2j
	 EUf0tuHYCsQtSFzXoJvUzdAC0htzXzi8iTALwrkDEkyCUSDvlJWMFRTmWkNUAg94UUGSn
	 sGopUh7u4kFUxoykZOpar3wQvlYStyUugPGPWo2Ny7z7//RFZYBvPI+XuV8GODQm0nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=A+WSxyPw;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E07606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 01:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37E07606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=A+WSxyPw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=uiwpBQxz19Ts7Bu3X+x0dTM2OOg4FU5ZQSrEKBMxec4=; b=A
	+WSxyPw2Y4t6ALskjnpT6F0G+hFxdP03XnvFG/QyHBU8+GdMQ4hrBPuO7+zY1LTA
	Bd2fRQoDqDLFUk2Vb0uT8IYPNUmwYnhanY5wdYvCFZ8VnXqhYdW1g1p2lWz78g4U
	7RbpmFkDD3Aev5QS6WIlFrJFkCjwBVj53G3phxetF8=
Date: Fri, 4 Dec 2026 09:43:41 +0800 (CST)
From: "Haoxiang Li" <haoxiang_li2024@163.com>
To: netdev-bot+sinfo@kernel.org
Cc: jmaloy@redhat.com, tung.quang.nguyen@est.tech, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	horms@kernel.org, tuong.t.lien@dektech.com.au,
	netdev@vger.kernel.org, tipc-discussion@lists.sourceforge.net
Subject: Re: [PATCH net] tipc: Fix skb leak on multicast synchronization
 failure
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <179631732293.3305.14318869357321366702@kernel.org>
References: <20261203165440.1053583-1-haoxiang_li2024@163.com>
 <179631732293.3305.14318869357321366702@kernel.org>
X-NTES-SC: AL_Qu2SBP+ft04p5yWfYekfmUwSj+s8WsO0vf4i245fO5B+jCfp8zsiV2NFGEr73dqwESSpojG4dChuzMtLTYJlcJI0of1wD+mWmkHBgMqgaevowA==
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=GBK
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <32de2f3d.14a0.1a23eb8b30f.Coremail.haoxiang_li2024@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:bigvCgDXf0HNGhJr2KJ7AA--.5157W
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7g0Zh2sSGs3XQgAA3G
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

CkhpLAoKQXQgMjAyNi0xMi0wNCAwMTowMjowMiwgbmV0ZGV2LWJvdCtzaW5mb0BrZXJuZWwub3Jn
IHdyb3RlOgo+Cj4gLSBIb3cgdGhlIGlzc3VlIHdhcyBkaXNjb3ZlcmVkLCBlLmcuIGhpdCBpbiBw
cm9kdWN0aW9uLCBoaXQgZHVyaW5nCj4gICBkZXZlbG9wbWVudCwgc3l6Ym90IHJlcG9ydCwgbWFu
dWFsIGNvZGUgaW5zcGVjdGlvbiwgTExNIG9yIHN0YXRpYwo+ICAgYW5hbHlzaXMgdG9vbCBzY2Fu
Lgo+CgpJIGZvdW5kIGl0IGJ5IGEgc3RhdGljIGFuYWx5c2lzIHRvb2wgSSB3cm90ZS4KCj4gLSBX
aGV0aGVyIHRoZSBpc3N1ZSB3YXMgYWN0dWFsbHkgdHJpZ2dlcmVkLCBvciBpcyBvbmx5IHRoZW9y
ZXRpY2FsCj4gICAoZS5nLiBmb3VuZCBieSBMTE0gYW5kIG5vdCBwcm92ZW4gYXQgcnVudGltZSku
IElmIGl0IHdhcyB0cmlnZ2VyZWQKPiAgIHBsZWFzZSBpbmNsdWRlIHRoZSBzeW1wdG9tcywgbGlr
ZSB0aGUgc3RhY2sgdHJhY2Ugb3Iga2VybmVsIG1lc3NhZ2VzLgo+CgpJIGRpZG4ndCBoaXQgdGhp
cyBkdXJpbmcgcmVhbCBydW50aW1lLgoKQmVzdCBSZWdhcmRzLApIYW94aWFuZyBMaQo=
