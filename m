Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625306;
	b=4JZPo5iXNiawYgn7TEXnMeLyUVfVelYst+Od6LTGWE1Qu5R3fMzkEP0g2xTKpLYZpaOX
	 Iqdi9/ir8a1/j3cevtKIkbuzihij8sP30lQLpCDtDJsu88BlHCCrWqLjSWrFEFdAypCRK
	 dM7TDTwL4cA5CnEYY10+e0dx7jz77XqCLz9mq4W89K81WT3CB0gzhbRP790EkwqMTr8S4
	 E7eKsobsWKqnnGmFpE8fZMjuPE+W8VLdmIfPKQkiDd6vI7/YzjkQtR4PWfP8gSD+bZoBZ
	 60dz4VC8zYss35KpgB/QgipXMoCM3D1L1kvOWcTizep2nvJEzy6SMHWcJmJIVYgFQoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625306;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:X-Priority:
	 X-Mailer:In-Reply-To:References:X-NTES-SC:Content-Transfer-Encoding:
	 Content-Type:MIME-Version:Message-ID:X-Coremail-Locale:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=avlL24DVadvP2Ki6ywFAXt6vQjb9zuGvif5VcUkMFbQ=;
	b=Cn+WfOrx4awnYFIlQBcurIyr46T3QqvKM5QkckL7AQNgWzz+WJjvQ15/9t9wg2VXyUwf
	 Rjwvyj5TLdJFkl1lAKZt8pfGOVRBB1bryYVBth8KYZSt3pZ69iwZxvw/6o6nwFPJc5vnL
	 NmjcJpsRjD/Wt5SxIaEZPYpN5Ct71kTH4STxUYMn1xScRfjqm6ECuLebcwPg6GGfWVuZJ
	 OgKgmUqOkEhbSizjnrZ2UCTpC3pRgPVkwjoGgJlBOct/WyHpdqheaQRmEiu5ygxMq/3gk
	 iHZ0TW8WzUpsdjfuvC2/ZJJvtuD7oWSTKfMYxLhUXfNHyLjDDOTZ3vghEN22Jv2PLiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mdIkeEG7;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0557D606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 06:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0557D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mdIkeEG7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=avlL24DVadvP2Ki6ywFAXt6vQjb9zuGvif5VcUkMFbQ=; b=m
	dIkeEG7+tx9Jb8ttG+9MOEpW5bw1ohSb0+TIY7JZGl1sZrFWAvf6mQuGy590YdN2
	u9JfQ7XFw6/ZLiNZXM8uI3eA6Mm94Y3LjMNkqUuEdRCHCRzho1h4iLWTku/2y8AE
	74w85vN1XqxZPOVNdKstESssV/fdfDvgn3aJKQT6Xs=
Date: Mon, 7 Dec 2026 14:34:05 +0800 (CST)
From: "Haoxiang Li" <haoxiang_li2024@163.com>
To: netdev-bot+sinfo@kernel.org
Cc: rmody@marvell.com, GR-Linux-NIC-Dev@marvell.com, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, michael.chan@broadcom.com, netdev@vger.kernel.org
Subject: Re: [PATCH] bnx2: Free temporary statistics on netdevice
 registration failure
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <179587041738.3294.8122183572445716967@kernel.org>
References: <20261128124827.1272924-1-haoxiang_li2024@163.com>
 <179587041738.3294.8122183572445716967@kernel.org>
X-NTES-SC: AL_Qu2SBPqZukov4yWbZukdnEsbhOc4XcS5uvkv24VSc+EGkQTHyzoMUmVuG0Pc7NChAhCAqAOTbhhr+OtiQZN2aQRfj5YZTaOgQ6jgDj4Y3Q==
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
Message-ID: <738b4ab2.5240.1a24f35a564.Coremail.haoxiang_li2024@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:jigvCgC38yddUxZrSmV9AA--.1661W
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7h1MumsWU13KbwAA3T
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

CkhpLAoKQXQgMjAyNi0xMS0yOCAyMDo1MzozNywgbmV0ZGV2LWJvdCtzaW5mb0BrZXJuZWwub3Jn
IHdyb3RlOgoKPiAtIEhvdyB0aGUgaXNzdWUgd2FzIGRpc2NvdmVyZWQsIGUuZy4gaGl0IGluIHBy
b2R1Y3Rpb24sIGhpdCBkdXJpbmcKPiAgIGRldmVsb3BtZW50LCBzeXpib3QgcmVwb3J0LCBtYW51
YWwgY29kZSBpbnNwZWN0aW9uLCBMTE0gb3Igc3RhdGljCj4gICBhbmFseXNpcyB0b29sIHNjYW4u
Cj4KCkkgZm91bmQgaXQgYnkgYSBzdGF0aWMgYW5hbHl6ZXIgSSB3cm90ZS4KCj4gLSBXaGV0aGVy
IHRoZSBpc3N1ZSB3YXMgYWN0dWFsbHkgdHJpZ2dlcmVkLCBvciBpcyBvbmx5IHRoZW9yZXRpY2Fs
Cj4gICAoZS5nLiBmb3VuZCBieSBMTE0gYW5kIG5vdCBwcm92ZW4gYXQgcnVudGltZSkuIElmIGl0
IHdhcyB0cmlnZ2VyZWQKPiAgIHBsZWFzZSBpbmNsdWRlIHRoZSBzeW1wdG9tcywgbGlrZSB0aGUg
c3RhY2sgdHJhY2Ugb3Iga2VybmVsIG1lc3NhZ2VzLgo+CgpJIGRpZG4ndCBoaXQgdGhpcyBvbiBy
ZWFsIHJ1bnRpbWUu
