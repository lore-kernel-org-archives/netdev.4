Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023687;
	b=UesqtD04QI9/RpzhFk7zNCB50W/Yvqc0djVan+IHlvKCwFLrfzmjujDrxyXr3yy2+CPW
	 xtuIc5dIsEIi6ZVB+mPsgBDj7AtQGwOvW3Pk93vKGrlqNcfd9O6hSB01okVeR7c+dryTf
	 AnFOQCIC75IluiLE/9NtLv3/uLI1hn9Ovwmq6dQv0r+wxM0zBACrnnZzgtKuUAP/ZlNAT
	 e2th2AA+80psxQTU0uD6risO0Qi7cLzINq9ZiYw+4GUbB1bJ+7ilNIrxBURa5aZ+NRHn0
	 D1MgO40qVgcCUsyDo7ZbDNXAxsewKKXayv0ljztEWJUba8GEVXZ8Ym1PLoKzBJVcwyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023687;
	h=DMARC-Filter:DKIM-Signature:From:Message-Id:References:
	 X-Original-From:Content-Type:User-Agent:Subject:
	 Content-Transfer-Encoding:X-Lms-Return-Path:Date:In-Reply-To:To:Cc:
	 Mime-Version;
	bh=/PC5vcjDQsYy7xLC31suIE9qg6S62UFHpy3qDfCBios=;
	b=XywzI5grskMZw6z2O8gZS2Lr3p2kOOqf9TOtSlu2zXg8RJ2JZbXyr1aGfvrXiEonlfIm
	 t/8gtGRicjdaULEhUiy5ujIzAQt/1cjFyHYla3O0L+feCTihPxTD5sXx+/pSLP/AuzjSY
	 PtABCrm3eFFQaoufq1KNKgFdnseXisZZZ9tr4zEFWRE5eyanYzk14Q47k5sgX/QzkurC+
	 2nLG4A2BC3LBay3C9NTvBqOgULUt4o5JDE9tqIgYY39orvqMVG0RMuu8IW2bHutdbaaIq
	 WySMfeezB20UBiDGarVK76DnpHQzRRs3x2YAgCOFVz78004WCJwcu0E1eUD9+DMRX8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=grO6nGMk;
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED09606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 07:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ED09606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=grO6nGMk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796023680; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=/PC5vcjDQsYy7xLC31suIE9qg6S62UFHpy3qDfCBios=;
 b=grO6nGMkfz2vezjN/Pjgv1qgNRXvrWHRb9hF95Iuq+FHg87J1jPG0ivUPZIJ+ohLnU0R7X
 waggfe2Dpsqa5XTF/nxYEfV859000CQvfNY1BO8Exvb8o3ILZayrI2YaERaJywOe/ftLlR
 9McxQyjjCDIHFGbmddF70608YTsyTpUf9daFuyGEnTh7GyNrysdW6BaHbHgODWw/JVMscy
 eQ48R5J6PuPHdWjmT5ySV9utyGYDAJdvpLqXtROcSKBK4Fou4d8KgajB4v0Tgd6bmDiNV0
 6UgcDPAT0U3RWjuXQ8F0EDpoQFeeb7tFPM4u6eqqtjypB/HjD9/IwlYWgoZw8A==
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Message-Id: <a014bd36-73ce-4f03-a87e-28cff4c7a893@bytedance.com>
References: <20261129020508.70428-1-zhaogongyi@bytedance.com> <179591810699.3294.15462851973224225151@kernel.org>
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] tun: reject oversized skb head allocations
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b0d257e+c65950+vger.kernel.org+zhaogongyi@bytedance.com>
Date: Mon, 30 Nov 2026 15:27:39 +0800
In-Reply-To: <179591810699.3294.15462851973224225151@kernel.org>
To: <netdev-bot+sinfo@kernel.org>
Cc: <netdev@vger.kernel.org>, 
	"Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, 
	"Jason Wang" <jasowangio@gmail.com>, 
	"Andrew Lunn" <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, 
	"Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, 
	"Paolo Abeni" <pabeni@redhat.com>, 
	"Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>, 
	"Narcisa Vasile" <narcisav.kernel@gmail.com>, <stable@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0

Hi,

On 11/29/26 10:08 AM, netdev-bot+sinfo@kernel.org wrote:
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>   - How the issue was discovered, e.g. hit in production, hit during
>     development, syzbot report, manual code inspection, LLM or static
>     analysis tool scan.

The issue was found during syzkaller fuzzing and confirmed by source
inspection. We reproduced the warning on x86-64 QEMU/KVM with a
user-space test, without a kernel delay patch or fault injection.

With the fix applied, oversized writes returned EMSGSIZE and the
target warning was no longer observed under the same test conditions.

Thanks,
Gongyi
