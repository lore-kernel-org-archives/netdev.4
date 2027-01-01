Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.186
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798770441;
	b=tuuLEAH4/AEwyLvXdNR/V8xXx4iJOD5FfiAhqgdWWfmAXrpdMkcKUTym8jScZ4ut/845
	 lAYsthNG5U+Gin8zKTtLl2Pv2kaSgytfR+td2Gthl+myP7tDR0S9S1PhWbMPLrRkCpt1j
	 VUUj0sz9sRs19cpUaF94pTCoMJSxh1cisnY9Knzw4G35ECPMISCRxNUc0uUadB8EiFpcX
	 r27U8BxG3n4jX/BnUgZ96DHaHZUmTG1gAYrCkkbZyIqiA0cQo6eVIvPuZsNTy4HRBD0eU
	 a8z4HdlVw53sc7wKccJKX5wEeHVocZOpGqeG+zOHQlh4vOaIpI06XmDf0pja3ojrT+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798770441;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=YUIczIv3L0EKFOb9pUk9aLI8bdGAbuY7qFVySgO87Ug=;
	b=HwWwePZU31qrLc3kmwH95rZ6k+hxqJbSYjSN2n5COTl694VOgwK+EuAU0QXYhZjS7Cl7
	 O/6JkfkHF73V7iHyPsParBlA5m7ZbBG11tNnQvvUFwahGLnz+8UeIj/BFErPMVEj5wTmS
	 Ald+OfCaeFLy9xVo300G0heZnA6d29M+mxG6JmI4gUgmz9FlAr0bIs9RI74x7I1Gyads2
	 iu+XTLQZHF0qW09WjZr8uQaumUwReJbyDQORaOuerjao7CpMOJuRs85jO4iClM5XzQ0PD
	 Lso8j733P4cy1TUPwI+3W1QZlXucNOnMp2UN1OY4/k+DfPUat12ZyJn8pW8I2CNmrDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=U9jts8ke;
	arc=none smtp.remote-ip=136.175.108.186
Received: from mail-108-mta186.mxroute.com (mail-108-mta186.mxroute.com [136.175.108.186])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42630606A684
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 02:27:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42630606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=U9jts8ke
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta186.mxroute.com (ZoneMTA) with ESMTPSA id 1a2cf129df5000b42b.020
 for <netdev@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 01 Jan 2027 02:27:13 +0000
X-Zone-Loop: 6188b6ec081a50fdea8d442babbbfdd4c3ad4b6602d9
Received: by filter007.mxroute.com (Postfix) id 4k0nl23KSWzWZgj;
	Fri, 01 Jan 2027 02:27:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=YUIczIv3L0EKFOb9pUk9aLI8bdGAbuY7qFVySgO87Ug=; b=U9jts8
	kerZIGNj246UpXbJF3qz7e2+z6zkqwConHm/6LRHxm0WfivReP1EQ4Q4oaD2oJlhM1siZ0FXviF9Z
	IMbYRIqbjSmQu3mNoB16RxafeCSxkXx5xppaOyRCkLCBSgbIog9fBpWekQqcoh6uys52d2eOXZpg+
	XovClmCDyb00/oFJdnYE+GCu8+PPQsrMS/t6t0s1dxCSbrJdNV/E3YV1jXxrUfRoZh30FSix5vd6C
	UQEK9RP/1ugzBgv17/uw+EnBcbWrRxkpKap6zNZU6ydk5ynI4xjnSL50rLTGJBKNYHLeIxFt/oNyn
	Gz9SIjLjId8IpKtB3voWjlWz1mXg==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xjSMG-00000000934-2NyV;
	Fri, 01 Jan 2027 03:27:08 +0100
From: Valentin D'Emmanuele <valentin@devling.xyz>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Toshiaki Makita <makita.toshiaki@lab.ntt.co.jp>,
	Toshiaki Makita <toshiaki.makita1@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Tianyi Gao <tianyi@cloudflare.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Slawomir Stepien <sst@poczta.fm>
Subject: Re: [PATCH net 1/4] veth: reset a verified checksum when XDP changes the header length
Date: Fri,  1 Jan 2027 03:26:37 +0100
Message-ID: <20270101022639.2678081-1-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179871381972.2435140.1568587232622044105@kernel.org>
References: <20261228224107.3297441-1-valentin@devling.xyz> <20261228224107.3297441-2-valentin@devling.xyz> <179871381972.2435140.1568587232622044105@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authenticated-Id: valentin@devling.xyz

On Thu, 31 Dec 2026 10:43:39 +0000, netdev-bot+sashiko@kernel.org wrote:
> Is the net movement of xdp->data enough to detect a removed outer header in
> veth_xdp_rcv_skb() (drivers/net/veth.c)?

Hi all,

No. I'd mentioned same-length replacements but missed copying the
inner packet over the outer header and trimming the tail. Thanks!

In v2 I reset CHECKSUM_UNNECESSARY on every XDP_PASS on the skb
path and clear CHECKSUM_COMPLETE as promised [1]. A KUnit stub
checked both with unchanged packets, in-place edits and tail trims.

> Could the changelog mention this cost and the missing opt-out, given that the
> Fixes: tag makes a backport likely?

Yes. Even popping a VLAN tag can cost another checksum calculation.
XDP has no opt-out. I'll add both points.

Slawomir's v11 patch 4/6 [2] fixes the page_pool issue.

[1] https://lore.kernel.org/netdev/20261229190551.1142264-1-valentin@devling.xyz/
[2] https://lore.kernel.org/netdev/20261229094117.425334-5-sst@poczta.fm/

Valentin
